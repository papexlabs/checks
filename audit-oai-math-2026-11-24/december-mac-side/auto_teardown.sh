#!/bin/bash
# auto_teardown.sh : Mac side of fleet2, detached (nohup). Copy of fleet/auto_teardown.sh. Every 10 minutes: pull
# the controller's fleet2/ to ctl_copy/. When a FRESH successful pull contains ALL.DONE (both roles finished, results
# pulled), BUDGET.STOP (the 22 USD guard fired) or DEADLINE.STOP, run `mac.sh teardown` (final pull, terminate every
# oai2-* instance incl. the controller, revoke the SG rule, delete the oai2-* launch templates, print what is left),
# append the results and the spend estimate to auto_teardown.log and show a macOS notification.
# After the fleet deadline + 2 h it tears down anyway (the instances end themselves at their hard stops; teardown
# still removes the SG rule and the launch templates). A sleeping Mac pauses the loop; it continues on wake.
cd "$(dirname "$0")"
LOG=auto_teardown.log
log() { echo "$(date -u +%FT%TZ) $*" >> "$LOG"; }
LATE=$(( $(cat deadline.epoch) + 7200 ))
log "started (pid $$); waiting for ALL.DONE, BUDGET.STOP or DEADLINE.STOP on the controller"
while true; do
  why=""
  rm -f ctl_copy/ALL.DONE ctl_copy/BUDGET.STOP ctl_copy/DEADLINE.STOP   # only a fresh pull may show them
  if bash mac.sh pull > /dev/null 2>&1; then
    [ -f ctl_copy/ALL.DONE ] && why="ALL ROLES FINISHED"
    [ -f ctl_copy/BUDGET.STOP ] && why="BUDGET GUARD fired"
    [ -f ctl_copy/DEADLINE.STOP ] && why="FLEET DEADLINE reached"
  fi
  [ -z "$why" ] && [ "$(date +%s)" -gt "$LATE" ] && why="past the fleet hard stop"
  if [ -n "$why" ]; then
    log "$why -> mac.sh teardown"
    bash mac.sh teardown >> "$LOG" 2>&1
    log "teardown finished (exit $?)"
    { echo "== results (ctl_copy/out/*.a*/results.txt)"; for f in ctl_copy/out/*.a*/results.txt; do echo "-- $f"; cat "$f"; done
      echo "== spend estimate (budget.py, oai2-* only)"; cat ctl_copy/spend.txt 2>/dev/null; } >> "$LOG"
    osascript -e 'display notification "fleet2 (negatif kontroller + yeni nanoda) kapatıldı. Sonuçlar: oai-math-1124-audit/fleet2/auto_teardown.log" with title "OpenAI paket denetimi"' > /dev/null 2>&1
    exit 0
  fi
  sleep 600
done
