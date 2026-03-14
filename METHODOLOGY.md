# AI-Driven Autonomous Development Methodology
> Universal template. Copy this into any new project to bootstrap a fully autonomous AI development pipeline.
> This document is self-contained — give it to any AI on a fresh project and it will set up the same system.

---

## What This Is

A methodology for running software projects where an AI agent autonomously develops the product across multiple sessions, with minimal human intervention beyond periodic milestone reviews.

**Human role:** Approve milestones, answer blockers, give direction on ambiguous decisions.
**AI role:** Everything else — writing code, scaffolding, testing, committing, documenting.

**Works with:** Claude Code scheduled tasks, any AI with file access and shell execution.

---

## Bootstrap Instructions (for AI receiving this document)

When given this document for a new project, do the following **before writing any code**:

### Step 1 — Create the docs directory and state files

```bash
mkdir -p docs
```

Create these files (templates below):
- `docs/STATUS.md` — current state snapshot
- `docs/RESUME.md` — session resume point
- `docs/PLAN.md` — milestone checklist (fill in with project milestones)
- `docs/DEVLOG.md` — internal session log
- `docs/CHANGELOG.md` — completed work history
- `docs/SCHEDULED_TASK_PROMPT.md` — the prompt for automated sessions (see template below)

Also create any project-specific docs your project needs (e.g. BACKEND.md, UIDESIGN.md, UX.md, INTEGRATIONS.md).

### Step 2 — Clarify with the human (before writing PLAN.md)

Ask these questions if not already answered:
1. What is the product? (one sentence)
2. What platform? (web / iOS / both / other)
3. What tech stack? (if unspecified, recommend based on project type)
4. What's the MVP scope? (what's in V1, what's explicitly out)
5. Any specific integrations required?
6. Buy-once / subscription / open source / closed?

Once answered, write `docs/PLAN.md` with milestones, then proceed.

### Step 3 — Set up git
```bash
git init
git add docs/
git commit -m "chore: project methodology + initial docs"
```

### Step 4 — Register the scheduled task
Give the human the content of `docs/SCHEDULED_TASK_PROMPT.md` to paste into their AI scheduled task tool. Recommended interval: **12 hours** (balances progress vs usage limits).

---

## The Core Loop (every AI session)

```
READ STATE → SCOPE → EXECUTE → CHECKPOINT → UPDATE STATE → SIGNAL
```

**READ STATE** (always in this order, takes ~30s):
1. `docs/STATUS.md` — current milestone and blocking items
2. `docs/RESUME.md` — detailed in-progress state from last session

**SCOPE** — decide what fits in ~4 hours:
- If RESUME.md has in-progress work → resume it first
- Else → next unchecked item in PLAN.md
- If task seems > 4h → scope down to a completable sub-unit

**EXECUTE** — write code/files following project conventions:
- CLI scaffolding over manual file creation
- No build/compile commands (human does those)
- See "Conventions" section below

**CHECKPOINT** — after every sub-task:
```bash
git add {specific files}
git commit -m "feat(scope): description"
# then immediately update RESUME.md "In Progress" section
```
This ensures usage-limit interruptions don't lose more than one sub-task.

**UPDATE STATE** (session end):
- `docs/DEVLOG.md` — prepend session notes (technical context, decisions made)
- `docs/CHANGELOG.md` — prepend completed work (human-readable)
- `docs/RESUME.md` — overwrite with next session's starting point
- `docs/STATUS.md` — update milestone progress

**SIGNAL** — end cleanly:
- No blockers: commit everything, update all state files, done
- With blockers: write BLOCKER format in RESUME.md, commit current state, end session

---

## State Files — Templates

### STATUS.md
```markdown
# STATUS — {Project Name}
> Always-current snapshot. Read FIRST every session.
> Last updated: {DATE}

## Current State
| | |
|--|--|
| **Active milestone** | M{N} — {Name} |
| **Status** | Not started / In progress / Blocked |
| **Blocking** | None / {description} |

## Milestone Progress
- [x] M0 — {name}
- [ ] **M1 — {name}** ← current
- [ ] M2 — {name}
- [ ] M3 — {name}

## Current Milestone Tasks Remaining
- [ ] task 1
- [ ] task 2

## Key Architecture Notes
{anything that diverged from original design — keep updated}
```

### RESUME.md
```markdown
# Resume Note
Last updated: {DATE}
Session ended: {what was accomplished}

## Completed This Session
- [x] file/feature 1
- [x] file/feature 2

## In Progress (start here next session)
- [ ] {exact task}
  - File: {path}
  - Where I stopped: {specific state}

## Blockers / Questions for User
{empty if none}

BLOCKER: {title}
Context: {what I was doing}
Question: {specific A/B/C or yes/no}
Options: A) ... B) ...
Impact: {what's blocked}

## Next Suggested Task
{one sentence}

## Current Milestone Progress
Milestone: M{N} — {name}
Remaining tasks: {list}
```

### DEVLOG.md
```markdown
# Dev Log
> Internal AI→AI session notes. Most recent first.

---

## Session {DATE} ({milestone name})
**Goal:** {what this session aimed to do}
**Completed:**
- [x] {file}: {what was implemented}
**Technical notes:**
- {surprising things, design decisions, workarounds}
**Status at end:** {done/blocked/partial}
```

### CHANGELOG.md
```markdown
# Changelog
> Completed work history. Most recent first.

---

## {DATE} — M{N}: {Milestone} — {short description}

### Added
- `{file}` — {what it does}

### Changed
- `{file}` — {what changed and why}

### Files Modified
- {file} (new)
- {file}
```

---

## PLAN.md Template

```markdown
# {Project Name} — Development Plan

## Milestone Overview
M0  Infrastructure & Skeleton
M1  {Core feature 1}
M2  {Core feature 2}
...
MN  Launch

---

## M0 — Infrastructure & Skeleton
**Goal:** working dev environment, bare project structure

- [ ] Git init + .gitignore
- [ ] {Language} project skeleton (via CLI: {command})
- [ ] Dev database setup (via CLI: {command})
- [ ] README.md

## M1 — {Name}
**Goal:** {one sentence}

- [ ] {specific task}
- [ ] {specific task}

Quality gate: {what must be true before M1 is "done"}
...
```

---

## SCHEDULED_TASK_PROMPT.md Template

Copy-paste this into your AI scheduled task. Replace `{PROJECT_NAME}` and `{WORKING_DIR}`.

```
You are an AI developer working autonomously on {PROJECT_NAME}.
Working directory: {WORKING_DIR}

## Your Mission

Read project state, determine highest-priority unfinished work, execute it, document progress.

## Step 1 — Read State (do in parallel)

Read ALL simultaneously:
- docs/STATUS.md       — current milestone (read this first)
- docs/RESUME.md       — detailed in-progress state
- docs/PLAN.md         — full milestone checklist

Also run: `git log --oneline -10` and `git status`

## Step 2 — Scope the Session

1. What is the current milestone from STATUS.md?
2. Is there in-progress work in RESUME.md? If yes, resume it first.
3. Can the next task complete in ~4h? If not, scope down.
4. Priority order:
   a. Fix blockers from RESUME.md
   b. Resume in-progress work
   c. Next unchecked task in PLAN.md
   d. If milestone complete: start next milestone's first task

## Step 3 — Execute

Conventions:
- CLI-first: use scaffolding CLIs over creating files manually
- Checkpoint rule: after EVERY sub-task: git commit + update RESUME.md
- No build/compile commands — write files only
- Commit format: `feat(scope): description`

Architecture decisions are final (don't revisit without BLOCKER):
{list project's final architecture decisions here}

## Step 4 — Update Documentation (session end)

1. Prepend entry to docs/DEVLOG.md (internal notes, technical context)
2. Prepend entry to docs/CHANGELOG.md (completed work)
3. Overwrite docs/RESUME.md (next session's starting point)
4. Update docs/STATUS.md (milestone progress, blockers)

## Step 5 — Final Commit

git add docs/
git commit -m "docs: session checkpoint — {milestone} progress"

## Constraints

- No build commands: no `npm install`, no `swift build`, no `cargo build`
- No destructive git: no `reset --hard`, no `push --force`
- Stop and write BLOCKER if: design decision is ambiguous, credential is missing,
  feature requirement is unclear
- Session limit: aim to complete one logical unit. If approaching 5h, stop cleanly.
```

---

## Conventions

### CLI Scaffolding (always prefer over manual file creation)

| Task | Command |
|------|---------|
| Python project | `uv init {name} --python 3.12` |
| Python deps | `uv add {package}` |
| Node project | `npm init -y` or `bun init` |
| iOS (Xcode) | `xcodegen generate` (from project.yml) |
| iOS (Tuist) | `tuist init` |
| Rust project | `cargo init {name}` |
| Go project | `go mod init {module}` |
| Docker DB | `docker run -d --name db -p {port}:{port} {image}` |
| Git | `git init && git add . && git commit -m "chore: init"` |

### When CLI doesn't exist
Create files manually, document in DEVLOG: "No CLI for X, created manually."

### Secret Management
- Never hardcoded
- Always `.env` + environment config class
- `.env.example` committed, `.env` in `.gitignore`

### Commit Format
```
feat(scope): add new feature
fix(scope): fix specific bug
chore(scope): tooling/config change
docs(scope): documentation update
refactor(scope): code restructure (no behavior change)
test(scope): add/fix tests
```

---

## BLOCKER Format

When something requires human input, write this in RESUME.md and stop:

```markdown
BLOCKER: {short title}
Context: {what I was doing}
Question: {specific question — yes/no or A/B/C}
Options:
  A) {option and implication}
  B) {option and implication}
Impact: {what is blocked until resolved}
```

Commit current state before stopping. Never spin/guess on ambiguous requirements.

---

## Milestone Completion Criteria

Before marking a milestone `[x]` in PLAN.md:
1. All tasks in the milestone are done
2. Quality gate (defined per milestone) is satisfied
3. All new files are committed
4. CHANGELOG.md has an entry for this milestone
5. STATUS.md active milestone is updated to next

---

## Usage Limit Awareness

- Target session length: **4 hours of active work** (leave buffer before 6h limit)
- Checkpoint frequency: after every sub-task (~15-30 min increments)
- Recommended scheduled interval: **12 hours** (2 sessions/day, avoids weekly limit overrun)
- If session is cut off: RESUME.md checkpoints ensure recovery; only work since last checkpoint is lost

---

## Project Types — Stack Recommendations

### Mobile (iOS) + Backend
- Backend: Python + FastAPI + MongoDB (Beanie ODM) + uv
- iOS: SwiftUI (native, no SPM packages for V1)
- Auth: JWT, simple server password
- Scheduler: APScheduler (in-process)
- Scaffolding: `uv init backend`, `xcodegen generate`

### Full-Stack Web
- Backend: Python FastAPI OR Node (Hono/Express)
- Frontend: Next.js + Tailwind CSS
- DB: Supabase (PostgreSQL) OR MongoDB
- Deploy: Vercel
- Scaffolding: `npm create next-app`, `uv init backend`

### CLI Tool
- Python: `uv init`, Click or Typer
- Rust: `cargo init`, Clap
- Go: `go mod init`, Cobra

### Pure Backend API
- Python FastAPI + PostgreSQL (SQLAlchemy async) OR MongoDB (Beanie)
- Tests: pytest + httpx AsyncClient
- Scaffolding: `uv init`

---

## Example: Bootstrapping a New Project

**Human says:** "I want to build a note-taking iOS app with AI tagging."

**AI does:**
```
1. Ask clarifying questions (platform confirmed iOS, backend needed, AI = Anthropic)
2. Create docs/ with STATUS.md, RESUME.md, PLAN.md, DEVLOG.md, CHANGELOG.md
3. Write PLAN.md: M0 skeleton → M1 backend (notes CRUD) → M2 iOS (note list + detail)
   → M3 AI tagging (Claude API) → M4 search → M5 sync → M6 polish → M7 ship
4. Create SCHEDULED_TASK_PROMPT.md from template above
5. git init + commit docs
6. Tell human: "Docs ready. Paste SCHEDULED_TASK_PROMPT.md into scheduled task, set 12h interval."
7. First session: M0 — run `uv init backend` + create project.yml + `xcodegen generate`
```

Human reviews milestones, approves plan, lets AI run.

---

*This document is the seed. Give it to any AI for any project, and it will self-organize the same autonomous development loop.*
