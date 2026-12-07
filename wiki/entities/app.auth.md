---
type: entity
kind: module
tags: [microblog, auth, security]
created: 2026-12-07
updated: 2026-12-07
---
# app.auth

The `auth` blueprint (prefix `/auth`): login, logout, registration, password reset.
Files: `code/microblog/app/auth/routes.py` (85 lines),
`code/microblog/app/auth/forms.py`, `code/microblog/app/auth/email.py`.

## Routes

- `login` :14-30 — username + `check_password` only. `remember_me` supported (:25).
  **No second factor of any kind** (searched `2fa|two-factor|mfa|totp|otp|authenticator`
  across `code/microblog/app` — no match).
- `logout` :33-36
- `register` :39-52 — creates `User`, unique username/email checks in
  `code/microblog/app/auth/forms.py:26-36`.
- `reset_password_request` :55-69 → `send_password_reset_email`
  (`code/microblog/app/auth/email.py:6-14`); `reset_password/<token>` :72-85.

## Password validation (gap hot-spot)

Registration and reset password fields have **only `DataRequired()`** —
`code/microblog/app/auth/forms.py:20` and `:45`. No length, no character classes, no
common-password check. See [[REQ-MB-107 - Strong password policy]] (conflict) and
[[Password]].

## Related

[[app]] · [[app.models]] · [[Interface - login]] · [[Interface - register]] ·
[[Interface - password reset flow]] · [[Password]]
