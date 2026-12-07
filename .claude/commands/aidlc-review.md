---
description: AI-DLC review loop, fully autonomous. Runs the Standards and Spec reviewers in parallel, then fixes findings until clean or out of budget.
argument-hint: <spec slug, e.g. user-login>
---

Review and fix the integration branch for spec: $ARGUMENTS

Branch under review: `integration/$ARGUMENTS` against `main`. You are acting as the `orchestrator-agent` in the main thread. Follow the `code-review` skill's two-axis model.

## Human-out-of-the-loop rules

- Do NOT ask the user anything. Never `git push`, never merge into `main`.
- Maximum **2 review-fix cycles**. If findings remain after cycle 2, stop and report them honestly; do not loop further and do not declare success.

## Cycle (repeat up to 2 times)

1. **Review in parallel.** In one message spawn both:
   - `reviewer-standards-agent` → `docs/reviews/standards-<date>.md`
   - `reviewer-spec-agent` → `docs/reviews/spec-<date>.md` (points at `docs/specs/$ARGUMENTS.md` and `docs/tickets/$ARGUMENTS/`)
2. **Read both reports.** If neither lists an actionable finding, the loop is done; skip to Report.
3. **Fix.** Spawn one fresh `fix-implementer-agent` in worktree `../worktrees/review-fix` on branch `review-fix`, with pointers to both review files only. It adds a test per fix and gets at most 5 build/test rounds.
4. **Merge the fixes.** Spawn a `merger-agent` for `review-fix` into `integration/$ARGUMENTS`. On conflict or failing build, count it against the cycle budget.
5. Start the next cycle with fresh reviewers (new date suffix or `-2`) so the second pass judges the fixed code.

## Report

One short block: cycles run, findings fixed, **findings still open** (with file links), final build/test state of `integration/$ARGUMENTS`, and the single next step for a human, which is to read the report and decide whether to open a PR into `main`.
