---
type: entity
kind: requirement
status: ambiguous
tags: [MB-1xx, notifications]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# REQ-MB-110 - Follower notifications for new posts

Priority: **Could**. Per [[Source - CR-2026-014 Microblog Phase 2 Enhancements]] §MB-110.

## Requirement

> Users shall be promptly notified when an account they follows publishes a new post.

## Business terms

[[Follow]] · [[Post]] · [[Notification]]

## Mapped code

- Notification plumbing exists but has no producer for new posts — producers are only
  send_message/messages/export (`code/microblog/app/main/routes.py:190-191, 203`,
  `code/microblog/app/tasks.py:21-22`); client ignores unknown notification names
  (`code/microblog/app/templates/base.html:164-173`)
- Feed membership is push-*pull* only: `following_posts()` — models.py:166-179

## Gap

**Ambiguous** — cannot render a fair verdict until a human answers:

1. **Channel?** "Notified" could mean the in-app badge (plumbing exists), an email digest
   (mail infra exists), or push (none exists). The doc's §3 equates notification with
   "badge/alert", suggesting in-app — but "promptly" suggests push/email.
2. **Deadline?** "Promptly" is untestable — seconds? Minutes? Within a poll cycle?
3. **Fan-out scope?** Every follower per post, or batched digest? (Hot accounts could
   flood `Notification` rows — one row per name per user, models.py:202-207 would
   collapse events.)

Once answered, this likely becomes `missing` (in-app producer + client handler) with the
existing plumbing reducing effort.

## Related

[[Gap Report - CR-2026-014 Microblog Phase 2]] ·
[[Interface - notifications (JSON polling)]] · [[Follow]]
