#!/bin/bash
shutdown -h +7195 "oai fleet hard stop"
sysctl -w vm.max_map_count=1048576
echo r7g.12xlarge > /opt/itype
apt-get -qq update; DEBIAN_FRONTEND=noninteractive apt-get -qq install -y build-essential git curl jq rsync zstd time > /dev/null
touch /opt/READY
