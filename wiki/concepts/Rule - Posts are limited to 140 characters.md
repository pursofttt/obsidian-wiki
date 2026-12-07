---
type: concept
kind: rule
tags: [rule, posts]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# Rule - Posts are limited to 140 characters

**As implemented (undocumented in CR-2026-014):** every post body must be 1–140 chars.

## Enforcement (evidence)

- Form: `PostForm.post` `Length(min=1, max=140)` —
  `code/microblog/app/main/forms.py:34-35`
- DB column: `Post.body` `String(140)` — `code/microblog/app/models.py:290`
- Same 140 limit on messages (`MessageForm` forms.py:51-52; `Message.body` models.py:309)
  and `about_me` (forms.py:13-14).

## Impact on requirements

Any CR-2026-014 feature touching post text ([[REQ-MB-104 - Post editing with history]],
[[REQ-MB-105 - Scheduled publication]], MB-103 comment-like extensions) inherits or must
explicitly change this limit — the document is silent on it.

## Related

[[Post]] · [[app.main]] · [[Interface - index (feed and posting)]]
