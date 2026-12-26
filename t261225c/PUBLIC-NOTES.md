# Public copy of round t261225c

Built by the trigger's public-copy step from the round's records. Nothing was sent or pushed by that step.

## What differs from the files as written on the machines, and why

- 33 worker files under `runner/box/` are byte for byte as they ran (never edited). runner/box/job.py SHA-256 8e709394f577aec83caa964b96dd745a047d36f760976c190870fd9e819f4c5c = runner.job_py_sha256 in all 32 result.json files.
- 748 other files are byte for byte as written, `summary.md` and `summary.json` (the batch summary script's) among them.
- 32 files have machine and account identifiers replaced by placeholders (`i-REDACTED`, `ip-REDACTED`, `PRIVATE-IP`, `ami-REDACTED`, ...), because they name the machines and the account the round ran on. Per file, the kinds and counts (the values are not listed):
  - `out/1ef38369.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/301c945b.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/3643d13c.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/5fefcac9.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/6c525074.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/7bf1d235.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/96e32975.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/9badbe86.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/a2417588.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/af5d80ad.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.28.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.34.1-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.36.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-cmp-v4.33.1-3927ad3-e15f6-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-lakeexp-v4.35.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-lakeexp-v4.36.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `results/1ef38369.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/301c945b.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/3643d13c.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/5fefcac9.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/6c525074.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/7bf1d235.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/96e32975.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/9badbe86.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/a2417588.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/af5d80ad.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.28.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.34.1-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.36.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-cmp-v4.33.1-3927ad3-e15f6-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-lakeexp-v4.35.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-lakeexp-v4.36.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - in all: AMI id 32, EC2 host name 32, instance id 16
- The network range 172.31.0.0/16 is kept as written everywhere: the VPC range the worker's firewall rule blocks (AWS's default VPC range), not the address of any machine.
- Replacing changes bytes: a SHA-256 inside a result.json is the hash of the file as written on the machine (`ORIGINAL-SHA256SUMS`); `SHA256SUMS` lists the published bytes.
- Added here: `TRIGGER-SUMMARY.md` (written by the trigger from the records: the published paths, pass 3 per claim, the axiom list and what it is a list of, the bad-control table with the refusal rule), this file, `SHA256SUMS`, `ORIGINAL-SHA256SUMS`.
- `summary.md` as copied: its paths `ctl_copy/out/X` are `out/X` here; 7 deviation lines repeat one already listed in the same claim's block (the record lists the runner's own deviations and the summary script adds the pass-2 one again); `summary.json` has the same repeat (7 entries); its pointer for the statement-match inference names a local notes file of batch 1 that is not published. `TRIGGER-SUMMARY.md` lists each deviation once and each record's `inference_source`, with the published paths.

Not in this copy: cost and spend files, the controller's state and logs, launch records, security-group and network notes, known_hosts, the Mac-side guard, the AWS clean check, the prep index, the round's plans.
