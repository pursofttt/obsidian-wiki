# Activity Log

*Wiki created: 2026-12-06 · Re-scoped to requirements↔code gap analysis: 2026-12-07*

---

## [2026-12-07] code-map | microblog (code/microblog, Flask) (8 modules, 12 interfaces, 10 terms + 3 rules)
- Baseline snapshot cloned to `code/microblog/` (read-only, gitignored).
- Vocabulary harvested to [[glossary]]; no prior requirement pages to re-check.

## [2026-12-07] ingest | CR-2026-014 Microblog Phase 2 Enhancements
- Created: [[Source - CR-2026-014 Microblog Phase 2 Enhancements]], REQ-MB-101…MB-111,
  [[Like]], [[Timeline (Home Feed)]], [[Direct Message]], [[Preferred Language]],
  [[Notification]], [[Rule - UI language follows the browser Accept-Language]]
- Updated: [[Post]], [[User Account]], [[Follow]], [[Password]], [[Post Search]],
  [[glossary]]
- Summary: 11 atomic requirements extracted; request wording bridged to code wording.

## [2026-12-07] gap-analysis | CR-2026-014 Microblog Phase 2
- Verdicts: 2 implemented, 3 partial, 4 missing, 1 conflict (MB-107), 1 ambiguous (MB-110)
- Report: [[Gap Report - CR-2026-014 Microblog Phase 2]]
- Notable undocumented behavior: default SECRET_KEY, unvalidated API password path,
  export throttle — see report §Undocumented code behavior.
