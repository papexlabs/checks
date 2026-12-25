#!/bin/bash
# box_setup.sh : runs ONCE as root on a fresh chk1 worker box (started by the controller over SSH, after the user
# data has finished). Installs what every job needs; nothing here comes from a claim's repository.
#   - packages: git, curl, jq, zstd, acct, bubblewrap, build tools; process accounting on (exit status of child
#     processes, as fleet2)
#   - kernel.apparmor_restrict_unprivileged_userns=0, because `lake comparator` sandboxes with bwrap, which needs
#     unprivileged user namespaces (Ubuntu 24.04 restricts them by default)
#   - iptables: uid 20000-29999 (the per-job throwaway users) may not reach 169.254.0.0/16 (instance metadata)
#     or 172.31.0.0/16 (this VPC: the controller and other boxes); DNS goes through systemd-resolved (root)
#   - /opt/elan (root's elan; toolchains are installed here by root and linked read-only into each job's home)
#   - rust + go (root only), nanoda ammkrn/nanoda_lib 7aa17cf6 and landrun 811cfff built from upstream
#   - /srv/chk1/{plans,out,exports} root 700/711/711 (job.py gives each job's export folder to its group, 750)
# Writes /opt/chk1/SETUP.ok (or SETUP.failed) and /opt/chk1/setup-versions.json.
set -uo pipefail
export HOME=/root GOPATH=/root/go GOMODCACHE=/root/go/pkg/mod GOCACHE=/root/.cache/go-build CARGO_HOME=/root/.cargo RUSTUP_HOME=/root/.rustup
exec >> /opt/chk1/setup.log 2>&1
echo "$(date -u +%FT%TZ) setup start"
fail() { echo "$(date -u +%FT%TZ) FAILED: $*"; touch /opt/chk1/SETUP.failed; exit 1; }
for i in $(seq 1 60); do [ -f /opt/READY ] && break; sleep 5; done
# 18 Dec 2026: no unattended upgrade on a worker box. Ubuntu's apt-daily-upgrade.timer (06:00 UTC plus up to 60 min)
# fell on two boxes of round l261217b at 06:02 and 06:10 UTC, and at those minutes the running chk1-job units started
# again from nothing: both records were lost (needrestart restarts services after an upgrade; the boxes' own logs were
# not kept, so the cause is read from the times). A box lives for one round: it keeps the packages of its setup.
systemctl mask --now apt-daily.timer apt-daily-upgrade.timer || echo "apt timers not masked"
mkdir -p /etc/needrestart/conf.d && printf '%s\n' "\$nrconf{restart} = 'l';" > /etc/needrestart/conf.d/90-chk1.conf   # list, never restart
export DEBIAN_FRONTEND=noninteractive
apt-get -qq update || fail apt update
apt-get -qq install -y git curl jq zstd acct bubblewrap build-essential python3 time rsync iptables libgmp-dev pkg-config > /dev/null || fail apt install
[ -f /etc/logrotate.d/acct ] && mv /etc/logrotate.d/acct /root/acct.logrotate.disabled
mkdir -p /var/log/account; touch /var/log/account/pacct; accton /var/log/account/pacct
sysctl -w kernel.apparmor_restrict_unprivileged_userns=0
sysctl -w vm.max_map_count=1048576
for c in iptables ip6tables; do
  $c -N CHK1JOBS 2>/dev/null; $c -F CHK1JOBS
  $c -C OUTPUT -m owner --uid-owner 20000-29999 -j CHK1JOBS 2>/dev/null || $c -I OUTPUT 1 -m owner --uid-owner 20000-29999 -j CHK1JOBS
done
iptables -A CHK1JOBS -d 169.254.0.0/16 -j REJECT
iptables -A CHK1JOBS -d 172.31.0.0/16 -j REJECT
ip6tables -A CHK1JOBS -d fd00:ec2::/32 -j REJECT
mkdir -p /srv/chk1/plans /srv/chk1/out /srv/chk1/exports /opt/chk1/bin /opt/chk1/src
chmod 711 /srv/chk1 /srv/chk1/out /srv/chk1/exports; chmod 700 /srv/chk1/plans
chmod 755 /opt/chk1 /opt/chk1/bin
export ELAN_HOME=/opt/elan
[ -x /opt/elan/bin/elan ] || { curl -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --no-modify-path --default-toolchain none > /dev/null; } || fail elan
chmod -R a+rX /opt/elan
[ -x /root/.cargo/bin/cargo ] || { curl -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal > /dev/null; } || fail rust
[ -x /usr/local/go/bin/go ] || { curl -sSfL https://go.dev/dl/go1.24.4.linux-arm64.tar.gz | tar -C /usr/local -xz; } || fail go
export PATH=/opt/elan/bin:/root/.cargo/bin:/usr/local/go/bin:$PATH
[ -x /opt/chk1/bin/nanoda_bin-7aa17cf6 ] || bash /opt/chk1/build_tool.sh nanoda 7aa17cf6d5aca6a298db935f5a317076db2d1e25 /opt/chk1/bin/nanoda_bin-7aa17cf6 https://github.com/ammkrn/nanoda_lib.git; [ -x /opt/chk1/bin/nanoda_bin-7aa17cf6 ] || fail nanoda
if [ ! -x /opt/chk1/bin/landrun-811cfff ]; then
  GOBIN=/opt/chk1/src/landrun CGO_ENABLED=0 go install github.com/zouuup/landrun/cmd/landrun@811cfff51ceaf3d9843708aa6d22e9b84ccac8b4 && install -m 755 /opt/chk1/src/landrun/landrun /opt/chk1/bin/landrun-811cfff || fail landrun
fi
chmod 755 /opt/chk1/bin/*
python3 -I - > /opt/chk1/setup-versions.json <<'PY'
import json, subprocess, hashlib
def run(c):
    try: return subprocess.run(c, capture_output=True, text=True, shell=True).stdout.strip()
    except Exception as e: return str(e)
def h(p): return hashlib.sha256(open(p, "rb").read()).hexdigest()
print(json.dumps(dict(
    os=run(". /etc/os-release; echo $PRETTY_NAME"), kernel=run("uname -srvm"), itype=run("cat /opt/itype"), ami=run("cat /opt/ami"),
    elan=run("ELAN_HOME=/opt/elan /opt/elan/bin/elan --version"), rust=run("/root/.cargo/bin/rustc --version"),
    go=run("/usr/local/go/bin/go version"), bwrap=run("bwrap --version"),
    nanoda_7aa17cf6=dict(repo="https://github.com/ammkrn/nanoda_lib.git", commit="7aa17cf6d5aca6a298db935f5a317076db2d1e25",
                         version=run("grep -m1 '^version' /opt/chk1/src/nanoda-7aa17cf6d5aca6a298db935f5a317076db2d1e25/Cargo.toml"),
                         sha256=h("/opt/chk1/bin/nanoda_bin-7aa17cf6")),
    landrun=dict(module="github.com/zouuup/landrun/cmd/landrun@811cfff51ceaf3d9843708aa6d22e9b84ccac8b4", sha256=h("/opt/chk1/bin/landrun-811cfff")),
    iptables=run("iptables -S CHK1JOBS; iptables -S OUTPUT | head -3"),
    userns_sysctl=run("sysctl kernel.apparmor_restrict_unprivileged_userns"),
    process_accounting=run("test -f /var/log/account/pacct && echo on")), indent=1))
PY
touch /opt/chk1/SETUP.ok
echo "$(date -u +%FT%TZ) setup ok"
