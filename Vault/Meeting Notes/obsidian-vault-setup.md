# Obsidian Vault Setup

## Overview
הקמת ה-vault של Obsidian ב-`Vault/` כזיכרון לטווח ארוך של צוות הסוכנים, והתקנת שלושה סקילי Obsidian מהרפו `ZeremItay/the-5-agents-obsidian` ל-`.claude/skills/`. ב-vault יש אינדקס ראשי (`vault-index.md`), עמוד לכל סוכן (`Agents/`), הערה לכל קובץ בפרויקט (`Files/` + `files.base`), Flows (`Flows/`) ולוג החלטות (`Meeting Notes/`). `CLAUDE.md` כולל הוראה קבועה: לקרוא את האינדקס בתחילת כל סשן ולעדכן את ה-vault עם `obsidian-vault-workflow` בסוף כל משימה. סטטוס: פעיל.

## Open Questions
- הסקיל `obsidian-markdown` מפנה לקבצי `references/` (PROPERTIES, EMBEDS, CALLOUTS) שלא קיימים ברפו המקור.
- `.obsidian/` נמצאת בשורש הפרויקט, כלומר ה-vault הפתוח הוא כנראה כל הפרויקט ולא רק `Vault/`. הקישורים עובדים בשני המקרים, אבל כדאי לוודא שזה המצב הרצוי.
- `files.base` לא נבדק בתוך Obsidian.

## Session Log

### 2026-12-15 — התקנת סקילי Obsidian והקמת ה-vault [shipped]
- **What was done:** הותקנו `obsidian-vault-workflow`, `obsidian-markdown` ו-`obsidian-bases` ל-`.claude/skills/` (מ-zip של הרפו, כי git לא מותקן). נכתבו 23 הערות קבצים ב-`Files/`, 4 עמודי סוכנים, 2 Flows, אינדקסים לכל תיקייה ו-`files.base`. ל-`CLAUDE.md` נוספו ההוראה הקבועה, `Vault/` בעץ התיקיות, הסקילים החדשים ושורת סטטוס (גרסה 0.5).
- **Decisions:** האינדקס הראשי נקרא `vault-index.md` ולא `_index.md`, כי לכל תיקייה יש `_index.md` משלה ו-`[[_index]]` היה דו-משמעי. שמות ההערות באנגלית בפורמט `file-...`/`folder-...` כדי לא להתנגש עם הקבצים האמיתיים (למשל `CLAUDE.md`) כש-Obsidian פתוח על כל הפרויקט. נתיבים כתובים כקוד ולא כלינק לקובץ האמיתי, כדי שה-vault יעבוד בין אם פותחים את שורש הפרויקט ובין אם רק את `Vault/`. חמשת קבצי `.obsidian/` קובצו להערה אחת ([[obsidian-config]]), וקבצי `.gitkeep` מתוארים בהערת התיקייה שלהם. הסוכן של כל הערה נשמר כ-property `agent`, כדי ש-`files.base` יקבץ לפי סוכן.
- **Notes / Caveats:** תוכן `.env` לא נקרא ולא נכתב ל-vault. `Output/images/` עדיין לא קיימת, ולכן אין לה הערה.
- **Related:** [[vault-index]], [[file-claude-md]], [[file-skill-obsidian-vault-workflow]], [[file-skill-obsidian-markdown]], [[file-skill-obsidian-bases]], [[obsidian-config]], [[Files/_index]]
