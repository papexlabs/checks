#!/bin/bash
# launch.sh : start ONE ON-DEMAND arm64 (r7g.4xlarge; the first, spot, box of 9 Dec was taken back before its output was pulled) Linux box for the 9 Dec 2026 Hamiltonian-cycle re-run, copy box_ham.sh and
# Check.lean to it and start box_ham.sh detached. 16 vCPU, 64-128 GB, 200 GB disk. A shutdown timer is set at boot
# and the instance terminates on shutdown, so its disk is deleted with it. Writes box.txt ("IP IID TYPE AZ").
set -uo pipefail
export AWS_PROFILE=PROFILE AWS_REGION=eu-north-1 AWS_PAGER=""
cd "$(dirname "$0")"
HOURS=${HOURS:-9}   # on-demand; 9 h keeps the claim under its US$10 cap
cat > ud.sh <<U
#!/bin/bash
shutdown -h +$((HOURS * 60)) "papex hamiltonian re-run hard stop"
sysctl -w vm.max_map_count=1048576
TOK=\$(curl -s -m 5 -X PUT http://169.254.169.254/latest/api/token -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
curl -s -m 5 -H "X-aws-ec2-metadata-token: \$TOK" http://169.254.169.254/latest/meta-data/instance-type > /opt/itype
curl -s -m 5 -H "X-aws-ec2-metadata-token: \$TOK" http://169.254.169.254/latest/meta-data/ami-id > /opt/ami
apt-get -qq update; DEBIAN_FRONTEND=noninteractive apt-get -qq install -y build-essential git curl jq rsync zstd time > /dev/null
touch /opt/READY
U
SUBS="subnet-REDACTED subnet-REDACTED subnet-REDACTED"
IID=""
for T in r7g.4xlarge; do
  for SUB in $SUBS; do
    OUT=$(aws ec2 run-instances --image-id ami-0335270b14f48b820 --instance-type "$T" --count 1 --key-name KEYPAIR \
      --security-group-ids sg-REDACTED --subnet-id "$SUB" \
      --instance-initiated-shutdown-behavior terminate \
      --block-device-mappings '[{"DeviceName":"/dev/sda1","Ebs":{"VolumeSize":200,"VolumeType":"gp3","DeleteOnTermination":true}}]' \
      --user-data file://ud.sh \
      --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=papex-ham-rerun}]' 'ResourceType=volume,Tags=[{Key=Name,Value=papex-ham-rerun}]' \
      --query 'Instances[0].InstanceId' --output text 2>&1)
    case "$OUT" in i-*) IID=$OUT; echo "launched $T in $SUB: $IID"; break 2 ;; *) echo "no launch $T $SUB: $(echo "$OUT" | cut -c1-160)" ;; esac
  done
done
[ -n "$IID" ] || { echo "LAUNCH FAILED"; exit 1; }
aws ec2 wait instance-running --instance-ids "$IID"
read -r IP AZ < <(aws ec2 describe-instances --instance-ids "$IID" --query 'Reservations[0].Instances[0].[PublicIpAddress,Placement.AvailabilityZone]' --output text)
PRICE=on-demand
echo "$IP $IID $T $AZ" > box.txt; echo "$IID $(date -u +%FT%TZ) $T $AZ price=$PRICE hours=$HOURS" >> launched.log
SSH="ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=20"
for i in $(seq 1 30); do $SSH -n ubuntu@"$IP" true 2>/dev/null && break; sleep 10; done
$SSH -n ubuntu@"$IP" 'for i in $(seq 1 120); do [ -f /opt/READY ] && break; sleep 5; done; nproc; free -g | sed -n 2p; df -h / | tail -1'
CP=0; for i in 1 2 3 4 5; do scp -q -o ConnectTimeout=20 -i "$HOME/.ssh/KEY.pem" -o BatchMode=yes box_ham.sh Check.lean ubuntu@"$IP": && { CP=1; break; }; sleep 15; done; [ $CP = 1 ] || { echo "copy failed"; exit 1; }
$SSH -n ubuntu@"$IP" 'nohup bash box_ham.sh > box_ham.out 2>&1 < /dev/null & echo started'
echo "BOX STARTED $T $AZ"
