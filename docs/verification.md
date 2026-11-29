# Verification

One line per test. Status labels: **planned**, **configured**, **verified**.
An evidence file (copied terminal text or a capture in `evidence/`) only for the items the report or portfolio will show.

| Release | Test | Expected | Observed | Status | Evidence |
|---|---|---|---|---|---|
| R0 | 0.1 `_archive/` kept out of Git | `git check-ignore -v` matches `.gitignore:3`; `git ls-files` has no `_archive/` | as expected | verified | |
| R0 | 0.2 VM root filesystem size | `/` about 37 GB after resizing `ubuntu-lv` | 37.10 GB | verified | |
| R0 | 0.2 SSH from Windows with a key | `ssh atlas-lab` logs in without a password | as expected | verified | |
| R0 | 0.2 VS Code Remote-SSH to the VM | status bar shows `SSH: atlas-lab`; a file edited in VS Code is saved on the VM | connected; topology file created in VS Code and deployed from the VM (2026-11-29) | verified | |
| R0 | 0.2 VM clone pushes/pulls via deploy key | `ssh -T git@github.com` greets the repo; `git clone` succeeds | as expected | verified | |
| R0 | 0.3 Docker Engine installed (containerlab quick setup, pinned) | `docker version` server 27.5.x; `hello-world` runs without sudo | 27.5.1; "Hello from Docker!" as user `adil` | verified | |
| R0 | 0.3 Containerlab installed, sudo-less | `containerlab version` prints; user in `docker` and `clab_admins` | 0.83.0 (commit fb20edd45); both groups in `id -nG` | verified | |
| R0 | 0.3 MPLS kernel modules available and loaded | `modinfo` finds `mpls_router`, `mpls_iptunnel`; `lsmod` lists them | found in 6.8.0-151-generic; loaded with `modprobe` | verified | |
| R0 | 0.3 MPLS modules load at boot | after reboot, `lsmod \| grep mpls` lists both, with no manual `modprobe` | `/etc/modules-load.d/mpls.conf` written; not rebooted yet | configured | |
| R0 | 0.3 Two-node lab deploys | `containerlab deploy` shows r1, r2 running; link r1:eth1–r2:eth1 created | as expected; FRR image `10.7.1` pulled | verified | |
| R0 | 0.3 Ping over the data link, not the management network | r1 route to 192.0.2.0/24 is `dev eth1`; `ping 192.0.2.2` 0% loss | as expected; management path 172.20.20.0/24 is `dev eth0` | verified | |
| R0 | 0.3 MPLS settings are per network namespace | `platform_labels` 0 in r1, r2, VM; set 100000 in r1 changes only r1; `conf.eth1.input` 0 | as expected | verified | |
