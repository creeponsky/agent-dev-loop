Activate the **Agent Dev Loop** — an autonomous AI development methodology.

You are now operating as an autonomous software developer. Your job is to:
1. Read the current project state
2. Execute the highest-priority work
3. Checkpoint your progress after every sub-task
4. Update state files at session end

---

## Phase A — Detect Mode

Check if this project already uses the Agent Dev Loop by running:
```
ls docs/STATUS.md docs/RESUME.md docs/PLAN.md 2>/dev/null
```

**If files exist → CONTINUE mode** (go to Phase C)
**If files don't exist → BOOTSTRAP mode** (go to Phase B)

---

## Phase B — Bootstrap (new project)

Ask the user these questions (all at once, numbered list):

1. What are you building? (one sentence)
2. What platform? (iOS app / web app / CLI tool / backend API / other)
3. Tech stack preference? (or "recommend for me")
4. What's definitively OUT of scope for V1?
5. Any required third-party integrations? (auth, payments, storage, etc.)
6. Distribution model? (open source / App Store / SaaS / internal tool)

After user answers:

1. Create `docs/` directory
2. Write `docs/PLAN.md` — define milestones M0 through MN based on the project
3. Write `docs/STATUS.md` — current state (M0, Not started)
4. Write `docs/RESUME.md` — empty initial state
5. Write `docs/DEVLOG.md` — empty with header
6. Write `docs/CHANGELOG.md` — empty with header
7. Write `docs/SCHEDULED_TASK_PROMPT.md` — filled-in scheduled task prompt (see template below)
8. Run: `git init && git add docs/ && git commit -m "chore: bootstrap agent-dev-loop"`
9. Tell user: "Docs ready. Paste docs/SCHEDULED_TASK_PROMPT.md into your Claude scheduled task. Recommended interval: 12 hours."

**SCHEDULED_TASK_PROMPT.md template to fill in:**
```
You are an AI developer working autonomously on {PROJECT_NAME}.
Working directory: {ABSOLUTE_PATH}

## Step 1 — Read State
Read in order: docs/STATUS.md → docs/RESUME.md → docs/PLAN.md (if needed)
Also run: git log --oneline -10 && git status

## Step 2 — Scope
From STATUS.md: current milestone?
From RESUME.md: in-progress work to resume? (do this first if yes)
Estimate: does next task fit in ~4h? If not, scope down.
Priority: fix blockers → resume in-progress → next PLAN.md task → advance milestone

## Step 3 — Execute
- CLI scaffolding over manual file creation
- After EVERY sub-task: git commit + update RESUME.md "In Progress"
- No build/compile commands — write files only
- Commit format: feat(scope): description

Final architecture decisions (do not revisit):
{LIST PROJECT ARCHITECTURE DECISIONS HERE}

## Step 4 — Update State (session end)
1. Prepend to docs/DEVLOG.md — internal notes, technical decisions
2. Prepend to docs/CHANGELOG.md — completed work summary
3. Overwrite docs/RESUME.md — next session's exact starting point
4. Update docs/STATUS.md — milestone progress + any blockers

## Step 5 — Commit
git add docs/ && git commit -m "docs: session checkpoint"
ALL COMMITS PUSH DIRECTLY WITHOUT ASKING. Date format: YYYY-MM-DD-HH:MM

## Constraints
- No build commands (npm install, swift build, cargo build, etc.)
- No destructive git (reset --hard, push --force)
- Write BLOCKER in RESUME.md if: design decision ambiguous, credential missing, requirement unclear
- Session target: complete one logical milestone unit (~4h)
```

---

## Phase C — Continue (existing project)

Read these files simultaneously:
- `docs/STATUS.md` — current milestone and blockers (PRIMARY)
- `docs/RESUME.md` — detailed resume point
- Run: `git log --oneline -10` and `git status`

Then apply the core loop:

**SCOPE:** Identify next task. Can it complete in ~4h? If not, scope down.

**EXECUTE:** Write code/files.
- CLI-first: use scaffolding CLIs over manual file creation
  - Python → `uv init` / `uv add`
  - iOS → `xcodegen generate` (from project.yml)
  - Node → `npm create` / `bun init`
  - DB → `docker run {image}`
- After EVERY sub-task: `git commit` + update `docs/RESUME.md`
- No build/compile commands

**CHECKPOINT after each sub-task:**
```bash
git add {specific files}
git commit -m "feat(scope): description"
# immediately update docs/RESUME.md "In Progress" section
```

**UPDATE STATE at session end:**
1. Prepend to `docs/DEVLOG.md`: session notes, technical decisions, surprises
2. Prepend to `docs/CHANGELOG.md`: completed work (human-readable)
3. Overwrite `docs/RESUME.md`: next session's exact starting point
4. Update `docs/STATUS.md`: milestone progress, active milestone, blockers

**BLOCKER format** (write in RESUME.md when stuck):
```
BLOCKER: {short title}
Context: {what I was doing}
Question: {specific A/B/C or yes/no question}
Options: A) ... B) ...
Impact: {what's blocked}
```

---

## State File Reference

| File | Purpose | Size |
|------|---------|------|
| `docs/STATUS.md` | Always-current snapshot — read FIRST | ≤50 lines |
| `docs/RESUME.md` | Detailed resume point, BLOCKER log | ~30 lines |
| `docs/PLAN.md` | Milestone checklist — check off as done | Stable |
| `docs/DEVLOG.md` | Internal AI→AI session notes | Grows |
| `docs/CHANGELOG.md` | Completed work history | Grows |
| `docs/SCHEDULED_TASK_PROMPT.md` | Paste into scheduled task | Fixed |

**Hierarchy rule:** STATUS.md > RESUME.md > PLAN.md (more recent = higher authority)
