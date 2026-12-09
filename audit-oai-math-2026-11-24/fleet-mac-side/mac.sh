#!/bin/bash
# mac.sh setup|pull|status|teardown : Mac side of the fleet.
#   setup    : fleet deadline = now + 5 days; launch the controller (t4g.small ON-DEMAND, terminates at the
#              deadline + 1 h), open SSH from its IP in the security group, copy key + AWS profile + scripts,
#              start controller.sh (which launches the five boxes itself).
#   pull     : copy the controller's fleet/ (out/, logs, spend) to fleet/ctl_copy/
#   status   : controller.log tail, spend estimate, per-box last progress line, results
#   teardown : final pull, terminate every oai-fleet-* box and the controller, revoke the SG rule, verify clean
set -uo pipefail
cd "$(dirname "$0")"
export AWS_PROFILE=PROFILE AWS_REGION=eu-north-1 AWS_PAGER=""
SSH="ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=20"
case "${1:-status}" in
setup)
  [ -f ctl.txt ] && { echo "controller exists: $(cat ctl.txt)"; exit 1; }
  echo $(( $(date +%s) + 5*24*3600 )) > deadline.epoch
  MIN=$(( ( $(cat deadline.epoch) - $(date +%s) ) / 60 + 60 ))
  printf '#!/bin/bash\nshutdown -h +%s "oai fleet controller hard stop"\napt-get -qq update; DEBIAN_FRONTEND=noninteractive apt-get -qq install -y rsync python3 jq unzip curl > /dev/null\ncurl -sSf "https://awscli.amazonaws.com/awscli-exe-linux-aarch64.zip" -o /tmp/awscli.zip && cd /tmp && unzip -q awscli.zip && ./aws/install > /dev/null\ntouch /opt/READY\n' "$MIN" > ud_ctl.sh
  CID=$(aws ec2 run-instances --image-id ami-0335270b14f48b820 --instance-type t4g.small --count 1 --key-name KEYPAIR \
    --security-group-ids sg-REDACTED --subnet-id subnet-REDACTED --instance-initiated-shutdown-behavior terminate \
    --block-device-mappings '[{"DeviceName":"/dev/sda1","Ebs":{"VolumeSize":20,"VolumeType":"gp3","DeleteOnTermination":true}}]' \
    --user-data file://ud_ctl.sh --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=oai-fleet-controller}]' \
    --query 'Instances[0].InstanceId' --output text) || exit 1
  aws ec2 wait instance-running --instance-ids "$CID"
  CIP=$(aws ec2 describe-instances --instance-ids "$CID" --query 'Reservations[0].Instances[0].PublicIpAddress' --output text)
  echo "$CIP $CID" > ctl.txt; date +%s > controller.start
  aws ec2 authorize-security-group-ingress --group-id sg-REDACTED --protocol tcp --port 22 --cidr "$CIP/32" > /dev/null && echo "$CIP/32" > sg_rule.txt
  for i in $(seq 1 30); do $SSH -n ubuntu@"$CIP" true 2>/dev/null && break; sleep 10; done
  $SSH -n ubuntu@"$CIP" 'for i in $(seq 1 120); do [ -f /opt/READY ] && break; sleep 5; done; mkdir -p ~/.ssh ~/.aws ~/fleet; aws --version'
  scp -q -i "$HOME/.ssh/KEY.pem" -o BatchMode=yes "$HOME/.ssh/KEY.pem" ubuntu@"$CIP":.ssh/KEY.pem
  python3 -I - > /tmp/.PROFILE$$ <<'PY'
import configparser, os
c = configparser.ConfigParser(); c.read(os.path.expanduser("~/.aws/credentials"))
print("[PROFILE]"); [print(f"{k} = {v}") for k, v in c["PROFILE"].items()]
PY
  chmod 600 /tmp/.PROFILE$$; scp -q -i "$HOME/.ssh/KEY.pem" -o BatchMode=yes /tmp/.PROFILE$$ ubuntu@"$CIP":.aws/credentials; rm -f /tmp/.PROFILE$$
  scp -q -i "$HOME/.ssh/KEY.pem" -o BatchMode=yes roles.txt box_job.sh launch_one.sh budget.py controller.sh deadline.epoch controller.start ubuntu@"$CIP":fleet/
  $SSH -n ubuntu@"$CIP" 'chmod 600 ~/.ssh/KEY.pem ~/.aws/credentials; printf "[profile PROFILE]\nregion = eu-north-1\noutput = json\n" > ~/.aws/config; AWS_PROFILE=PROFILE aws sts get-caller-identity --query Arn --output text; cd ~/fleet && touch launched.log && (nohup setsid bash controller.sh > controller.out 2>&1 < /dev/null &); sleep 2; pgrep -fa "controller.s[h]" | head -1; sudo shutdown --show 2>&1 | head -1'
  echo "CONTROLLER $CIP $CID" ;;
pull)
  CIP=$(awk '{print $1}' ctl.txt); mkdir -p ctl_copy
  rsync -az -e "$SSH" ubuntu@"$CIP":fleet/ ctl_copy/ --exclude ud_*.sh && echo "pulled" ;;
status)
  CIP=$(awk '{print $1}' ctl.txt)
  $SSH -n ubuntu@"$CIP" 'cd fleet; cat spend.txt 2>/dev/null; tail -6 controller.log; for d in out/*/; do n=$(basename $d); echo "-- $n: $(tail -1 $d/progress.log 2>/dev/null | cut -c1-140)"; done; echo; cat out/*/results.txt 2>/dev/null; ls BUDGET.STOP ALL.DONE 2>/dev/null' ;;
teardown)
  bash "$0" pull
  ids=$(aws ec2 describe-instances --filters "Name=tag:Name,Values=oai-fleet-*" "Name=instance-state-name,Values=pending,running,stopping,stopped" --query 'Reservations[].Instances[].InstanceId' --output text)
  [ -n "$ids" ] && aws ec2 terminate-instances --instance-ids $ids > /dev/null && aws ec2 wait instance-terminated --instance-ids $ids
  [ -f sg_rule.txt ] && aws ec2 revoke-security-group-ingress --group-id sg-REDACTED --protocol tcp --port 22 --cidr "$(cat sg_rule.txt)" > /dev/null && echo "SG rule $(cat sg_rule.txt) revoked"
  for lt in $(aws ec2 describe-launch-templates --filters Name=launch-template-name,Values=oai-fleet-* --query 'LaunchTemplates[].LaunchTemplateName' --output text); do aws ec2 delete-launch-template --launch-template-name "$lt" > /dev/null && echo "launch template $lt deleted"; done
  echo "running/pending fleet: $(aws ec2 describe-instances --filters Name=tag:Name,Values=oai-fleet-* Name=instance-state-name,Values=pending,running --query 'length(Reservations)' --output text)"
  echo "volumes: $(aws ec2 describe-volumes --query 'length(Volumes)' --output text)"
  echo "open spot requests: $(aws ec2 describe-spot-instance-requests --filters Name=state,Values=open,active --query 'length(SpotInstanceRequests)' --output text)" ;;
esac
