# Public copy of round cat1

Built by the trigger's public-copy step from the round's records. Nothing was sent or pushed by that step.

## What differs from the files as written on the machines, and why

- 33 worker files under `runner/box/` are byte for byte as they ran (never edited). runner/box/job.py SHA-256 b9d543ff49bb2c47c2247809a459934d1027ca0ff00505f34db10cdd8fa6bdf4 = runner.job_py_sha256 in all 4 result.json files.
- 164 other files are byte for byte as written, `summary.md` and `summary.json` (the batch summary script's) among them.
- 4 files have machine and account identifiers replaced by placeholders (`i-REDACTED`, `ip-REDACTED`, `PRIVATE-IP`, `ami-REDACTED`, ...), because they name the machines and the account the round ran on. Per file, the kinds and counts (the values are not listed):
  - `out/c1cd9ef4.a1/result.json`: AMI id 1, EC2 host name 1
  - `out/ctl-lakeexp-v4.37.0-rc1-cur.a1/result.json`: AMI id 1, EC2 host name 1
  - `results/c1cd9ef4.json`: AMI id 1, EC2 host name 1, instance id 1
  - `results/ctl-lakeexp-v4.37.0-rc1-cur.json`: AMI id 1, EC2 host name 1, instance id 1
  - in all: AMI id 4, EC2 host name 4, instance id 2
- The network range 172.31.0.0/16 is kept as written everywhere: the VPC range the worker's firewall rule blocks (AWS's default VPC range), not the address of any machine.
- Replacing changes bytes: a SHA-256 inside a result.json is the hash of the file as written on the machine (`ORIGINAL-SHA256SUMS`); `SHA256SUMS` lists the published bytes.
- Added here: `TRIGGER-SUMMARY.md` (written by the trigger from the records: the published paths, pass 3 per claim, the axiom list and what it is a list of, the bad-control table with the refusal rule), this file, `SHA256SUMS`, `ORIGINAL-SHA256SUMS`.
- `summary.md` as copied: its paths `ctl_copy/out/X` are `out/X` here; 1 deviation line repeats one already listed in the same claim's block (the record lists the runner's own deviations and the summary script adds the pass-2 one again); `summary.json` has the same repeat (1 entry); its pointer for the statement-match inference names a local notes file of batch 1 that is not published. `TRIGGER-SUMMARY.md` lists each deviation once and each record's `inference_source`, with the published paths.

Not in this copy: cost and spend files, the controller's state and logs, launch records, security-group and network notes, known_hosts, the Mac-side guard, the AWS clean check, the prep index, the round's plans.

## Owner's budget figure removed (by hand, 12 Dec 2026)

In `results/c1cd9ef4.json` and `out/c1cd9ef4.a1/result.json`, one note named the owner's spending cap for this run after "owner's word 11 Dec 2026". That figure was taken out before the copy was built: the note now reads "Hand run (owner's word 11 Dec 2026)". Nothing else in those files changed. SHA-256 of the two files as written, before that change: results/c1cd9ef4.json 907b42a2fc2c5e659cf6b9d69f31c0d6083773c8a46d4caaf0911c7a2c4b878c; out/c1cd9ef4.a1/result.json 4c02c2fbdfdf7896bb7ed7d7c3b2f8b4a8e04eeb2c890b1bf9c4438aaf6ad50d. ORIGINAL-SHA256SUMS lists the files after that change.
