#!/usr/bin/env bash
# Save the mini-lab routers' configs into configs/ and give the files back to you for Git.
# FRR's "write memory" makes each file owned by its own frr user, mode 600.
set -euo pipefail
cd "$(dirname "$0")"
for n in pe1 p1 pe2; do
  echo -n "$n: "; docker exec "clab-mini-$n" vtysh -c 'write memory' | tail -n 1
done
sudo chown "$(id -u):$(id -g)" configs/*.conf
chmod 644 configs/*.conf
