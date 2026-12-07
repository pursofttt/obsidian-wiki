---
type: entity
kind: requirement
status: missing
tags: [MB-1xx, security, auth]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# REQ-MB-106 - Two-factor authentication

Priority: **Should**. Per [[Source - CR-2026-014 Microblog Phase 2 Enhancements]] §MB-106.

## Requirement

> The system shall support two-factor authentication: on login, in addition to the
> password, the user shall confirm with a one-time code from an authenticator
> application.

## Business terms

[[User Account]] · [[Password]] · [[Notification]] (doc lists "alert" synonyms; code has
no OTP path at all)

## Mapped code

Nothing to map. Searches 2026-12-07 in `code/microblog/app/**/*.py`:
`\b2fa\b|two.?factor|\bmfa\b|totp|\botp\b|authenticator` → no match. Login is a single
password check followed directly by `login_user()` —
`code/microblog/app/auth/routes.py:19-29` ([[Interface - login]]); `User` (models.py:98-111)
has no TOTP secret/backup-codes columns; `requirements.txt` has no pyotp/authlib-style
dependency.

## Gap

**Missing**: no enrolment (secret provisioning/QR), no code verification step between
password check and session creation, no recovery codes, no per-user enable flag.
Authenticator-app requirement implies TOTP RFC 6238 — doc doesn't state algorithm,
drift window, or grace/recovery policy (open questions in
[[Gap Report - CR-2026-014 Microblog Phase 2]]).

## Related

[[Gap Report - CR-2026-014 Microblog Phase 2]] · [[app.auth]] · [[Interface - login]]
