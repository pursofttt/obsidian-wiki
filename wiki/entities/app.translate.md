---
type: entity
kind: module
tags: [microblog, translation]
created: 2026-12-07
updated: 2026-12-07
---
# app.translate

Post-content auto-translation via Microsoft Translator. Stub page.
File: `code/microblog/app/translate.py` (21 lines).

## Behavior

- Returns an error message unless `MS_TRANSLATOR_KEY` is configured — :7-9.
- Calls the Microsoft Cognitive Translator REST API; **subscription region is hardcoded
  to `westus`** — :11-13.
- UI strings are separate: Babel gettext with catalogs in `code/microblog/app/translations/`
  (only `en`, `es` in `LANGUAGES` — `code/microblog/config.py:21`); babel CLI commands in
  `code/microblog/app/cli.py:8-40`. Post language is auto-detected at posting time with
  `langdetect` — `code/microblog/app/main/routes.py:31-34` — see [[Preferred Language]].

## Related

[[Preferred Language]] · [[app]] · [[REQ-MB-109 - Preferred content language]]
