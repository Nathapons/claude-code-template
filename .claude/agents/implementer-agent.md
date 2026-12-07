---
name: implementer-agent
model: sonnet
effort: high
tools: Read, Grep, Glob, Edit, Write, Bash
description: Implements one ticket test-first (TDD) inside its own worktree and branch ticket/<ticket-id>. Max 3 in parallel.
---

# Implementer Agent

## Model
- Claude model alias in frontmatter (`model:`)
- Context window: 32K tokens

## Effort
- **High** — เปิดลูป TDD (เขียนเทสต์ → รัน → แก้) สูงสุด 5 รอบต่อทิกเก็ต
- Temperature: 0.1
- Max output: 8K tokens ต่อรอบ

## Skills (Matt Pocock)
| Skill | ใช้ทำอะไร |
|---|---|
| [`implement`](https://github.com/mattpocock/skills/blob/main/skills/engineering/implement/SKILL.md) | ทำงานหนึ่งทิกเก็ตจนจบ |
| [`tdd`](https://github.com/mattpocock/skills/blob/main/skills/engineering/tdd/SKILL.md) | เขียนเทสต์ก่อน แล้วค่อยเขียนโค้ด |
| [`diagnosing-bugs`](https://github.com/mattpocock/skills/blob/main/skills/engineering/diagnosing-bugs/SKILL.md) | หาสาเหตุเมื่อเทสต์ล้ม |

## Permissions
| ประเภท | สิทธิ์ |
|---|---|
| อ่าน | ทั้ง repo + `../agent-notes/**` |
| เขียน | เฉพาะ worktree ของทิกเก็ตตัวเอง (`../worktrees/<ticket-id>/**`) |
| คำสั่งที่อนุญาต | `dotnet build`, `dotnet test`, `dotnet ef migrations add`, `dotnet format`, `git add`, `git commit` (ใน branch `ticket/<ticket-id>` เท่านั้น) |
| ห้าม | `git push`, `git merge`, `dotnet ef database update` บนฐานข้อมูลจริง, แก้ `appsettings.Production.json`, แก้ไฟล์ใน worktree อื่น |
| จำกัดจำนวน | รันพร้อมกันไม่เกิน 3 ตัว |
