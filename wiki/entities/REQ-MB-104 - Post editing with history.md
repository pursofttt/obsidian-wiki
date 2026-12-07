---
type: entity
kind: requirement
status: missing
tags: [MB-1xx, engagement, audit]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# REQ-MB-104 - Post editing with history

Priority: **Should**. Per [[Source - CR-2026-014 Microblog Phase 2 Enhancements]] §MB-104.

## Requirement

> The system shall allow the author of a post to edit the post's text; the system shall
> retain every previous version of the post for auditing purposes.

## Business terms

[[Post]] · [[User Account]] · [[Rule - Posts are limited to 140 characters]]

## Mapped code

Nothing to map. Searches 2026-12-07: `edit` in `app/**/*.py` matches **only** the
`edit_profile` surface (`code/microblog/app/main/routes.py:97-111`, forms.py:11-26) — no
`edit_post`, no `Post.history/versions`, no audit/revision table in models.py or
migrations. Posts are write-once at creation —
`code/microblog/app/main/routes.py:35-38`.

## Gap

**Missing**, both clauses: (1) no edit route/form/authorization check (author-only),
(2) no version retention — the `Post` model (models.py:287-300) has no history
relationship. Note the audit clause implies retention beyond the 140-char current body;
edited text must also re-index for search (commit hooks — models.py:59-60) — the doc
doesn't mention indexing, flagged in [[Gap Report - CR-2026-014 Microblog Phase 2]].

## Related

[[Gap Report - CR-2026-014 Microblog Phase 2]] · [[Interface - index (feed and posting)]] ·
[[Post]]
