---
type: concept
kind: term
tags: [vocabulary]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# User Account

A registered person. Identified by unique username and email; profile is minimal.

## Wording

**Request wording**
- "user", "registered user", "account" (CR-2026-014 throughout)

**Code wording**
- `User` model — `code/microblog/app/models.py:98-279`
- `User.username` (unique, :100-101), `User.email` (unique, :102-103),
  `User.password_hash` :104, `User.about_me` :105, `User.last_seen` :106-107
- Registration — `code/microblog/app/auth/routes.py:39-52`
- Profile screens — `code/microblog/app/main/routes.py:71-111`

## Notes

`User` carries no fields for language preference, 2FA secret, or roles. "Account they
follows" in the doc is the [[Follow]] graph, not a field on the account.

## Related

[[Interface - register]] · [[Interface - user profile]] · [[Password]] ·
[[REQ-MB-109 - Preferred content language]] · [[app.models]]
