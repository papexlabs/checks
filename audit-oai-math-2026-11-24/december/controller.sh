#!/bin/bash
# controller.sh : runs ON the fleet2 controller (oai2-controller, t4g.small ON-DEMAND), detached, every 5 minutes:
#   - for each role in roles.txt (current attempt N from boxes/ROLE.txt):
#       no box yet                    -> launch_one.sh ROLE
#       box running                   -> pull its ~/out/ into out/ROLE.aN/ (exports excluded); FATAL in its setup ->
#                                        terminate, mark the role finished (FATAL.STOP)
#       out/ROLE.aN/JOB.DONE pulled   -> terminate the box, role finished
#       box gone, job not done        -> write out/ROLE.aN/ENDED.txt (EC2's state reason, e.g. a spot interruption)
#                                        and relaunch as attempt N+1 (a fresh box with a fresh build), at most MAXA
#                                        attempts per role
#   - budget guard: budget.py's estimate (oai2-* resources ONLY) >= GUARD (22 USD of the 25 USD cap; the estimate
#     ran ~4% low in November) -> terminate every oai2-* box (not the controller), BUDGET.STOP, stop the loop;
#   - fleet deadline passed -> terminate every oai2-* box, DEADLINE.STOP, stop the loop;
#   - all roles finished -> ALL.DONE; the controller stays up (results kept) until the Mac tears it down or its own
#     hard stop (deadline + 1 h) terminates it.
cd "$(dirname "$0")"
export AWS_PROFILE=PROFILE AWS_REGION=eu-north-1 AWS_PAGER=""
SSH="ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=20"
log() { echo "$(date -u +%FT%TZ) $*" >> controller.log; }
GUARD=22
MAXA=3
DEADLINE=$(cat deadline.epoch)
roles() { grep -v '^#' roles.txt | awk -F'|' 'NF>3{gsub(/ /,"",$1); print $1}'; }   # re-read every cycle
mkdir -p out boxes
log "controller start; roles: $(echo $(roles)); guard $GUARD USD (oai2-* only); deadline $(date -u -d @$DEADLINE +%FT%TZ)"
stop_all() {  # reason
  ids=$(aws ec2 describe-instances --filters "Name=tag:Name,Values=oai2-*" "Name=instance-state-name,Values=pending,running,stopping,stopped" \
        --query 'Reservations[].Instances[?Tags[?Key==`Name` && Value!=`oai2-controller`]].InstanceId' --output text)
  [ -n "$ids" ] && aws ec2 terminate-instances --instance-ids $ids > /dev/null
  log "$1: terminated oai2 boxes: ${ids:-none}"
}
while true; do
  done_n=0; ROLES=$(roles)
  for r in $ROLES; do
    if [ ! -f "boxes/$r.txt" ]; then
      bash launch_one.sh "$r" >> controller.log 2>&1; continue
    fi
    read -r PRIV PUB IID TYPE AZ PRICE T0 DISK A < "boxes/$r.txt"
    D=out/$r.a$A
    if [ -f "$D/JOB.DONE" ] || [ -f "$D/FATAL.STOP" ] || [ -f "$D/STALL.STOP" ] || [ -f "out/$r.GAVEUP" ]; then
      done_n=$((done_n+1))
      if [ ! -f "boxes/$r.ended" ]; then aws ec2 terminate-instances --instance-ids "$IID" > /dev/null 2>&1; touch "boxes/$r.ended"; log "$r attempt $A finished; terminated $IID"; fi
      continue
    fi
    st=$(aws ec2 describe-instances --instance-ids "$IID" --query 'Reservations[0].Instances[0].State.Name' --output text 2>&1)
    case "$st" in
      running) mkdir -p "$D"; rsync -az --exclude exports/ -e "$SSH" ubuntu@"$PRIV":out/ "$D/" 2>/dev/null
         if grep -q "FATAL" "$D/progress.log" 2>/dev/null; then
           aws ec2 terminate-instances --instance-ids "$IID" > /dev/null 2>&1; touch "$D/FATAL.STOP" "boxes/$r.ended"
           log "$r attempt $A: FATAL in its setup; terminated $IID (see $D/progress.log)"
         else
           # a box that never started its job (launch_one.sh failed after the launch) is replaced; a box whose job
           # stopped writing (run_cmp.sh writes LABEL.memseries every minute while a comparator runs) is ended
           age=$(( $(date +%s) - T0 ))
           if [ "$age" -gt 1800 ] && [ ! -f "$D/progress.log" ]; then
             aws ec2 terminate-instances --instance-ids "$IID" > /dev/null 2>&1; log "$r attempt $A: no progress.log 30 min after launch; terminated $IID (relaunch follows)"
           elif [ "$age" -gt 7200 ]; then
             fresh=$($SSH -n ubuntu@"$PRIV" 'find out -type f -mmin -120 | head -1; echo ok' 2>/dev/null)
             if [ "$fresh" = ok ]; then
               aws ec2 terminate-instances --instance-ids "$IID" > /dev/null 2>&1; touch "$D/STALL.STOP" "boxes/$r.ended"
               log "$r attempt $A: no file in out/ changed for 2 h (job stalled); terminated $IID, not relaunched"; fi
           fi
         fi ;;
      pending|stopping|shutting-down) : ;;
      *) # terminated, stopped, or unknown to EC2
         if [ "$st" = terminated ] || echo "$st" | grep -q "InvalidInstanceID"; then
           aws ec2 describe-instances --instance-ids "$IID" --query 'Reservations[0].Instances[0].[StateTransitionReason,StateReason.Code,StateReason.Message]' --output text > "$D/ENDED.txt" 2>&1
           log "$r attempt $A: box $IID gone ($st: $(tr '\t\n' '  ' < "$D/ENDED.txt"))"
           if [ "$A" -ge "$MAXA" ]; then touch "out/$r.GAVEUP"; log "$r: gave up after $A attempts"; continue; fi
           rm -f "boxes/$r.txt"; bash launch_one.sh "$r" >> controller.log 2>&1
         fi ;;
    esac
  done
  total=$(python3 budget.py $GUARD); rc=$?
  echo "$(date -u +%FT%TZ) spend_estimate_usd=$total (oai2-* only; guard $GUARD)" > spend.txt
  if [ $rc -eq 3 ]; then
    stop_all "BUDGET GUARD: estimate $total USD >= $GUARD"; touch BUDGET.STOP; break
  fi
  if [ "$(date +%s)" -ge "$DEADLINE" ]; then stop_all "FLEET DEADLINE"; touch DEADLINE.STOP; break; fi
  if [ "$done_n" -ge "$(echo $ROLES | wc -w)" ]; then
    [ -f ALL.DONE ] || { touch ALL.DONE; log "ALL ROLES FINISHED ($(echo $ROLES)); the Mac-side loop tears down"; }
  else rm -f ALL.DONE; fi
  sleep 300
done
log "controller loop ended"
