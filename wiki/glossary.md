# Glossary — Business Term ↔ Code Term Map

*The wording bridge. Requirement documents speak one language; the code speaks another.
Every business term used by a requirement gets a row here and a `kind: term` page in
`wiki/concepts/`. Sunny maintains this table during MAP, INGEST, and GAP-ANALYZE.*

| Business term | Request wording (as documents say it) | Code wording (actual symbols/columns/params) | Code wording location | Page | Notes |
|---------------|----------------------------------------|-----------------------------------------------|------------------------|------|-------|
| Post | "post", "blog posts" | `Post`, `Post.body`, `PostForm.post` | `code/microblog/app/models.py:287-300` | [[Post]] | 140-char cap; write-once |
| User Account | "user", "registered user", "account" | `User`, `User.username`, `User.password_hash` | `code/microblog/app/models.py:98-279` | [[User Account]] | no language/2FA/role fields |
| Timeline | "personalized timeline", "home feed", "personalized feed" | `User.following_posts()`, `main.index` | `code/microblog/app/models.py:166-179` | [[Timeline (Home Feed)]] | "Explore" = global list |
| Follow | "follow", "account the user follows", "followers" | `followers` table, `User.follow/unfollow/is_following` | `code/microblog/app/models.py:88-95, 144-154` | [[Follow]] | POST routes only |
| Direct Message | "private direct message", "DM" | `Message`, `Message.body`, `send_message`, `messages` | `code/microblog/app/models.py:303-321` | [[Direct Message]] | 140-char cap |
| Unread indicator | "unread-count indicator in the navigation bar" | `unread_message_count()`, `last_message_read_time`, `#message_count` | `code/microblog/app/models.py:195-200`; `app/templates/base.html:49` | [[Direct Message]] | via notification poll |
| Notification | "notified", "alert", "badge" | `Notification`, `User.add_notification`, `/notifications` poll | `code/microblog/app/models.py:324-335` | [[Notification]] | only 2 names handled |
| Password | "password", "strong-password policy", "complexity rules" | `User.set_password/check_password`, `password_hash` | `code/microblog/app/models.py:134-138` | [[Password]] | **no policy layer — conflict** |
| Post Search | "full-text search", "search posts" | `SearchableMixin`, `__searchable__=['body']`, `query_index` | `code/microblog/app/models.py:19-60`; `app/search.py:19-27` | [[Post Search]] | ES-conditional, silent empty |
| Preferred Language | "preferred content language", "locale setting" | `get_locale()` (browser header), `Post.language` (auto-detect) | `code/microblog/app/__init__.py:17-18`; `models.py:295` | [[Preferred Language]] | **no user-stored pref** |
| Like | "like", "upvote", "favorite" | *none* | — | [[Like]] | feature absent |
| Scheduled publication | "schedule", "automatic publication at future date" | *none* | — | [[REQ-MB-105 - Scheduled publication]] | no state column on Post |
| Two-factor authentication | "2FA", "MFA", "two-step verification", "one-time code" | *none* | — | [[REQ-MB-106 - Two-factor authentication]] | login is single-factor |
| Data export | "download a complete copy" | `export_posts` route + RQ task, `posts.json` email | `code/microblog/app/main/routes.py:219-227`; `app/tasks.py:28-56` | [[REQ-MB-111 - Self-service data export]] | email, not download |

---

## Unresolved request wording

*Terms that appear in requirement documents but have **no** confirmed code wording yet.
Each is a potential gap or clarification question.*

| Term | Seen in | Search attempts made | Status |
|------|---------|----------------------|--------|
| Like / upvote / favorite | CR-2026-014 MB-103 | `\blike\b`, `\bUnlike\b` in `app/**` (0 hits); `like` in `migrations/**` (0 hits) | Confirmed absent — [[REQ-MB-103 - Likes]] missing |
| Two-factor authentication | CR-2026-014 MB-106 | `2fa\|two-factor\|mfa\|totp\|otp\|authenticator` in `app/**/*.py` (0 hits); no OTP dep in `requirements.txt` | Confirmed absent — [[REQ-MB-106 - Two-factor authentication]] missing |
| Scheduled publication | CR-2026-014 MB-105 | `schedul` in `app/**` (0 hits) | Confirmed absent — [[REQ-MB-105 - Scheduled publication]] missing |
| Strong-password policy | CR-2026-014 MB-107 | forms validators read directly — only `DataRequired`; no `PASSWORD_*` config keys | Confirmed absent — [[REQ-MB-107 - Strong password policy]] **conflict** |
| Promptly / notification channel | CR-2026-014 MB-110 | notification producers enumerated (message/export only) | Needs human answer — [[REQ-MB-110 - Follower notifications for new posts]] ambiguous |

---

*Last updated: 2026-12-07 (INGEST CR-2026-014 + GAP-ANALYZE)*
