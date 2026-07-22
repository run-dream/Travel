## Agent skills

### Issue tracker

Issues live as markdown files under `.scratch/<feature>/`. See `docs/agents/issue-tracker.md`.

### Triage labels

Five canonical triage roles with default label strings. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context layout: `CONTEXT.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.

### Cursor Cloud

Cursor Cloud agents read `AGENTS.md` and `.cursor/environment.json`. Project skills are mirrored to `.cursor/skills/` from `.claude/skills/` via `scripts/sync-cursor-skills.sh`.
