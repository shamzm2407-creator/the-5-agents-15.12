---
title: "Flow: מאמר עם תמונות"
tags:
  - flow
---

# Flow: מאמר עם תמונות

1. **[[yael]]** משכתבת ומסמנת `{{IMAGE_NEEDED: "..."}}` ב-MD וב-HTML.
2. **[[reuven]]** אוסף את הסימונים. אם אין ונתבקשו תמונות, מנסח לפחות תמונת פתיחה.
3. **[[yuval]]** מופעל פעם אחת עם כל הסימונים (סגנון אחיד), שמות `<article>-01.png`... ב-[[folder-yuval-outputs]].
4. **שילוב:** ראובן מעתיק ל-`Output/images/` ומחליף כל סימון: `![...](images/...)` ב-MD, `<figure>` ב-HTML + CSS ל-figure.
5. **שמירה ובדיקה:** הגרסה הסופית מחליפה את הטיוטה ב-[[folder-output]]. Grep מוודא שלא נשאר `{{IMAGE_NEEDED`. סימון שנכשל נשאר ומדווח.
6. **דיווח:** קבצים, תמונות, reference ששימשו, כשלים.

קשור: [[file-claude-md]], [[file-agent-yuval]], [[file-skill-gpt-image-gen]], [[file-output-maamar-md]], [[file-output-maamar-html]]
