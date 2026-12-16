---
path: .claude/agents/yuval.md
agent: "[[yuval]]"
kind: הגדרת subagent
tags:
  - project-file
---

# `.claude/agents/yuval.md`

**של מי:** [[yuval]]

## מה הוא עושה

ההגדרה של ה-subagent `yuval` (כלים: Read, Write, Glob, Bash, PowerShell, Skill). קובע את ה-Flow שלו: לחלץ בלוק סגנון מ-`yuval/reference/` (ואם אין, יש בלוק ברירת מחדל), לכתוב prompt באנגלית, ליצור תמונה עם הסקיל gpt-image-gen, לבדוק את הקובץ, לשמור txt עם ה-prompt ולדווח. אסור לו להחליף את המודל `gpt-image-2`.

## קשור ל

- משתמש ב: [[file-skill-gpt-image-gen]], [[file-generate-ps1]], [[file-generate-sh]]
- קורא: [[folder-yuval-reference]]
- כותב: [[folder-yuval-outputs]]
- מנותב מ: [[file-claude-md]]
- Flow: [[flow-article-with-images]]
