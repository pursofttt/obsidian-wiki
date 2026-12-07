---
type: entity
kind: requirement
status: conflict
tags: [MB-1xx, security, policy]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# REQ-MB-107 - Strong password policy

Priority: **Must**. Per [[Source - CR-2026-014 Microblog Phase 2 Enhancements]] §MB-107.

## Requirement

> The system shall enforce a strong-password policy: passwords must be at least 12
> characters long and must contain at least one uppercase letter, one lowercase letter,
> one digit, and one special character. This applies to registration and password resets.

## Business terms

[[Password]] · [[User Account]]

## Mapped code

- Registration password field — `code/microblog/app/auth/forms.py:20`:
  `validators=[DataRequired()]` — any non-empty string accepted
- Reset password field — `code/microblog/app/auth/forms.py:45`: `DataRequired()` +
  `EqualTo('password')` only
- Storage path — `User.set_password` — `code/microblog/app/models.py:134-135` — no
  validation anywhere before hashing
- No `PASSWORD_*`/policy settings in `code/microblog/config.py`; no password-strength
  library in `requirements.txt`

## Gap

**Conflict.** The requirement demands enforcement at two named flows; the code has *no
policy layer at all*, so those exact flows actively accept `"a"` as a password. What the
code does today (forms.py:20, :45): require non-empty + repeat-match — nothing else.
Existing accounts may hold any password (no forced rotation mentioned in the doc —
open question). Fix site: WTForms validators on both forms — plus API `POST /users`
(`code/microblog/app/api/users.py:45`), which accepts a `password` key in its JSON body
via `User.from_dict(..., new_user=True)` — `code/microblog/app/models.py:252-257`, an
unvalidated third entry point the doc doesn't mention (parity risk noted in
[[Gap Report - CR-2026-014 Microblog Phase 2]]).

## Related

[[Gap Report - CR-2026-014 Microblog Phase 2]] · [[Interface - register]] ·
[[Interface - password reset flow]] · [[Password]]
