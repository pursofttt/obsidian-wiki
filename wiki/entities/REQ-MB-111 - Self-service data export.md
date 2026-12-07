---
type: entity
kind: requirement
status: partial
tags: [MB-1xx, data-portability]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# REQ-MB-111 - Self-service data export

Priority: **Must**. Per [[Source - CR-2026-014 Microblog Phase 2 Enhancements]] §MB-111.

## Requirement

> The system shall allow a user to download a complete copy of the user's own posts.

## Business terms

[[Post]] · [[User Account]]

## Mapped code

- Trigger `GET /export_posts` — `code/microblog/app/main/routes.py:219-227`
  ([[Interface - export posts]])
- Background worker builds JSON of **all** own posts (`body`, `timestamp`) and emails it
  as `posts.json` — `code/microblog/app/tasks.py:28-56`
- Task tracking/progress notifications — `code/microblog/app/models.py:209-224`,
  `code/microblog/app/tasks.py:15-25`

## Gap

**Partial.** Capability exists end-to-end, three deltas vs the wording:

1. **Delivery is email-with-attachment, not a download** — depends on working `MAIL_*`
   config; if mail is unconfigured the job fails inside the worker (tasks.py:52-54).
2. **Throughput:** artificial 5 s sleep per post (`tasks.py:40`) — "complete copy" takes
   minutes-per-thousand; demo leftover, undocumented.
3. **Scope:** posts only, which matches "the user's own posts" literally — but no
   messages/profile in the export (doc doesn't ask; recorded for clarity).

## Related

[[Gap Report - CR-2026-014 Microblog Phase 2]] · [[app.main]] · [[app]]
