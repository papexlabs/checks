# Public copy of round tr261214

Built by the trigger's public-copy step from the round's records. Nothing was sent or pushed by that step.

## What differs from the files as written on the machines, and why

- 33 worker files under `runner/box/` are byte for byte as they ran (never edited). runner/box/job.py SHA-256 b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4 = runner.job_py_sha256 in all 26 result.json files.
- 558 other files are byte for byte as written, `summary.md` and `summary.json` (the batch summary script's) among them where not listed below.
- 28 files have machine and account identifiers replaced by placeholders (`i-REDACTED`, `ip-REDACTED`, `PRIVATE-IP`, `ami-REDACTED`, ...), because they name the machines and the account the round ran on. Per file, the kinds and counts (the values are not listed):
  - `out/13b0330b.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/21ca8791.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/28c90260.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/35d8380f.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/99946df5.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/bcad3483.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.31.0-rc1-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.32.1-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.34.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.35.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.36.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/e6f81516.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/e791e445.a1/result.json`: AMI id 1, EC2 host name 1
  - `results/13b0330b.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/21ca8791.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/28c90260.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/35d8380f.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/99946df5.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/bcad3483.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.31.0-rc1-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.32.1-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.34.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.35.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.36.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/e6f81516.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/e791e445.json`: AMI id 1, EC2 host name 1, instance id 1
  - `summary.json`: lines of claims not in this copy (removed) 2
  - `summary.md`: lines of claims not in this copy (removed) 19
  - in all: AMI id 26, EC2 host name 26, instance id 13, lines of claims not in this copy (removed) 21
- The network range 172.31.0.0/16 is kept as written everywhere: the VPC range the worker's firewall rule blocks (AWS's default VPC range), not the address of any machine.
- Replacing changes bytes: a SHA-256 inside a result.json is the hash of the file as written on the machine (`ORIGINAL-SHA256SUMS`); `SHA256SUMS` lists the published bytes.
- Added here: `TRIGGER-SUMMARY.md` (written by the trigger from the records: the published paths, pass 3 per claim, the axiom list and what it is a list of, the bad-control table with the refusal rule), this file, `SHA256SUMS`, `ORIGINAL-SHA256SUMS`.
- 2 claims of this round are not in this copy: no row of theirs passed the publish step's checks, so their attempt folders and records are left out and their lines are removed from `summary.md` and `summary.json` (counted above). They stay with the round.
- `summary.md` as copied: its paths `ctl_copy/out/X` are `out/X` here; its pointer for the statement-match inference names a local notes file of batch 1 that is not published. `TRIGGER-SUMMARY.md` lists each deviation once and each record's `inference_source`, with the published paths.

Not in this copy: cost and spend files, the controller's state and logs, launch records, security-group and network notes, known_hosts, the Mac-side guard, the AWS clean check, the prep index, the round's plans.
