#!/bin/bash
# mac_pull_loop.sh : Mac side, detached. Copies the controller's results to fleet/ctl_copy/ every hour while the
# Mac is awake, until the fleet deadline. No caffeinate: the controller keeps everything until its hard stop.
cd "$(dirname "$0")"
END=$(( $(cat deadline.epoch) + 3600 ))
while [ "$(date +%s)" -lt "$END" ]; do
  bash mac.sh pull > /dev/null 2>&1 && echo "$(date -u +%FT%TZ) pulled" >> mac_pull_loop.log || echo "$(date -u +%FT%TZ) pull failed" >> mac_pull_loop.log
  sleep 3600
done
