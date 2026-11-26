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
