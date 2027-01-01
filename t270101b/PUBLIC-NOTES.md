# Public copy of round t270101b

Built by the trigger's public-copy step from the round's records. Nothing was sent or pushed by that step.

## What differs from the files as written on the machines, and why

- 33 worker files under `runner/box/` are byte for byte as they ran (never edited). runner/box/job.py SHA-256 8e709394f577aec83caa964b96dd745a047d36f760976c190870fd9e819f4c5c = runner.job_py_sha256 in all 30 result.json files.
- 784 other files are byte for byte as written, `summary.md` and `summary.json` (the batch summary script's) among them where not listed below.
- 32 files have machine and account identifiers replaced by placeholders (`i-REDACTED`, `ip-REDACTED`, `PRIVATE-IP`, `ami-REDACTED`, ...), because they name the machines and the account the round ran on. Per file, the kinds and counts (the values are not listed):
  - `out/2be1f745.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/319763f1.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/6cd77686.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/6e1fb230.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/7f942420.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/8313791e.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.24.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.28.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.33.1-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.34.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.35.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-ax-v4.36.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-lakeexp-v4.35.0-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-lakeexp-v4.37.1-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/e9a58a59.a1/result.json`: AMI id 1, EC2 host name 1
  - `results/2be1f745.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/319763f1.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/6cd77686.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/6e1fb230.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/7f942420.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/8313791e.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.24.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.28.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.33.1-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.34.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.35.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-ax-v4.36.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-lakeexp-v4.35.0-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-lakeexp-v4.37.1-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/e9a58a59.json`: AMI id 1, EC2 host name 1, instance id 1
  - `summary.json`: lines of claims not in this copy (removed) 1
  - `summary.md`: lines of claims not in this copy (removed) 9
  - in all: AMI id 30, EC2 host name 30, instance id 15, lines of claims not in this copy (removed) 10
- The network range 172.31.0.0/16 is kept as written everywhere: the VPC range the worker's firewall rule blocks (AWS's default VPC range), not the address of any machine.
- Replacing changes bytes: a SHA-256 inside a result.json is the hash of the file as written on the machine (`ORIGINAL-SHA256SUMS`); `SHA256SUMS` lists the published bytes.
- Added here: `TRIGGER-SUMMARY.md` (written by the trigger from the records: the published paths, pass 3 per claim, the axiom list and what it is a list of, the bad-control table with the refusal rule), this file, `SHA256SUMS`, `ORIGINAL-SHA256SUMS`.
- 1 claim of this round is not in this copy: no row of theirs passed the publish step's checks, so their attempt folders and records are left out and their lines are removed from `summary.md` and `summary.json` (counted above). They stay with the round.
- `summary.md` as copied: its paths `ctl_copy/out/X` are `out/X` here; 2 deviation lines repeat one already listed in the same claim's block (the record lists the runner's own deviations and the summary script adds the pass-2 one again); `summary.json` has the same repeat (2 entries); its pointer for the statement-match inference names a local notes file of batch 1 that is not published. `TRIGGER-SUMMARY.md` lists each deviation once and each record's `inference_source`, with the published paths.

Not in this copy: cost and spend files, the controller's state and logs, launch records, security-group and network notes, known_hosts, the Mac-side guard, the AWS clean check, the prep index, the round's plans.
