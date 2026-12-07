---
type: concept
kind: term
tags: [vocabulary, i18n]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# Preferred Language

What language the interface (and, separately, a post's text) is displayed in.

## Wording

**Request wording**
- "preferred content language" (MB-109), "locale setting", "language preference" (§3),
  "selectable in the user's profile settings"

**Code wording**
- UI locale: `get_locale()` = browser `Accept-Language` best-match over `LANGUAGES` —
  `code/microblog/app/__init__.py:17-18, 40`; `Config.LANGUAGES = ['en','es']` —
  `code/microblog/config.py:21`; catalogs `code/microblog/app/translations/`
- Per-post detected language: `langdetect` at post time —
  `code/microblog/app/main/routes.py:31-34`; stored in `Post.language` —
  `code/microblog/app/models.py:295`; translate button when `post.language != g.locale` —
  `code/microblog/app/templates/_post.html:18`
- On-demand translation — `code/microblog/app/main/routes.py:156-162`,
  `code/microblog/app/translate.py`
- **Nothing on `User`**: no `language`/`locale` column (see searches in
  [[REQ-MB-109 - Preferred content language]]); `EditProfileForm` has no such field —
  `code/microblog/app/main/forms.py:11-14`

## Notes

Two distinct code meanings share the word "language": UI locale (browser-derived) and
post content language (auto-detected). The doc means neither: a *stored, user-chosen*
preference. See [[Rule - UI language follows the browser Accept-Language]].

## Related

[[REQ-MB-109 - Preferred content language]] · [[Interface - user profile]] ·
[[app.translate]]
