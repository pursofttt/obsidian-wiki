---
type: entity
kind: requirement
status: partial
tags: [MB-1xx, search]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# REQ-MB-108 - Post search

Priority: **Should**. Per [[Source - CR-2026-014 Microblog Phase 2 Enhancements]] §MB-108.

## Requirement

> The system shall provide full-text search over the text of all public posts and return
> matching posts ranked by relevance.

## Business terms

[[Post Search]] · [[Post]]

## Mapped code

- Search UI + route — `code/microblog/app/main/routes.py:165-178`
  ([[Interface - search]])
- `SearchableMixin.search` — `code/microblog/app/models.py:20-30`; indexed field
  `__searchable__ = ['body']` :288; commit-hook indexing :40-51, :59-60
- Elasticsearch `multi_match` (default relevance scoring) —
  `code/microblog/app/search.py:19-27`; client conditional on `ELASTICSEARCH_URL` —
  `code/microblog/app/__init__.py:41-42`, `code/microblog/config.py:23`

## Gap

**Partial.** Delta: search is **hard-dependent on an optional deployment** — with no
`ELASTICSEARCH_URL` every query silently returns zero results
(`code/microblog/app/search.py:20-21`) and no CLI wires bulk `reindex`
(models.py:53-56) after enabling ES. "All public posts" holds (all posts are public; only
`body` indexed). "Ranked by relevance" is delegated to ES defaults — unspecified in doc.
A DB-backed fallback (or making ES a declared dependency) is the missing work, plus
surfacing the degraded state to users.

## Related

[[Gap Report - CR-2026-014 Microblog Phase 2]] · [[app.search]] · [[Interface - search]]
