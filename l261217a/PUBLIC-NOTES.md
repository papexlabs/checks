# Public copy of round l261217a

Built by the trigger's public-copy step from the round's records. Nothing was sent or pushed by that step.

## What differs from the files as written on the machines, and why

- 33 worker files under `runner/box/` are byte for byte as they ran (never edited). runner/box/job.py SHA-256 36990dd8c35dfdf9569b7443591aac7b90fb89cbc7cb418a16e39bda3fa09c3d = runner.job_py_sha256 in all 14 result.json files.
- 332 other files are byte for byte as written, `summary.md` and `summary.json` (the batch summary script's) among them.
- 14 files have machine and account identifiers replaced by placeholders (`i-REDACTED`, `ip-REDACTED`, `PRIVATE-IP`, `ami-REDACTED`, ...), because they name the machines and the account the round ran on. Per file, the kinds and counts (the values are not listed):
  - `out/3b277cd4.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/65649c2b.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/a0893907.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.32.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.35.0-rc2-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.36.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/f72aa3ed.a1/result.json`: AMI id 1, EC2 host name 1
  - `results/3b277cd4.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/65649c2b.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/a0893907.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.32.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.35.0-rc2-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.36.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/f72aa3ed.json`: AMI id 1, EC2 host name 1, instance id 1
  - in all: AMI id 14, EC2 host name 14, instance id 7
- The network range 172.31.0.0/16 is kept as written everywhere: the VPC range the worker's firewall rule blocks (AWS's default VPC range), not the address of any machine.
- Replacing changes bytes: a SHA-256 inside a result.json is the hash of the file as written on the machine (`ORIGINAL-SHA256SUMS`); `SHA256SUMS` lists the published bytes.
- Added here: `TRIGGER-SUMMARY.md` (written by the trigger from the records: the published paths, pass 3 per claim, the axiom list and what it is a list of, the bad-control table with the refusal rule), this file, `SHA256SUMS`, `ORIGINAL-SHA256SUMS`.
- `summary.md` as copied: its paths `ctl_copy/out/X` are `out/X` here; its pointer for the statement-match inference names a local notes file of batch 1 that is not published. `TRIGGER-SUMMARY.md` lists each deviation once and each record's `inference_source`, with the published paths.

Not in this copy: cost and spend files, the controller's state and logs, launch records, security-group and network notes, known_hosts, the Mac-side guard, the AWS clean check, the prep index, the round's plans.
