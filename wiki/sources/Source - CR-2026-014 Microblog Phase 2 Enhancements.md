---
type: source
tags: [requirement-document, change-request]
created: 2026-12-07
updated: 2026-12-07
---
# Source - CR-2026-014 Microblog Phase 2 Enhancements

**Original:** `raw/CR-2026-014 - Microblog Phase 2 Enhancements.md` (markdown; ingested
2026-12-07 via `inbox/`). **Author:** Product — Community Platform, 2026-12-01.
**Baseline declared:** microblog main branch — matches `code/microblog` snapshot
mapped 2026-12-07.

## Summary

Phase-2 change request for Microblog covering engagement (likes, editing with history,
scheduling), security (2FA, 12-char complex-password policy), discovery (full-text
search), personalization (stored language preference, follower notifications), and data
portability (self-service export). 11 atomic requirements MB-101…MB-111, MoSCoW
prioritized; §3 supplies a business glossary that seeded the term pages and
[[glossary]].

## Key takeaways

- Three requirements restate current behavior as formal baseline (MB-101, MB-102,
  MB-111) — useful regression anchors.
- MB-107 (password policy) is the only explicit **conflict**: the code has no policy
  layer at all — see [[REQ-MB-107 - Strong password policy]].
- MB-110 is untestable as written ("promptly", channel) — see
  [[REQ-MB-110 - Follower notifications for new posts]].
- The doc's glossary wording (timeline, DM, upvote/favorite, 2FA) systematically differs
  from code symbols — the bridge lives in [[glossary]].

## Requirements extracted

[[REQ-MB-101 - Personal timeline]] · [[REQ-MB-102 - Direct messaging with unread indicator]] ·
[[REQ-MB-103 - Likes]] · [[REQ-MB-104 - Post editing with history]] ·
[[REQ-MB-105 - Scheduled publication]] · [[REQ-MB-106 - Two-factor authentication]] ·
[[REQ-MB-107 - Strong password policy]] · [[REQ-MB-108 - Post search]] ·
[[REQ-MB-109 - Preferred content language]] ·
[[REQ-MB-110 - Follower notifications for new posts]] ·
[[REQ-MB-111 - Self-service data export]]

Gap analysis: [[Gap Report - CR-2026-014 Microblog Phase 2]].

## Related

[[app]] (baseline code) · [[glossary]]
