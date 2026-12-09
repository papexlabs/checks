#!/bin/bash
# watch.sh : Mac side. Exits (one notification) when the controller shows something new: a result line on any box,
# a relaunch / FATAL / gave-up / budget-guard / all-finished event. Polls every 10 minutes.
# State: .seen_fleet_lines = the last snapshot; the new lines are printed by set difference (result lines sit
# before the controller lines in the snapshot, so a plain tail printed the wrong line on 26 Nov).
cd "$(dirname "$0")"
CIP=$(awk '{print $1}' ctl.txt)
SSH="ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o ConnectTimeout=20"
touch .seen_fleet_lines; fails=0
while true; do
  s=$($SSH -n ubuntu@"$CIP" 'cd fleet; cat out/*/results.txt 2>/dev/null; grep -E "relaunching|FATAL|gave up|BUDGET GUARD|ALL ROLES" controller.log' 2>/dev/null); rc=$?
  if [ $rc -eq 255 ]; then fails=$((fails+1)); [ $fails -ge 6 ] && { echo "CONTROLLER UNREACHABLE"; exit 2; }
  else fails=0
    new=$(printf '%s\n' "$s" | grep . | grep -vxFf .seen_fleet_lines)
    if [ -n "$new" ]; then printf '%s\n' "$s" | grep . > .seen_fleet_lines; printf '%s\n' "$new"; exit 0; fi
  fi
  sleep 600
done
