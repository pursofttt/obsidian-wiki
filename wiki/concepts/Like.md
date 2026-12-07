---
type: concept
kind: term
tags: [vocabulary, engagement, unresolved-wording]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# Like

A one-tap approval of a post, unique per user, with a per-post count. **Requested by
CR-2026-014 (MB-103); has no code wording — the feature does not exist in this snapshot.**

## Wording

**Request wording**
- "like", "remove that like", "total number of likes" (MB-103), "upvote", "favorite"
  (CR-2026-014 §3)

**Code wording**
- *None.* Searches in `code/microblog/app` (`.py`/`.html`, excluding `translations/`):
  `\blike\b`, `\bUnlike\b` → no matches. No association table resembling
  `post_likes`/`favorites` in `code/microblog/app/models.py`, and no migration under
  `code/microblog/migrations` for such a table.
- Historical note: earlier microblog tutorial branches had `like()/unlike()` on `Post`;
  they are absent from this main-branch snapshot — do not confuse branches when
  re-mapping after a code refresh.

## Notes

If implemented, expected shape: `post_likes` association table (mirror of `followers`,
models.py:88-95) + `Post.like/unlike/like_count` + buttons in
`code/microblog/app/templates/_post.html`.

## Related

[[REQ-MB-103 - Likes]] · [[Post]] · [[glossary]] (unresolved-terms table)
