---
path: .claude/skills/gpt-image-gen/generate.ps1
agent: "[[yuval]]"
kind: סקריפט
tags:
  - project-file
---

# `.claude/skills/gpt-image-gen/generate.ps1`

**של מי:** [[yuval]] (הסקריפט הראשי ב-Windows)

## מה הוא עושה

סקריפט PowerShell 5.1 בלי תלויות. פרמטרים: `-Prompt`, `-Output`, `-Size`, `-Quality`. שלבים:
1. לוקח את המפתח ממשתנה הסביבה, ואם הוא חסר, מ-`.env`.
2. יוצר את תיקיית הפלט אם צריך.
3. שולח בקשה ל-OpenAI ומחלץ את הודעת השגיאה מה-API אם נכשל.
4. מפענח את `b64_json`, שומר ובודק שהקובץ קיים, לא ריק, ושה-header שלו PNG.
5. מדפיס `OK: <path> (<bytes> bytes)`.

## קשור ל

[[file-skill-gpt-image-gen]] · [[file-generate-sh]] (המקבילה ב-bash) · [[file-env]] · [[folder-yuval-outputs]]
