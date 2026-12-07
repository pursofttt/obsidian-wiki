---
type: entity
kind: module
tags: [microblog, api]
created: 2026-12-07
updated: 2026-12-07
---
# app.api

RESTful API blueprint (prefix `/api`) — stub page from breadth-first mapping.
Files: `code/microblog/app/api/` (`tokens.py`, `users.py`, `auth.py`, `errors.py`).

## What it exposes

Token-authenticated user endpoints — get/list users, followers/following, plus create
and update — using `PaginatedAPIMixin.to_dict` —
`code/microblog/app/models.py:63-85, 231-250`, `code/microblog/app/api/users.py:10-64` —
backed by per-user expiring tokens `User.get_token/check_token` —
`code/microblog/app/models.py:259-279`. Registered in `code/microblog/app/__init__.py:58-59`.

## Relevance

**No requirement in CR-2026-014 covers this surface.** Any behavior added to the web UI
(likes, editing, scheduling) will need an explicit decision about API parity — logged as
undocumented surface in [[Gap Report - CR-2026-014 Microblog Phase 2]].

## Related

[[Interface - REST API (users, tokens)]] · [[app]] · [[app.models]]
