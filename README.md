# Agent Dev Loop

> An autonomous AI development methodology. Give it to any AI, for any project, and it self-organizes into a fully autonomous development pipeline.

**Human role:** Approve milestones, answer blockers, give direction on ambiguous decisions.
**AI role:** Everything else — writing code, scaffolding, testing, committing, documenting.

---

## How It Works

```
┌─────────────────────────────────────────────────┐
│                  AI SESSION                     │
│  1. READ STATE    → STATUS.md → RESUME.md       │
│  2. SCOPE         → pick work that fits ~4h     │
│  3. EXECUTE       → write code, CLI-first       │
│  4. CHECKPOINT    → commit + update RESUME.md   │
│                     (after every sub-task)      │
│  5. UPDATE STATE  → DEVLOG, CHANGELOG,          │
│                     RESUME.md, STATUS.md        │
└─────────────────────────────────────────────────┘
         ↓ (scheduled trigger / human approval)
              next session starts at step 1
```

The methodology uses 6 state files to maintain continuity across sessions, survive usage-limit interruptions, and give the AI everything it needs to resume autonomously.

---

## Quick Start

### Option A — Claude Code Slash Command (recommended)

Install the `/agent-dev` slash command:

```bash
# One-liner install
curl -fsSL https://raw.githubusercontent.com/creeponsky/agent-dev-loop/main/install.sh | bash
```

Or manually:
```bash
mkdir -p ~/.claude/commands
curl -o ~/.claude/commands/agent-dev.md \
  https://raw.githubusercontent.com/creeponsky/agent-dev-loop/main/commands/agent-dev.md
```

Then in any Claude Code session, type:
```
/agent-dev
```

Claude will detect if the project is new (bootstrap) or existing (continue), and take it from there.

### Option B — Scheduled Task (fully autonomous)

1. Copy `templates/SCHEDULED_TASK_PROMPT.md`, fill in your project name and path
2. Paste into Claude scheduled task (Claude.ai → Scheduled Tasks)
3. Set interval: **12 hours** (recommended for Pro plan)
4. Let it run

### Option C — One-time prompt (manual)

Paste the contents of `METHODOLOGY.md` at the start of any AI conversation, followed by your project description. The AI will bootstrap the project.

---

## Installation

```bash
# Clone
git clone https://github.com/creeponsky/agent-dev-loop.git
cd agent-dev-loop

# Install slash command globally
./install.sh

# Verify
ls ~/.claude/commands/agent-dev.md
```

---

## What Gets Created in Your Project

After bootstrapping, your project gains:

```
docs/
├── STATUS.md         ← always-current snapshot (≤50 lines), read FIRST
├── RESUME.md         ← detailed session resume point
├── PLAN.md           ← milestone checklist
├── DEVLOG.md         ← internal AI→AI session notes
├── CHANGELOG.md      ← human-readable completed work history
└── SCHEDULED_TASK_PROMPT.md  ← paste into scheduled task
```

---

## State Files Explained

### STATUS.md (≤50 lines, always current)
The primary state file. Every session reads this first. Contains:
- Current active milestone
- Blocker summary
- Milestone progress (checked/unchecked)
- Key architecture divergences

### RESUME.md (~30 lines)
Exact resume point for the next session. Updated at every checkpoint commit. If a session is cut off by usage limits, this file tells the next session exactly where to pick up.

### DEVLOG.md
Internal AI-to-AI communication. Contains technical decisions, workarounds, surprising findings. Not meant for humans (but readable). Prepended each session.

### CHANGELOG.md
Human-readable history of completed work. Prepended each session. Good for tracking project progress at a glance.

---

## Checkpoint Protocol

**The most important rule:** After every sub-task, before moving to the next:

```bash
git add {specific files}
git commit -m "feat(scope): description"
# immediately update docs/RESUME.md "In Progress" section
```

**Why:** If a session hits usage limits mid-way, only work since the last checkpoint is lost. Checkpointing every sub-task = maximum recovery fidelity.

---

## CLI-First Rule

Always prefer CLI scaffolding over creating files manually:

| Task | Command |
|------|---------|
| Python project | `uv init {name} --python 3.12` |
| Python deps | `uv add {package}` |
| iOS (Xcode) | `xcodegen generate` |
| Node project | `npm create {template}` or `bun init` |
| Rust | `cargo init {name}` |
| Go | `go mod init {module}` |
| Docker DB | `docker run -d -p {port}:{port} {image}` |

Build/compile commands are **never** run by the AI — only the human (or CI) does that.

---

## Recommended Stack by Project Type

### iOS App + Backend
- Backend: Python + FastAPI + MongoDB (Beanie ODM) + `uv`
- iOS: SwiftUI native (no third-party SPM packages for V1)
- Auth: JWT, simple server password
- Scheduler: APScheduler (in-process, no Redis needed)

### Full-Stack Web
- Backend: Python FastAPI or Node (Hono)
- Frontend: Next.js + Tailwind CSS
- DB: Supabase (PostgreSQL) or MongoDB
- Deploy: Vercel

### CLI Tool
- Python: `uv init` + Typer
- Rust: `cargo init` + Clap
- Go: `go mod init` + Cobra

---

## Blocker Format

When the AI hits an ambiguous requirement, it stops and writes in RESUME.md:

```markdown
BLOCKER: {short title}
Context: {what I was doing}
Question: {specific A/B/C or yes/no question}
Options:
  A) {option and implication}
  B) {option and implication}
Impact: {what can't proceed until resolved}
```

Then commits current state and ends the session cleanly. No spinning or guessing.

---

## Usage Limit Tips (Claude Pro)

- **Interval:** 12 hours recommended (2 sessions/day, stays within weekly limit)
- **Session target:** one logical milestone unit per session (~4h of active work)
- **Recovery:** checkpointed RESUME.md means any interruption loses at most one sub-task

---

## Files in This Repo

```
agent-dev-loop/
├── README.md                    ← this file
├── METHODOLOGY.md               ← full methodology reference
├── install.sh                   ← installs slash command
├── commands/
│   └── agent-dev.md             ← Claude Code slash command
└── templates/
    ├── STATUS.md
    ├── RESUME.md
    ├── PLAN.md
    ├── DEVLOG.md
    ├── CHANGELOG.md
    └── SCHEDULED_TASK_PROMPT.md
```

---

## Origin

This methodology was developed while building **Skyflow** — an iOS app + Python backend powered by an autonomous AI development pipeline. The meta-observation: the process used to build Skyflow is identical to the process Skyflow uses internally to build user projects. This repo extracts that universal pattern.

---

## License

MIT — use freely, attribution appreciated.

---

*Built with Claude Code. Designed to run itself.*
