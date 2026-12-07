---
description: AI-DLC end to end, fully autonomous. Requirement in, reviewed integration branch out, no human in the loop.
argument-hint: <requirement text, or path to a requirement doc>
---

Run the whole AI-DLC pipeline for: $ARGUMENTS

Phases, each defined in its own command so they can also be run alone:

1. **Inception** → follow `.claude/commands/aidlc-inception.md` with the requirement above. Derive a short kebab-case `<slug>` from it and reuse that slug everywhere.
2. **Construction** → follow `.claude/commands/aidlc-construct.md` with `<slug>`.
3. **Review** → follow `.claude/commands/aidlc-review.md` with `<slug>`.

Read each command file and execute it as written, in order, in this main thread (you are the `orchestrator-agent`; subagents cannot spawn subagents, so orchestration stays here).

## Rules across phases

- Human is out of the loop: no questions, no approval gates. Every decision goes in `docs/decisions/<slug>.md`.
- Between phases, check the gate and do not continue past a failed one:
  - Inception → Construction: spec and at least one ticket exist.
  - Construction → Review: at least one ticket merged and `integration/<slug>` builds. If nothing merged, stop and report.
- Never `git push` and never merge into `main`. The pipeline ends at a reviewed `integration/<slug>` branch.
- Keep your own context lean: read reports and file pointers, not diffs or raw code.

## Final report

Short and honest: slug, spec path, tickets merged vs blocked, review findings fixed vs still open, build/test state, integration branch name, and links to `docs/decisions/<slug>.md`, `docs/blocked/` and `docs/reviews/`. State plainly anything that failed or was skipped.
