---
type: entity
kind: requirement
status: missing
tags: [MB-1xx, engagement]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# REQ-MB-103 - Likes

Priority: **Should**. Per [[Source - CR-2026-014 Microblog Phase 2 Enhancements]] §MB-103.

## Requirement

> The system shall allow a logged-in user to like an individual post exactly once and to
> remove that like, and shall show the total number of likes per post.

## Business terms

[[Like]] · [[Post]] · [[User Account]]

## Mapped code

Nothing to map. Searches run 2026-12-07 in `code/microblog/`:
`\blike\b` / `\bUnlike\b` over `app/**/*.py,*.html` (excluding `translations/`) → no
match; `like` over `migrations/**` → 0 hits (so it was never built and dropped).
Candidate home for a `post_likes` table: mirror of `followers` —
`code/microblog/app/models.py:88-95`.

## Gap

**Missing.** No model, route, form, template fragment, or migration implements any of the
three clauses (like-once, unlike, count). Greenfield work: association table +
`Post.like/unlike/like_count` + buttons in
`code/microblog/app/templates/_post.html` + count display; see
[[Interface - index (feed and posting)]] and API-parity question in
[[Gap Report - CR-2026-014 Microblog Phase 2]].

## Related

[[Gap Report - CR-2026-014 Microblog Phase 2]] · [[Like]] · [[app.models]]
