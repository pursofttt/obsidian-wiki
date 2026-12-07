---
type: entity
kind: interface
tags: [microblog, web, messages]
created: 2026-12-07
updated: 2026-12-07
---
# Interface - send message

`GET|POST /send_message/<recipient>`, `@login_required` —
`code/microblog/app/main/routes.py:181-196`. Template `send_message.html`.

## Contract

- Recipient resolved by username (404 otherwise) — :184.
- `MessageForm.message`: required, 1–140 chars —
  `code/microblog/app/main/forms.py:50-53`.
- On submit: creates `Message(author=current_user, recipient=user)` and
  `user.add_notification('unread_message_count', user.unread_message_count())` —
  :187-191, driving the recipient's badge within one poll cycle.
- Any logged-in user may message any other; no block/mute/report exists.

## Requirements mapped

[[REQ-MB-102 - Direct messaging with unread indicator]].

## Related

[[app.main]] · [[Direct Message]] · [[Interface - messages]]
