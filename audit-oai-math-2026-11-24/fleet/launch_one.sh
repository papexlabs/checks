#!/bin/bash
# launch_one.sh NAME : launch (or relaunch) one fleet box and start box_job.sh on it. Runs on the controller.
# v2 (26 Nov 12:10 UTC): single r7g/m7g pools in eu-north-1 scored 1-3/10 for spot placement and three boxes
# were reclaimed within 1.5 h; a request spread over a dozen Graviton types scored 9/10. So launches now go
# through an EC2 Fleet (type instant, spot, allocation price-capacity-optimized) over many types and all
# three zones, with a launch template per role. Same user data as v1: shutdown timer to the fleet deadline,
# terminate on shutdown (disk deleted with the instance).
# Records boxes/NAME.txt "IP IID TYPE AZ PRICE LAUNCH_EPOCH DISK" and a line in launched.log.
set -uo pipefail
cd "$(dirname "$0")"
export AWS_PROFILE=PROFILE AWS_REGION=eu-north-1 AWS_PAGER=""
NAME=$1
DEADLINE=$(cat deadline.epoch)
line=$(grep -E "^$NAME +\|" roles.txt) || { echo "no role $NAME"; exit 1; }
DISK=$(echo "$line" | awk -F'|' '{gsub(/ /,"",$2); print $2}')
JOBS=$(echo "$line" | awk -F'|' '{sub(/^ +/,"",$4); sub(/ +$/,"",$4); print $4}')
MIN=$(( (DEADLINE - $(date +%s)) / 60 )); [ "$MIN" -gt 30 ] || { echo "too close to the deadline"; exit 1; }
# 48-vCPU types (>= 192 GB) for the standard roles; >= 256 GB types for hier, >= 384 GB for eth (LP nanoda
# needed more than 254 GB). Keeping the standard roles at 48 vCPU keeps the fleet under the 300-vCPU quota.
case "$NAME" in
  eth)  TYPES="r6g.16xlarge r7g.16xlarge r8g.16xlarge x2gd.8xlarge x2gd.16xlarge r6g.12xlarge r7g.12xlarge r8g.12xlarge"; MAXP=1.20 ;;
  hier) TYPES="m6g.16xlarge m7g.16xlarge m8g.16xlarge r6g.16xlarge r7g.16xlarge r8g.16xlarge x2gd.16xlarge"; MAXP=1.20 ;;
  *)    TYPES="r6g.12xlarge r7g.12xlarge r8g.12xlarge m6g.12xlarge m7g.12xlarge m8g.12xlarge"; MAXP=0.90 ;;
esac
SUBNETS="subnet-REDACTED subnet-REDACTED subnet-REDACTED"
UD=$(printf '#!/bin/bash\nshutdown -h +%s "oai fleet hard stop"\nsysctl -w vm.max_map_count=1048576\nTOK=$(curl -s -m 5 -X PUT http://169.254.169.254/latest/api/token -H \"X-aws-ec2-metadata-token-ttl-seconds: 300\"); curl -s -m 5 -H \"X-aws-ec2-metadata-token: $TOK\" http://169.254.169.254/latest/meta-data/instance-type > /opt/itype 2>/dev/null || true\napt-get -qq update; DEBIAN_FRONTEND=noninteractive apt-get -qq install -y build-essential git curl jq rsync zstd time > /dev/null\ntouch /opt/READY\n' "$MIN" | base64 -w0)
LTD=$(jq -n --arg ud "$UD" --argjson disk "$DISK" --arg name "oai-fleet-$NAME" '{
  ImageId: "ami-0335270b14f48b820", KeyName: "KEYPAIR", SecurityGroupIds: ["sg-REDACTED"],
  InstanceInitiatedShutdownBehavior: "terminate", UserData: $ud,
  BlockDeviceMappings: [{DeviceName: "/dev/sda1", Ebs: {VolumeSize: $disk, VolumeType: "gp3", DeleteOnTermination: true}}],
  TagSpecifications: [{ResourceType: "instance", Tags: [{Key: "Name", Value: $name}]}] }')
LT="oai-fleet-$NAME"
if aws ec2 describe-launch-templates --launch-template-names "$LT" > /dev/null 2>&1; then
  V=$(aws ec2 create-launch-template-version --launch-template-name "$LT" --launch-template-data "$LTD" --query 'LaunchTemplateVersion.VersionNumber' --output text)
else
  V=$(aws ec2 create-launch-template --launch-template-name "$LT" --launch-template-data "$LTD" --query 'LaunchTemplate.LatestVersionNumber' --output text)
fi
OVR=$(for t in $TYPES; do for s in $SUBNETS; do printf '{"InstanceType":"%s","SubnetId":"%s"},' "$t" "$s"; done; done); OVR="[${OVR%,}]"
CFG=$(jq -n --arg lt "$LT" --arg v "$V" --argjson o "$OVR" '[{LaunchTemplateSpecification: {LaunchTemplateName: $lt, Version: $v}, Overrides: $o}]')
if [ -n "${DRYRUN:-}" ]; then aws ec2 create-fleet --dry-run --type instant --spot-options "AllocationStrategy=price-capacity-optimized,MaxTotalPrice=$MAXP" --target-capacity-specification "TotalTargetCapacity=1,DefaultTargetCapacityType=spot" --launch-template-configs "$CFG" 2>&1 | tail -1; echo "$UD" | base64 -d | head -4; exit 0; fi
RES=$(aws ec2 create-fleet --type instant \
  --spot-options "AllocationStrategy=price-capacity-optimized,MaxTotalPrice=$MAXP" \
  --target-capacity-specification "TotalTargetCapacity=1,DefaultTargetCapacityType=spot" \
  --launch-template-configs "$CFG" --output json 2>&1)
IID=$(echo "$RES" | jq -r '.Instances[0].InstanceIds[0] // empty' 2>/dev/null)
if [ -z "$IID" ]; then echo "$(date -u +%FT%TZ) $NAME FLEET LAUNCH FAILED: $(echo "$RES" | jq -c '.Errors[:3]' 2>/dev/null || echo "$RES" | tail -1 | cut -c1-200)"; exit 1; fi
aws ec2 wait instance-running --instance-ids "$IID"
read -r IP AZ T < <(aws ec2 describe-instances --instance-ids "$IID" --query 'Reservations[0].Instances[0].[PublicIpAddress,Placement.AvailabilityZone,InstanceType]' --output text)
PRICE=$(aws ec2 describe-spot-price-history --instance-types "$T" --availability-zone "$AZ" --product-descriptions Linux/UNIX --max-items 1 --query 'SpotPriceHistory[0].SpotPrice' --output text | head -1)
mkdir -p boxes; echo "$IP $IID $T $AZ $PRICE $(date +%s) $DISK" > boxes/$NAME.txt
echo "$IID $(date -u +%FT%TZ) $NAME $IP $T $AZ price=$PRICE disk=$DISK min=$MIN fleet=v2" >> launched.log
SSH="ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=20"
for i in $(seq 1 30); do $SSH -n ubuntu@"$IP" true 2>/dev/null && break; sleep 10; done
$SSH -n ubuntu@"$IP" 'for i in $(seq 1 90); do [ -f /opt/READY ] && break; sleep 5; done; true'
scp -q -i "$HOME/.ssh/KEY.pem" -o BatchMode=yes box_job.sh ubuntu@"$IP":box_job.sh
$SSH -n ubuntu@"$IP" "nohup bash box_job.sh $NAME '$JOBS' > box_job.out 2>&1 < /dev/null & echo started"
echo "$(date -u +%FT%TZ) $NAME LAUNCHED $T $AZ $IP $IID price=$PRICE (fleet v2)"
