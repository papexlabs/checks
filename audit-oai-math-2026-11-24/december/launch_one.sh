#!/bin/bash
# launch_one.sh ROLE : launch (or relaunch) the fleet2 box of one role and start box_main.sh on it. Runs on the
# controller. Copy of fleet/launch_one.sh v2 (EC2 Fleet, type instant, spot, price-capacity-optimized over several
# Graviton types and all three zones; a launch template per role; user data sets a shutdown timer and the instance
# terminates on shutdown, so its disk is deleted with it). Changes for Dec 2026:
#   - names: instance, volume, fleet and launch template are all named oai2-ROLE;
#   - sizes: the account's spot quota is 300 vCPU and another job holds 256, so fleet2 asks for at most
#     32 (nanoda) + 8 (negctl) = 40 vCPU;
#   - SSH from the controller to the box over the PRIVATE address (the security-group rule is the controller's
#     private /32);
#   - each launch is a new attempt with its own output folder out/ROLE.aN (no mixed folders);
#   - user data also installs process accounting (exit status of nanoda_bin etc.).
# Records boxes/ROLE.txt "PRIVIP PUBIP IID TYPE AZ PRICE LAUNCH_EPOCH DISK ATTEMPT" and a line in launched.log.
set -uo pipefail
cd "$(dirname "$0")"
export AWS_PROFILE=PROFILE AWS_REGION=eu-north-1 AWS_PAGER=""
ROLE=$1
DEADLINE=$(cat deadline.epoch)
line=$(grep -E "^$ROLE +\|" roles.txt) || { echo "no role $ROLE"; exit 1; }
DISK=$(echo "$line" | awk -F'|' '{gsub(/ /,"",$2); print $2}')
HMAX=$(echo "$line" | awk -F'|' '{gsub(/ /,"",$3); print $3}')
MIN=$(( (DEADLINE - $(date +%s)) / 60 )); [ "$MIN" -gt $((HMAX * 60)) ] && MIN=$((HMAX * 60))
[ "$MIN" -gt 30 ] || { echo "$(date -u +%FT%TZ) $ROLE: too close to the fleet deadline, not launched"; exit 1; }
case "$ROLE" in
  nanoda) TYPES="r7g.8xlarge r8g.8xlarge r6g.8xlarge r7gd.8xlarge r8gd.8xlarge r6gd.8xlarge"; MAXP=0.50 ;;   # 32 vCPU, 256 GB
  negctl) TYPES="m7g.2xlarge m8g.2xlarge m6g.2xlarge r7g.2xlarge r8g.2xlarge r6g.2xlarge"; MAXP=0.25 ;;     # 8 vCPU, 32-64 GB
  *) echo "unknown role $ROLE"; exit 1 ;;
esac
SUBNETS="subnet-REDACTED subnet-REDACTED subnet-REDACTED"
A=$(( $(ls -d out/$ROLE.a* 2>/dev/null | wc -l) + 1 ))
UD=$(printf '#!/bin/bash\nshutdown -h +%s "oai2 fleet box hard stop"\nsysctl -w vm.max_map_count=1048576\nTOK=$(curl -s -m 5 -X PUT http://169.254.169.254/latest/api/token -H \"X-aws-ec2-metadata-token-ttl-seconds: 300\"); for k in instance-type ami-id; do curl -s -m 5 -H \"X-aws-ec2-metadata-token: $TOK\" http://169.254.169.254/latest/meta-data/$k > /opt/$k 2>/dev/null; done; cp /opt/instance-type /opt/itype; cp /opt/ami-id /opt/ami\napt-get -qq update; DEBIAN_FRONTEND=noninteractive apt-get -qq install -y build-essential git curl jq rsync zstd time acct python3 > /dev/null\n[ -f /etc/logrotate.d/acct ] && mv /etc/logrotate.d/acct /root/acct.logrotate.disabled\nmkdir -p /var/log/account; touch /var/log/account/pacct; accton /var/log/account/pacct\ntouch /opt/READY\n' "$MIN" | base64 -w0)
LTD=$(jq -n --arg ud "$UD" --argjson disk "$DISK" --arg name "oai2-$ROLE" '{
  ImageId: "ami-0335270b14f48b820", KeyName: "KEYPAIR", SecurityGroupIds: ["sg-REDACTED"],
  InstanceInitiatedShutdownBehavior: "terminate", UserData: $ud,
  BlockDeviceMappings: [{DeviceName: "/dev/sda1", Ebs: {VolumeSize: $disk, VolumeType: "gp3", DeleteOnTermination: true}}],
  TagSpecifications: [{ResourceType: "instance", Tags: [{Key: "Name", Value: $name}]},
                      {ResourceType: "volume", Tags: [{Key: "Name", Value: $name}]}] }')
LT="oai2-$ROLE"
if aws ec2 describe-launch-templates --launch-template-names "$LT" > /dev/null 2>&1; then
  V=$(aws ec2 create-launch-template-version --launch-template-name "$LT" --launch-template-data "$LTD" --query 'LaunchTemplateVersion.VersionNumber' --output text)
else
  V=$(aws ec2 create-launch-template --launch-template-name "$LT" --launch-template-data "$LTD" \
      --tag-specifications "ResourceType=launch-template,Tags=[{Key=Name,Value=$LT}]" --query 'LaunchTemplate.LatestVersionNumber' --output text)
fi
OVR=$(for t in $TYPES; do for s in $SUBNETS; do printf '{"InstanceType":"%s","SubnetId":"%s"},' "$t" "$s"; done; done); OVR="[${OVR%,}]"
CFG=$(jq -n --arg lt "$LT" --arg v "$V" --argjson o "$OVR" '[{LaunchTemplateSpecification: {LaunchTemplateName: $lt, Version: $v}, Overrides: $o}]')
FLEETARGS=(--type instant --spot-options "AllocationStrategy=price-capacity-optimized,MaxTotalPrice=$MAXP"
  --target-capacity-specification "TotalTargetCapacity=1,DefaultTargetCapacityType=spot" --launch-template-configs "$CFG"
  --tag-specifications "ResourceType=fleet,Tags=[{Key=Name,Value=oai2-$ROLE}]")
if [ -n "${DRYRUN:-}" ]; then aws ec2 create-fleet --dry-run "${FLEETARGS[@]}" 2>&1 | tail -1; echo "$UD" | base64 -d | head -3; exit 0; fi
RES=$(aws ec2 create-fleet "${FLEETARGS[@]}" --output json 2>&1)
IID=$(echo "$RES" | jq -r '.Instances[0].InstanceIds[0] // empty' 2>/dev/null)
if [ -z "$IID" ]; then echo "$(date -u +%FT%TZ) $ROLE FLEET LAUNCH FAILED: $(echo "$RES" | jq -c '.Errors[:3]' 2>/dev/null || echo "$RES" | tail -1 | cut -c1-200)"; exit 1; fi
aws ec2 wait instance-running --instance-ids "$IID"
read -r PRIV PUB AZ T < <(aws ec2 describe-instances --instance-ids "$IID" --query 'Reservations[0].Instances[0].[PrivateIpAddress,PublicIpAddress,Placement.AvailabilityZone,InstanceType]' --output text)
PRICE=$(aws ec2 describe-spot-price-history --instance-types "$T" --availability-zone "$AZ" --product-descriptions Linux/UNIX --max-items 1 --query 'SpotPriceHistory[0].SpotPrice' --output text | head -1)
mkdir -p boxes "out/$ROLE.a$A"; echo "$PRIV $PUB $IID $T $AZ $PRICE $(date +%s) $DISK $A" > "boxes/$ROLE.txt"
echo "$IID $(date -u +%FT%TZ) $ROLE attempt=$A $PRIV $T $AZ price=$PRICE disk=$DISK min=$MIN lifecycle=spot" >> launched.log
SSH="ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=20"
for i in $(seq 1 30); do $SSH -n ubuntu@"$PRIV" true 2>/dev/null && break; sleep 10; done
$SSH -n ubuntu@"$PRIV" 'for i in $(seq 1 120); do [ -f /opt/READY ] && break; sleep 5; done; mkdir -p controls-src; true'
scp -q -i "$HOME/.ssh/KEY.pem" -o BatchMode=yes box_main.sh run_cmp.sh pacct.py make_controls.py ubuntu@"$PRIV": \
  && scp -q -i "$HOME/.ssh/KEY.pem" -o BatchMode=yes controls/*.lean ubuntu@"$PRIV":controls-src/ \
  || { echo "$(date -u +%FT%TZ) $ROLE copy to $IID failed"; exit 1; }
$SSH -n ubuntu@"$PRIV" "nohup bash box_main.sh oai2-$ROLE.a$A $ROLE > box_main.out 2>&1 < /dev/null & echo started"
echo "$(date -u +%FT%TZ) $ROLE LAUNCHED attempt $A $T $AZ $PRIV $IID price=$PRICE"
