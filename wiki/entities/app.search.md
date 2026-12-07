---
type: entity
kind: module
tags: [microblog, search, elasticsearch]
created: 2026-12-07
updated: 2026-12-07
---
# app.search

Elasticsearch glue for [[Post Search]]. File: `code/microblog/app/search.py` (28 lines).

## Behavior

- `add_to_index` / `remove_from_index` / `query_index` are **silent no-ops when
  `current_app.elasticsearch` is None** — :4-6, :13-14, :20-21. The client is None unless
  `ELASTICSEARCH_URL` is configured (`code/microblog/app/__init__.py:41-42`,
  `code/microblog/config.py:23`). So search "works" in every environment but returns
  **zero results** without Elasticsearch, with no user-visible indication.
- Query: `multi_match` over all fields of the `post` index — :22-27; relevance ranking is
  Elasticsearch's default.
- Indexing is triggered by SQLAlchemy commit hooks — `code/microblog/app/models.py:59-60`
  — covering add/update/delete of `Post` (`__searchable__ = ['body']` — :288). Only the
  body is indexed; author, language, and timestamps are not.
- Bulk re-index helper: `SearchableMixin.reindex` — `code/microblog/app/models.py:53-56`
  (no CLI command wires it up; `app/cli.py` only has babel commands).

## Related

[[Interface - search]] · [[REQ-MB-108 - Post search]] · [[app]] · [[Post]]
