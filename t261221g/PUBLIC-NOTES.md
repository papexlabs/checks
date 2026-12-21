# Public copy of round t261221g

Built by the trigger's public-copy step from the round's records. Nothing was sent or pushed by that step.

## What differs from the files as written on the machines, and why

- 33 worker files under `runner/box/` are byte for byte as they ran (never edited). runner/box/job.py SHA-256 40fdf55207bc2bb4463e1386600ebf3a21a22a89d616ec74b633192d8cf3a692 = runner.job_py_sha256 in all 22 result.json files.
- 398 other files are byte for byte as written, `summary.md` and `summary.json` (the batch summary script's) among them.
- 22 files have machine and account identifiers replaced by placeholders (`i-REDACTED`, `ip-REDACTED`, `PRIVATE-IP`, `ami-REDACTED`, ...), because they name the machines and the account the round ran on. Per file, the kinds and counts (the values are not listed):
  - `out/104c220f.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/5940397c.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/9ab406db.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/b1840a6e.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/b8943051.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.34.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.34.1-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.35.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.36.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/f1108181.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/fb75c6e4.a1/result.json`: AMI id 1, EC2 host name 1
  - `results/104c220f.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/5940397c.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/9ab406db.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/b1840a6e.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/b8943051.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.34.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.34.1-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.35.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.36.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/f1108181.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/fb75c6e4.json`: AMI id 1, EC2 host name 1, instance id 1
  - in all: AMI id 22, EC2 host name 22, instance id 11
- The network range 172.31.0.0/16 is kept as written everywhere: the VPC range the worker's firewall rule blocks (AWS's default VPC range), not the address of any machine.
- Replacing changes bytes: a SHA-256 inside a result.json is the hash of the file as written on the machine (`ORIGINAL-SHA256SUMS`); `SHA256SUMS` lists the published bytes.
- Added here: `TRIGGER-SUMMARY.md` (written by the trigger from the records: the published paths, pass 3 per claim, the axiom list and what it is a list of, the bad-control table with the refusal rule), this file, `SHA256SUMS`, `ORIGINAL-SHA256SUMS`.
- `summary.md` as copied: its paths `ctl_copy/out/X` are `out/X` here; its pointer for the statement-match inference names a local notes file of batch 1 that is not published. `TRIGGER-SUMMARY.md` lists each deviation once and each record's `inference_source`, with the published paths.

Not in this copy: cost and spend files, the controller's state and logs, launch records, security-group and network notes, known_hosts, the Mac-side guard, the AWS clean check, the prep index, the round's plans.
