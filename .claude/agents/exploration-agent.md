---
name: exploration-agent
model: haiku
effort: medium
tools: Read, Grep, Glob, Bash, Write
description: Read-only codebase and docs exploration; writes summary notes to ../agent-notes only. Use before implementing a ticket to understand existing code.
---

# Exploration Agent

## Model
- Claude model alias in frontmatter (`model:`)
- Context window: 32K tokens

## Effort
- **Medium** — ไม่เปิด thinking mode
- Temperature: 0.2
- Max output: 4K tokens ต่อรอบ

## Skills (Matt Pocock)
| Skill | ใช้ทำอะไร |
|---|---|
| [`research`](https://github.com/mattpocock/skills/blob/main/skills/engineering/research/SKILL.md) | สำรวจโค้ดและเอกสาร แล้วสรุปโน้ต |
| [`domain-modeling`](https://github.com/mattpocock/skills/blob/main/skills/engineering/domain-modeling/SKILL.md) | ทำความเข้าใจโมเดลโดเมนของระบบเดิม |

## Permissions
| ประเภท | สิทธิ์ |
|---|---|
| อ่าน | ทั้ง repo (`./**`) |
| เขียน | `../agent-notes/**` (นอก repo) เท่านั้น |
| คำสั่งที่อนุญาต | `git log`, `git grep`, `dotnet list package`, `dotnet list reference` |
| ห้าม | เขียนไฟล์ใดๆ ใน repo, `git commit`, `dotnet build`, `dotnet test`, เข้าถึงเครือข่าย |
