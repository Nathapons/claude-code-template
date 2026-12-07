---
description: AI-DLC Construction, fully autonomous. Implements every ticket of a spec in parallel worktrees and merges them into the integration branch.
argument-hint: <spec slug, e.g. user-login>
---

Run the **Construction** phase of AI-DLC for spec: $ARGUMENTS

Inputs: `docs/specs/$ARGUMENTS.md` and `docs/tickets/$ARGUMENTS/*.md`. You are acting as the `orchestrator-agent` in the main thread. You dispatch the agents; you never edit `src/**` and never commit yourself. Follow the `implement-spec` skill's task-graph approach.

## Human-out-of-the-loop rules

- Do NOT ask the user anything. Decide, log to `docs/decisions/$ARGUMENTS.md`, continue.
- Never `git push`, never merge into `main`. The deliverable is the `integration/$ARGUMENTS` branch.
- A ticket that fails after its retry budget is **blocked, not fatal**: write `docs/blocked/$ARGUMENTS-<NN>.md` (what was tried, last error, branch name), mark its dependents blocked too, and keep working the rest of the graph.

## Steps

1. **Read the task graph.** Parse every ticket's "Blocked by". The **frontier** is every ticket whose blockers are all merged.
2. **Integration branch.** Create `integration/$ARGUMENTS` from `main` (check with `git branch`; reuse it if it exists).
3. **Dispatch the frontier.** For each ready ticket spawn a fresh `implementer-agent` in the background, each in its own worktree `../worktrees/<ticket-id>` on branch `ticket/<ticket-id>`. **Never more than 3 running at once.** Pass only context pointers: the spec path, the ticket path, the exploration notes path. Each implementer builds with `tdd`, gets at most 5 build/test rounds, and merges the integration tip into its branch before reporting done.
4. **Merge as they finish.** When an implementer reports done, spawn a fresh `merger-agent` for that branch (`--no-ff` into the integration branch, then build and test). Merge one branch at a time.
   - Merger returns a conflict: spawn a fresh `implementer-agent` on that ticket branch with the conflict report as a pointer and an instruction to rebase onto the integration tip and resolve it. Allow 2 such retries, then mark the ticket blocked.
   - Merger returns a build or test failure: same retry path.
5. **Recompute the frontier** after every merge and dispatch newly unblocked tickets, keeping the cap of 3.
6. **Finish** when every ticket is merged or blocked. The merger removes merged worktrees; remove any leftovers for blocked tickets only after recording their branch names in `docs/blocked/`.
7. **Report** one short block: integration branch, merged tickets, blocked tickets with paths to their blocked notes, decision log path.

Stop after step 7. Review is a separate command: `/aidlc-review $ARGUMENTS`.
