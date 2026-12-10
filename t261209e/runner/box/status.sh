#!/bin/bash
# status.sh : runs as root on a chk1 box (the controller calls `sudo bash /opt/chk1/status.sh`). Prints one line
# per fact, parsed by the controller: setup state, running job units, finished jobs (DONE marker), free disk,
# free memory, load.
echo "setup $( [ -f /opt/chk1/SETUP.ok ] && echo ok || { [ -f /opt/chk1/SETUP.failed ] && echo failed || echo running; })"
systemctl list-units --type=service --state=running --no-legend --plain 'chk1-job-*' 2>/dev/null | awk '{print "running", $1}'
for d in /srv/chk1/out/*/; do [ -f "$d/DONE" ] && echo "done $(basename "$d")"; done
df -BG --output=avail / | tail -1 | tr -d ' G' | sed 's/^/disk_free_gb /'
awk '/MemAvailable/{printf "mem_avail_gb %d\n", $2/1048576}' /proc/meminfo
echo "load $(cut -d' ' -f1 /proc/loadavg)"
echo "uptime_s $(cut -d. -f1 /proc/uptime)"
