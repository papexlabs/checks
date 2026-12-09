#!/bin/bash
# auto_teardown.sh : Mac side, detached (nohup). the owner, 27 Nov, and he
# does not want to keep the session open. Every 10 minutes: pull the controller's fleet/ to ctl_copy/. When a
# FRESH successful pull contains ALL.DONE (every role finished, results pulled) or BUDGET.STOP (the $100 net
# fired), run `mac.sh teardown` (pull, terminate every oai-fleet-* instance incl. the controller, revoke the SG
# rule, delete the launch templates, print the leftover counts), append the results and the spend estimate to
# auto_teardown.log and show a macOS notification.
# After the fleet hard stop (deadline + 2 h) the instances end themselves; the script still runs teardown once
# for the SG rule and the launch templates. A sleeping Mac pauses the loop; it continues on wake.
cd "$(dirname "$0")"
LOG=auto_teardown.log
log() { echo "$(date -u +%FT%TZ) $*" >> "$LOG"; }
LATE=$(( $(cat deadline.epoch) + 7200 ))
log "started (pid $$); waiting for ALL.DONE or BUDGET.STOP on the controller"
while true; do
  why=""
  if bash mac.sh pull > /dev/null 2>&1; then
    [ -f ctl_copy/ALL.DONE ] && why="ALL ROLES FINISHED"
    [ -f ctl_copy/BUDGET.STOP ] && why="BUDGET GUARD fired"
  fi
  [ -z "$why" ] && [ "$(date +%s)" -gt "$LATE" ] && why="past the fleet hard stop"
  if [ -n "$why" ]; then
    log "$why -> mac.sh teardown"
    bash mac.sh teardown >> "$LOG" 2>&1
    log "teardown finished (exit $?)"
    { echo "== results (ctl_copy/out/*/results.txt)"; cat ctl_copy/out/*/results.txt 2>/dev/null
      echo "== spend estimate (budget.py; real bill a little higher: IPv4 hours, spot drift)"; cat ctl_copy/spend.txt 2>/dev/null; } >> "$LOG"
    osascript -e 'display notification "AWS filosu kapatıldı. Sonuçlar: oai-math-1124-audit/fleet/auto_teardown.log" with title "OpenAI paket denetimi"' > /dev/null 2>&1
    exit 0
  fi
  sleep 600
done
