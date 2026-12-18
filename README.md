# hostack

A personal, harness-neutral engineering skill stack for AI coding agents (Antigravity, Claude Code, Codex, MiniMax Code / `mcode`, Cursor).

`hostack` combines:
- **Evidence-first verification, playbooks, and 24 engineering principles** adapted from [`cursor/plugins/pstack`](https://github.com/cursor/plugins/tree/main/pstack) (MIT), stripped of Cursor-only coupling.
- **Deep-module design, relentless grilling, vertical-slice TDD, and opt-in GitHub Issue planning** from [`mattpocock/skills`](https://github.com/mattpocock/skills) (MIT).
- **A declarative companion manifest** ([`stack.json`](./stack.json)) for external frontend, browser, and orchestration packs (`impeccable`, `orca`, `chrome-devtools-plugin`, `modern-web-guidance-plugin`).

## Architecture

```text
hostack/
├── principles/          # 24 plain .md engineering principles (not top-level skills)
├── agents/              # ho-agent.md, comment-sicko.md
├── skills/              # 43 invokable skills in two visibility tiers
│   ├── ho-mode/         # Tier 1 router + 22 playbooks (indexes ../../principles/)
│   └── ...              # 8 auto-discoverable + 35 explicit/routed skills
├── stack.json           # External companion packs
└── install.sh           # Symlinks skills/* into all detected agent dirs & prunes stale links
```

* **Principles live in [`principles/`](./principles/), not `skills/`** — zero catalog bloat across every harness (including harnesses that don't hide `disable-model-invocation: true`), while `ho-mode` and standalone skills share one canonical copy via `../../principles/<name>.md`.
* **Two visibility tiers inside `skills/`**:
  * **Auto-discoverable (8):** `ho-mode`, `grilling`, `tdd`, `diagnosing-bugs`, `codebase-design`, `domain-modeling`, `research`, `writing-for-agents` — always visible to the model so agents reach for them proactively.
  * **Explicit / routed (35, `disable-model-invocation: true`):** invoked via `/slash` command or triggered by `ho-mode` playbooks, keeping ambient prompt overhead near zero.

## Philosophy

1. **Prove it works by running it.** Never stop at "it compiles." Prefer runtime repros, adversarial diff checks (`interrogate`), and explicit `blast-radius` proofs.
2. **Local by default, GitHub Issues when work crosses sessions.** Use `grilling` + `ho-mode`'s `multi-phase-plan` locally for single-PR or 1-3 session work. Opt into `to-tickets` or `wayfinder` when an epic spans many sessions or parallel agents.
3. **Encode lessons in structure, not prose.** Turn recurring agent mistakes into types, lints, tests, or scripts (`correct`, `no-prose`, `setup-ts-deep-modules`).
4. **Keep the stack lean and harness-neutral.** No vendor-locked model slugs or proprietary automation loops.

## Quick Start

```bash
git clone https://github.com/Changhochien/hostack.git ~/Developer/hostack
cd ~/Developer/hostack
./install.sh
```

`./install.sh` symlinks all `hostack` skills into `~/.agents/skills`, automatically links into every detected agent directory (`~/.claude/skills`, `~/.codex/skills`, `~/.minimax/skills`), and prunes stale symlinks when skills are removed.

Options:
- `./install.sh --no-auto` — only link into `--target` (plus explicitly passed agent flags)
- `./install.sh --claude` / `--codex` / `--mcode` — explicitly enable an agent target
- `./install.sh --external` — install companion skill packs from `stack.json` via `npx skills`
- `./install.sh --target /custom/path` — override the primary target directory

## Skills by Category (43 total)

| Category | Skills |
| --- | --- |
| **Mode & Delegation (5)** | `ho-mode`, `figure-it-out`, `arena`, `show-me-your-work`, `handoff` |
| **Verification & Proof (8)** | `interrogate`, `blast-radius`, `benchmark-checklist`, `create-verification-skill`, `maintain-verification-skill`, `code-review`, `tdd`, `diagnosing-bugs` |
| **Formal Verification (3)** | `create-formal-verification-skill`, `maintain-formal-verification-skill`, `statechart` |
| **Design & Architecture (7)** | `grilling`, `architect`, `codebase-design`, `domain-modeling`, `improve-codebase-architecture`, `setup-ts-deep-modules`, `typescript-best-practices` |
| **Archaeology & Framing (8)** | `how`, `why`, `recall`, `ketchup`, `teach`, `research`, `sharpen`, `reframe` |
| **Anti-Slop & Writing (7)** | `correct`, `reflect`, `no-prose`, `no-comments`, `unslop`, `technical-writing`, `writing-for-agents` |
| **GitHub Epics & Ops (5)** | `to-tickets`, `wayfinder`, `wizard`, `setup-pre-commit`, `git-guardrails-claude-code` |

Plus **24 engineering principles** in [`principles/`](./principles/) (Core, Architecture, Verification, Delegation, Meta).

### Companion External Packs ([`stack.json`](./stack.json))
Managed separately from `hostack/skills/` so upstream updates stay clean:
- `pbakaus/impeccable` — frontend design & UX craft
- `stablyai/orca` — `orca-cli`, `orca-computer-use`, `orchestration`
- `vercel-labs/skills` — `find-skills`
- `chrome-devtools-plugin` & `modern-web-guidance-plugin` — browser debugging, a11y, CWV, modern web APIs

## License & Attribution

MIT License — see [`LICENSE`](./LICENSE) and [`NOTICE.md`](./NOTICE.md) for full upstream attribution to `cursor/plugins/pstack` and `mattpocock/skills`.
