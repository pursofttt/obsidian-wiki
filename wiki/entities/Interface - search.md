---
type: entity
kind: interface
tags: [microblog, web, search]
created: 2026-12-07
updated: 2026-12-07
---
# Interface - search

`GET /search?q=…`, `@login_required` — `code/microblog/app/main/routes.py:165-178`.
Form rendered in the nav bar (`SearchForm`, GET-based, CSRF disabled —
`code/microblog/app/main/forms.py:39-47`).

## Contract

- Validates `q` (required); empty query redirects to Explore (:168-169).
- Calls `Post.search(q, page, POSTS_PER_PAGE)` (:171-172) →
  `SearchableMixin.search` (`code/microblog/app/models.py:20-30`) → `app.search`
  Elasticsearch `multi_match` (`code/microblog/app/search.py:19-27`).
- **Degraded mode:** with no `ELASTICSEARCH_URL`, `query_index` returns `([], 0)` —
  `code/microblog/app/search.py:20-21` — so the page renders "no results" silently.
- Scope: all posts' `body` text (no author filter, no private content — none exists).

## Requirements mapped

[[REQ-MB-108 - Post search]].

## Related

[[app.search]] · [[Post Search]] · [[app.main]]
