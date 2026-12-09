Started by hand on the box at 17:07 UTC, after box_ham.sh's own nanoda run, on the same export:
jq ".print_success_message = true" nanoda.json > nanoda-msg.json
( ulimit -s unlimited; exec /usr/bin/time -v timeout 10800 /home/ubuntu/tools/nanoda/target/release/nanoda_bin /home/ubuntu/out/nanoda-msg.json ) > /home/ubuntu/out/nanoda-msg.log 2>&1
The only change to the config is print_success_message, so that nanoda prints how many declarations it checked.
