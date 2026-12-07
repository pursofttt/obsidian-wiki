---
type: concept
kind: term
tags: [vocabulary, search]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# Post Search

Keyword search over post text, served from Elasticsearch when configured.

## Wording

**Request wording**
- "full-text search", "post search", "search posts" (MB-108, §3); "ranked by relevance"

**Code wording**
- `SearchableMixin` + `Post.__searchable__ = ['body']` —
  `code/microblog/app/models.py:19-60, 288`
- `app.search.query_index` `multi_match` over `['*']` —
  `code/microblog/app/search.py:19-27`
- Nav form `SearchForm.q` — `code/microblog/app/main/forms.py:39-47`;
  route `main.search` — `code/microblog/app/main/routes.py:165-178`
- `ELASTICSEARCH_URL` — `code/microblog/config.py:23`

## Notes

Request-vs-code gaps are in *preconditions*, not vocabulary: relevance = ES default
scoring (unspecified in doc); search silently returns nothing without Elasticsearch
([[app.search]]); only `body` is indexed; no filters (author/date/language).

## Related

[[REQ-MB-108 - Post search]] · [[Interface - search]] · [[Post]]
