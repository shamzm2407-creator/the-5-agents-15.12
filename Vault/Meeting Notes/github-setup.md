---
title: חיבור ל-GitHub
tags:
  - meeting-notes
  - infra
---

# חיבור ל-GitHub

## Overview

הפרויקט מנוהל ב-git ומועלה לרפו https://github.com/shamzm2407-creator/the-5-agents-15.12 (ציבורי, ענף `main`). gh ו-Git הותקנו דרך winget, וההתחברות היא לחשבון `shamzm2407-creator` ב-HTTPS. זהות ה-commit מוגדרת ברמת הרפו בלבד, עם כתובת noreply של GitHub, כדי שהמייל הפרטי לא יופיע ברפו הציבורי.

## Open Questions

- האם להפוך את הרפו לפרטי? כרגע כל אחד יכול לראות את התוכן.
- `gh` לא נמצא ב-PATH של לשוניות טרמינל ישנות; בלשונית חדשה הוא אמור להיות זמין. אם לא, אפשר להריץ `& "C:\Program Files\GitHub CLI\gh.exe"`.

## Session Log

### 2026-12-16 [done]
- הותקנו GitHub CLI 2.106.1 ו-Git (`winget --source winget`, כי מקור msstore עצר על אישור תנאים).
- ההתחברות הראשונה נכשלה (`access_denied`); בניסיון השני עם `--web` היא הצליחה.
- [[file-gitignore]] הורחב: `.env.*`, `.claude/settings.local.json`, `.obsidian/workspace*.json`.
- `git init`, נסרקו הקבצים לפני ה-commit ולא נמצאו מפתחות, נעשה commit ראשון והוא הועלה ל-`origin/main`. וידאתי ש-`.env` לא נמצא ב-GitHub.
