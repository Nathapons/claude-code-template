## Agent skills

- Issues and specs: read `docs/agents/issue-tracker.md` before creating, fetching or triaging them.
- Triage roles: read `docs/agents/triage-labels.md` before applying a label.
- Domain language and ADRs: read `docs/agents/domain.md` before exploring unfamiliar code.

## Subagents

- When a slash command or skill names agents (for example `orchestrator-agent`, `implementer-agent`, `reviewer-*-agent`), spawn each one as a subagent teammate with the Agent tool. Do not do that agent's work inline in the main session.
- Use the agent type the command names. Fall back to `general-purpose` only if that type does not exist.
- Spawn independent agents in parallel in one response.
