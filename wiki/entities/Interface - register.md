---
type: entity
kind: interface
tags: [microblog, auth, registration]
created: 2026-12-07
updated: 2026-12-07
---
# Interface - register

`GET|POST /auth/register` — `code/microblog/app/auth/routes.py:39-52`.
Template `auth/register.html`.

## Contract

- Fields: username, email (`Email()` validator), password + repeat
  (`EqualTo('password')`) — `code/microblog/app/auth/forms.py:17-24`.
- Uniqueness checks for username/email — forms :26-36.
- Password is accepted with **no complexity or length rule** (only `DataRequired`,
  forms :20) and stored as a werkzeug `password_hash` —
  `code/microblog/app/models.py:134-135`. Email is never verified.

## Requirements mapped

[[REQ-MB-107 - Strong password policy]] — the registration half of the conflict.

## Related

[[app.auth]] · [[Password]] · [[Interface - login]]
