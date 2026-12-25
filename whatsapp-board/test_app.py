import asyncio
import http.client
import json
import tempfile
import threading
import time
import types
import unittest
from datetime import date, datetime
from pathlib import Path
from unittest import mock

import app

REPLY = json.dumps({
    "tasks": [{"title": "לשלוח הצעה", "detail": "", "chat": "דנה", "due": "2026-12-27"},
              {"title": "מומצא", "chat": "שיחה שלא קיימת", "due": None},
              {"title": "בלי תאריך תקין", "chat": "דנה", "due": "מחר"}],
    "waiting": [{"chat": "דנה", "summary": "מחכה", "urgent": True, "draft": "היי"}],
    "groups": []}, ensure_ascii=False)


class Base(unittest.TestCase):
    def setUp(self):
        self.store = app.Store(":memory:")
        self.addCleanup(self.store.db.close)

    def add(self, chat="דנה", body="שלום", key="k1", at=None):
        return self.store.add_message(key, chat, body, at or time.time())


class Toasts(unittest.TestCase):
    def test_filter(self):
        self.assertEqual(app.parse_toast("WhatsApp", ["דנה", "שלום", "שורה"]), ("דנה", "שלום\nשורה"))
        self.assertEqual(app.parse_toast("Google Chrome", ["דנה", "שלום", "web.whatsapp.com"]), ("דנה", "שלום"))
        self.assertIsNone(app.parse_toast("Outlook", ["דנה", "שלום"]))
        self.assertIsNone(app.parse_toast("WhatsApp", ["WhatsApp"]))


    def test_read_toasts_skips_broken_notifications(self):
        def toast(binding, app_info):
            visual = types.SimpleNamespace(get_binding=lambda name: binding)
            return types.SimpleNamespace(id=1, creation_time=datetime.fromtimestamp(5), app_info=app_info,
                                         notification=types.SimpleNamespace(visual=visual))
        info = types.SimpleNamespace(display_info=types.SimpleNamespace(display_name="WhatsApp"))
        text = types.SimpleNamespace(get_text_elements=lambda: [types.SimpleNamespace(text="דנה")])

        class Listener:
            async def get_notifications_async(self, kinds):
                return [toast(text, info), toast(object(), info), toast(None, None)]
        fake = types.ModuleType("winrt.windows.ui.notifications")
        fake.KnownNotificationBindings = types.SimpleNamespace(toast_generic="ToastGeneric")
        fake.NotificationKinds = types.SimpleNamespace(TOAST=1)
        with mock.patch.dict("sys.modules", {"winrt.windows.ui.notifications": fake}):
            self.assertEqual(asyncio.run(app.read_toasts(Listener())),
                             [(1, 5.0, "WhatsApp", ["דנה"]), (1, 5.0, "", [])])


class FindClaude(unittest.TestCase):
    def test_finds_install_missing_from_path(self):
        with tempfile.TemporaryDirectory() as home, mock.patch("app.shutil.which", return_value=None), \
                mock.patch("app.Path.home", return_value=Path(home)):
            self.assertIsNone(app.find_claude())
            exe = Path(home, ".local/bin/claude.exe")
            exe.parent.mkdir(parents=True)
            exe.touch()
            self.assertEqual(app.find_claude(), str(exe))


class Storage(Base):
    def test_no_duplicates_even_after_cleanup(self):
        self.assertTrue(self.add())
        self.assertFalse(self.add())
        self.store.execute("DELETE FROM messages")
        self.assertFalse(self.add())

    def test_excluded_chat_is_never_stored_and_old_data_is_purged(self):
        self.add("משפחה: אבא")
        self.store.apply_summary(app.parse_result('{"tasks":[{"title":"x","chat":"משפחה: אבא"}]}', {"משפחה: אבא"}), [])
        self.store.save_settings({"excluded": ["משפחה", " "]})
        self.assertFalse(self.add("משפחה: אמא", key="k2"))
        for table in ("messages", "tasks"):
            self.assertEqual(self.store.query(f"SELECT * FROM {table}"), [])

    def test_cleanup_keeps_open_tasks(self):
        self.add(at=time.time() - 8 * 86400)
        self.store.execute("INSERT INTO tasks(title,created) VALUES('פתוח',0)")
        self.store.execute("INSERT INTO tasks(title,created,done_at) VALUES('ישן',0,1)")
        self.store.cleanup()
        self.assertEqual(self.store.query("SELECT * FROM messages"), [])
        self.assertEqual([t["title"] for t in self.store.query("SELECT title FROM tasks")], ["פתוח"])


class Summary(Base):
    def test_success(self):
        self.add()
        self.assertEqual(app.summarize(self.store, lambda p: "```json\n" + REPLY + "\n```"), 1)
        tasks = self.store.query("SELECT title, due FROM tasks ORDER BY id")
        self.assertEqual(tasks, [{"title": "לשלוח הצעה", "due": "2026-12-27"}, {"title": "בלי תאריך תקין", "due": None}])
        self.assertEqual(app.summarize(self.store, lambda p: self.fail("אין הודעות חדשות")), 0)

    def test_failure_keeps_messages_queued(self):
        self.add()
        with self.assertRaises(ValueError):
            app.summarize(self.store, lambda p: "מצטער")
        self.assertEqual(self.store.query("SELECT done FROM messages"), [{"done": 0}])

    def test_chat_excluded_while_claude_works(self):
        self.add()

        def ask(prompt):
            self.store.save_settings({"excluded": ["דנה"]})
            return REPLY
        app.summarize(self.store, ask)
        self.assertEqual(self.store.query("SELECT * FROM tasks") + self.store.query("SELECT * FROM cards"), [])

    def test_buckets(self):
        def b(due, done=None):
            return app.bucket({"due": due, "done_at": done}, date(2026, 12, 25))
        self.assertEqual([b("2026-12-20"), b("2026-12-25"), b("2027-01-01"), b("2027-01-02"), b(None), b(None, 1)],
                         ["today", "today", "week", "later", "later", "done"])


class Server(Base):
    def setUp(self):
        super().setUp()
        self.wake = threading.Event()
        self.server = app.make_server(self.store, app.new_status(), self.wake, 0)
        threading.Thread(target=self.server.serve_forever, daemon=True).start()
        self.addCleanup(self.server.server_close)
        self.addCleanup(self.server.shutdown)

    def call(self, method, path, body=None, **headers):
        c = http.client.HTTPConnection("127.0.0.1", self.server.server_address[1], timeout=5)
        c.request(method, path, body, headers)
        r = c.getresponse()
        data = r.read()
        c.close()
        return r.status, data

    def test_blocks_other_sites(self):
        self.assertEqual(self.call("GET", "/api/state", Host="evil.example")[0], 403)
        self.assertEqual(self.call("POST", "/api/summarize", "{}")[0], 403)
        self.assertFalse(self.wake.is_set())

    def test_deleted_message_does_not_come_back(self):
        self.add(key="k1")
        self.add(key="k2")
        self.assertEqual(self.call("POST", "/api/message/delete", '{"key":"k1"}', **{"X-Board": "1"})[0], 200)
        self.assertFalse(self.add(key="k1"))
        self.assertEqual(self.store.query("SELECT key FROM messages"), [{"key": "k2"}])

    def test_actions(self):
        h = {"X-Board": "1"}
        self.assertEqual(self.call("POST", "/api/summarize", "{}", **h)[0], 200)
        self.assertTrue(self.wake.is_set())
        self.assertEqual(self.call("POST", "/api/settings", '{"interval":7}', **h)[0], 400)
        self.assertEqual(self.call("POST", "/api/settings", '[]', **h)[0], 200)
        self.assertEqual(self.call("POST", "/api/task", '{}', **h)[0], 400)
        self.assertEqual(self.call("POST", "/api/settings", '{"interval":60}', **h)[0], 200)
        self.assertEqual(json.loads(self.call("GET", "/api/state")[1])["settings"]["interval"], 60)


if __name__ == "__main__":
    unittest.main()
