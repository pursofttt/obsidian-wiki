---
type: entity
kind: requirement
status: partial
tags: [MB-1xx, i18n]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# REQ-MB-109 - Preferred content language

Priority: **Could**. Per [[Source - CR-2026-014 Microblog Phase 2 Enhancements]] §MB-109.

## Requirement

> The system shall remember each user's preferred content language, selectable in the
> user's profile settings, and shall apply it to the interface on all subsequent visits.

## Business terms

[[Preferred Language]] · [[User Account]]

## Mapped code

- Internationalization exists: Babel locale selector —
  `code/microblog/app/__init__.py:17-18, 40`; catalogs `app/translations/`;
  `LANGUAGES = ['en','es']` — `code/microblog/config.py:21`
- Profile settings — `code/microblog/app/main/forms.py:11-14` (username + about_me only)
- *Post*-language detection (different concept) — routes.py:31-34, models.py:295

## Gap

**Partial.** Translation machinery and a per-request UI locale exist, but nothing the
requirement hinges on does: no stored preference (`User` has no `language`/`locale`
column — models.py:98-111; searched `language` in `app/**/*.py` — only post-detection
and babel hits), no selector in `EditProfileForm`, and locale resolution ignores the user
([[Rule - UI language follows the browser Accept-Language]]). Delta = add column + form
field + `get_locale()` preferring `current_user`. Doc should also decide whether
"content language" also filters/pre-translates posts — currently unanswered.

## Related

[[Gap Report - CR-2026-014 Microblog Phase 2]] · [[Interface - user profile]] ·
[[app.translate]]
