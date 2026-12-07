---
type: entity
kind: interface
tags: [microblog, web, posts]
created: 2026-12-07
updated: 2026-12-07
---
# Interface - index (feed and posting)

Home screen. Routes `/` and `/index`, GET+POST, `@login_required` —
`code/microblog/app/main/routes.py:25-51`. Template `app/templates/index.html`.

## Contract

- **GET**: paginated [[Timeline (Home Feed)]] — `current_user.following_posts()`
  (:42-44; own + followed authors, newest first, `code/microblog/app/models.py:166-179`),
  `POSTS_PER_PAGE` = 25 (`code/microblog/config.py:25`).
- **POST** `PostForm.post` (required, 1–140 chars —
  `code/microblog/app/main/forms.py:33-36`): creates the post **immediately live**
  ("Your post is now live!" — `code/microblog/app/main/routes.py:39`), auto-detects and
  stores `language` (:31-34). No preview, no scheduling, no later edit/delete route.

## Requirements mapped

[[REQ-MB-101 - Personal timeline]] (serves), [[REQ-MB-104 - Post editing with history]]
(would extend), [[REQ-MB-105 - Scheduled publication]] (would extend),
[[Rule - Posts are limited to 140 characters]].

## Related

[[app.main]] · [[Post]]
