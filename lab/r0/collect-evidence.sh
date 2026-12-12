#!/usr/bin/env bash
# Step 0.4 evidence: save the outputs the report shows, as text, into evidence/r0-0.4/.
set -euo pipefail
cd "$(dirname "$0")/../.."
out=evidence/r0-0.4
mkdir -p "$out"
vty() { echo "$1# $2"; docker exec "clab-mini-$1" vtysh -c "$2"; echo; }
run() { local n=$1; shift; echo "$n\$ $*"; docker exec "clab-mini-$n" "$@"; echo; }
date -u +"captured %Y-%m-%d %H:%M UTC" > "$out/0-date.txt"
{ vty p1 'show ip ospf neighbor'; vty pe1 'show ip route ospf'; } > "$out/1-ospf.txt"
{ vty p1 'show mpls ldp discovery'; vty p1 'show mpls ldp neighbor'; } > "$out/2-ldp-sessions.txt"
{ vty p1 'show mpls ldp binding'; vty p1 'show mpls table'; } > "$out/3-ldp-bindings.txt"
{ run p1 ip -M route; run pe1 ip route; } > "$out/4-kernel.txt"
run pe1 ping -c 3 -I 10.255.0.1 10.255.0.2 > "$out/5-ping.txt"
ls -l "$out"
