---
type: entity
kind: module
tags: [microblog, flask, entry-point]
created: 2026-12-07
updated: 2026-12-07
---
# app

The Flask application package of Microblog. Owns the app factory and extension wiring.

## Responsibility

`create_app()` builds the app from `Config`, wires SQLAlchemy, migrations, login, mail,
moment, and Babel, and registers blueprints: `errors`, `auth` (prefix `/auth`), `main`,
`cli`, `api` (prefix `/api`) — `code/microblog/app/__init__.py:31-96`, blueprint block
`:46-59`. Entry point: `code/microblog/microblog.py:6`.

## Optional infrastructure (feature switches)

- **Elasticsearch** client created only if `ELASTICSEARCH_URL` is set —
  `code/microblog/app/__init__.py:41-42`. Without it, [[Post Search]] silently returns no
  results (see [[app.search]]).
- **Redis + RQ** task queue always constructed; needs a live Redis at runtime —
  `code/microblog/app/__init__.py:43-44`. Powers [[Interface - export posts]].
- **UI locale** per request = browser `Accept-Language` best match over `LANGUAGES` —
  `code/microblog/app/__init__.py:17-18` (see [[Preferred Language]]). No user-stored
  preference exists.

## Key files

- `code/microblog/app/__init__.py` — factory, extensions, logging (:61-94)
- `code/microblog/microblog.py:6` — `app = create_app()`

## Interfaces exposed

All request surfaces live in the blueprints; see [[Interface - index (feed and posting)]],
[[Interface - login]], [[Interface - REST API (users, tokens)]], etc.

## Related

[[app.main]] · [[app.auth]] · [[app.api]] · [[app.models]] · [[app.search]] ·
[[app.translate]] · [[config]]
