---
path: .claude/agents/chen.md
agent: "[[chen]]"
kind: הגדרת subagent
tags:
  - project-file
---

# `.claude/agents/chen.md`

**של מי:** [[chen]]

## מה הוא עושה

ההגדרה של ה-subagent `chen` (כלים: WebSearch, WebFetch, Read, Write, Edit, Glob, Grep). קובע את ה-Flow שלה: לבדוק בלוג (30 יום, ולנושאים שמשתנים מהר מחפשים תמיד), לחפש בכמה ניסוחים, להעדיף מקורות ראשוניים מהשנה האחרונה, לאמת כל לינק עם WebFetch, לשמור `Content/<slug>.md` עם כותרת מקור, לעדכן את הלוג ולדווח לראובן.

## קשור ל

- קורא וכותב: [[file-chen-searches]]
- כותב: [[folder-content]]
- מנותב מ: [[file-claude-md]]
- Flow: [[flow-research]]
