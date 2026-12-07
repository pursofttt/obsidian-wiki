---
type: concept
kind: rule
tags: [rule, security]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# Rule - Password reset link expires in 10 minutes

**As implemented:** reset tokens are HS256 JWTs with `expires_in=600` seconds; expired or
tampered tokens silently redirect to the home page.

## Enforcement (evidence)

- `User.get_reset_password_token(expires_in=600)` — `code/microblog/app/models.py:181-184`
- `User.verify_reset_password_token` swallows errors, returns `None` —
  models.py:186-193; route redirects home — `code/microblog/app/auth/routes.py:76-78`
- Signed with `SECRET_KEY`, which defaults to `'you-will-never-guess'` when unset —
  `code/microblog/config.py:9` (tokens forgeable on default config).

## Impact on requirements

[[REQ-MB-107 - Strong password policy]] extends this flow;
[[REQ-MB-106 - Two-factor authentication]] should also gate self-service changes that
bypass 2FA.

## Related

[[Interface - password reset flow]] · [[Password]] · [[config]]
