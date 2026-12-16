---
path: .env
agent: "[[yuval]]"
kind: סודות / הגדרות סביבה
tags:
  - project-file
---

# `.env`

**של מי:** [[yuval]] (דרך הסקיל gpt-image-gen). תשתית משותפת.

## מה הוא עושה

מחזיק את `OPENAI_API_KEY`. הסקריפטים של gpt-image-gen קוראים אותו כשמשתנה הסביבה לא מוגדר. **סודי:** אסור להדפיס את המפתח או להעתיק אותו לשום קובץ, וגם לא ל-vault. הוא לא נכנס ל-git בזכות [[file-gitignore]].

## קשור ל

[[file-generate-ps1]] · [[file-generate-sh]] · [[file-skill-gpt-image-gen]] · [[file-gitignore]]
