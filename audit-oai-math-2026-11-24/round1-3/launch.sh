#!/bin/bash
# launch.sh : start ONE spot Linux box for the openai/math 24 Nov Comparator rerun (PPX-257).
# Arm64, 64 vCPU, 256 GB, 250 GB disk. Shutdown timer at boot (terminate on shutdown, disk deleted with it).
# Writes cloud/box.txt ("IP IID TYPE"). Needs the owner's OK before it is run (AWS spend).
set -uo pipefail
export AWS_PROFILE=PROFILE AWS_REGION=eu-north-1 AWS_PAGER=""
cd "$(dirname "$0")"
HOURS=${HOURS:-10}
if [ -f box.txt ]; then IID=$(awk '{print $2}' box.txt)
  ST=$(aws ec2 describe-instances --instance-ids "$IID" --query 'Reservations[0].Instances[0].State.Name' --output text 2>/dev/null)
  [ "$ST" = running ] && { echo "box already running: $(cat box.txt)"; exit 0; }; fi
cat > ud.sh <<EOF
#!/bin/bash
shutdown -h +$((HOURS * 60)) "oai-math audit hard stop"
sysctl -w vm.max_map_count=1048576
apt-get -qq update; DEBIAN_FRONTEND=noninteractive apt-get -qq install -y build-essential git curl jq rsync zstd time > /dev/null
touch /opt/READY
EOF
A=subnet-REDACTED; B=subnet-REDACTED; C=subnet-REDACTED; IID=""
for c in m7g.16xlarge:$B:0.60 m7g.16xlarge:$C:0.60 r7g.16xlarge:$B:0.80 r7g.16xlarge:$C:0.80 m7g.16xlarge:$A:0.80 m8g.16xlarge:$B:0.90; do
  T=${c%%:*}; r=${c#*:}; SUB=${r%%:*}; MP=${r#*:}
  OUT=$(aws ec2 run-instances --image-id ami-0335270b14f48b820 --instance-type "$T" --count 1 --key-name KEYPAIR \
    --security-group-ids sg-REDACTED --subnet-id "$SUB" \
    --instance-market-options "MarketType=spot,SpotOptions={MaxPrice=$MP,SpotInstanceType=one-time,InstanceInterruptionBehavior=terminate}" \
    --instance-initiated-shutdown-behavior terminate \
    --block-device-mappings '[{"DeviceName":"/dev/sda1","Ebs":{"VolumeSize":250,"VolumeType":"gp3","DeleteOnTermination":true}}]' \
    --user-data file://ud.sh --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=oai-math-audit}]' \
    --query 'Instances[0].InstanceId' --output text 2>&1)
  case "$OUT" in i-*) IID=$OUT; echo "launched $T $SUB max $MP: $IID"; break ;; *) echo "no launch $T $SUB: $(echo "$OUT" | cut -c1-160)" ;; esac
done
[ -n "$IID" ] || { echo "LAUNCH FAILED"; exit 1; }
aws ec2 wait instance-running --instance-ids "$IID"
IP=$(aws ec2 describe-instances --instance-ids "$IID" --query 'Reservations[0].Instances[0].PublicIpAddress' --output text)
echo "$IP $IID $T" > box.txt; echo "$IID $(date -u +%FT%TZ) $IP $T max=$MP hours=$HOURS" >> launched.log
SSH="ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=20"
for i in $(seq 1 30); do $SSH -n ubuntu@"$IP" true 2>/dev/null && break; sleep 10; done
$SSH -n ubuntu@"$IP" 'for i in $(seq 1 90); do [ -f /opt/READY ] && break; sleep 5; done; nproc; free -g | sed -n 2p; df -h / | tail -1; sudo shutdown --show 2>&1 | head -1'
echo "BOX READY $IP $IID $T"
