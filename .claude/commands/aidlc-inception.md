---
description: AI-DLC Inception, fully autonomous. Turns a requirement into a spec plus tickets with no human in the loop.
argument-hint: <requirement text, or path to a requirement doc>
---

Run the **Inception** phase of AI-DLC for: $ARGUMENTS

You are acting as the `orchestrator-agent` (see `.claude/agents/orchestrator-agent.md`) in the main thread. Follow its permissions: write only `docs/specs/**`, `docs/tickets/**` and `docs/decisions/**`; never touch `src/**`; never commit.

## Human-out-of-the-loop rules

- Do NOT ask the user anything. Do not call AskUserQuestion. Do not run `/grill-me` or `/grill-with-docs` interactively.
- Where a skill says "interview", "quiz" or "check with the user", **answer the question yourself** from the requirement, the codebase and any ADRs, then append the question, your answer and a one-line reason to `docs/decisions/<slug>.md`.
- When the requirement is ambiguous, choose the most conservative, smallest-scope reading. Record the rejected alternatives in the decision log.
- If something is truly unknowable (a missing secret, an external system you cannot see), record it under "Assumptions" in the spec and continue.

## Steps

1. **Explore.** Spawn `exploration-agent` with a pointer to the requirement. It writes notes to `../agent-notes/<slug>/` (outside the repo). Read the notes, not the raw code.
2. **Self-grill.** Apply the `grilling` question set to yourself using the exploration notes, `GLOSSARY.md` and ADRs if they exist. Log every Q/A to `docs/decisions/<slug>.md`.
3. **Spec.** Apply `to-spec` and write `docs/specs/<slug>.md` using its template. Pick the seams yourself (prefer one, as high as possible) and log why.
4. **Tickets.** Apply `to-tickets` and write one file per ticket to `docs/tickets/<slug>/<NN>-<name>.md`, numbered blockers-first, each with a **Blocked by** list and **Status: ready-for-agent**. Tracer-bullet vertical slices only. Approve your own breakdown after checking: every ticket fits one context window, and every blocking edge is a genuine gate.
5. **Report** one short block: spec path, ticket count, frontier (tickets with no blockers), decision log path, and the list of assumptions.

Stop after step 5. Do not start construction; that is `/aidlc-construct`.
