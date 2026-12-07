---
type: entity
kind: interface
tags: [microblog, auth, login]
created: 2026-12-07
updated: 2026-12-07
---
# Interface - login

`GET|POST /auth/login` (and `GET /auth/logout`) —
`code/microblog/app/auth/routes.py:14-30, 33-36`. Template `auth/login.html`.

## Contract

- Inputs: `username`, `password` (`DataRequired` only), `remember_me` →
  `login_user(user, remember=…)` — `code/microblog/app/auth/routes.py:25`,
  `code/microblog/app/auth/forms.py:10-14`.
- Single factor: `User.check_password` (werkzeug hash compare) —
  `code/microblog/app/models.py:137-138`. No OTP/TOTP/WebAuthn step; the POST success
  path (:25-29) is where a second factor would hook in.
- No failed-attempt lockout or rate limiting anywhere in the blueprint.
- Safe-redirect check on `?next=` — :26-28.

## Requirements mapped

[[REQ-MB-106 - Two-factor authentication]] (absent — gap),
[[REQ-MB-107 - Strong password policy]] (policy applies at registration/reset, not here).

## Related

[[app.auth]] · [[Password]] · [[Interface - register]]
