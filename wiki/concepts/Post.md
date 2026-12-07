---
type: concept
kind: term
tags: [vocabulary]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# Post

One short public text message published by a user. Created only via the home form;
immediately live; no edit or delete path exists.

## Wording

**Request wording**
- "post", "message", "blog posts" (CR-2026-014 §3; also "posts" in export wording)

**Code wording**
- `Post` model — `code/microblog/app/models.py:287-300`
- `Post.body` `String(140)` — models.py:290; `Post.timestamp` :291-292;
  `Post.language` (auto-detected) :295; `Post.author` :297
- `PostForm.post` (1–140) — `code/microblog/app/main/forms.py:33-36`
- Creation site — `code/microblog/app/main/routes.py:35-38`

## Notes

The doc's "post" maps 1:1, but the code has **no state column** (nothing like
`published_at`/`draft`), which is exactly what [[REQ-MB-105 - Scheduled publication]] and
[[REQ-MB-104 - Post editing with history]] would add. Searchable via
[[app.search]] (body only).

## Related

[[Interface - index (feed and posting)]] · [[Timeline (Home Feed)]] · [[Like]] ·
[[Rule - Posts are limited to 140 characters]] · [[app.models]]
