#!/bin/bash
shutdown -h +600 "oai-math audit hard stop"
sysctl -w vm.max_map_count=1048576
apt-get -qq update; DEBIAN_FRONTEND=noninteractive apt-get -qq install -y build-essential git curl jq rsync zstd time > /dev/null
touch /opt/READY
