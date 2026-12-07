---
type: concept
kind: term
tags: [vocabulary, messages]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# Direct Message

A private 1-to-1 message between users (140-char max), with an unread indicator.

## Wording

**Request wording**
- "private direct message", "DM", "direct message" (MB-102, CR-2026-014 §3)

**Code wording**
- `Message` model (`sender_id`, `recipient_id`, `body` `String(140)`) —
  `code/microblog/app/models.py:303-321`
- `User.messages_sent / messages_received` — models.py:123-126
- `User.unread_message_count()` / `last_message_read_time` — models.py:195-200, :108
- Routes `send_message`, `messages` — `code/microblog/app/main/routes.py:181-216`
- Badge `#message_count` in nav — `code/microblog/app/templates/base.html:49`

## Notes

"Unread-count indicator … until the recipient opens the message list" maps exactly onto
`unread_message_count` + the read-marker reset on opening `/messages` (routes :202-204).
No threads, no deletion, no notifications outside the badge.

## Related

[[Interface - send message]] · [[Interface - messages]] ·
[[REQ-MB-102 - Direct messaging with unread indicator]] · [[Notification]]
