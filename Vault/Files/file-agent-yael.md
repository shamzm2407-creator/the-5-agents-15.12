---
path: .claude/agents/yael.md
agent: "[[yael]]"
kind: הגדרת subagent
tags:
  - project-file
---

# `.claude/agents/yael.md`

**של מי:** [[yael]]

## מה הוא עושה

ההגדרה של ה-subagent `yael` (כלים: Read, Write, Edit, Glob, Grep). קובע את ה-Flow שלה: למשוך מאמר מ-Content, לקרוא את מדריך הסגנון והדוגמאות, לשכתב ולסמן `IMAGE_NEEDED`, לשמור MD ו-HTML ב-Output ולהחזיר סיכום. כולל כללים: להסיר CTAs ולינקים קידומיים, ולא להמציא עובדות. מגדיר גם עיצוב HTML (RTL, כותרות חומות `#7a4a24`, מצב כהה).

## קשור ל

- קורא: [[file-yael-style-guide]], [[folder-yael-reference]], [[folder-content]]
- כותב: [[folder-output]], [[file-output-maamar-md]], [[file-output-maamar-html]]
- מנותב מ: [[file-claude-md]]
- Flows: [[flow-research]], [[flow-article-with-images]]
