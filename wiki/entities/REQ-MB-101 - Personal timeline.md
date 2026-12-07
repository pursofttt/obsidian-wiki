---
type: entity
kind: requirement
status: implemented
tags: [MB-1xx, feed]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# REQ-MB-101 - Personal timeline

Priority: **Must**. Per [[Source - CR-2026-014 Microblog Phase 2 Enhancements]] §MB-101.

## Requirement

> The system shall present each user with a personalized timeline that shows posts
> written by the user and by every account the user follows, newest first.

## Business terms

[[Timeline (Home Feed)]] · [[Post]] · [[Follow]] · [[User Account]]

## Mapped code

- Feed query own+followed, newest first — `code/microblog/app/models.py:166-179`
- Home route serving it, paginated — `code/microblog/app/main/routes.py:41-51`
  ([[Interface - index (feed and posting)]])
- Follow edge creation — `code/microblog/app/models.py:144-146`,
  `code/microblog/app/main/routes.py:114-132`

## Gap

**Implemented.** All three clauses verified: authors = self OR followed (models.py:173-176),
ordering `Post.timestamp.desc()` (:178), presented on `/index` for logged-in users. No
delta.

## Related

[[Gap Report - CR-2026-014 Microblog Phase 2]] · [[app.models]] · [[app.main]]
