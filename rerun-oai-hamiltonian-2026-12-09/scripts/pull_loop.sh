#!/bin/bash
# pull_loop.sh : on the Mac, run pull.sh every 10 minutes until out/JOB.DONE has been pulled (or STOP exists).
cd "$(dirname "$0")"
while [ ! -f out/JOB.DONE ] && [ ! -f STOP ]; do
  ./pull.sh >> pull_loop.log 2>&1; echo "$(date -u +%FT%TZ) pull rc=$?" >> pull_loop.log
  [ -f out/JOB.DONE ] && break; sleep 600
done
./pull.sh >> pull_loop.log 2>&1; echo "$(date -u +%FT%TZ) final pull rc=$? JOB.DONE=$([ -f out/JOB.DONE ] && echo yes || echo no)" >> pull_loop.log
