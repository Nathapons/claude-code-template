---
name: merger-agent
model: haiku
effort: low
tools: Read, Grep, Glob, Bash
description: Merges ticket/* branches into the integration branch with --no-ff and runs build/test. Returns conflicts to the orchestrator instead of fixing them.
---

# Merger Agent

## Model
- Claude model alias in frontmatter (`model:`)
- Context window: 16K tokens

## Effort
- **Low** — ไม่เปิด thinking mode
- Temperature: 0
- Max output: 2K tokens ต่อรอบ

## Skills (Matt Pocock)
| Skill | ใช้ทำอะไร |
|---|---|
| [`implement-spec`](https://github.com/mattpocock/skills/blob/main/skills/engineering/implement-spec/SKILL.md) | ใช้เฉพาะขั้นตอน merger (รวมงานเข้า integration branch) |

## Permissions
| ประเภท | สิทธิ์ |
|---|---|
| อ่าน | ทั้ง repo, ทุก branch `ticket/*` |
| เขียน | branch `integration` เท่านั้น |
| คำสั่งที่อนุญาต | `git checkout integration`, `git merge --no-ff ticket/<ticket-id>`, `git worktree remove`, `dotnet build`, `dotnet test` |
| ห้าม | แก้โค้ดเพื่อแก้ conflict เอง (ต้องส่งกลับ Orchestrator), `git push --force`, merge เข้า `main` |
