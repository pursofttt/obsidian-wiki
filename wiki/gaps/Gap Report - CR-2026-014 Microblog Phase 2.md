---
type: gap-report
source: "[[Source - CR-2026-014 Microblog Phase 2 Enhancements]]"
tags: [gap-analysis]
created: 2026-12-07
updated: 2026-12-07
---
# Gap Report — CR-2026-014 Microblog Phase 2 Enhancements

Baseline analyzed: `code/microblog` (main snapshot, 2026-12-07). Every verdict cites a
verbatim document clause and `code/` `path:line` evidence read this session.

## Summary

| Req | Requirement | Verdict | Where | Effort |
|-----|-------------|---------|-------|--------|
| [[REQ-MB-101 - Personal timeline]] | personalized newest-first feed | **implemented** | [[app.models]] `following_posts()` | — |
| [[REQ-MB-102 - Direct messaging with unread indicator]] | DM + nav unread badge | **implemented** | [[Interface - send message]], [[Interface - notifications (JSON polling)]] | — |
| [[REQ-MB-103 - Likes]] | like once / unlike / count | **missing** | greenfield (models + _post.html) | S |
| [[REQ-MB-104 - Post editing with history]] | author edit + retained versions | **missing** | greenfield; touches [[Interface - index (feed and posting)]] | M |
| [[REQ-MB-105 - Scheduled publication]] | schedule + cancel | **missing** | greenfield; new Post state | M |
| [[REQ-MB-106 - Two-factor authentication]] | TOTP second factor at login | **missing** | [[Interface - login]] extension | M |
| [[REQ-MB-107 - Strong password policy]] | 12 chars + character classes | **conflict** | [[Interface - register]], [[Interface - password reset flow]] accept anything non-empty | S |
| [[REQ-MB-108 - Post search]] | full-text, relevance-ranked | **partial** | [[Interface - search]] — silent no-ops without Elasticsearch | S–M |
| [[REQ-MB-109 - Preferred content language]] | stored, selectable language pref | **partial** | locale is browser-header only ([[app]]) | S |
| [[REQ-MB-110 - Follower notifications for new posts]] | "promptly notified" on new post | **ambiguous** | plumbing exists, no producer | ? |
| [[REQ-MB-111 - Self-service data export]] | download own posts | **partial** | [[Interface - export posts]] — emailed, throttled | S |

Totals: **2 implemented · 3 partial · 4 missing · 1 conflict · 1 ambiguous**

## Findings

### MB-101 · MB-102 — Confirmed working (regression anchors)
Feed: `code/microblog/app/models.py:166-179`; served at
`code/microblog/app/main/routes.py:41-51`. DM + badge: routes :181-216,
models :195-207, `base.html:49,158-177`. No delta; treat as acceptance-test baseline.

### MB-107 — CONFLICT, highest risk (Must-priority)
Document: "at least 12 characters … uppercase, lowercase, digit, special … applies to
registration and password resets". Code: password validators are `DataRequired()` only —
`code/microblog/app/auth/forms.py:20` (register) and `:45` (reset); hashing happens
without validation (`models.py:134-135`). A third, API-only entry point also takes raw
passwords (`api/users.py:45` via `models.py:252-257`). **Recommended action:** shared
WTForms validator + config-driven policy; decide whether existing accounts must rotate
(doc silent — open question) and whether the API inherits the policy.

### MB-103/104/105/106 — Missing, cleanly bounded
All four are greenfield with zero partial implementation (search log in
[[glossary#Unresolved request wording]]). Suggested sequencing: MB-103 (small, mirror of
`followers` table models.py:88-95) → MB-104 (needs version table + re-index
models.py:59-60) → MB-106 (login intercept at routes.py:25) → MB-105 (Post state column
+ feed exclusion models.py:166-179 + worker).

### MB-108 — Partial: works only in one deployment mode
Route/UI/indexing all exist, but without `ELASTICSEARCH_URL` every search returns zero
hits silently (`app/search.py:20-21`). Decide: declare ES a hard dependency, add a DB
`LIKE` fallback, or show an operator warning; also wire `reindex` (models.py:53-56 —
currently unreachable; `cli.py` only ships babel commands).

### MB-109 — Partial: preference is remembered by the *browser*, not the system
`get_locale()` reads `Accept-Language` per request (`app/__init__.py:17-18`); `User` has
no language column; `EditProfileForm` (forms.py:11-14) has no selector. Delta is small
and well-scoped. **Open question:** does "content language" also affect post filtering /
pre-translation ([[app.translate]])?

### MB-110 — Ambiguous: three human answers needed
Channel (badge vs email vs push), latency target for "promptly", and fan-out policy.
The `Notification` queue exists but the JS client drops unknown names
(`base.html:164-173`) and one-row-per-name semantics would collapse post events
(models.py:202-207). Do not estimate until clarified.

## Undocumented code behavior

Found during the reverse check — behavior in code that CR-2026-014 does not mention:

1. **Default secret** — `SECRET_KEY = 'you-will-never-guess'` when env unset
   (`config.py:9`): password-reset JWTs (`models.py:181-184`) forgeable on default
   config. Security review item.
2. **REST API surface** — `/api` token auth, user create/update
   (`api/users.py:45, 64`, `api/tokens.py:6-14`) with its own unvalidated password path
   ([[REQ-MB-107 - Strong password policy]]). Feature parity for all CR features is
   unpriced.
3. **Gravatar dependency** — avatars are external Gravatar URLs from email MD5
   (`models.py:140-142`); no upload, privacy/offline implications.
4. **Export throttle** — 5 s sleep per post in the worker (`tasks.py:40`): "complete
   copy" takes ~83 min per 1000 posts. Likely demo leftover.
5. **Hard pagination** — `POSTS_PER_PAGE = 25` shared by feed/explore/messages/search
   (`config.py:25`).
6. **Post 140-char rule** everywhere (posts/messages/about-me) —
   [[Rule - Posts are limited to 140 characters]].
7. **Translation service region hardcoded** `westus` (`translate.py:12`), key optional.
8. **Search indexes only `body`** — edits/author/language not searchable
   (`models.py:288`).

## Recommended actions (priority order)

1. MB-107 validators (Must, conflict, trivially small fix surface) + API parity decision.
2. Answer MB-110's three questions; re-verdict.
3. MB-108 deployment decision (ES dependency vs fallback).
4. Greenfield batch: MB-103 → MB-104 → MB-106 → MB-105.
5. MB-109 stored preference (small, independent).
6. File a synthesis page if the *security-defaults* findings (1, 2 above) recur in the
   next document.

## Related

[[Source - CR-2026-014 Microblog Phase 2 Enhancements]] · [[glossary]] ·
[[app]] · [[app.main]] · [[app.auth]] · [[app.models]] · [[app.search]] · [[config]]
