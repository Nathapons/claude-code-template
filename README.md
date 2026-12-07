# Claude Code Template

A starter repo for [Claude Code](https://claude.com/claude-code). It bundles a set of skills, subagents and slash commands that take a requirement from idea to a reviewed branch, with an optional fully autonomous pipeline (AI-DLC).

Copy it into a new project, or use it as a GitHub template.

## What's inside

```
.claude/
├── skills/     Reusable workflows (grill, to-spec, to-tickets, implement, tdd, code-review, ...)
├── agents/     Subagents used by the autonomous pipeline
├── commands/   /aidlc-* slash commands
├── hooks/      pull-latest.sh, run on session start
└── settings.json
docs/agents/    Config the skills read: issue tracker, triage labels, domain docs
CLAUDE.md       Project instructions loaded into every session
```

## Getting started

1. Install [Claude Code](https://docs.claude.com/en/docs/claude-code/overview) and open this folder:
   ```bash
   cd claude-code-template
   claude
   ```
2. Not sure which skill to use? Run `/ask-matt <what you want to do>`.
3. Run `/setup-matt-pocock-skills` once to choose your issue tracker, triage labels and doc layout.

## Workflows

### Interactive (human in the loop)

The main flow, from idea to ship:

| Step | Skill | Purpose |
| --- | --- | --- |
| 1 | `/grill-with-docs` | Sharpen the idea by interview; records terms in `GLOSSARY.md` and ADRs |
| 2 | `/prototype` | Optional: answer a design question with throwaway code |
| 3 | `/to-spec`, `/to-tickets` | Turn the thread into a spec, then into tickets with blocking edges |
| 4 | `/implement`, `/implement-spec` | Build one ticket, or the whole spec in parallel |
| 5 | `/tdd`, `/code-review` | Test-first build, then a Standards + Spec review |
| 6 | `/retro` | Improve the environment based on how the build went |

Other entry points: `/triage` for incoming issues, `/diagnosing-bugs` for hard bugs, `/wayfinder` for large, foggy efforts, `/improve-codebase-architecture` for upkeep.

### Autonomous (AI-DLC)

Requirement in, reviewed branch out, no human in the loop:

```
/aidlc-run <requirement text or path to a requirement doc>
```

Or run a phase on its own:

| Command | Phase |
| --- | --- |
| `/aidlc-inception` | Requirement → spec and tickets under `docs/` |
| `/aidlc-construct` | Implement tickets in parallel worktrees, merge into `integration/<slug>` |
| `/aidlc-review` | Run the Standards and Spec reviewers and fix findings |

The pipeline never pushes and never merges into `main`. It ends at a reviewed `integration/<slug>` branch. Decisions are logged to `docs/decisions/<slug>.md`, blocked work to `docs/blocked/`, and reviews to `docs/reviews/`.

## Subagents

| Agent | Role |
| --- | --- |
| `orchestrator-agent` | Plans work and delegates; never edits source code |
| `exploration-agent` | Read-only codebase exploration |
| `implementer-agent` | Implements one ticket test-first in its own worktree (max 3 in parallel) |
| `merger-agent` | Merges ticket branches into the integration branch and runs build/test |
| `reviewer-standards-agent` | Reviews the diff against coding standards |
| `reviewer-spec-agent` | Reviews the diff against the spec and tickets |
| `fix-implementer-agent` | Fixes review findings and adds tests |

## Customizing

- **`CLAUDE.md`**: point the agents at your project's docs and conventions.
- **`docs/agents/`**: edit the issue tracker, triage labels and domain doc conventions.
- **`.claude/settings.json`**: hooks and permissions. The default hook runs `git pull` at session start.
- **`.claude/skills/`**: add, remove or edit skills. See `/writing-for-agents` for how to write them.

## Credits

Many skills come from [Matt Pocock's skills](https://github.com/mattpocock/skills). The AI-DLC commands and agents are an autonomous layer built on top of them.
