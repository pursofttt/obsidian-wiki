---
type: entity
kind: interface
tags: [microblog, web, follow]
created: 2026-12-07
updated: 2026-12-07
---
# Interface - follow and unfollow

`POST /follow/<username>` and `POST /unfollow/<username>`, `@login_required` —
`code/microblog/app/main/routes.py:114-153` (CSRF-guarded `EmptyForm`).

## Contract

- Follow: looks up by username; rejects self-follow (:124-126); `current_user.follow(user)`
  (`code/microblog/app/models.py:144-146`) inserts into the `followers` table (:88-95).
- Unfollow mirrors it (:135-153, models :148-150).
- Effect: added author's posts appear in the follower's home feed
  ([[Timeline (Home Feed)]] via `following_posts()` :166-179).

## Requirements mapped

[[REQ-MB-101 - Personal timeline]] (prerequisite),
[[REQ-MB-110 - Follower notifications for new posts]] (the follow graph it would notify).

## Related

[[app.main]] · [[Follow]] · [[app.models]]
