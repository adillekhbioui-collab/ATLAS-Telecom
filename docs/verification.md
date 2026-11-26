# Verification

One line per test. Status labels: **planned**, **configured**, **verified**.
An evidence file (copied terminal text or a capture in `evidence/`) only for the items the report or portfolio will show.

| Release | Test | Expected | Observed | Status | Evidence |
|---|---|---|---|---|---|
| R0 | 0.1 `_archive/` kept out of Git | `git check-ignore -v` matches `.gitignore:3`; `git ls-files` has no `_archive/` | as expected | verified | |
| R0 | 0.2 VM root filesystem size | `/` about 37 GB after resizing `ubuntu-lv` | 37.10 GB | verified | |
| R0 | 0.2 SSH from Windows with a key | `ssh atlas-lab` logs in without a password | as expected | verified | |
| R0 | 0.2 VS Code Remote-SSH to the VM | status bar shows `SSH: atlas-lab`; a file edited in VS Code is saved on the VM | connected; file-edit check not confirmed | configured | |
| R0 | 0.2 VM clone pushes/pulls via deploy key | `ssh -T git@github.com` greets the repo; `git clone` succeeds | as expected | verified | |
