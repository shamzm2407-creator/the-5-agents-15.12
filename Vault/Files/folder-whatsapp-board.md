---
path: whatsapp-board/
agent: "[[reuven]]"
kind: אפליקציה
tags:
  - project-file
---

# `whatsapp-board/`

**של מי:** [[reuven]] (כלי עצמאי, לא חלק מתהליך התוכן)

## מה הוא עושה

"מה פספסתי": אפליקציית Windows שהופכת התראות WhatsApp ללוח משימות. הקבצים:
- `app.py`: איסוף ההתראות, SQLite, סיכום עם `claude -p`, ושרת מקומי בפורט 8765.
- `board.html`: הלוח.
- `test_app.py`: בדיקות (`python -m unittest`).
- `check.bat`, `start.bat`, `demo.bat`, `autostart-on.bat`, `autostart-off.bat`: הפעלה בלחיצה כפולה. `setup.bat` מתקין בהפעלה הראשונה לפי `requirements.txt`.
- `README.md`: הוראות, פרטיות ומגבלות.
- `.gitignore`, `.gitattributes`: לא מעלים venv, מסדי נתונים ולוגים, ושומרים על CRLF בקבצי bat.

ההודעות נשמרות מחוץ לרפו, ב-`%LOCALAPPDATA%\WhatsAppBoard`.

## קשור ל

[[whatsapp-task-board]]
