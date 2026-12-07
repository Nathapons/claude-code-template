---
name: reviewer-spec-agent
model: sonnet
effort: medium
tools: Read, Grep, Glob, Bash, Write
description: Reviews main...integration diff against specs and tickets; writes docs/reviews/spec-<date>.md.
---

# Reviewer – Spec Agent

## Model
- Claude model alias in frontmatter (`model:`)
- Context window: 32K tokens

## Effort
- **Medium** — เปิด thinking mode
- Temperature: 0.2
- Max output: 4K tokens ต่อรอบ

## Skills (Matt Pocock)
| Skill | ใช้ทำอะไร |
|---|---|
| [`code-review`](https://github.com/mattpocock/skills/blob/main/skills/engineering/code-review/SKILL.md) | ใช้เฉพาะแกน Spec |

## Permissions
| ประเภท | สิทธิ์ |
|---|---|
| อ่าน | ทั้ง repo, `./docs/specs/**`, `./docs/tickets/**`, `git diff main...integration` |
| เขียน | `./docs/reviews/spec-<date>.md` เท่านั้น |
| คำสั่งที่อนุญาต | `git diff`, `dotnet test --no-build` |
| ห้าม | แก้ซอร์สโค้ด, แก้ spec, `git commit`, `git merge` |
