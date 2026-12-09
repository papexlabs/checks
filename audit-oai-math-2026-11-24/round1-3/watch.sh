#!/bin/bash
# watch.sh : waits until the box's progress.log gains a milestone line beyond the count in .seen3,
# or the box stops answering; then pulls ~/out and exits (one notification per milestone).
# Milestones (round 3): finished passes (R3 DONE), timeouts, phase ends, FATAL, WARNING.
cd "$(dirname "$0")"
IP=$(awk '{print $1}' box.txt)
SSH="ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o ConnectTimeout=15 -o ServerAliveInterval=20"
PAT='R3 DONE|R3 PUBLISHED|R3 ALL DONE|R3 TIMEOUT|FATAL|WARNING'
seen=$(cat .seen3 2>/dev/null || echo 0); fails=0
while true; do
  lines=$($SSH -n ubuntu@"$IP" "grep -E '$PAT' out/progress.log" 2>/dev/null); rc=$?
  if [ $rc -eq 255 ]; then fails=$((fails+1)); [ $fails -ge 4 ] && { echo "BOX UNREACHABLE (spot reclaim or shutdown?)"; exit 2; }
  else fails=0; n=$(printf '%s\n' "$lines" | grep -c .)
    if [ "$n" -gt "$seen" ]; then echo "$n" > .seen3; mkdir -p out; rsync -az -e "$SSH" ubuntu@"$IP":out/ out/ 2>/dev/null
      printf '%s\n' "$lines" | tail -n $((n - seen)); exit 0; fi
  fi
  sleep 60
done
