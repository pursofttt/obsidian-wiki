---
type: entity
kind: interface
tags: [microblog, auth, password-reset]
created: 2026-12-07
updated: 2026-12-07
---
# Interface - password reset flow

Two-step email reset. `POST|GET /auth/reset_password_request` then
`GET|POST /auth/reset_password/<token>` — `code/microblog/app/auth/routes.py:55-69, 72-85`.

## Contract

1. Request: look up user by email; if found, email a JWT link (always flashes the same
   message — no account-enumeration leak) — routes :60-67,
   `code/microblog/app/auth/email.py:6-14`.
2. Token: HS256 JWT `{'reset_password': id, 'exp': now+600}` —
   `code/microblog/app/models.py:181-184` → **10-minute lifetime**
   ([[Rule - Password reset link expires in 10 minutes]]). Invalid/expired → redirect
   home, routes :76-78.
3. New password: `ResetPasswordForm` — repeat-match only, **no strength rules** —
   `code/microblog/app/auth/forms.py:44-49`.
- Depends on configured `MAIL_*`; otherwise `flask_mail` raises
  `ConnectionRefusedError` (not caught in routes :64).

## Requirements mapped

[[REQ-MB-107 - Strong password policy]] — the reset half of the conflict.

## Related

[[app.auth]] · [[Password]] · [[config]]
