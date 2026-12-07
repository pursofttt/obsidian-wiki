---
type: entity
kind: requirement
status: implemented
tags: [MB-1xx, messages]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# REQ-MB-102 - Direct messaging with unread indicator

Priority: **Must**. Per [[Source - CR-2026-014 Microblog Phase 2 Enhancements]] §MB-102.

## Requirement

> The system shall allow any registered user to send a private direct message to any
> other registered user, and shall display a visible unread-count indicator in the
> navigation bar until the recipient opens the message list.

## Business terms

[[Direct Message]] · [[Notification]] · [[User Account]]

## Mapped code

- Send: `main.send_message` — `code/microblog/app/main/routes.py:181-196`
  ([[Interface - send message]])
- Unread computation — `code/microblog/app/models.py:195-200`
- Badge push on send (`add_notification('unread_message_count', …)`) — routes.py:190-191;
  badge render `#message_count` — `code/microblog/app/templates/base.html:49, 166`
  ([[Interface - notifications (JSON polling)]])
- "Until opened": opening `/messages` stamps `last_message_read_time` and zeroes badge —
  routes.py:202-204 ([[Interface - messages]])

## Gap

**Implemented.** Any authenticated user → any user by username; badge is visible (red
Bootstrap badge) and cleared exactly on opening the message list. One nuance: badge
refresh latency is bounded by the notifications poll, and `Message.body` caps at 140
chars (models.py:309) — doc doesn't specify a length, so no delta claimed.

## Related

[[Gap Report - CR-2026-014 Microblog Phase 2]] · [[app.models]] · [[app.main]]
