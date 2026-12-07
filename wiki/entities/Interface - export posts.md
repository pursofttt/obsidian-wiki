---
type: entity
kind: interface
tags: [microblog, export, background-task]
created: 2026-12-07
updated: 2026-12-07
---
# Interface - export posts

`GET /export_posts`, `@login_required` — `code/microblog/app/main/routes.py:219-227`.

## Contract

- Enqueues RQ job `export_posts` via `User.launch_task`
  (`code/microblog/app/models.py:209-215`); one at a time per user (:222-223).
- Worker `code/microblog/app/tasks.py:28-56`: serializes **all of the user's posts**
  (`body` + `timestamp`) to JSON and emails it as attachment `posts.json` (:44-51).
  Progress streamed via `task_progress` notifications (:15-25).
- Caveats: 5 s sleep per post (:40 — demo throttle); delivery requires working
  `MAIL_*` config; needs live Redis (`code/microblog/app/__init__.py:43-44`).
  Export = posts only (not messages, profile, followers).

## Requirements mapped

[[REQ-MB-111 - Self-service data export]] (delivered via email attachment, not a
browser download — noted as delta-vs-wording in [[Gap Report - CR-2026-014 Microblog Phase 2]]).

## Related

[[app.main]] · [[app]] · [[app.models]] (`Task` model)
