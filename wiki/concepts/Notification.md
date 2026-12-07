---
type: concept
kind: term
tags: [vocabulary, notifications]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# Notification

In-app signal pushed to the browser via polling. The doc uses "notified" loosely; the
code's Notification is a small named-payload queue.

## Wording

**Request wording**
- "notified", "promptly notified" (MB-110), "alert", "badge", "unread-count indicator"
  (MB-102, §3)

**Code wording**
- `Notification` model (name, payload_json, per-user) —
  `code/microblog/app/models.py:324-335`
- Producer: `User.add_notification` (replaces same-name row) — models.py:202-207
- Delivery: `GET /notifications?since=` JSON —
  `code/microblog/app/main/routes.py:230-241`; JS poll + handlers in
  `code/microblog/app/templates/base.html:158-177`
- Existing names: `unread_message_count` (badge, base.html:49,166), `task_progress`
  (export progress, base.html:169-171)

## Notes

No push/email path for follow events, and no unknown-notification handling — new names
are silently ignored by the client (base.html:164 switch). "Promptly" and delivery
channel in MB-110 are undefined — see [[REQ-MB-110 - Follower notifications for new posts]].

## Related

[[Interface - notifications (JSON polling)]] · [[Direct Message]] ·
[[REQ-MB-110 - Follower notifications for new posts]]
