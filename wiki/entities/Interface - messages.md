---
type: entity
kind: interface
tags: [microblog, web, messages]
created: 2026-12-07
updated: 2026-12-07
---
# Interface - messages

`GET /messages`, `@login_required` — `code/microblog/app/main/routes.py:199-216`.
Template `messages.html`.

## Contract

- On open: sets `last_message_read_time = now` and pushes
  `add_notification('unread_message_count', 0)` — :202-204, which is what clears the
  nav-bar badge ([[Interface - notifications (JSON polling)]]).
- Lists received `Message` rows newest-first, paginated at `POSTS_PER_PAGE`.
- No thread grouping, no delete, no email alert for new messages.

## Requirements mapped

[[REQ-MB-102 - Direct messaging with unread indicator]] — "until the recipient opens the
message list" is exactly this read-marker behavior.

## Related

[[app.main]] · [[Direct Message]] · [[Interface - send message]]
