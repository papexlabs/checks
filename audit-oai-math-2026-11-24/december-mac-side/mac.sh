#!/bin/bash
# mac.sh setup|pull|status|teardown : Mac side of fleet2 (Dec 2026: negative controls + current nanoda).
#   setup    : fleet deadline = now + 40 h; launch the controller oai2-controller (t4g.small ON-DEMAND, hard stop at
#              the deadline + 1 h, terminate on shutdown, disk deleted with it); add ONE security-group rule: SSH from
#              the controller's PRIVATE address /32 (the controller reaches the boxes over private addresses; the Mac
#              reaches the controller through the existing home-IP rule); copy key + the PROFILE profile + scripts;
#              start controller.sh (which launches the two boxes itself).
#   pull     : copy the controller's fleet2/ (out/, logs, spend) to fleet2/ctl_copy/
#   status   : spend estimate, controller.log tail, last progress line and results of every attempt
#   teardown : final pull, terminate every oai2-* instance incl. the controller, revoke the SG rule, delete the
#              oai2-* launch templates, print what is left (instances, volumes, templates, the rule)
set -uo pipefail
cd "$(dirname "$0")"
export AWS_PROFILE=PROFILE AWS_REGION=eu-north-1 AWS_PAGER=""
SG=sg-REDACTED
SSH="ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=20"
case "${1:-status}" in
setup)
  [ -f ctl.txt ] && { echo "controller exists: $(cat ctl.txt)"; exit 1; }
  echo $(( $(date +%s) + 40*3600 )) > deadline.epoch
  MIN=$(( ( $(cat deadline.epoch) - $(date +%s) ) / 60 + 60 ))
  printf '#!/bin/bash\nshutdown -h +%s "oai2 controller hard stop"\napt-get -qq update; DEBIAN_FRONTEND=noninteractive apt-get -qq install -y rsync python3 jq unzip curl > /dev/null\ncurl -sSf "https://awscli.amazonaws.com/awscli-exe-linux-aarch64.zip" -o /tmp/awscli.zip && cd /tmp && unzip -q awscli.zip && ./aws/install > /dev/null\ntouch /opt/READY\n' "$MIN" > ud_ctl.sh
  CID=$(aws ec2 run-instances --image-id ami-0335270b14f48b820 --instance-type t4g.small --count 1 --key-name KEYPAIR \
    --security-group-ids $SG --subnet-id subnet-REDACTED --instance-initiated-shutdown-behavior terminate \
    --block-device-mappings '[{"DeviceName":"/dev/sda1","Ebs":{"VolumeSize":20,"VolumeType":"gp3","DeleteOnTermination":true}}]' \
    --user-data file://ud_ctl.sh --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=oai2-controller}]' 'ResourceType=volume,Tags=[{Key=Name,Value=oai2-controller}]' \
    --query 'Instances[0].InstanceId' --output text) || exit 1
  aws ec2 wait instance-running --instance-ids "$CID"
  read -r CIP CPRIV < <(aws ec2 describe-instances --instance-ids "$CID" --query 'Reservations[0].Instances[0].[PublicIpAddress,PrivateIpAddress]' --output text)
  echo "$CIP $CID $CPRIV" > ctl.txt; date +%s > controller.start
  aws ec2 authorize-security-group-ingress --group-id $SG --ip-permissions "IpProtocol=tcp,FromPort=22,ToPort=22,IpRanges=[{CidrIp=$CPRIV/32,Description=oai2-controller}]" > /dev/null \
    && echo "$CPRIV/32" > sg_rule.txt && echo "SG rule $CPRIV/32 added"
  for i in $(seq 1 30); do $SSH -n ubuntu@"$CIP" true 2>/dev/null && break; sleep 10; done
  $SSH -n ubuntu@"$CIP" 'for i in $(seq 1 120); do [ -f /opt/READY ] && break; sleep 5; done; mkdir -p ~/.ssh ~/.aws ~/fleet2/controls; aws --version'
  scp -q -i "$HOME/.ssh/KEY.pem" -o BatchMode=yes "$HOME/.ssh/KEY.pem" ubuntu@"$CIP":.ssh/KEY.pem
  TMPD=$(mktemp -d); chmod 700 "$TMPD"
  ( umask 077; python3 -I - > "$TMPD/c" <<'PY'
import configparser, os
c = configparser.ConfigParser(); c.read(os.path.expanduser("~/.aws/credentials"))
print("[PROFILE]"); [print(f"{k} = {v}") for k, v in c["PROFILE"].items()]
PY
  )
  scp -q -i "$HOME/.ssh/KEY.pem" -o BatchMode=yes "$TMPD/c" ubuntu@"$CIP":.aws/credentials; rm -rf "$TMPD"
  scp -q -i "$HOME/.ssh/KEY.pem" -o BatchMode=yes roles.txt box_main.sh run_cmp.sh pacct.py make_controls.py launch_one.sh budget.py controller.sh deadline.epoch ubuntu@"$CIP":fleet2/
  scp -q -i "$HOME/.ssh/KEY.pem" -o BatchMode=yes controls/*.lean ubuntu@"$CIP":fleet2/controls/
  $SSH -n ubuntu@"$CIP" 'chmod 600 ~/.ssh/KEY.pem ~/.aws/credentials; printf "[profile PROFILE]\nregion = eu-north-1\noutput = json\n" > ~/.aws/config; AWS_PROFILE=PROFILE aws sts get-caller-identity --query Arn --output text; cd ~/fleet2 && touch launched.log && (nohup setsid bash controller.sh > controller.out 2>&1 < /dev/null &); sleep 2; pgrep -fa "controller.s[h]" | head -1; sudo shutdown --show 2>&1 | head -1'
  echo "CONTROLLER $CIP $CID (private $CPRIV)" ;;
pull)
  CIP=$(awk '{print $1}' ctl.txt); mkdir -p ctl_copy
  rsync -az -e "$SSH" ubuntu@"$CIP":fleet2/ ctl_copy/ && echo "pulled" ;;
status)
  CIP=$(awk '{print $1}' ctl.txt)
  $SSH -n ubuntu@"$CIP" 'cd fleet2; cat spend.txt 2>/dev/null; tail -8 controller.log; for d in out/*.a*/; do n=$(basename $d); echo "-- $n: $(tail -1 $d/progress.log 2>/dev/null | cut -c1-160)"; done; echo; for d in out/*.a*/; do [ -f $d/results.txt ] && { echo "== $(basename $d)"; cut -c1-260 $d/results.txt; }; done; ls BUDGET.STOP DEADLINE.STOP ALL.DONE 2>/dev/null' ;;
teardown)
  [ -f ctl.txt ] && bash "$0" pull
  ids=$(aws ec2 describe-instances --filters "Name=tag:Name,Values=oai2-*" "Name=instance-state-name,Values=pending,running,stopping,stopped" --query 'Reservations[].Instances[].InstanceId' --output text)
  [ -n "$ids" ] && aws ec2 terminate-instances --instance-ids $ids > /dev/null && echo "terminating $ids" && aws ec2 wait instance-terminated --instance-ids $ids
  [ -f sg_rule.txt ] && aws ec2 revoke-security-group-ingress --group-id $SG --protocol tcp --port 22 --cidr "$(cat sg_rule.txt)" > /dev/null && echo "SG rule $(cat sg_rule.txt) revoked"
  for lt in $(aws ec2 describe-launch-templates --filters 'Name=launch-template-name,Values=oai2-*' --query 'LaunchTemplates[].LaunchTemplateName' --output text); do aws ec2 delete-launch-template --launch-template-name "$lt" > /dev/null && echo "launch template $lt deleted"; done
  echo "oai2 instances not terminated: $(aws ec2 describe-instances --filters 'Name=tag:Name,Values=oai2-*' Name=instance-state-name,Values=pending,running,stopping,stopped,shutting-down --query 'length(Reservations[].Instances[])' --output text)"
  echo "oai2 volumes: $(aws ec2 describe-volumes --filters 'Name=tag:Name,Values=oai2-*' --query 'length(Volumes)' --output text)"
  echo "oai2 launch templates: $(aws ec2 describe-launch-templates --filters 'Name=launch-template-name,Values=oai2-*' --query 'length(LaunchTemplates)' --output text)"
  [ -f sg_rule.txt ] && echo "SG rule $(cat sg_rule.txt) still present: $(aws ec2 describe-security-groups --group-ids $SG --query "length(SecurityGroups[0].IpPermissions[].IpRanges[?CidrIp=='$(cat sg_rule.txt)'][])" --output text)" ;;
esac
