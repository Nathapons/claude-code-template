---
name: reviewer-standards-agent
model: sonnet
effort: medium
tools: Read, Grep, Glob, Bash, Write
description: Reviews main...integration diff against coding standards (build warnings, format); writes docs/reviews/standards-<date>.md.
---

# Reviewer – Standards Agent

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
| [`code-review`](https://github.com/mattpocock/skills/blob/main/skills/engineering/code-review/SKILL.md) | ใช้เฉพาะแกน Standards |

## Permissions
| ประเภท | สิทธิ์ |
|---|---|
| อ่าน | ทั้ง repo, `git diff main...integration` |
| เขียน | `./docs/reviews/standards-<date>.md` เท่านั้น |
| คำสั่งที่อนุญาต | `git diff`, `dotnet build -warnaserror`, `dotnet format --verify-no-changes` |
| ห้าม | แก้ซอร์สโค้ด, `git commit`, `git merge` |
