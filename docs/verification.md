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
| R0 | 0.3 MPLS modules load at boot | after reboot, `lsmod \| grep mpls` lists both, with no manual `modprobe` | `/etc/modules-load.d/mpls.conf` written; after a power-off (2026-12-12), the first deploy's `net.mpls` sysctls succeeded with no manual `modprobe` reported | verified | |
| R0 | 0.3 Two-node lab deploys | `containerlab deploy` shows r1, r2 running; link r1:eth1–r2:eth1 created | as expected; FRR image `10.7.1` pulled | verified | |
| R0 | 0.3 Ping over the data link, not the management network | r1 route to 192.0.2.0/24 is `dev eth1`; `ping 192.0.2.2` 0% loss | as expected; management path 172.20.20.0/24 is `dev eth0` | verified | |
| R0 | 0.3 MPLS settings are per network namespace | `platform_labels` 0 in r1, r2, VM; set 100000 in r1 changes only r1; `conf.eth1.input` 0 | as expected | verified | |
| R0 | 0.4.1 Mini-lab deploys | `containerlab inspect` shows pe1, p1, pe2 running; links pe1:eth1–p1:eth1, p1:eth2–pe2:eth1 | as expected (2026-12-11) | verified | |
| R0 | 0.4.1 MPLS switches set per node at deploy | p1: `platform_labels` 100000, `conf.eth1.input` 1, `conf.eth2.input` 1 | as expected; exec sysctls succeeded on all three nodes | verified | |
| R0 | 0.4.1 ospfd and ldpd running | `vtysh -c 'show daemons'` lists ospfd and ldpd | listed; vtysh also warned that `vtysh.conf` and `frr.conf` are missing | verified | |
| R0 | 0.4.1 `write memory` saves into `lab/r0/configs/<node>.conf` (bind-mounted file) | vtysh prints "saved ... [OK]"; the host file holds the config | [OK] on all three; "Error renaming ... frr.conf.sav: Resource busy" is harmless (mounted file can't be renamed); afterwards the host file is unreadable for `adil` (FRR resets owner and mode) | configured | |
| R0 | 0.4.2 PE1 reaches PE2's loopback over OSPF | PE1 `show ip route ospf`: 10.255.0.2/32 via 10.0.0.1, eth1; `ping -I 10.255.0.1 10.255.0.2` 0% loss | after the /32 fix: route via 10.0.0.1, eth1, no `onlink`; 0% loss, ttl 63 | verified | |
| R0 | 0.4.2 P1 has two OSPF neighbours, router IDs from the loopbacks | P1 `show ip ospf neighbor`: 10.255.0.1 via eth1 and 10.255.0.2 via eth2, both `Full/-` | as expected | verified | |
| R0 | 0.4.2 Incident: stray /32 next to the /31 on PE1 and P1 eth1 | one address per core interface; OSPF numbered on eth1 | typo left 10.0.0.x/32 beside the /31: OSPF ran eth1 unnumbered, routes `onlink`, link ping failed; removing the /32 then disabled OSPF on eth1 ("OSPF not enabled on this interface"); fixed with `no ip ospf area` + `ip ospf area 0` | verified | |
| R0 | 0.4.2 Lab rebuilds from `lab/r0/configs/` | after `containerlab destroy`, VM power-off and a fresh `deploy`, routers come back configured, nothing retyped | P1 `show ip ospf neighbor`: 10.255.0.1 and 10.255.0.2 `Full/-` about 15 s after deploy (2026-12-12) | verified | |
| R0 | 0.4.3 Both edge–core LDP sessions up (first half of the done-when) | P1 `show mpls ldp neighbor`: 10.255.0.1 and 10.255.0.2 `OPERATIONAL`; `show mpls ldp discovery`: link adjacencies on eth1 and eth2 | as expected; hold time 15 s (2026-12-12) | verified | `evidence/r0-0.4/2-ldp-sessions.txt` |
| R0 | 0.4.3 Bindings follow the OSPF next hop | P1 `show mpls ldp binding`: "In Use yes" only for the binding from the OSPF next hop; imp-null from each PE for its own loopback | P1: 10.255.0.1/32 local 16, PE1 imp-null yes, PE2 17 no; 10.255.0.2/32 local 17, PE2 imp-null yes, PE1 17 no; `show mpls table` 16 and 17 → implicit-null | verified | `evidence/r0-0.4/3-ldp-bindings.txt` |
| R0 | 0.4.3 Labels installed in the kernel | P1 `ip -M route` has its local labels (pop); PE1 `ip route` pushes P1's label towards 10.255.0.2 | P1: `16 via inet 10.0.0.0 dev eth1`, `17 via inet 10.0.0.3 dev eth2` (proto 193, FRR's LDP); PE1: `10.255.0.2 ... encap mpls 17 via 10.0.0.1 dev eth1` | verified | `evidence/r0-0.4/4-kernel.txt` |
| R0 | 0.4.4 PE-to-PE loopback pings carry a label on the PE1–P1 link (done-when, second half) | PE1 eth1: echo requests in MPLS with P1's label for 10.255.0.2; replies plain IPv4 (PHP at P1) | requests `MPLS (label 17, tc 0, [S], ttl 64)`, replies IPv4; Wireshark: Label 17, Exp 0, S 1, TTL 64 (2026-12-12) | verified | `evidence/r0-0.4/pe1-eth1-ping.pcap` |
| R0 | 0.4 Break and fix: P1 stops accepting labels on eth1 (`net.mpls.conf.eth1.input=0`) | PE-to-PE loopback pings fail; OSPF `Full` and LDP `OPERATIONAL` unchanged; PE1 still pings P1's loopback (unlabelled) | as expected (2026-12-12); first diagnosis blamed PE1, corrected: the receiver (P1) drops; restore to 1 not yet confirmed | verified | |
