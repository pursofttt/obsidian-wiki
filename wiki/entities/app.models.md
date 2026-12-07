---
type: entity
kind: module
tags: [microblog, models, database]
created: 2026-12-07
updated: 2026-12-07
---
# app.models

SQLAlchemy models — the entire domain vocabulary of Microblog.
File: `code/microblog/app/models.py` (356 lines).

## Entities

| Model | Lines | Notes |
|-------|-------|-------|
| `User` | :98-279 | username, email, `password_hash` (werkzeug :104, :134-138), `about_me`, `last_seen`, `last_message_read_time`, API `token`/`token_expiration` (:109-111). **No `language` column, no password-policy fields.** |
| `Post` | :287-300 | `body` `String(140)` (:290), `timestamp`, `author`, `language` = auto-detected (:295). **No likes, no edit history, no scheduled/published state.** |
| `Message` | :303-321 | sender→recipient private [[Direct Message]], body `String(140)` (:309). |
| `Notification` | :324-335 | named JSON payloads per user; used for unread badge + task progress only. |
| `Task` | :338-356 | background RQ job tracking (export). |
| `followers` | :88-95 | association table `follower_id`/`followed_id`. |

## Key behaviors

- Follow graph: `User.follow/unfollow/is_following` :144-154; feed query
  `following_posts()` :166-179 (own + followed authors, newest first) →
  [[Timeline (Home Feed)]].
- `unread_message_count()` :195-200; `add_notification(name, data)` :202-207.
- Password reset JWT: `get_reset_password_token(expires_in=600)` :181-184,
  `verify_reset_password_token` :186-193 → [[Rule - Password reset link expires in 10 minutes]].
- Avatar: Gravatar URL from email MD5 — :140-142. No upload.
- API token: `get_token/revoke_token/check_token` :259-279 → [[app.api]].
- Post search indexing via `SearchableMixin` :19-60 (`__searchable__ = ['body']` :288)
  → [[app.search]].

## Related

[[app]] · [[Post]] · [[User Account]] · [[Follow]] · [[Direct Message]] ·
[[Timeline (Home Feed)]] · [[Password]]
