#!/bin/bash
# sync_loop.sh : Mac-side, detached from any Claude session. Pulls the box's ~/out to cloud/out/ every 10 min
# until 2026-11-26 13:00 UTC (the box terminates itself at 12:30 UTC). Log: cloud/sync_loop.log
cd "$(dirname "$0")"
IP=$(awk '{print $1}' box.txt)
END=$(date -j -u -f "%Y-%m-%dT%H:%M:%SZ" "2026-11-26T13:00:00Z" +%s)
while [ "$(date -u +%s)" -lt "$END" ]; do
  if rsync -az -e "ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o ConnectTimeout=15" ubuntu@"$IP":out/ out/ 2>/dev/null; then
    echo "$(date -u +%FT%TZ) pulled; $(grep -c . out/results3.txt 2>/dev/null) result lines in round 3"
  else echo "$(date -u +%FT%TZ) box not reachable"; fi
  sleep 600
done
echo "$(date -u +%FT%TZ) sync loop ended"
