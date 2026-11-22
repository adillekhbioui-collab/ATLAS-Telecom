# Atlas Telecom Backbone

An IP/MPLS service-provider backbone built in a container lab: a small Moroccan operator (Atlas Telecom, AS 65000) with points of presence in Kénitra, Casablanca and Tangier, selling private WAN services to business customers and carrying 5G mobile backhaul over the same core.

Personal long-term project, started for the S7 module *Technologie des réseaux WAN* at ENSA Kénitra.

> **Status (2026-11-22):** planning complete, build phase starting (release R0). Nothing below is configured or verified yet unless marked so.

## What the project builds

| Service | What it shows |
|---|---|
| Core | OSPF for reachability, LDP for labels, label switching through provider (P) routers |
| Enterprise VPN | Two customers (a bank and a retail chain) using the **same** subnet, kept private with MPLS L3VPN (VRFs, MP-BGP VPNv4); one customer gets Internet access through a central NAT breakout |
| Mobile backhaul | A simulated 5G cell site reaching a 5G core across the backbone in its own VPN |
| Carrier-grade behaviour | Measured failover after a link cut, and QoS protecting mobile traffic under congestion |

The design is layered and is built and debugged bottom-up: **reachability (OSPF) → labels (LDP) → services (BGP VPNv4)**.

## Releases

Each release is meant to be finished, verified and presentable on its own.

| Release | Scope | Status |
|---|---|---|
| R0 | Setup check: lab VM, Containerlab, a minimal MPLS VPN proof | in progress |
| R1 | Five-router core: OSPF, LDP, captures, failure baseline | planned |
| R2 | Enterprise VPN for two overlapping customers, Internet breakout, core hardening | planned |
| R3 | 5G mobile backhaul (to be confirmed after R2) | planned |
| R4 | Fast failover (BFD) and QoS, with before/after measurements | planned |
| R5 | Logging, a health-check script, rebuild from the repository, final write-up | planned |

## Lab platform (planned)

- Ubuntu Server VM in VMware Workstation, on a Windows laptop
- [Containerlab](https://containerlab.dev/) with one topology file in this repository
- FRRouting for all P, PE and CE routers; documentation keeps a Cisco IOS equivalent for each feature
- Free tools only

## Repository layout

| Path | Content |
|---|---|
| [`docs/plan.md`](docs/plan.md) | Execution plan: releases, steps, gates, risks |
| [`docs/decisions.md`](docs/decisions.md) | Design decisions with reasons and rejected alternatives |
| [`docs/verification.md`](docs/verification.md) | One line per test: expected vs. observed |
| [`proposals/atlas-telecom-brief-v3.html`](proposals/atlas-telecom-brief-v3.html) | Project brief: scenario, topology, addressing (HTML; download it to view it rendered) |
| `lab/` | Topology and router configurations (added in R0) |
| `evidence/` | Saved outputs and captures used in the report (added in R0) |

## Author

Adil Lekhbioui, engineering student in Networking and Telecommunication Systems, ENSA Kénitra.
