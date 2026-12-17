# Decisions

Full records: date, choice, reason, alternatives rejected. `CLAUDE.md` keeps the one-line version.
"Whose" says who made the call: **Adil** (decided) or **Claude default** (proposed, accepted as a working default, revisitable).

## 2026-11-12: Personal long-term project
- **Whose:** Adil.
- **Choice:** the WAN module project becomes a personal project of about 2 months at 10 h/week or more. The Dec 21 module submission is a checkpoint (professor approved).
- **Reason:** real skill and credible work for internships matter more than the module grade.
- **Replaces:** the 39 h module budget.

## 2026-11-12: English only
- **Whose:** Adil.
- **Choice:** report, docs, README, configs, comments and demo are in English, including the report for the professor.

## 2026-11-16: Direction is a telecom operator backbone on MPLS
- **Whose:** Adil.
- **Choice:** Atlas Telecom: an IP/MPLS backbone selling a private WAN to two customers with overlapping addresses, carrying 5G backhaul, and measured under failure and congestion (brief v3).
- **Reason:** MPLS is what operators run; fits the telecom track (S8 *Connectivité Cellulaire*, *SDN/Cloud et Virtualisation*; S9 *Systèmes 5G*); almost all of it is new to Adil.
- **Rejected:** A, secure multi-site WAN with detection (pure security; overlaps AEGIS). C, WAN as code (networking stays shallow). D, call-centre voice WAN (repeats the Secure VoIP PFM).

## 2026-11-13: Lab platform: Ubuntu VM in VMware, Containerlab
- **Whose:** Adil.
- **Choice:** one Ubuntu Server VM in VMware Workstation; all routers, hosts and 5G functions as containers started by Containerlab from one topology file.
- **Reason:** the routers are Linux programs that need a Linux kernel with MPLS and VRF support; the topology file lives in Git so anyone can rebuild the lab.
- **Rejected:** GNS3 (needs its own VM anyway, topology not a plain file in Git). WSL2 (as far as known, its kernel lacks MPLS modules). Dual boot (kept as a fallback if the VM is too slow).

## 2026-11-13: Hyper-V and Memory integrity left on
- **Whose:** Adil.
- **Choice:** no Windows changes; R0 measures whether the VM is fast enough.
- **Reason:** nothing in an all-container lab needs nested virtualization; changing those settings risks a BitLocker recovery prompt.

## 2026-11-13: Router software is FRRouting
- **Whose:** Claude default.
- **Choice:** FRR for every P, PE and CE router. Docs keep a Cisco IOS column for each feature.
- **Reason:** free, IOS-like CLI, documented and publicly tested MPLS/L3VPN support on Containerlab.
- **Rejected:** Cisco IOL (licensed for use inside Cisco Modeling Labs only, 5-node free tier). Juniper vJunos-router (Intel only, not supported inside a VM). Nokia SR Linux for MPLS VPN (needs a licence file).
- **Kept as options:** Arista cEOS as the fallback if R0 fails, or as one extra router for a vendor name (about 5 h).

## 2026-11-13: Core routing protocol is OSPF
- **Whose:** Claude default.
- **Choice:** OSPF area 0 in the core.
- **Reason:** already known, so R1 problems are MPLS problems.
- **Deferred:** IS-IS, as a learning swap in month three.

## 2026-11-13: R2 includes an Internet breakout
- **Whose:** Adil.
- **Choice:** RED's Casablanca site gives the whole bank Internet access: NAT, an ACL, and a default route sent into the VPN.
- **Reason:** brings NAT and ACLs into the Dec 21 checkpoint and is a common real design.

## 2026-11-13: Core hardening in R2
- **Whose:** Claude default (vetoable).
- **Choice:** about 3 h for authenticated routing sessions and an ACL keeping customers out of the core.
- **Reason:** an operator core reachable by customers is a broken design; uses CCNA Security Ch. 10 and 13.

## 2026-11-16: Flexible guided learning, light evidence
- **Whose:** Adil.
- **Choice:** build sessions follow the loop in `plan.md` section 1 as a default, not a script. Adil's word is enough when he says a check passed; saved evidence only for the 3–5 report items per release, as text or capture files.
- **Reason:** understanding is the goal; proving every step costs time without teaching anything.

## 2026-11-16: Internship search by direct outreach
- **Whose:** Adil.
- **Choice:** contact people directly rather than apply to postings.
- **Effect on the project:** it must hold up in a conversation with an engineer, not pass a keyword filter, so a vendor name on the CV matters less.

## 2026-11-22: Lab VM memory
- **Whose:** Adil (measured).
- **Choice:** the laptop can give the lab VM at least 7–8 GB; the lab stays on this laptop.

## 2026-11-22: Project separated from the course folder
- **Whose:** Adil.
- **Choice:** the project lives in `Ci_RST_S3\ATLAS-Telecom` with its own CLAUDE.md, session log and claude.ai Project ("Networking"). The course stays in `Ci_RST_S3\NET` with a new claude.ai Project.
- **Reason:** working on the project from inside the course folder was confusing.
- **Replaces:** the 2026-11-11 decision that one Claude project at `NET/` covers both.

## 2026-11-26: Keeping files current
- **Whose:** Adil.
- **Choice:** each kind of fact has one home, updated when it happens and committed (table in `CLAUDE.md`, "Keeping files current"). Concept notes go in `Ticket Notes/`.
- **Reason:** files must stay current without extra sessions of bookkeeping.

## 2026-11-26: Lab VM is a new Ubuntu Server 24.04.5 VM
- **Whose:** Adil.
- **Choice:** a new VMware VM `atlas-lab`: Ubuntu Server 24.04.5 LTS without GUI, 7 GB RAM, 4 vCPU, 40 GB thin disk, NAT networking.
- **Reason:** 24.04 is on Containerlab's tested list; no desktop saves RAM for the lab; a clean VM gives a known starting state.
- **Rejected:** reusing the existing Ubuntu VM (desktop install, too small, and it holds the Asterisk setup needed for the Secure VoIP PFM oral). Ubuntu 26.04 (not on Containerlab's tested list yet). Bridged networking (VM exposed on whatever network the laptop joins, IP changes).

## 2026-11-26: Two Git clones synced through GitHub
- **Whose:** Adil.
- **Choice:** the Windows clone holds docs and is the copy Claude reads; the VM clone `~/ATLAS-Telecom` holds `lab/` and runs Containerlab. Pull before working, push after. The VM authenticates with a repository deploy key (read/write).
- **Reason:** lab files must be on the VM to run; docs stay where Claude can reach them.
- **Rejected:** a VMware shared folder (known trouble with Linux permissions, line endings and Docker mounts; not tested here). An account-wide SSH key on the VM (broader access than this repo needs).

## 2026-11-26: Direct commands for tooling, guided learning for networking
- **Whose:** Adil.
- **Choice:** Git, VM and editor setup get ready-to-run commands; the predict/hint loop is kept for networking concepts. Explanations use the scenario and visuals.
- **Reason:** no time to learn Git from scratch; learning effort goes to the networking.

## 2026-11-26: Personal notes stay out of Git
- **Whose:** Adil.
- **Choice:** `Ticket Notes/` is ignored by Git. A note worth publishing is rewritten for a reader and added to `docs/concepts/`, only when Adil asks.
- **Reason:** the notes are personal; publishing them as they are is not appropriate, but some will deserve a public version.
- **Rejected:** ignore rules with per-file exceptions (easy to leak a note by mistake); a separate private notes repository (more setup than needed).

## 2026-11-26: Lab platform install route
- **Whose:** Claude default.
- **Choice:** Containerlab's quick-setup script, run with `SETUP_SSHD=false`: Docker pinned by the script (27.5.1 on Ubuntu 24.04), Containerlab from its apt repository, Adil in the `docker` and `clab_admins` groups.
- **Reason:** one command, and the Docker version Containerlab's maintainers pin for this Ubuntu release.
- **Rejected:** Docker's own repository (newest Docker, not the pinned one) plus a Containerlab `.deb`: more control, more steps.
- **Costs accepted:** the Containerlab apt source is unsigned (`trusted=yes`); `docker` and `clab_admins` membership is root-equivalent, acceptable on a single-user lab VM.

## 2026-11-29: Pinned router image
- **Whose:** Claude default.
- **Choice:** lab routers run `quay.io/frrouting/frr:10.7.1`; an upgrade is a deliberate tag change in the topology files.
- **Reason:** R5.3 rebuilds the lab from the repository alone, so the image must not change underneath it.
- **Rejected:** `latest`.

## 2026-11-29: Step cards
- **Whose:** Adil; card format proposed by Claude and accepted without its Evidence field.
- **Choice:** every step opens with a step card (`docs/plan.md` section 1: scenario, what we build, what you learn, done-when check, time, start state, interview line); every sub-step opens with a one-line header.
- **Reason:** know the scenario, the work, what will be learned and the time before typing anything.
- **Rejected:** an Evidence field on every card (adds complexity; evidence stays at three to five items per release, as section 1 says).

## 2026-11-29: Step guides and on-demand interactive visuals
- **Whose:** Adil (PDF step guides as the default; interactive HTML visuals on demand, no fixed number). Guide outline, length, location, Claude compiling the guides, and the `atlas-step-guide` skill: Claude defaults, accepted.
- **Choice:** each step with new concepts opens with a step guide Claude writes before the step: LaTeX compiled to PDF in `docs/guides/`, 5–8 pages, outline in `plan.md` section 1. Tooling steps keep only the step card in chat. Claude compiles the guides and looks at the figure pages once. Interactive HTML visuals go in `docs/visuals/`, made when Adil is stuck or when a mechanism with several states, or one that changes over time, is clearly better shown interactively.
- **Reason:** chat explanations came out thin, one diagram and the rest prose, partly because the plan's Concept stage asked for "a diagram"; a guide can be checked for completeness and reread. HTML only where interaction clearly helps, to keep usage down.
- **Rejected:** chat-only explanations (thin); HTML for everything (more usage, harder to print and annotate); a fixed number of HTML visuals (depends on need).
- **Replaces:** the "no per-step reports" part of the 2026-11-26 record ("Keeping files current").

## 2026-12-05: Step guides and visuals stay out of Git
- **Whose:** Adil.
- **Choice:** `docs/guides/` and `docs/visuals/` are git-ignored and live only in the Windows folder. A piece wanted for the report or README is rewritten into `docs/concepts/`.
- **Reason:** they are learning aids written by Claude, not project work; keeping them out of the public repository keeps clear what Adil built and can defend. Compiled PDFs would also add a full binary copy to the history at every rebuild.
- **Rejected:** tracking everything (Claude-made content in the portfolio, PDF history bloat); tracking only the `.tex` and `.html` sources (small, but the same authorship problem).
- **Changes:** the Git status in the 2026-11-29 record; the folders stay where they are.

## 2026-12-12: Checkpoint moves to 2026-12-18, with a presentation
- **Whose:** the course's date, reported by Adil.
- **Choice:** the checkpoint is Friday 2026-12-18. Adil presents what is done, with a short report (screenshots of real outputs) and a live demo. After it, no further report drafting or screenshots are required.
- **Reason:** date set by the course. Adil considers report and screenshot work after the checkpoint a waste of time.
- **Changes:** the Dec 21 date and "no presentation for now" (2026-11-12 record, CLAUDE.md); the plan's checkpoint row.
- **Open:** whether the automated text evidence (`evidence/`, collect script) continues after the checkpoint.

## 2026-12-12: The checkpoint report stays local
- **Whose:** Adil.
- **Choice:** the report, its screenshots and drafts live in `report/`, git-ignored. Real outputs and captures stay in `evidence/`, tracked.
- **Reason:** the report is a course deliverable, not project work for the public repository.

## 2026-12-12: CLAUDE.md and session-log.md leave Git
- **Whose:** Adil, on Claude's recommendation.
- **Choice:** stop tracking both files (`git rm --cached`) and ignore them; they stay in the Windows folder.
- **Reason:** they are Claude's working instructions and the session history, not project work, and the repository is public. Same reasoning as the 2026-12-05 record.
- **Rejected:** keeping them tracked (backup and transparency, but public working notes); rewriting history to erase old copies (destructive, not wanted now).
- **Costs accepted:** old commits still contain them; the Windows disk holds the only copy, so they need a backup outside Git.

## 2026-12-12: Router configs live in the repository
- **Whose:** Claude default, accepted by Adil.
- **Choice:** each router's FRR config is a file in `lab/r0/configs/<node>.conf`, bind-mounted as `/etc/frr/frr.conf`; `vtysh.conf` and the `daemons` file are shared mounts. `lab/r0/save-configs.sh` runs `write memory` on every router and gives the files back to the user (FRR resets owner and mode on write).
- **Reason:** `containerlab destroy` wipes anything kept only in a container; with the files in Git the lab rebuilds from the repository (checked 2026-12-12 after a power-off).
- **Rejected:** typing configs live and exporting `show running-config` at the end (two copies that drift); Containerlab's `frr` kind (needs a different image tag; to test in R1.1).

## 2026-12-12: Plan order until the checkpoint
- **Whose:** Adil.
- **Choice:** until 2026-12-18, follow the plan's order: 0.5 (one VPN), 0.6 (R0 result), then R1. A second customer with the same addresses only if time allows near the presentation.
- **Reason:** understanding over coverage; the professor is told openly that the project is large and that time goes into understanding, not only implementing.
- **Rejected:** pulling a second customer forward from R2 before 0.6 (Claude's suggestion, for demo value).

## 2026-12-14: Step 0.5 closed early; the rebuild test moves into 0.6
- **Whose:** Adil.
- **Choice:** mark 0.5 done once its done-when was met (h1 reaches h2; two labels on the core link), without the guide's break-and-fix (RT 65000:999) and without a redeploy test. The redeploy test (`containerlab deploy --reconfigure`, nothing retyped, h1 pings h2) becomes part of 0.6.
- **Reason:** time before the 2026-12-18 checkpoint. The RT fault was already explored in the MP-BGP visual and in chat, and the RD typo gave a real "what broke" case. The rebuild matters for Friday's live demo: FRR starts before the exec lines create VRF RED, an order never tested.
- **Rejected:** doing the break-and-fix before closing 0.5 (the default in `plan.md` section 1).
- **Costs accepted:** no hands-on RT fault; the explain-back (both PEs use label 144) understood but not written down.

## 2026-12-14: Claude files the report screenshots
- **Whose:** Adil.
- **Choice:** until the checkpoint, every screenshot Adil pastes in a session is filed by Claude in `report/screenshots/` (numbered after the last file) and listed in `report/README.md` with the commands it shows, without being asked; Claude then says which shots from the step's report list are missing. Rule in `CLAUDE.md` ("How to work with me", "Keeping files current").
- **Reason:** new sessions forgot the report, and screenshots pasted in chat were not saved.

## 2026-12-16: Professor's perspectives: Cooja after R2, ns-3 for a later project
- **Whose:** Adil, after Claude's research on the professor's suggestion (Cooja and ns-3 for security).
- **Choice:** R3 stays 5G backhaul with Open5GS and UERANSIM. A Cooja IoT customer (sensor mesh bridged by `tunslip6` into its own VRF, RPL attack detection) becomes a real perspective, decided at Gate 2 after R2. ns-3 / 5G-LENA is presented as researched (how it would link, through TapBridge) but not done in this project; it is the first candidate for a follow-up project.
- **Reason:** Cooja can be bridged into the real backbone with documented tools and fits the S8 track and the earlier ML IDS work; ns-3 live emulation is reported as unstable beyond a few bridged devices, needs ghost nodes for 5G-LENA, and would compete with R3 on a 7 GB VM.
- **Rejected:** adding either simulator before R1 and R2 are done (breadth over depth).
- **Details:** `report/perspectives.md`.

## 2026-12-17: R0 result: go
- **Whose:** Adil (criteria proposed by Claude, OK'd 2026-12-17).
- **Choice:** the platform is accepted: FRR 10.7.1 on Containerlab in the `atlas-lab` VM (7 GB, 4 vCPU), Hyper-V and Memory integrity stay on, the Arista cEOS fallback is closed. R1 starts on this platform.
- **Reason:** all three criteria passed (`docs/verification.md`, R0 result line). A cold rebuild from the repository restored VRF RED, BGP and host-to-host reachability with nothing typed (deploy 5.5 s). With 5 nodes the VM has 5.4 GiB available and no swap; FRR routers use about 34 MiB each, so the brief's full lab without the 5G core projects to about 5.2 GiB available (the brief had estimated 4 to 5 GB used). VMware runs in ULM mode through the Hyper-V API, with no measurable cost at this size. The cEOS fallback guarded against labelled forwarding failing in containers, which 0.4 and 0.5 disproved.
- **Rejected:** turning Hyper-V off (BitLocker risk, decision 2026-11-13, and no measured need); raising the VM to 8 GB (no need yet).
- **Costs accepted:** the 5G core's memory is unknown until Gate 2; thresholds (2 GB, 2 min) are chosen margins, not derived.
- **Also found:** reverse-path filtering is off in the VM and in every container (`all`/`default` 0, inherited). Strict mode on the PEs blocks a spoofed customer source without affecting real traffic (tcpdump on h2, 2026-12-17). Not turned on in the lab: decided in R2.7 (core hardening).

## Open
- R3 as 5G mobile backhaul: confirm at Gate 2.
- Ansible: decide at Gate 3.
