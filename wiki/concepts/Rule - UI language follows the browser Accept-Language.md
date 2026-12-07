---
type: concept
kind: rule
tags: [rule, i18n]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# Rule - UI language follows the browser Accept-Language

**As implemented (undocumented in CR-2026-014):** the UI locale is decided per request
from the browser header; the application stores nothing about the user's language
preference.

## Enforcement (evidence)

- `get_locale()` → `request.accept_languages.best_match(Config.LANGUAGES)` —
  `code/microblog/app/__init__.py:17-18`, registered at :40
- Offered locales limited to `['en', 'es']` — `code/microblog/config.py:21`
- No in-app language switcher in any template; `before_request` only sets
  `g.locale` from Babel — `code/microblog/app/main/routes.py:22`

## Impact on requirements

[[REQ-MB-109 - Preferred content language]] asks for a **stored, profile-selectable**
preference — this rule is precisely the behavior that must change (header wins over user
choice until a `User` column + form field + `get_locale` change land).

## Related

[[Preferred Language]] · [[Interface - user profile]] · [[app]]
