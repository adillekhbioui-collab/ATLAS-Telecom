# Session log

## [project] 2026-11-12 → 2026-11-16 — Direction phase: WAN project chosen and planned

**Goal:** choose the WAN project direction, then produce a brief and an execution plan.

**Done**
- Proposed 4 directions (secure WAN, MPLS operator, WAN-as-code, voice WAN), then detailed the MPLS operator one (Plan B).
- Reviewed the Gemini "Argon" conversation; kept its useful points (R0 checklist, Ansible as an option, NAT breakout), rejected unsupported ones (cEOS "LDP bugs", Cisco IOL outside CML).
- Wrote brief v3 (Atlas Telecom Backbone) and the execution plan with the guided-learning method.
- Read Vol. 1 and Vol. 2 tables of contents; mapped CCNA Security Ch. 10, 11, 13, 14 to the plan from the pasted TOC.

**Files created or changed**
- `WAN-Project/proposals/plan-b-atlas-telecom.html` (v2 brief, kept as history)
- `WAN-Project/proposals/atlas-telecom-brief-v3.html` (current brief)
- `WAN-Project/docs/plan.md` (execution plan)
- `CLAUDE.md` (evidence rule loosened; guided-learning line added)

**Decisions (Adil)**
- Telecom operator backbone on MPLS; no SOC/pure-security work; new concepts, not reuse of VoIP/IDS projects.
- Lab: Ubuntu VM in VMware, Containerlab, Hyper-V left on (measure in R0).
- R2 includes RED's Internet breakout (NAT, ACL, default route into the VPN).
- CLAUDE.md edited only on request; done for the evidence rule.
- Guided learning in build sessions, flexible; learning depth over schedule.
- Own word counts during sessions; saved evidence only for report items, no screenshots.
- PFA search will be by direct outreach, not formal applications.

**Defaults (Claude, revisitable):** OSPF core, FRR everywhere with Cisco IOS column, ~3 h core hardening in R2. Open: R3 = 5G backhaul (confirm at Gate 2), Ansible (Gate 3).

**Where we stopped:** new problem found. Task Manager shows 16 GB installed but 4.1 GB hardware-reserved, so only 11.9 GB usable; Windows already uses ~5.7 GB, leaving ~6.1 GB available. An 8 GB VM does not fit; even 6 GB is borderline.

**Next step:** separate session on the memory problem before R0. Candidates to evaluate: reduce the integrated GPU's reserved memory in BIOS/UEFI (likely source of the 4.1 GB), trim Windows startup and background load, a smaller VM (4–6 GB, measured), or dual-boot Linux. Then R0, step 0.1.

## [project] 2026-11-22 — Memory check closed; handoff to build sessions

**Goal:** close the laptop-memory blocker and hand the project to a fresh build session.

**Done**
- Adil verified (separate session) that at least 7–8 GB of RAM can be freed for the VMware VM. The lab stays on this laptop.
- CLAUDE.md: Status, Decisions and Open questions updated with the edits approved on 2026-11-16 (the earlier save had not reached the file) plus the memory result.

**Files changed:** `CLAUDE.md`, `session-log.md`.

**Where we stopped:** planning is complete. No VM, repository or lab exists yet.

**Next step:** new session, R0 step 0.1: create the project Git repository and `docs/` skeleton (`decisions.md`, `verification.md`, move or link `plan.md`), then step 0.2: build the Ubuntu Server VM in VMware.

## [project] 2026-11-22 — Project separated from the course folder

**Goal:** stop mixing the project with the course: give the project its own folder, CLAUDE.md, session log and claude.ai Project.

**Done**
- New project root (still inside `NET` until Adil moves it): `CLAUDE.md` (project-only, split from the old `NET/CLAUDE.md`), `session-log.md` (this file, moved from `NET`), `.gitignore`, `docs/decisions.md` (seeded from the brief's decision record), `docs/verification.md` (empty table).
- `docs/plan.md`: step 0.1 is now "initialise Git and first commit"; section 12 lists the new layout; one session log, at the root.
- History copied into `_archive/`: `suggestions/`, `agent feedback/`, `plan-b-atlas-telecom.html`.
- `NET/CLAUDE.md` rewritten course-only with a pointer here; `NET/session-log.md` reset for course sessions.

**Decisions (Adil):** project folder `Ci_RST_S3\ATLAS-Telecom`; history in `_archive/` out of Git; claude.ai Project "Networking" becomes project-only, a new one for the course; an Obsidian vault in the project may come later (Markdown links, `.obsidian/` out of Git).

**Where we stopped:** files are written. Adil still has to delete the three duplicated originals, then move and rename the folder.

**Next step:** after the move, new session attached to `ATLAS-Telecom`: R0 step 0.1 (initialise Git, first commit), then 0.2 (Ubuntu Server VM).

## [project] 2026-11-26 — R0 step 0.1 done; process for keeping files current

**Goal:** catch up on the Git work done in between, and agree how plans and notes stay current without per-step reports.

**Done**
- Gap filled from `git log`: a separate session initialised Git, added `README.md` and `.gitattributes`, made three commits and pushed `main` to https://github.com/adillekhbioui-collab/ATLAS-Telecom. `_archive/` and `.obsidian/` are ignored. Step 0.1 is done.
- Agreed the "one home per fact, update as we go" process. Written into `CLAUDE.md` ("Keeping files current") and saved to project memory (process only).
- `docs/plan.md`: Progress table added at the top; section 12 lists `README.md`, `Ticket Notes/`, `docs/network.md`, `docs/releases/`.

**Decisions (Adil):** per-step walkthrough studying costs too much time; start building now. Files are kept current with the process above. Concept notes go in `Ticket Notes/` (his existing folder), not a new `notes/` folder.

**Files changed:** `CLAUDE.md` (Status, Decisions, new section, File map), `docs/plan.md`, `docs/decisions.md` (process decision), `session-log.md`. Should have changed but didn't: none.

**Where we stopped:** R0 step 0.1 done. No VM or lab yet.

**Next step:** R0 step 0.2: build the Ubuntu Server VM in VMware (7–8 GB RAM), reach it by SSH from Windows and from VS Code Remote-SSH.

## [project] 2026-11-22 → 2026-11-26 — R0 steps 0.1 and 0.2 built

**Goal:** initialise Git and connect GitHub (0.1); build the lab VM and reach it from Windows (0.2).

**Done**
- Folder move checked: `_archive/` holds `suggestions/`, `agent feedback/`, `plan-b-atlas-telecom.html`; `proposals/` holds only the v3 brief.
- Found a stray, empty Git repo at `C:\Users\Adill\.git` (no commits, no remote) that every Git command had been using; `git init` inside `ATLAS-Telecom` fixed the project. Renaming the stray repo to `.git-stray-backup` was suggested; not confirmed as done.
- Remote `origin` = private GitHub repo; first README written (only R0 marked in progress, the rest planned); `.gitattributes` (`* text=auto eol=lf`) added.
- New VM `atlas-lab` in VMware: Ubuntu Server 24.04.5 LTS, kernel 6.8, 7 GB RAM, 4 vCPU, 40 GB disk (root LV resized from 19 GB to 37 GB in the installer), NAT, IP 192.168.202.131 (DHCP). Hostname typo `altas-lab` fixed.
- SSH key login from Windows (`~/.ssh/config` host `atlas-lab`); VS Code Remote-SSH connected. Antigravity dropped for this (uses more RAM).
- VM clone at `~/ATLAS-Telecom`, using a repository deploy key (read/write) on GitHub.

**Decisions (Adil):** new VM rather than reusing the Asterisk VM (kept for the Secure VoIP PFM oral); Ubuntu Server 24.04.5, no GUI; two clones synced through GitHub (Windows for docs, VM for `lab/`, pull before work, push after); a deploy key for the VM; Git gets direct commands, guided learning is for networking; explanations should use scenarios and visuals.

**Files changed:** `CLAUDE.md` (remote URL), `README.md`, `.gitattributes`, `docs/plan.md` (Progress), `docs/verification.md` (R0 lines), `session-log.md`. Should have changed but didn't (waiting for OK): `docs/decisions.md`, `CLAUDE.md` Status and Decisions.

**Open:** VS Code file-edit check not confirmed; `Ticket Notes/` is not in `.gitignore`, so the next `git add .` will commit it; the VM IP comes from DHCP and may change.

**Where we stopped:** 0.2 done; nothing installed in the VM beyond updates and Git.

**Next step:** R0 step 0.3: install Docker and Containerlab in the VM, load the MPLS kernel modules, start a two-node test lab; add Containerlab's lab working folder to `.gitignore` first.

## [project] 2026-11-26 → 2026-11-29 — R0 step 0.3 built

**Goal:** R0 step 0.3 (Docker, Containerlab, MPLS kernel support, two-node test lab); 0.4 if time allowed (it did not).

**Done**
- `.gitignore`: `clab-*/` (Containerlab lab folders) added before the first lab.
- Containerlab quick-setup script, run with `SETUP_SSHD=false`: Docker 27.5.1 (pinned by the script; `docker-ce-rootless-extras` came in unpinned at 29.10.1, unused), Containerlab 0.83.0, make, gh CLI. Adil is in `docker` and `clab_admins` (sudo-less). The script also added an unsigned (`trusted=yes`) Containerlab apt source and keeps `SSH_AUTH_SOCK` through sudo.
- MPLS: `mpls_router` and `mpls_iptunnel` ship with kernel 6.8.0-151-generic; `/etc/modules-load.d/mpls.conf` loads them at boot (checked after a reboot).
- Two-node lab `lab/r0/two-node.clab.yml` (two FRR 10.7.1 containers, r1:eth1–r2:eth1, 192.0.2.0/24): ping over eth1 0% loss. Each node also has eth0 on the management network (172.20.20.0/24, default route via 172.20.20.1).
- Predictions: MPLS settings per namespace predicted correctly (0 in r1; 100000 set in r1 left r2 and the VM at 0; `conf.eth1.input` 0). Missed at first: "r1 pings r2" also passes over the management network. With eth1 down, 192.0.2.2 leaked out through the default route via eth0.
- 0.2 VS Code file-edit check closed. Lab committed from the VM (`7397f01`) and destroyed with `--cleanup`; Adil ran all of step E (the `check-ignore` output was not kept).
- A parallel session wrote the concept notes `network-namespaces-mpls.md` and `data-vs-management-path.md` (with visuals), set Progress (0.3 done, 0.4 in progress) and committed `a16109e`.

**Plan:** 0.4 done-when reworded to a testable check (both edge–core LDP sessions up; a capture on an edge–core link shows edge-to-edge loopback pings carrying a label), because "label session through the core" was ambiguous. Wording only, no scope change.

**Decisions (OK'd by Adil at wrap-up):** install route (Containerlab quick setup, pinned Docker); FRR image pinned to 10.7.1; every step opens with a step card (Adil asked for it; format proposed by Claude, Evidence field dropped at Adil's request). Recorded in `docs/decisions.md` and `CLAUDE.md`.

**Files changed:** `.gitignore`, `docs/plan.md` (Progress, 0.4 done-when, section 1 step card), `docs/verification.md` (0.2 VS Code line, seven 0.3 lines), `docs/decisions.md` (three records), `CLAUDE.md` (Status, Decisions, Open questions, step-card pointer), `lab/r0/two-node.clab.yml`, `session-log.md`; `Ticket Notes/` (local only).

**Open:** the management network is a leak path for data-plane traffic (decide in R1); the namespaces note says IOS has a fixed label table size, which is wrong: `mpls label range` sets it (Adil to correct).

**Where we stopped:** 0.3 done; no lab running.

**Next step:** R0 step 0.4 in a fresh session, opening with a step card. Start state: `git pull` in both clones, `lsmod | grep mpls` shows both modules, `containerlab inspect --all` shows no lab.

## [project] 2026-11-26 → 2026-11-29 — Step guides replace "no per-step reports"

**Goal:** fix thin explanations of new steps; settle how a step's concepts are explained before building.

**Done**
- Diagnosis: chat explanations came with one diagram and the rest prose. The plan's Concept stage asked for exactly "a diagram", and new sessions had no explanation spec to follow.
- Plan change, at Adil's request (the rule was hurting understanding of new concepts): removed the 2026-11-26 rule "no per-step reports: they cost too much time; prioritise building" from `CLAUDE.md`, `docs/decisions.md`, `docs/plan.md` (Concept stage text; R0 "theory is deliberately light") and project memory. Earlier log entries keep it as history.
- `docs/plan.md` section 1: new Concept stage text, "Step guide" outline, "Interactive visuals" rule; R0 goal and session-length line updated. Section 12: `docs/guides/` and `docs/visuals/` added; list order fixed (a line from the 11-26 edit had landed mid-list); `.gitignore` and `Ticket Notes/` descriptions brought up to date.
- `CLAUDE.md`: Decisions line; two "How to work with me" bullets (guides and visuals; Claude compiles guides); two "Keeping files current" rows; Project files and File map.
- `docs/decisions.md`: 11-26 record trimmed to "Keeping files current"; new record "Step guides and on-demand interactive visuals".
- `docs/visuals/vpn-packet-walk.html`: first interactive visual, saved from the chat demo (VPN packet PE1 → P1 → PE2; PHP on, or off as explicit null). Label values are examples; step 0.5 replaces them with real ones.
- Skill `atlas-step-guide` proposed as a card (Adil saves it).
- Also discussed, no decision: why a VM rather than WSL2 (kernel MPLS modules); FRR vs Cisco syntax and ways to get Cisco practice (IOS column in docs; a 5-node Cisco twin in CML Free after R2; Arista cEOS); a prompt for the Gemini notebook.

**Decisions (Adil):** PDF step guides are the default for steps with new concepts; interactive HTML visuals on demand (when he is stuck, or when Claude judges they clearly beat the PDF), no fixed number. Claude's defaults accepted with "go": tooling steps keep only the chat step card; Claude compiles the guides and checks only the figure pages, once; 5–8 pages; `docs/guides/` in Git.

**Files changed:** `CLAUDE.md`, `docs/plan.md`, `docs/decisions.md`, `docs/visuals/vpn-packet-walk.html`, `session-log.md`; project memory. Should have changed but didn't: none. The guide preamble and template are created by the 0.4 pilot, by design.

**Open:** whether the skill works from a cold session; real usage cost of a guide; Cisco hands-on practice (proposed for Open questions, waiting for OK).

**Where we stopped:** setup done; step 0.4 not built yet.

**Next step:** fresh session: R0 step 0.4 as the step-guide pilot (`git pull` in both clones first). At its end, judge the format (figures, length, what was missing) and patch the plan spec and the skill.
