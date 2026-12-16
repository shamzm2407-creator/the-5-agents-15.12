---
path: .claude/skills/gpt-image-gen/SKILL.md
agent: "[[yuval]]"
kind: סקיל
tags:
  - project-file
---

# `.claude/skills/gpt-image-gen/SKILL.md`

**של מי:** [[yuval]]

## מה הוא עושה

מגדיר את הסקיל `gpt-image-gen`: מקבל prompt ונתיב פלט ויוצר PNG דרך `POST /v1/images/generations` של OpenAI, במודל `gpt-image-2` (אסור להחליף). ברירות מחדל: `1024x1024`, `quality: medium`. מסביר איך להריץ ב-PowerShell וב-bash, מה מודפס בהצלחה (`OK:`) ובכישלון (`ERROR:`), וטבלת שגיאות (401, 403, 400, 429). כל הרצה עולה כסף, ולכן לא מריצים שוב בלי סיבה.

## קשור ל

[[file-generate-ps1]] · [[file-generate-sh]] · [[file-env]] · [[file-agent-yuval]] · [[folder-yuval-outputs]]
