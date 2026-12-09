"""budget.py GUARD : own estimate of fleet2's spend so far, in USD (not the AWS bill). Counts ONLY instances whose
Name tag starts with "oai2-" (the boxes and oai2-controller); other jobs in the shared account are never counted
and never touched. Per instance: hours since LaunchTime (until the termination time in StateTransitionReason) x
  - spot boxes: the HIGHEST spot price seen for its type and zone (at launch and at every 5-minute check since),
  - the controller (on-demand t4g.small): CTL,
  + its gp3 disk (GB x GP3) + one public IPv4 address (IPV4).
Terminated instances' hours are cached (EC2 forgets them after about an hour); a launched instance that EC2 no
longer knows and that was never seen ended is counted as 24 h at its price. Prints the total; exit 3 if >= GUARD."""
import json, os, re, subprocess, sys, time
from datetime import datetime, timezone

GUARD = float(sys.argv[1]) if len(sys.argv) > 1 else 22.0
GP3 = 0.0952 / 730   # USD per GB-hour, conservative (Nov 2026 figure)
CTL = 0.0192         # t4g.small on-demand per hour, conservative
IPV4 = 0.005         # public IPv4 address per hour
CTL_DISK = 20
here = os.path.dirname(os.path.abspath(__file__))
env = dict(os.environ, AWS_PROFILE="PROFILE", AWS_REGION="eu-north-1", AWS_PAGER="")


def aws(*args):
    out = subprocess.run(["aws", *args, "--output", "json"], capture_output=True, text=True, env=env)
    if out.returncode != 0:
        return None
    return json.loads(out.stdout or "null")


launches = {}
lp = os.path.join(here, "launched.log")
if os.path.exists(lp):
    for line in open(lp):
        p = line.split()
        if not p or not p[0].startswith("i-"):
            continue
        kv = dict(x.split("=", 1) for x in p if "=" in x)
        launches[p[0]] = (float(kv.get("price", "0.5")), float(kv.get("disk", "400")))
d = aws("ec2", "describe-instances", "--filters", "Name=tag:Name,Values=oai2-*")
if d is None:  # cannot see EC2 now: do not guess
    print("unknown")
    sys.exit(0)
info = {i["InstanceId"]: i for r in d["Reservations"] for i in r["Instances"]}
cache_path = os.path.join(here, "budget_cache.json")
cache = json.load(open(cache_path)) if os.path.exists(cache_path) else {}
hours_c, maxp = cache.get("hours", {}), cache.get("maxprice", {})
now = time.time()
total = 0.0
for iid in set(info) | set(launches):
    i = info.get(iid)
    spot = (i or {}).get("InstanceLifecycle") == "spot" or (i is None and iid in launches)
    disk = launches.get(iid, (0, CTL_DISK))[1]
    if spot:
        price = max(launches.get(iid, (0.5, 0))[0], maxp.get(iid, 0.0))
        if i and i["State"]["Name"] in ("pending", "running"):
            h = aws("ec2", "describe-spot-price-history", "--instance-types", i["InstanceType"],
                    "--availability-zone", i["Placement"]["AvailabilityZone"],
                    "--product-descriptions", "Linux/UNIX", "--max-items", "1")
            try:
                price = max(price, float(h["SpotPriceHistory"][0]["SpotPrice"]))
            except Exception:
                pass
        maxp[iid] = price
    else:
        price = CTL
    if iid in hours_c:
        hours = hours_c[iid]
    elif not i:
        hours = 24.0
    else:
        start = datetime.fromisoformat(i["LaunchTime"].replace("Z", "+00:00")).timestamp()
        end = now
        if i["State"]["Name"] in ("terminated", "shutting-down", "stopped"):
            m = re.search(r"\((\d{4}-\d\d-\d\d \d\d:\d\d:\d\d) GMT\)", i.get("StateTransitionReason", ""))
            if m:
                end = datetime.strptime(m.group(1), "%Y-%m-%d %H:%M:%S").replace(tzinfo=timezone.utc).timestamp()
        hours = max(0.0, (end - start) / 3600)
        if i["State"]["Name"] == "terminated":
            hours_c[iid] = hours
    total += hours * (price + disk * GP3 + IPV4)
json.dump({"hours": hours_c, "maxprice": maxp}, open(cache_path, "w"))
print(f"{total:.2f}")
sys.exit(3 if total >= GUARD else 0)
