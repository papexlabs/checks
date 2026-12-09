#!/bin/bash
shutdown -h +7260 "oai fleet controller hard stop"
apt-get -qq update; DEBIAN_FRONTEND=noninteractive apt-get -qq install -y rsync python3 jq unzip curl > /dev/null
curl -sSf "https://awscli.amazonaws.com/awscli-exe-linux-aarch64.zip" -o /tmp/awscli.zip && cd /tmp && unzip -q awscli.zip && ./aws/install > /dev/null
touch /opt/READY
