---
type: concept
kind: term
tags: [vocabulary, security]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# Password

Secret chosen at registration or reset; verified at login.

## Wording

**Request wording**
- "password", "strong-password policy", "password complexity rules" (MB-106/107, §3)

**Code wording**
- `User.set_password / check_password` (werkzeug `generate_password_hash`) —
  `code/microblog/app/models.py:134-138`
- `User.password_hash` `String(256)` — models.py:104
- `RegistrationForm.password` — `code/microblog/app/auth/forms.py:20`
  (`DataRequired` **only**)
- `ResetPasswordForm.password` — forms.py:45 (`DataRequired` + repeat-match **only**)
- `LoginForm.password` — forms.py:12

## Notes

The doc assumes a *policy layer* ("must be at least 12 characters…"). **No policy code
path exists at all** — no length/character-class validators, no `PASSWORD_*` config keys
(`code/microblog/config.py`). This is the anchor of the MB-107 conflict. Related rule:
[[Rule - Password reset link expires in 10 minutes]].

## Related

[[REQ-MB-107 - Strong password policy]] · [[Interface - register]] ·
[[Interface - password reset flow]] · [[Interface - login]]
