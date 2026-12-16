---
name: gpt-image-gen
description: Generate an image from a text prompt with the OpenAI Images API (model gpt-image-2) and save it as a PNG at a given path. Use whenever an agent (mainly yuval) needs to create an image file. Input - a prompt and an output path.
---

# gpt-image-gen

מקבל **prompt** ו**נתיב פלט** (`.png`), שולח ל-OpenAI Images API ושומר את התמונה בנתיב.

## הגדרות קבועות
- **מודל: `gpt-image-2`** (יצא ב-21 באפריל 2026). **אסור להחליף אותו** במודל אחר, גם אם הוא לא מוכר לך. אם יש שגיאה, הבעיה במפתח או בפרמטרים, לא בשם המודל.
- endpoint: `POST https://api.openai.com/v1/images/generations`
- ברירות מחדל: `size: 1024x1024`, `quality: medium`, `output_format: png`.
- המפתח: משתנה הסביבה `OPENAI_API_KEY`, ואם הוא לא מוגדר, הסקריפטים קוראים אותו מ-`.env` בשורש הפרויקט. אל תדפיס את המפתח ואל תכתוב אותו לשום קובץ.

## איך מריצים (מתוך שורש הפרויקט)

**Windows / PowerShell (ראשי, בלי תלויות):**
```powershell
powershell -ExecutionPolicy Bypass -File .claude/skills/gpt-image-gen/generate.ps1 -Prompt "<the prompt>" -Output "yuval/outputs/<name>.png"
```
פרמטרים אופציונליים: `-Size 1536x1024`, `-Quality high`.

**bash (Git Bash / Mac / Linux):**
```bash
bash .claude/skills/gpt-image-gen/generate.sh "<the prompt>" yuval/outputs/<name>.png [size] [quality]
```
משתמש ב-curl + jq, ואם jq לא מותקן, ב-Python ל-JSON ול-decode.

## תוצאה
- הצלחה: שורה `OK: <full path> (<bytes> bytes)` וקוד יציאה 0. הסקריפט כבר בודק שהקובץ קיים, לא ריק ו-PNG תקין.
- כישלון: שורה `ERROR: ...` עם הודעת ה-API כמו שהיא, וקוד יציאה 1. דווח את ההודעה כמו שהיא.

## שגיאות נפוצות
| הודעה | משמעות |
|-------|---------|
| `OPENAI_API_KEY is empty` | צריך להדביק מפתח ב-`.env` |
| HTTP 401 | מפתח שגוי או לא פעיל |
| HTTP 403 | לארגון אין גישה למודל (אימות ארגון ב-OpenAI). לא מחליפים מודל |
| HTTP 400 | פרמטר לא תקין (size, quality) או prompt שנחסם |
| HTTP 429 | מכסה או קרדיט נגמרו |

## עלות
כל הרצה מחויבת בחשבון OpenAI. לא להריץ שוב "ליתר ביטחון": ניסיון חוזר רק אחרי שתיקנת סיבה ברורה.
