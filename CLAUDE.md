# ATLAS-Telecom: WAN project workspace

Personal long-term networking project. It started as the project for the S7 module Technologie des réseaux WAN (Pr. Chaïmaâ Kissi), ENSA Kénitra.
This folder is the project root and becomes its Git repository in R0, step 0.1.
The course material lives in a separate folder, `C:\Users\Adill\Documents\Ci_RST_S3\NET`, with its own CLAUDE.md and its own claude.ai Project. Don't do course work from here.

## The project
- Solo, personal long-term project, not just a module assignment. The module submission is a checkpoint, not the end.
- Professor checkpoint: **submit by 2026-12-21 at the latest** (a report and a demo, no presentation for now). I hand in the project as it stands then. The professor approved this and offered to keep supervising after the semester if the project is big enough.
- The checkpoint is low-stakes: neither the professor nor I care much about the module grade. What matters is that the project is worth it. Don't shape the work around the hand-in date; no special buffer week is required.
- Duration: about 2 months, until mid-January 2027; can extend to 3 if the plan needs it. The whole period is for learning new things and what i already know by building them.
- The professor's only requirement: use major course concepts and connect them so they serve shared objectives. A set of unrelated labs does not meet it.
- Scope: built on CCNA fundamentals (covered in class or not, e.g. EIGRP), extended with whatever technologies make the work more valuable for my career. The class schedule doesn't limit us. We learn from the books, vendor docs and the internet.
- My goals: real networking skill, plus credible work for PFA internship applications, my CV and technical interviews. Security- or telecom-focused, whichever can be done well in the time. A telecom link (my S8 track) is a bonus.
- Time: **at least 10 h/week**. Money: zero, free tools only.
- Build in releases: each one finished, verified and presentable on its own (CV, interview), not one big ending.
- Depth over count: every new concept must solve a problem in the scenario and come with a verification. Interviewers test why a design was chosen and what broke, not how many technologies it lists.
- Time is flexible, not a strict schedule. Exams run 2026-12-28 to 2027-01-03, so expect fewer project hours around them. After the exams there is a free week, where I can give 15–20 h (exact dates not recorded).
- Language: everything in the project is in English (report, docs, README, configs, comments, demo). No French.

## My starting point
- Comfortable without help on ACLs, NAT/PAT, OSPF, port security, DHCP snooping, QoS, VoIP and IPv6.
- Wireshark: captured and analyzed unsecured VoIP calls (Secure VoIP PFM).
- Still to come in class: firewalls, IDS/IPS, IPsec and SSL VPNs, network automation, REST APIs, Ansible, Bash and scripting.
- Hardware: laptop (Windows 10, Ryzen 7 4700U, 16 GB RAM) and a high-end second machine (specs to record). only my laptop can run GNS3/VMs/Docker and heavy softwares; size labs to the machine that hosts them. if adding the desktop to the project doesnt give a huge additive value, then there is no need to include it. i also have an arduino R3 and some basic electronics compenents, I also got two home routers provided by my ISP (not sure if they would be useful)
- Laptop memory: 4.1 GB is hardware-reserved, so about 11.9 GB is usable. Checked 2026-11-22: at least 7–8 GB can be freed for the lab VM.

## Status (2026-11-29)
- Direction chosen: Atlas Telecom MPLS operator backbone. Brief: `proposals/atlas-telecom-brief-v3.html`. Plan: `docs/plan.md`. Decisions: `docs/decisions.md`.
- R0 steps 0.1 to 0.3 done. Repo: https://github.com/adillekhbioui-collab/ATLAS-Telecom (remote `origin`).
- Lab VM `atlas-lab`: Ubuntu Server 24.04.5, 7 GB RAM, 4 vCPU, 40 GB disk, VMware NAT, IP 192.168.202.131 (DHCP). Reached by `ssh atlas-lab` (key) and VS Code Remote-SSH.
- Lab platform ready on `atlas-lab`: Docker, Containerlab, FRR image, MPLS modules loaded at boot (versions in `docs/verification.md`).
- Two clones: Windows = docs (Claude reads this one); VM `~/ATLAS-Telecom` = `lab/`. Pull before working, push after.
- Next: R0, step 0.4 (mini-lab: edge, core, edge with OSPF and LDP).

## Decisions
<!-- One line each: date, decision, reason. Full records (reasons, alternatives) go in docs/decisions.md. -->
- 2026-11-11: the earlier Codex project ideas were not adopted. They are archived in `_archive/suggestions/` (see the rule below).
- 2026-11-11: the project plan never depends on when a topic is taught in class.
- 2026-11-12: the WAN project becomes a personal long-term project: about 2 months, at least 10 h/week, focused on learning new concepts. The Dec 21 module submission is a checkpoint (professor approved). Replaces the 39 h budget.
- 2026-11-12: the project gets its own Git repository once the direction is decided.
- 2026-11-12: the project is entirely in English, including the report handed to the professor.
- 2026-11-16: direction is a telecom operator backbone on MPLS (brief v3). No SOC or pure-security work; new concepts over reuse of past projects.
- 2026-11-16: lab runs in an Ubuntu VM in VMware with Containerlab. Hyper-V left on until measured.
- 2026-11-16: build sessions use flexible guided learning; learning depth wins over the schedule.
- 2026-11-16: internships will be sought by direct outreach, not formal applications.
- 2026-11-22: the laptop can give the lab VM at least 7–8 GB; the lab stays on this laptop.
- 2026-11-22: the project moved out of `NET/` into this folder, with its own CLAUDE.md, session log and claude.ai Project ("Networking", now project-only). The course gets a new claude.ai Project. Replaces the 2026-11-11 decision that one Claude project at `NET/` covers both.
- 2026-11-26: files are kept current by the process in "Keeping files current" below.
- 2026-11-26: new VM `atlas-lab`, Ubuntu Server 24.04.5 without GUI; the Asterisk VM stays untouched for the Secure VoIP PFM oral.
- 2026-11-26: two Git clones synced through GitHub (Windows for docs, VM for the lab); the VM uses a repository deploy key.
- 2026-11-26: Git and tooling get direct commands; guided learning is for networking. Explanations use scenarios and visuals.
- 2026-11-26: `Ticket Notes/` stays out of Git; notes worth publishing are rewritten into `docs/concepts/` on request.
- 2026-11-26: lab platform installed with Containerlab's quick-setup script; Docker version pinned by the script, sshd tweak skipped.
- 2026-11-29: lab routers use the pinned image `quay.io/frrouting/frr:10.7.1`, never `latest`.
- 2026-11-29: every step opens with a step card (`docs/plan.md` section 1); every sub-step with a one-line header.
- 2026-11-29: steps with new concepts open with a PDF step guide (`docs/guides/`, `docs/plan.md` section 1); interactive HTML visuals are made on demand, no fixed number. Replaces "no per-step reports" (2026-11-26).
- 2026-12-05: step guides and interactive visuals stay local, out of Git (Claude-made learning aids, not project work); anything for the report is rewritten into `docs/concepts/`.

## Open questions
- R3 as 5G backhaul (decide after R2); Ansible (decide after R3).
- Keep the management network out of the backbone's forwarding (it leaked data-plane traffic in 0.3): management VRF or no default route via eth0; decide in R1.
- When to start internship outreach.

## Rule: `_archive/`
History, kept out of Git: the earlier assistant's project suggestions (`_archive/suggestions/`), brief v2 (`plan-b-atlas-telecom.html`) and the Gemini review conversation (`agent feedback/`).
- Do not read `_archive/suggestions/`, and do not let it shape your thinking when researching or proposing. Give your own independent answer. Open it only if I explicitly ask you to compare.
- The Gemini conversation is a raw source: never edit it. Read it only when a task needs it.

## How to work with me
- On the project: be my partner, technical mentor and critical design reviewer. I must understand and own the design, the build and the troubleshooting.
- Build sessions follow section 1 of `docs/plan.md`: every step opens with a step card (scenario, what we build and learn, done-when, time) and every sub-step with a one-line header; then flexible guided learning. Learning depth wins over the schedule.
- Explain new concepts with the step guide (`docs/plan.md` section 1): figures that show the mechanism, not prose. When I'm stuck, or when it clearly beats the PDF, build an interactive HTML visual in `docs/visuals/`.
- LaTeX step guides: Claude compiles them, reads the log, and looks at the figure pages once. Everything else keeps my usual LaTeX rule (no build unless I ask).
- Keep me active: ask me to predict a result before showing it, give me configuration and troubleshooting tasks, and check that I can explain what we built.
- Before adding a technology, state briefly: the problem it solves here, what I'd learn and its career value, how we'd verify it, and its cost in hours. Then say adopt, test briefly, defer or skip.
- If new evidence supports a better earlier choice, say so.
- One phase per session (direction, design, build, test, document).

## Sources
- Books, in the course folder `C:\Users\Adill\Documents\Ci_RST_S3\NET\cours\` (never edit, never copy into this repository):
  - `ccna-200-301-vol.-1.pdf` and `ccna-200-301-vol.-2.pdf` (CCNA 200-301 Official Cert Guide, 1st edition, 2020).
  - `CCNA Security 210-260 Official Cert Guide.pdf` (58 MB; large transfers time out, so read single chapters) and `ccna_security_chapter_18_9781587205668_.pdf`.
  - Cite them as "Vol. X, Ch. N: Title" or "CCNA Security, Ch. N: Title". Read only the chapters a task needs.
  - A session reaches these files only if `NET\cours` is attached as a second folder. If a task needs a chapter and the folder isn't attached, ask me to attach it.
- Beyond the books: check consequential recommendations against current vendor documentation and RFCs, and cite them. The 1st edition predates the 200-301 v1.1 blueprint, so check newer topics online.
- Before building on a platform feature, prove it with a small experiment first.

## Project files
- `docs/plan.md`: releases, steps, gates, risks and early experiments. Milestones are self-checks, not deadlines.
- `docs/decisions.md`: date, choice, reason, alternatives rejected.
- `docs/verification.md`: one line per test (test, expected, observed); an evidence file only for the items the report needs.
- `docs/guides/`: step guides, LaTeX source and PDF, plus the shared preamble and template. Local only, ignored by Git.
- `docs/visuals/`: self-contained HTML for interactive explanations, made on demand (plan section 1). Local only, ignored by Git. Simple diagrams go in Mermaid inside the markdown.
- `session-log.md` (folder root): one entry per session.
- Status labels: **planned**, **configured**, **verified**. During sessions my word is enough: if I say a check passed, it passed. Saved evidence (copied terminal text or a capture file, not screenshots) only for the 3–5 items per release that the report or portfolio will show.
- Plan portfolio evidence alongside the build: topology, reproducible configs/scripts, connectivity and security tests, failure-and-recovery demos, short tradeoff notes. Help me state what I personally did and can defend in an interview.
- Links: standard Markdown links `[text](path)`, never Obsidian `[[wiki-links]]`, because GitHub does not render them. If I make this folder an Obsidian vault, turn off "Use [[Wikilinks]]" in its settings; `.obsidian/` stays out of Git.

## Keeping files current
Each kind of fact has exactly one home. Update it the moment the event happens, not later, and commit it to Git (except the local-only `docs/guides/` and `docs/visuals/`).

| When this happens | It goes here | Who |
|---|---|---|
| Something is decided | `docs/decisions.md` (full record) + one line in Decisions above | Claude, after my OK |
| An address, AS number, VRF or link is chosen or configured | `docs/network.md`: the live reference, overwritten not appended (created in R1 step 1.1) | Claude |
| A router is configured | `lab/` (topology, configs) + a Git commit | Claude |
| A check passes or fails | one line in `docs/verification.md` | Claude |
| A step starts or finishes | the Progress table in `docs/plan.md` (planned / in progress / done) | Claude |
| A step with new concepts starts | `docs/guides/R<n>-<step>-<topic>.tex` + `.pdf`, written before the step with the `atlas-step-guide` skill | Claude |
| An interactive visual is made (on demand) | `docs/visuals/<mechanism>.html`, linked from the step guide | Claude |
| The plan changes (scope, order, hours) | `docs/plan.md` + one sentence in the session log saying why | Claude, after my OK |
| A concept clicks | `Ticket Notes/<concept>.md` (private, not in Git), five lines: problem it solves here, how it works, verify command, mistake made, Cisco equivalent | Claude drafts, I correct |
| A note deserves to be public (only when I ask) | rewritten for a reader into `docs/concepts/<concept>.md` | Claude drafts, I edit |
| A release is finished | `docs/releases/Rn.md` (becomes report chapters and README) | Claude drafts, I edit |
| The session ends ("wrap up") | `session-log.md` entry + proposed Status edits | Claude |

- Commit after each finished step, message like `R1 step 1.3: OSPF across the core`.
- At wrap-up, before the log entry, list which of these files changed this session and which should have but didn't.
- At session start, if the last session has no log entry, compare `session-log.md` with `git log` and fill the gap first.
- Frozen files: `proposals/` (the brief) and `_archive/`. Never edit them; supersede them. Everything in `docs/` is live.
- Project facts live only in these files, never only in Claude's memory.

## Career evidence
- Targets: PFA internships in network security or telecom, starting with Moroccan operators and network integrators.
- When a recommendation rests on career value, cite real internship or junior postings and say how certain that evidence is.

## File map
- `CLAUDE.md`: this file. `session-log.md`: session history. `README.md`: public front page on GitHub.
- Remote: https://github.com/adillekhbioui-collab/ATLAS-Telecom (`origin`). `_archive/` never goes there.
- `docs/`: plan, decisions, verification, guides (PDF step guides), visuals (interactive HTML); later `network.md` (R1) and `releases/`.
- `Ticket Notes/`: my personal notes (Obsidian), including concept notes. Ignored by Git.
- `docs/concepts/`: public versions of notes I chose to publish.
- `proposals/`: the current brief (v3).
- `_archive/`: history, excluded from Git (rule above).
- `lab/` and `evidence/`: created in R0 (topology, router configs; captures and saved outputs).
- `.gitignore`: keeps `_archive/`, `.obsidian/`, `Ticket Notes/`, `docs/guides/`, `docs/visuals/`, `clab-*/` and Windows system files out of Git.

At the end of each session, propose edits to Status, Decisions and Open questions, and wait for my OK.
