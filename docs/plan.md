# Atlas Telecom Backbone: execution plan

- **Version:** 1 (2026-11-16)
- **Status:** see the Progress table below.
- **Brief:** `../proposals/atlas-telecom-brief-v3.html` (scenario, topology, decisions, risks)
- **Scope of this file:** the order of work, what each step produces, and how we know it is done. No commands; those come in the build sessions.

Committed: **R0 and R1** (26 h). R2 to R5 are planned and confirmed at the gates below.

## Progress

Updated when a step starts or finishes (planned / in progress / done).

| Release | Step | Status | Date |
| ------- | ---- | ------ | ---- |
| R0 | 0.1 Git repository, first commit, GitHub | done | 2026-11-26 |
| R0 | 0.2 Ubuntu VM, SSH, VS Code | done | 2026-11-26 |
| R0 | 0.3 Docker, Containerlab, MPLS kernel support, two-node lab | done | 2026-11-29 |
| R0 | 0.4 Mini-lab: edge, core, edge (OSPF + LDP) | done | 2026-12-12 |
| R0 | 0.5 One VPN, a host on each side (VRF RED, MP-BGP VPNv4) | done | 2026-12-14 |
| R0 | 0.6 Memory, VM speed, reverse-path filter, rebuild test, R0 result | done | 2026-12-17 |
| R1 to R5 | all | planned | |

## 1. How every build session runs

You asked for guided learning, not command-copying. Each step in this plan follows the same loop:

| Stage            | What happens                                                                                   | Who leads |
| ---------------- | ---------------------------------------------------------------------------------------------- | --------- |
| 1. Step card     | The step opens with its card (below); each sub-step opens with one line: what, why, minutes    | Claude    |
| 2. Concept       | New concepts: the step guide (PDF, below), read before building. Otherwise a short explanation in chat with at least one diagram | Claude    |
| 3. Predict       | Before anything is typed, you say what you expect to see and why                               | You       |
| 4. Build         | You type. Claude gives the goal and hints, not a finished configuration                        | You       |
| 5. Verify        | You pick the check that proves it, run it, and save the evidence                               | You       |
| 6. Break and fix | Claude breaks something or asks you to. You diagnose bottom-up: reachability, labels, services | You       |
| 7. Explain back  | One interview-style question, answered in your own words, goes into your notes                 | You       |

**Step card**, posted before the first command of a step:

- **Scenario:** the ticket in one or two lines: who asks, and why it matters to Atlas Telecom.
- **We build:** two or three bullets.
- **You learn:** the concepts, each with its Cisco equivalent.
- **Done when:** the exact check and the command that proves it.
- **Time:** the estimate, and a safe place to stop if the session runs short.
- **Start state:** what must already be true (clones pulled, MPLS modules loaded, no old lab running).
- **Interview line:** the sentence you can defend once the step is done.

**Step guide**, for steps that introduce new networking concepts (tooling steps get only the step card, in chat). Claude writes it before the step with the `atlas-step-guide` skill: LaTeX compiled to PDF in `docs/guides/`, about 5–8 pages, 20–30 minutes of reading. Questions while reading go to chat.

1. **Step card**, as page 1.
2. **Where we are:** the topology, with this step's part highlighted.
3. **Each concept** (three at most): the problem it solves here, a figure of the mechanism, a table of what each router holds, FRR and Cisco IOS configuration side by side, two or three predict questions.
4. **Build and verify:** the goal of each sub-step, the check, and the output to expect (marked as expected, not real).
5. **Break and fix:** one fault, its symptom, where to look.
6. **Explain back:** two interview-style questions.
7. **Sources:** the book chapter and the RFC. Answers to all questions go in an appendix, not under the questions.

Figures explain, they don't decorate: at least one figure per mechanism, each caption states what the figure shows, no repeated full-topology pictures. Addresses and configurations come from `docs/network.md` and `lab/`, never copied into the guide. After the step, a guide is corrected only where the lab contradicted it.

**Interactive visuals** (self-contained HTML in `docs/visuals/`, opened in a browser) are made on demand, with no fixed number: when you are stuck after reading the guide, or when Claude judges that a mechanism is clearly better shown interactively because it has several states or conditions to switch (a link failure, PHP on or off, timers) or changes over time. One mechanism per visual, linked from the guide, extended later rather than rebuilt.

**The loop is a default, not a script.** Learning comes before the schedule. Stages can be skipped, merged or reordered when that serves understanding: a concept you already know gets a two-minute check instead of a lesson; a topic that turns out deeper than planned gets an extra session; you can ask to go straight to building, or to stop and explore a side question. Hours and dates in this plan are rough guides, not targets to protect.

Rules that keep it honest:

- **Hints come in three levels:** a question, then the concept to look at, then the exact place. Full answers can be provided to the user even if he didn't do a single attempt, after all u can attempt on something if it was completely new.
- **A wrong prediction is the useful part.** We stop and find out why before moving on.
- **Your word is enough during sessions.** When you say a check passed, it passed; no proof to Claude.
- **Evidence only where the report needs it:** about three to five items per release, the ones in each release's "You can then show" line in the brief. Copied terminal text or a saved capture file, not screenshots. Everything else in `verification.md` is one line: test, expected, observed.
- **One reading per step,** named in the tables below, read before the session.
- **Each session ends** with a session-log entry and the exact next step.

Sessions are about 2 to 3 hours. The step hours below include concept, build, break-and-fix and notes; a step guide adds about 20–40 minutes of reading to a concept step.

## 2. Calendar

Self-checks at 10 h/week from Nov 16, near zero hours in exam week (Dec 28–Jan 3) and about 17 h in the free week after it.

| Release                          | Hours | Running total | Target       |
| -------------------------------- | ----- | ------------- | ------------ |
| R0 Setup check                   | 6     | 6             | Nov 16–19    |
| R1 Core                          | 20    | 26            | Nov 20–Dec 3 |
| **Gate 1**                       |       |               | Dec 3        |
| R2 Enterprise VPN, steps 2.1–2.6 | 21    | 47            | Dec 4–17     |
| Checkpoint report and demo       | 5     | 52            | Dec 14–18    |
| R2 remaining steps 2.7–2.9       | 7     | 59            | Dec 22–27    |
| **Gate 2**                       |       |               | Dec 27       |
| R3 Mobile backhaul               | 25    | 84            | Jan 4–16     |
| **Gate 3**                       |       |               | Jan 16       |
| R4 Resilience and QoS            | 20    | 104           | Jan 17–30    |
| R5 Operations and portfolio      | 12    | 116           | Jan 31–Feb 8 |
| Optional: Ansible                | 8–10  | ~125          | to Feb 15    |

**Dates are guides.** Learning depth wins over the calendar. The Dec 21 hand-in covers whatever is working by Dec 17, labelled honestly; R2 may well be unfinished then, and that is fine.

## 3. Dependencies

```mermaid
flowchart LR
  R0[R0 Setup check] --> R1[R1 Core: OSPF + LDP]
  R1 --> G1{Gate 1}
  G1 --> R2[R2 Enterprise VPN + breakout]
  R2 --> G2{Gate 2}
  G2 --> R3[R3 Mobile backhaul]
  G2 -. if 5G is dropped .-> R4
  R3 --> G3{Gate 3}
  G3 --> R4[R4 Resilience + QoS]
  R4 --> R5[R5 Operations + portfolio]
  G3 -. if chosen .-> A[Ansible]
  A --> R5
```

R4 needs only R2, so it can run before or without R3.

## 4. R0: setup check (6 h)

**Goal:** prove the platform works on this laptop before investing in it. Steps 0.4 and 0.5 introduce the first networking concepts (labels, LDP, VPNs), so each opens with a step guide; R1 goes deeper.

**Ticket:** "Before we order hardware for the new backbone, show me the design works in a lab."

| Step | Work                                                                                                                                                  | Done when                                                          | Hours |
| ---- | ----------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------ | ----- |
| 0.1  | Turn the project folder into a Git repository: check what `.gitignore` excludes, make the first commit, optionally create a private GitHub repository | First commit exists and `_archive/` is not in it                   | 0.5   |
| 0.2  | Build the Ubuntu VM in VMware; reach it from Windows by SSH and from VS Code                                                                          | You edit a file in the VM from VS Code                             | 1.5   |
| 0.3  | Install Docker and Containerlab; switch on the kernel's MPLS support; start a two-node test lab                                                       | Two containers ping each other                                     | 1     |
| 0.4  | Mini-lab: edge, core, edge. Routing and label distribution between them                                                                               | Both edge–core LDP sessions are up, and a capture on an edge–core link shows edge-to-edge loopback pings carrying a label | 1.5   |
| 0.5  | Add one VPN with a host on each side                                                                                                                  | Host reaches host; a capture on the core link shows two labels     | 1     |
| 0.6  | Measure memory and VM responsiveness; check the reverse-path filter question and the traffic-control tool; rebuild the lab from the repository (VRF RED and BGP come back, nothing retyped); write the R0 result | `verification.md` has the R0 entries, the rebuild test included, and a go or fallback decision | 0.75  |

**Fallback:** if labelled forwarding does not work within the 6 hours, the core routers switch to Arista cEOS and R1 starts from there.

**Explain back:** why does this lab need a Linux VM at all?

## 5. R1: the core (20 h)

**Goal:** a five-router backbone that forwards on labels, which you can trace hop by hop and debug.

**Ticket:** "Atlas Telecom is opening points of presence in Kénitra, Casablanca and Tangier. Build the backbone that connects them."

| Step | Work | You learn | Done when | Hours |
|---|---|---|---|---|
| 1.1 | Design on paper: addressing plan, router names, the topology file. **You** do the /31 and loopback plan | Why operators use /31 links and /32 loopbacks | Plan reviewed and committed | 2 |
| 1.2 | Bring up five routers with interfaces and loopbacks | Reading a lab topology file | Every direct neighbour answers | 2 |
| 1.3 | OSPF across the core | OSPF in a provider core: point-to-point links, loopbacks as router identity | You predicted the path PE1→PE2 and the routing table agrees | 3 |
| 1.4 | MPLS concepts, then LDP on every core link | Label, label-switched path, P vs. PE, the two label tables | You trace PE1→PE2 by hand from the label tables, then confirm it | 5 |
| 1.5 | Captures on core links | Label header fields, penultimate-hop popping, what traceroute shows inside MPLS | Annotated capture saved | 3 |
| 1.6 | Cut the P1–PE2 link during a continuous ping | How failure detection and re-convergence work with default timers | Loss counted and recorded as the R4 baseline | 2 |
| 1.7 | Three faults injected by Claude, one per layer | Bottom-up troubleshooting | Each fault found, fixed, and written up in two lines | 2 |
| 1.8 | Diagram, verification entries, one-page write-up | | R1 is presentable on its own | 1 |

**Reading:** Vol. 1, Ch. 19–21 (OSPF, refresh); Vol. 2, Ch. 14 (MPLS VPN section); RFC 3031 sections 1–3 for label switching.

**Explain back:** what does a P router know about customers, and why is that a good thing?

### Gate 1 (after R1)

A short written go/no-go in `decisions.md`:

- Did R0 and R1 take about the planned 26 h? If not, rescale every later estimate by the same ratio.
- Do you still want the VPN, 5G and QoS releases, in this order?
- Is Containerlab still the right tool?

## 6. R2: enterprise VPN (28 h + 5 h report)

**Goal:** two customers with overlapping addresses kept private on one backbone, one of them with Internet access through its head office.

**Ticket:** "Two contracts signed: a bank and a retail chain. Both use 10.10.1.0/24 in Kénitra. The bank also wants all branches to reach the Internet through Casablanca."

| Step | Work | You learn | Done when | Hours |
|---|---|---|---|---|
| 2.1 | VPN design: one routing table per customer, the identifiers, the route plan | VRF, route distinguisher, route target | You explain why one value cannot do both jobs | 2 |
| 2.2 | Customer routing tables on the PEs; VPN route exchange between PEs | Multiprotocol BGP, the VPN label | PEs see each other's VPN routes | 4 |
| 2.3 | RED: BGP between customer and provider | External BGP basics, why a routing policy is required | RED Kénitra reaches RED Casablanca | 4 |
| 2.4 | Internet breakout at RED Casablanca: simulated Internet, NAT, an ACL, a default route sent into the VPN | Central breakout design; NAT and ACLs on a Linux router | RED Kénitra reaches the Internet host through Casablanca | 4 |
| 2.5 | BLUE: OSPF between customer and provider | Redistribution between OSPF and BGP. **Predict the route type at the far site first** | BLUE Kénitra reaches BLUE Tangier | 4 |
| 2.6 | Isolation proofs and the two-label capture; follow one packet end to end | What each label means | Same-customer passes, cross-customer fails, both saved | 3 |
| | **Checkpoint report and demo (by Dec 18)** | Writing up what is verified, and only that | Report and demo handed in | 5 |
| 2.7 | Core hardening: authenticated routing sessions; an ACL keeping customers out of the core | Management, control and data planes | A customer host cannot reach a core loopback | 3 |
| 2.8 | Three injected faults (for example a route-target mismatch) | Debugging at the services layer | Each found, fixed, written up | 2 |
| 2.9 | Verification entries and R2 write-up | | R2 is presentable on its own | 2 |

**Reading:** Vol. 2, Ch. 14; RFC 4364 sections 1–4; Vol. 2, Ch. 10 (NAT); CCNA Security, Ch. 10, 13 and 14.

**Explain back:** how do two customers use the same subnet on the same router without conflict?

### Gate 2 (after R2)

- Confirm R3 as 5G mobile backhaul, or move straight to R4.
- Decide on the Cooja IoT customer (perspective from the professor's feedback, 2026-12-16; `report/perspectives.md`): a Cooja / Contiki-NG sensor network attached to its own VRF through a border router, with RPL attack detection at the edge. About 15–20 h. Check first: Cooja's RAM on the 7 GB VM, headless running, IPv6 (6VPE or NAT64), real-time speed.
- Re-estimate R3 to R5 from your measured pace.

## 7. R3: mobile backhaul (25 h)

**Goal:** a simulated phone registers on a 5G core at the other end of the backbone and reaches the Internet, and you can explain every header in the capture.

**Ticket:** "The mobile division is launching 5G in Tangier. The core is in the Casablanca data centre. Carry their traffic on our backbone, separate from the business customers."

| Step | Work | You learn | Done when | Hours |
|---|---|---|---|---|
| 3.1 | 5G standalone concepts | Base station, core functions, the three interfaces that matter here, the registration sequence | You draw the registration flow from memory | 3 |
| 3.2 | 5G core and simulated base station on one flat network, no backbone yet | Subscriber provisioning; reading the core's logs | A phone registers and pings | 5 |
| 3.3 | Package the core as two lab nodes (control, user-plane gateway); add the MOBILE VPN on PE2 and PE3 | Control and user plane separation | Both nodes run inside the lab topology | 5 |
| 3.4 | Put the base station behind PE3 and the core behind PE2 | Mobile backhaul as a VPN service | The phone registers across the backbone and reaches the Internet host | 4 |
| 3.5 | Captures: signalling, session control, and user traffic inside MPLS | The full header stack, field by field | Annotated capture saved | 3 |
| 3.6 | Set core links to a 1500-byte MTU; reproduce the large-packet failure; apply and compare two fixes | MTU and MSS in tunnelled networks | Failure and both fixes recorded | 3 |
| 3.7 | Verification entries and R3 write-up | | R3 is presentable on its own | 2 |

**Reading:** Open5GS quickstart and UERANSIM documentation; 3GPP TS 23.501 section 4.2 (architecture figures only).

**Explain back:** why did a 1500-byte packet from the phone fail, and which fix would an operator choose?

### Gate 3 (after R3)

- Ansible: add it (about 8–10 h, end mid-February) or skip it (end about Feb 8).

## 8. R4: resilience and QoS (20 h)

**Goal:** measured fast failover, and mobile traffic protected under congestion.

**Ticket:** "A fibre cut between Casablanca and the core took the bank offline for 40 seconds. And the mobile team says signalling suffers during the nightly backups. Fix both and show the numbers."

| Step | Work | You learn | Done when | Hours |
|---|---|---|---|---|
| 4.1 | Define the measurement method; repeat the R1 baseline properly | Measuring convergence | Baseline with at least three runs | 2 |
| 4.2 | Fast failure detection on core links; re-measure | BFD and how routing protocols use it | Before and after figures recorded | 4 |
| 4.3 | Two-hour test: can a core router classify by the label's traffic-class bits? | Why core routers cannot see the IP header's marking | Result decides step 4.5's design | 2 |
| 4.4 | QoS design: classes, where to mark, where to queue | DiffServ across an MPLS network | Design reviewed | 3 |
| 4.5 | Implement marking and queuing; degrade one core link on purpose | Linux traffic control | Policy active on the degraded link | 5 |
| 4.6 | Congestion tests with and without the policy | Reading throughput and loss results | Both runs recorded | 2 |
| 4.7 | Verification entries and R4 write-up | | R4 is presentable on its own | 2 |

**Reading:** Vol. 2, Ch. 11 (QoS); RFC 5880 sections 1–3 (BFD); RFC 3270 section 1 (MPLS and DiffServ).

**Explain back:** how long did failover take before and after, and how did you measure it?

## 9. R5: operations and portfolio (12 h)

**Goal:** the network is operable, and a stranger can rebuild and check it.

**Ticket:** "The NOC takes over next week. They need logs in one place and a way to confirm the network is healthy after any change."

| Step | Work | Done when | Hours |
|---|---|---|---|
| 5.1 | Central logging and time synchronisation | A link failure shows up, time-stamped, on the log server | 3 |
| 5.2 | A verification script that checks sessions, routes and reachability | One command prints pass or fail per check | 3 |
| 5.3 | Rebuild from an empty VM using only the repository | A clean rebuild passes the script | 1 |
| 5.4 | Final report, README, diagrams, the FRR and Cisco IOS comparison column | Reviewed against `verification.md`: no claim without evidence | 3 |
| 5.5 | Five-minute demo video | Recorded | 2 |

**Reading:** Vol. 2, Ch. 9 (NTP, syslog); CCNA Security, Ch. 11.

**Optional, if chosen at Gate 3: Ansible (8–10 h).** Router configurations generated from one data file and pushed to all routers. Done when adding a customer site means editing one file. Reading: Vol. 2, Ch. 16–19.

## 10. Early experiments that remove uncertainty

| Unknown | Tested in | If it fails |
|---|---|---|
| Labelled forwarding inside containers on this VM | R0, steps 0.4–0.5 | Core routers move to Arista cEOS |
| VM speed with Hyper-V left on | R0, step 0.6 | Turn Hyper-V off, or dual-boot Linux |
| Reverse-path filter blocking VPN traffic | R0, step 0.6 | Relax it and record why |
| Route type delivered by FRR for OSPF customers | R2, step 2.5 | Document the difference from Cisco behaviour |
| 5G core packaged as two lab nodes | R3, step 3.3 | Run it beside the lab and attach it by a bridge |
| Queuing on the label's traffic-class bits | R4, step 4.3 | Apply QoS at the edge before labelling; say so in the report |
| Cooja headless on the lab VM, bridged to a CE by `tunslip6` | before Gate 2 (only if the IoT customer is considered) | It stays a perspective |

## 11. Risks

- **Hours.** 116 h is a floor, not a promise. Gate 1 rescales the estimates from real data; later releases stretch rather than lose depth.
- **Checkpoint.** Dec 18 (moved from Dec 21) falls in the middle of R2. The report shows what works, labelled honestly.
- **R3 size.** The 5G release is the estimate most likely to be low. Gate 2 can drop or shrink it without touching R4 and R5.
- **Guided learning costs time.** Predict, break-and-fix and explain-back are included in the step hours, but a wrong prediction that opens a real gap can add a session. That is accepted: understanding is the point.

## 12. Project files

The project folder is `C:\Users\Adill\Documents\Ci_RST_S3\ATLAS-Telecom` (separated from the course folder on 2026-11-22).

Already in place:

- `CLAUDE.md`: project rules, status, decisions.
- `session-log.md`: one entry per session, at the folder root.
- `.gitignore`: keeps `_archive/`, `.obsidian/`, `Ticket Notes/`, Containerlab lab folders and Windows system files out of Git.
- `README.md`: public front page on GitHub.
- `Ticket Notes/`: Adil's personal notes, including five-line concept notes. Ignored by Git.
- `docs/plan.md`: this file.
- `docs/decisions.md`: date, choice, reason, alternatives rejected. Seeded from the brief's decision record.
- `docs/verification.md`: one line per test (test, expected, observed); an evidence file only for the items the report needs.
- `proposals/atlas-telecom-brief-v3.html`: the current brief.
- `_archive/`: history, excluded from Git.

Created during the build:

- `docs/guides/`: step guides (LaTeX source and PDF), with the shared preamble and template (from R0 step 0.4).
- `docs/visuals/`: interactive HTML visuals, made on demand (section 1).
- `docs/network.md`: live reference of addresses, AS numbers, VRFs, RDs/RTs and links (R1 step 1.1).
- `docs/releases/Rn.md`: one write-up per finished release (feeds the report and README).
- `lab/`: the topology file and router configurations (R0).
- `evidence/`: captures and saved outputs for the report (R0).

Which file gets updated when: see "Keeping files current" in `CLAUDE.md`.
