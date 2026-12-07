---
type: entity
kind: interface
tags: [microblog, api]
created: 2026-12-07
updated: 2026-12-07
---
# Interface - REST API (users, tokens)

Blueprint `api` at `/api` — registered `code/microblog/app/__init__.py:58-59`;
handlers in `code/microblog/app/api/`. See module stub [[app.api]].

## Contract

- Token auth: `POST /api/tokens` with HTTP Basic mints a token —
  `code/microblog/app/api/tokens.py:6-9`; `DELETE /api/tokens` revokes (:14); requests
  validated via `User.check_token` — `code/microblog/app/api/auth.py:25`. Tokens are
  1-hour expiring and revocable — `code/microblog/app/models.py:259-279`.
- User resources: `GET /users/<id>`, `/users`, `/users/<id>/followers`,
  `/users/<id>/following` — `code/microblog/app/api/users.py:10, 16, 25, 35` — plus
  **writes**: `POST /users` (create) :45 and `PUT /users/<id>` (update) :64. Serialized
  by `to_dict` — `code/microblog/app/models.py:231-250`.
- **No post, message, or follow endpoints exist** — posts/messaging are web-only.
  Nothing in [[Gap Report - CR-2026-014 Microblog Phase 2]] maps to this API.

## Relevance

Any CR-2026-014 feature reaching parity here is extra scope the document doesn't price.

## Related

[[app.api]] · [[app.models]]
