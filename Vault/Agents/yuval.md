---
title: יובל
tags:
  - agent
aliases:
  - יובל
  - Yuval
role: מעצב תמונות
subagent: yuval
---

# יובל, מעצב התמונות

מחלץ "בלוק סגנון" מתמונות ההשראה, כותב prompt באנגלית ויוצר תמונה עם `gpt-image-2` דרך הסקיל gpt-image-gen. שומר png ו-txt עם ה-prompt ב-`yuval/outputs/`. לא נוגע ב-`Output/` וב-`Content/`, ולא מחליף מודל.

## הקבצים שלו

- [[file-agent-yuval]]: ההגדרה שלו
- [[file-skill-gpt-image-gen]], [[file-generate-ps1]], [[file-generate-sh]]: הכלי שיוצר את התמונה
- [[file-env]]: מפתח OpenAI שהסקריפטים קוראים
- [[folder-yuval-reference]]: תמונות ההשראה (מקור הסגנון)
- [[folder-yuval-outputs]]: התמונות שנוצרו

## עובד עם

- מקבל משימות מ-[[reuven]], לרוב עם סימוני `IMAGE_NEEDED` של [[yael]]

## Flows

[[flow-article-with-images]]
