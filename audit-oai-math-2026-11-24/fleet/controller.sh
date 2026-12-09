#!/bin/bash
# controller.sh : runs ON the controller (t4g.small on-demand), detached, every 5 minutes until done:
#   - for each role: if its box finished (out/NAME/JOB.DONE pulled) skip, unless out/NAME/HOLD (an extra run) is not yet
#     released: then keep pulling and keep the box; if its box is running, pull its out/;
#     if it is gone (spot reclaim) and not finished, keep the old logs as out/NAME.attemptN and relaunch (max 8);
#   - budget guard: own estimate (budget.py) >= GUARD USD (45, then 47 on 27 Nov 10:14 UTC, then 100 on 27 Nov 12:45 UTC: the owner said keep the boxes until the remaining checks finish; 100 is only a runaway net, boxes still end on their own when their jobs end) -> terminate every fleet box, BUDGET.STOP, stop;
#   - all roles finished -> ALL.DONE; the controller stays up (results kept) until its hard stop at the deadline.
cd "$(dirname "$0")"
export AWS_PROFILE=PROFILE AWS_REGION=eu-north-1 AWS_PAGER=""
SSH="ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=20"
log() { echo "$(date -u +%FT%TZ) $*" >> controller.log; }
GUARD=100
NAMES=$(grep -v '^#' roles.txt | awk -F'|' 'NF>3{gsub(/ /,"",$1); print $1}')
mkdir -p out boxes
log "controller start; roles: $(echo $NAMES)"
while true; do
  done_n=0
  for n in $NAMES; do
    if [ -f "out/$n/JOB.DONE" ] && [ -f "out/$n/HOLD" ] && [ ! -f "out/$n/HOLD.released" ] && [ ! -f "boxes/$n.ended" ]; then
      # an extra run (bigstack.sh) still holds this box: keep pulling, do not terminate, not counted as done
      read -r IP IID _ < "boxes/$n.txt"
      st=$(aws ec2 describe-instances --instance-ids "$IID" --query 'Reservations[0].Instances[0].State.Name' --output text 2>/dev/null || echo unknown)
      case "$st" in
        running) rsync -az -e "$SSH" ubuntu@"$IP":out/ "out/$n/" 2>/dev/null ;;
        pending|unknown) : ;;
        *) touch "boxes/$n.ended"; log "$n box gone (state $st) during its extra run" ;;
      esac
      [ -f "out/$n/HOLD.released" ] || [ -f "boxes/$n.ended" ] || continue
    fi
    if [ -f "out/$n/JOB.DONE" ]; then done_n=$((done_n+1))
      if [ -f "boxes/$n.txt" ] && [ ! -f "boxes/$n.ended" ]; then
        IID=$(awk '{print $2}' "boxes/$n.txt")
        aws ec2 terminate-instances --instance-ids "$IID" > /dev/null 2>&1; touch "boxes/$n.ended"; log "$n finished; terminated $IID"; fi
      continue; fi
    st=none
    if [ -f "boxes/$n.txt" ]; then
      read -r IP IID _ < "boxes/$n.txt"
      st=$(aws ec2 describe-instances --instance-ids "$IID" --query 'Reservations[0].Instances[0].State.Name' --output text 2>/dev/null || echo unknown)
    fi
    case "$st" in
      running) mkdir -p "out/$n"; rsync -az -e "$SSH" ubuntu@"$IP":out/ "out/$n/" 2>/dev/null
         if grep -q "FATAL" "out/$n/progress.log" 2>/dev/null; then
           aws ec2 terminate-instances --instance-ids "$IID" > /dev/null 2>&1; touch "out/$n/JOB.DONE" "out/$n/FATAL.STOP" "boxes/$n.ended"
           log "$n FATAL in its setup; terminated $IID (see out/$n/progress.log)"; fi ;;
      pending|unknown) : ;;
      *) a=$(ls -d out/$n.attempt* 2>/dev/null | wc -l | tr -d ' ')
         if [ "$a" -ge 8 ]; then [ -f "out/$n.GAVEUP" ] || { touch "out/$n.GAVEUP"; log "$n gave up after $a relaunches"; }
           done_n=$((done_n+1)); continue; fi
         if [ -f "boxes/$n.txt" ]; then mv "out/$n" "out/$n.attempt$((a+1))" 2>/dev/null; log "$n box gone (state $st); relaunching"; fi
         bash launch_one.sh "$n" >> controller.log 2>&1 ;;
    esac
  done
  total=$(python3 budget.py $GUARD); rc=$?
  echo "$(date -u +%FT%TZ) spend_estimate_usd=$total" > spend.txt
  if [ $rc -eq 3 ]; then
    log "BUDGET GUARD: estimate $total USD >= $GUARD; terminating every fleet box"
    vals=$(for x in $NAMES; do printf "oai-fleet-%s," "$x"; done); vals=${vals%,}
    ids=$(aws ec2 describe-instances --filters "Name=tag:Name,Values=$vals" "Name=instance-state-name,Values=pending,running" --query 'Reservations[].Instances[].InstanceId' --output text)
    [ -n "$ids" ] && aws ec2 terminate-instances --instance-ids $ids > /dev/null
    touch BUDGET.STOP; break
  fi
  if [ "$done_n" -ge "$(echo $NAMES | wc -w)" ]; then
    [ -f ALL.DONE ] || { touch ALL.DONE; log "ALL ROLES FINISHED; controller stays up until the fleet deadline so the results can be pulled"; }
  fi
  sleep 300
done
log "controller loop ended"
