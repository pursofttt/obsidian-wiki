---
type: entity
kind: requirement
status: missing
tags: [MB-1xx, scheduling]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# REQ-MB-105 - Scheduled publication

Priority: **Could**. Per [[Source - CR-2026-014 Microblog Phase 2 Enhancements]] §MB-105.

## Requirement

> The system shall allow a user to schedule a post for automatic publication at a chosen
> future date and time, and to cancel a scheduled post before it is published.

## Business terms

[[Post]] · [[Timeline (Home Feed)]]

## Mapped code

Nothing to map. Searches 2026-12-07: `schedul` across all of `code/microblog/app` →
no match. `Post` (models.py:287-300) has no state/publication column; creation is
immediate and permanent ("Your post is now live!" —
`code/microblog/app/main/routes.py:39`). RQ task infrastructure *could* host deferred
publishing (`app/__init__.py:43-44`, pattern in `app/tasks.py`) but nothing uses it that
way.

## Gap

**Missing**: no draft/scheduled state, no future-publish mechanism, no cancel path.
Feed query would also need exclusion of unpublished rows (models.py:166-179 currently
shows every `Post`). Timezone semantics for "future date and time" unspecified by the doc
— open question in [[Gap Report - CR-2026-014 Microblog Phase 2]].

## Related

[[Gap Report - CR-2026-014 Microblog Phase 2]] · [[Post]] · [[app]]
