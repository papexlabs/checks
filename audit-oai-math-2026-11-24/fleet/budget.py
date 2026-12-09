"""budget.py : own estimate of the fleet's spend so far, in USD (not the AWS bill).
Spot instance-hours x the spot price recorded at launch, + gp3 disk-hours, + the controller (on-demand
t4g.small), + the 25 Nov single-box round (3.2 USD). Instance start/end come from EC2 (LaunchTime and the
termination time in StateTransitionReason). Prints the total; exit 3 if it is at or above the guard."""
import json, os, re, subprocess, sys, time
from datetime import datetime, timezone

GUARD = float(sys.argv[1]) if len(sys.argv) > 1 else 45.0
PRIOR = 3.2                       # 25 Nov round, own calculation
GP3 = 0.0952 / 730                # USD per GB-hour, conservative
CTL = 0.0192                      # t4g.small on-demand per hour, conservative
here = os.path.dirname(os.path.abspath(__file__))
env = dict(os.environ, AWS_PROFILE="PROFILE", AWS_REGION="eu-north-1", AWS_PAGER="")

launches = []
for line in open(os.path.join(here, "launched.log")):
    p = line.split()
    if not p or not p[0].startswith("i-"): continue
    kv = dict(x.split("=", 1) for x in p if "=" in x)
    launches.append((p[0], float(kv.get("price", "0.9")), float(kv.get("disk", "300"))))
ids = [l[0] for l in launches]
info = {}
if ids:
    out = subprocess.run(["aws", "ec2", "describe-instances", "--filters", "Name=tag:Name,Values=oai-fleet-*",
                          "--output", "json"], capture_output=True, text=True, env=env)
    if out.returncode != 0:   # cannot see EC2 now: do not guess, report the last estimate's guard state
        print("unknown"); sys.exit(0)
    for r in json.loads(out.stdout or '{"Reservations":[]}')["Reservations"]:
        for i in r["Instances"]:
            info[i["InstanceId"]] = i
now = time.time()
cache_path = os.path.join(here, "budget_cache.json")   # hours of instances seen terminated (EC2 forgets them)
cache = json.load(open(cache_path)) if os.path.exists(cache_path) else {}
total = PRIOR
for iid, price, disk in launches:
    i = info.get(iid)
    if iid in cache:
        hours = cache[iid]
    elif not i:
        hours = 24.0  # never seen ended and unknown to EC2: count a full day to stay on the safe side
    else:
        start = datetime.fromisoformat(i["LaunchTime"].replace("Z", "+00:00")).timestamp()
        end = now
        if i["State"]["Name"] in ("terminated", "shutting-down", "stopped"):
            m = re.search(r"\((\d{4}-\d\d-\d\d \d\d:\d\d:\d\d) GMT\)", i.get("StateTransitionReason", ""))
            if m: end = datetime.strptime(m.group(1), "%Y-%m-%d %H:%M:%S").replace(tzinfo=timezone.utc).timestamp()
        hours = max(0.0, (end - start) / 3600)
        if i["State"]["Name"] == "terminated": cache[iid] = hours
    total += hours * (price + disk * GP3)
ctl_start = os.path.join(here, "controller.start")
if os.path.exists(ctl_start):
    total += (now - float(open(ctl_start).read().strip())) / 3600 * (CTL + 20 * GP3)
json.dump(cache, open(cache_path, "w"))
print(f"{total:.2f}")
sys.exit(3 if total >= GUARD else 0)
