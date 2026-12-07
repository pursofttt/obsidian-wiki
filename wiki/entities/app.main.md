---
type: entity
kind: module
tags: [microblog, web, routes]
created: 2026-12-07
updated: 2026-12-07
---
# app.main

The `main` blueprint: all logged-in web screens and their forms.
Files: `code/microblog/app/main/routes.py` (241 lines), `code/microblog/app/main/forms.py`.

## Routes (all `@login_required`)

| Route | Line | Interface page |
|-------|------|----------------|
| `/`, `/index` GET+POST (post + feed) | :25-51 | [[Interface - index (feed and posting)]] |
| `/explore` | :54-68 | (global post list, paginated; no page of its own) |
| `/user/<username>` + `/popup` | :71-94 | [[Interface - user profile]] |
| `/edit_profile` | :97-111 | (username/about_me only — no language, no avatar upload) |
| `/follow` `/unfollow` POST | :114-153 | [[Interface - follow and unfollow]] |
| `/translate` POST (JSON) | :156-162 | via [[app.translate]] |
| `/search` | :165-178 | [[Interface - search]] |
| `/send_message/<recipient>` | :181-196 | [[Interface - send message]] |
| `/messages` | :199-216 | [[Interface - messages]] |
| `/export_posts` | :219-227 | [[Interface - export posts]] |
| `/notifications` (JSON poll) | :230-241 | [[Interface - notifications (JSON polling)]] |

`before_request` stamps `last_seen` and builds the nav search form; locale from Babel —
`code/microblog/app/main/routes.py:16-22`.

## Form constraints

- `PostForm.post`: required, **length 1–140** — `code/microblog/app/main/forms.py:33-36`
  → [[Rule - Posts are limited to 140 characters]].
- `MessageForm.message`: 1–140 — :50-53. `SearchForm.q` from query args — :39-47.

## Related

[[app]] · [[app.models]] · [[Timeline (Home Feed)]] · [[Post]]
