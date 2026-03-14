# {Project Name} — Development Plan

> Fill in milestones based on your project. Each milestone should be completable in 1-2 AI sessions (~4-8h).
> Keep milestone names short and specific. Quality gates define "done".

---

## Milestone Overview

```
M0  Infrastructure & Skeleton    [~4h]  → git + project scaffold + dev env
M1  {Core feature 1}             [~4h]  → {one sentence goal}
M2  {Core feature 2}             [~8h]  → {one sentence goal}
M3  {Core feature 3}             [~4h]  → {one sentence goal}
M4  {Integration/polish}         [~4h]  → {one sentence goal}
M5  Launch                       [~4h]  → ship
```

---

## M0 — Infrastructure & Skeleton

**Goal:** Working dev environment, bare project structure, git initialized.

- [ ] `git init` + `.gitignore`
- [ ] Project skeleton via CLI (see CLI commands below)
- [ ] Dev database / services setup
- [ ] Environment config (`.env.example`, config class)
- [ ] `README.md`
- [ ] First commit

**CLI commands for this project:**
```bash
# {fill in scaffolding commands}
# Example: uv init backend --python 3.12
# Example: xcodegen generate (after creating project.yml)
# Example: docker run -d --name db -p 5432:5432 postgres:16
```

**Quality gate:** `{command to verify skeleton works}` exits 0

---

## M1 — {Name}

**Goal:** {one sentence describing what this milestone delivers}

- [ ] {specific task — one file or function}
- [ ] {specific task}
- [ ] {specific task}
- [ ] Tests for the above (if applicable)

**Quality gate:** {what must be true before M1 is "done"}

---

## M2 — {Name}

**Goal:** {one sentence}

- [ ] {task}
- [ ] {task}
- [ ] {task}

**Quality gate:** {criterion}

---

## M3 — {Name}

**Goal:** {one sentence}

- [ ] {task}
- [ ] {task}

**Quality gate:** {criterion}

---

## M4 — {Integration / Polish}

**Goal:** {one sentence}

- [ ] {task}
- [ ] {task}
- [ ] End-to-end test / manual verification

**Quality gate:** Full user flow works end-to-end without errors

---

## M5 — Launch

**Goal:** Ship.

- [ ] Final cleanup (remove debug code, unused files)
- [ ] Documentation updated (README, API docs if applicable)
- [ ] {platform-specific: App Store submission / npm publish / Docker push / Vercel deploy}
- [ ] Git tag: `v1.0.0`

**Quality gate:** Product is publicly available / deployed

---

## Architecture Decisions (fill in, mark as FINAL once decided)

| Decision | Choice | Status |
|----------|--------|--------|
| Language/runtime | {e.g. Python 3.12} | FINAL |
| Framework | {e.g. FastAPI} | FINAL |
| Database | {e.g. MongoDB} | FINAL |
| Auth | {e.g. JWT} | FINAL |
| Deployment | {e.g. Vercel} | FINAL |

> Mark decisions FINAL to prevent the AI from revisiting them each session.
> Only reopen via explicit BLOCKER if something fundamental must change.
