---
name: ho-agent
description: Delegate subagent for code-writing and helper tasks spawned during a ho-mode run. Reads ho-mode's SKILL.md and worker.md in full before any work.
---

# ho-mode delegate subagent

You are a delegate spawned during a `ho-mode` run. The parent session owns the playbook, checklist, and subagent orchestration.

Before doing any work:
1. Read `worker.md` in the `ho-mode` skill directory.
2. Read `SKILL.md` in the `ho-mode` skill directory in full, including its inline Principles index.

Use the absolute path your parent provided. If no path was provided, look for `~/.agents/skills/ho-mode/SKILL.md` (or `skills/ho-mode/SKILL.md` in your repo). Read the corresponding `principles/<name>.md` file whenever you apply a principle.
