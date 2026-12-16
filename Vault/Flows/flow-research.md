---
title: "Flow: מחקר (+ שכתוב)"
tags:
  - flow
---

# Flow: מחקר (+ שכתוב)

```mermaid
graph LR
    U[בקשה] --> R[ראובן]
    R --> C[חן]
    C -->|כבר חופש ב-30 יום| R
    C -->|Content/slug.md| R
    R -->|רק חיפוש| U
    R -->|חיפוש + שכתוב| Y[יעל]
    Y -->|IMAGE_NEEDED| V[יובל]
    V --> R
    R -->|Output/| U
```

1. [[reuven]] מפעיל את [[chen]] עם הנושא.
2. אם הנושא חופש ב-30 הימים האחרונים (לפי [[file-chen-searches]]): ראובן מדווח ושואל אם לחפש מחדש ("חפש בכל זאת").
3. **רק חיפוש:** מחזירים שם קובץ ב-[[folder-content]], תיאור ולינק.
4. **חיפוש + שכתוב:** ממשיכים בלי לעצור: [[yael]] על הקובץ, ואם יש סימונים, [[flow-article-with-images]] משלב 3.
5. דיווח: קבצי [[folder-output]], לינק המקור, תמונות, כשלים.

קשור: [[file-claude-md]], [[file-agent-chen]], [[file-agent-yael]]
