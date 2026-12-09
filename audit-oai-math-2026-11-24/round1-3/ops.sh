#!/bin/bash
# ops.sh start|pull|status|stop : Mac-side helper for the audit box (cloud/box.txt).
#   start  : copy box_run.sh to the box and start it detached (nohup), log ~/out/progress.log
#   pull   : copy the box's ~/out to cloud/out/ (logs and results only)
#   status : tail of progress.log + results.txt
#   stop   : final pull, terminate the instance, verify 0 running instances / 0 volumes with the tag
set -uo pipefail
cd "$(dirname "$0")"
export AWS_PROFILE=PROFILE AWS_REGION=eu-north-1 AWS_PAGER=""
IP=$(awk '{print $1}' box.txt); IID=$(awk '{print $2}' box.txt)
SSH="ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=20 -o ServerAliveInterval=30"
case "${1:-status}" in
  start)  scp -q -i "$HOME/.ssh/KEY.pem" -o BatchMode=yes box_run.sh ubuntu@"$IP":box_run.sh && \
          $SSH -n ubuntu@"$IP" 'nohup bash box_run.sh > box_run.out 2>&1 < /dev/null & echo started pid $!' ;;
  pull)   mkdir -p out && rsync -az -e "$SSH" ubuntu@"$IP":out/ out/ && echo "pulled $(ls out | wc -l) files" ;;
  status) $SSH -n ubuntu@"$IP" 'tail -5 out/progress.log; echo; cat out/results.txt 2>/dev/null; echo; uptime; free -g | sed -n 2p; df -h / | tail -1' ;;
  stop)   mkdir -p out; rsync -az -e "$SSH" ubuntu@"$IP":out/ out/ 2>/dev/null; rsync -az -e "$SSH" ubuntu@"$IP":box_run.out out/ 2>/dev/null
          aws ec2 terminate-instances --instance-ids "$IID" --query 'TerminatingInstances[0].CurrentState.Name' --output text
          aws ec2 wait instance-terminated --instance-ids "$IID"
          echo "running/pending with tag: $(aws ec2 describe-instances --filters Name=tag:Name,Values=oai-math-audit Name=instance-state-name,Values=pending,running --query 'length(Reservations)' --output text)"
          echo "available volumes: $(aws ec2 describe-volumes --filters Name=status,Values=available --query 'length(Volumes)' --output text)"
          echo "open spot requests: $(aws ec2 describe-spot-instance-requests --filters Name=state,Values=open,active --query 'length(SpotInstanceRequests)' --output text)" ;;
esac
