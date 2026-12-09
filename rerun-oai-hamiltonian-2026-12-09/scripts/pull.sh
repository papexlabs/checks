#!/bin/bash
# pull.sh : copy the box's out/ folder to ./out (run from the Mac while the box is up).
cd "$(dirname "$0")"; read -r IP IID T AZ < box.txt
rsync -a -e "ssh -i $HOME/.ssh/KEY.pem -o BatchMode=yes -o ConnectTimeout=20" ubuntu@"$IP":out/ out/
