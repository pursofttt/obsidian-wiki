---
type: entity
kind: module
tags: [microblog, configuration]
created: 2026-12-07
updated: 2026-12-07
---
# config

Environment-driven configuration. File: `code/microblog/config.py` (25 lines), read via
`load_dotenv(.env)` — :5.

| Setting | Line | Value / default | Notes |
|---------|------|-----------------|-------|
| `SECRET_KEY` | :9 | env or **`'you-will-never-guess'`** | Insecure default ships in the repo — flagged in gap report findings. |
| `LANGUAGES` | :21 | `['en', 'es']` | UI locales offered ([[Preferred Language]]). |
| `ELASTICSEARCH_URL` | :23 | env, optional | Absent ⇒ search returns nothing ([[app.search]]). |
| `MAIL_SERVER/PORT/TLS/USERNAME/PASSWORD` | :15-19 | env, optional | Password-reset + export emails silently fail without it ([[Interface - password reset flow]]). |
| `ADMINS` | :20 | hardcoded placeholder | |
| `POSTS_PER_PAGE` | :25 | `25` | Hardcoded pagination for every list. |
| `MS_TRANSLATOR_KEY` | :22 | env, optional | [[app.translate]]. |
| `REDIS_URL` | :24 | env or `redis://` | Required at runtime ([[Interface - export posts]]). |

**No password-policy, 2FA, scheduling, or notification settings exist.**

## Related

[[app]] · [[Password]] · [[Post Search]]
