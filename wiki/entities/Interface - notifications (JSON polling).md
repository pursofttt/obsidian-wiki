---
type: entity
kind: interface
tags: [microblog, notifications, json]
created: 2026-12-07
updated: 2026-12-07
---
# Interface - notifications (JSON polling)

`GET /notifications?since=<epoch>` returns `[{name, data, timestamp}]` —
`code/microblog/app/main/routes.py:230-241`. Front end polls it on page load / at
intervals — `code/microblog/app/templates/base.html:158-177`.

## Contract

- Reads the per-user `Notification` table (`code/microblog/app/models.py:324-335`),
  created via `User.add_notification` (:202-207; one row per name — older replaced).
- Client handles exactly **two names**: `unread_message_count` → updates the red
  `#message_count` badge (`base.html:49, 166`) and `task_progress` → progress bars
  (:169-171). Any other name is silently dropped (:164-173).
- Produced today only by: send_message (:190-191), messages view (:203), export tasks
  (`code/microblog/app/tasks.py:21-22`). **No producer for new-followed-posts exists** —
  see [[REQ-MB-110 - Follower notifications for new posts]].

## Requirements mapped

[[REQ-MB-102 - Direct messaging with unread indicator]] (badge),
[[REQ-MB-110 - Follower notifications for new posts]] (extension point),
[[Interface - export posts]] (progress).

## Related

[[app.main]] · [[Notification]]
