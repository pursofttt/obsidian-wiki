# Wiki Index

*Last updated: 2026-12-07 (CR-2026-014 ingest + gap analysis)*

## Requirements

| Req | Verdict | One-liner |
|-----|---------|-----------|
| [[REQ-MB-101 - Personal timeline]] | implemented | own+followed feed, newest first |
| [[REQ-MB-102 - Direct messaging with unread indicator]] | implemented | DMs + nav badge, cleared on open |
| [[REQ-MB-103 - Likes]] | missing | no like anything in code |
| [[REQ-MB-104 - Post editing with history]] | missing | posts are write-once; no versions |
| [[REQ-MB-105 - Scheduled publication]] | missing | no draft/scheduled state |
| [[REQ-MB-106 - Two-factor authentication]] | missing | login is single-factor |
| [[REQ-MB-107 - Strong password policy]] | conflict | forms accept any non-empty password |
| [[REQ-MB-108 - Post search]] | partial | works only with Elasticsearch; silent otherwise |
| [[REQ-MB-109 - Preferred content language]] | partial | browser header only; nothing stored |
| [[REQ-MB-110 - Follower notifications for new posts]] | ambiguous | channel/latency undefined; plumbing exists |
| [[REQ-MB-111 - Self-service data export]] | partial | emailed JSON, throttled, not a download |

## Code Modules

[[app]] · [[app.models]] · [[app.main]] · [[app.auth]] · [[app.api]] · [[app.search]] ·
[[app.translate]] · [[config]]

## Interfaces

[[Interface - index (feed and posting)]] · [[Interface - user profile]] ·
[[Interface - follow and unfollow]] · [[Interface - messages]] ·
[[Interface - send message]] · [[Interface - search]] · [[Interface - login]] ·
[[Interface - register]] · [[Interface - password reset flow]] ·
[[Interface - notifications (JSON polling)]] · [[Interface - export posts]] ·
[[Interface - REST API (users, tokens)]]

## Business Terms & Rules

Terms: [[Post]] · [[User Account]] · [[Timeline (Home Feed)]] · [[Follow]] ·
[[Direct Message]] · [[Like]] · [[Password]] · [[Post Search]] · [[Preferred Language]] ·
[[Notification]]
Rules: [[Rule - Posts are limited to 140 characters]] ·
[[Rule - Password reset link expires in 10 minutes]] ·
[[Rule - UI language follows the browser Accept-Language]]
Map: [[glossary]]

## Sources

[[Source - CR-2026-014 Microblog Phase 2 Enhancements]]

## Gap Reports

[[Gap Report - CR-2026-014 Microblog Phase 2]] — 2 implemented · 3 partial · 4 missing ·
1 conflict · 1 ambiguous

## Synthesis

*None yet — candidates: "security defaults" cross-cutting finding if it recurs*

---

**Stats**: 11 requirements | 8 modules | 12 interfaces | 13 terms/rules | 1 source | 1 gap report | 0 synthesis pages
