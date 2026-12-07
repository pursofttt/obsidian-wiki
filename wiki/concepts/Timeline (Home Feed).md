---
type: concept
kind: term
tags: [vocabulary, feed]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# Timeline (Home Feed)

The home-page list of posts from the user plus everyone they follow, newest first.

## Wording

**Request wording**
- "personalized timeline" (MB-101), "home feed", "personalized feed" (CR-2026-014 §3)

**Code wording**
- `User.following_posts()` — `code/microblog/app/models.py:166-179` (SQL: authors are
  self or followed, `order_by(Post.timestamp.desc())`)
- Served by `main.index` — `code/microblog/app/main/routes.py:41-44`
- Global counterpart "Explore": `main.explore` — routes :54-68
- Page size `POSTS_PER_PAGE` — `code/microblog/config.py:25`

## Notes

The doc's timeline matches the code exactly, including "newest first" and including the
author's own posts. No algorithmic ranking exists (nor does the doc ask for it).

## Related

[[REQ-MB-101 - Personal timeline]] · [[Interface - index (feed and posting)]] ·
[[Follow]] · [[Post]]
