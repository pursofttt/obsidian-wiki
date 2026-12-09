# Microblog — Change Request CR-2026-014

**Title:** Community and Content Enhancements (Phase 2)
**Document ID:** CR-2026-014
**Status:** Approved for development
**Author:** Product — Community Platform
**Date:** 2026-12-01
**Baseline:** microblog main branch (Miguel Grinberg, Flask)

---

## 1. Background

Community feedback shows three needs: richer engagement with posts (likes, editing,
scheduling), stronger account security, and better content discovery. This change
request covers enhancements to the posting, account, and discovery capabilities of the
Microblog application. Each requirement below is numbered MB-1xx and carries a MoSCoW
priority. The application currently supports posting, following, and private direct
messages; everything else in this document is new or changed behavior.

## 2. Requirements

### MB-101 — Personal timeline (Must)

> The system shall present each user with a personalized timeline that shows posts
> written by the user and by every account the user follows, newest first.

### MB-102 — Direct messaging with unread indicator (Must)

> The system shall allow any registered user to send a private direct message to any
> other registered user, and shall display a visible unread-count indicator in the
> navigation bar until the recipient opens the message list.

### MB-103 — Likes (Should)

> The system shall allow a logged-in user to like an individual post exactly once and to
> remove that like, and shall show the total number of likes per post.

### MB-104 — Post editing with history (Should)

> The system shall allow the author of a post to edit the post's text; the system shall
> retain every previous version of the post for auditing purposes.

### MB-105 — Scheduled publication (Could)

> The system shall allow a user to schedule a post for automatic publication at a chosen
> future date and time, and to cancel a scheduled post before it is published.

### MB-106 — Two-factor authentication (Should)

> The system shall support two-factor authentication: on login, in addition to the
> password, the user shall confirm with a one-time code from an authenticator
> application.

### MB-107 — Strong password policy (Must)

> The system shall enforce a strong-password policy: passwords must be at least 12
> characters long and must contain at least one uppercase letter, one lowercase letter,
> one digit, and one special character. This applies to registration and password
> resets.

### MB-108 — Post search (Should)

> The system shall provide full-text search over the text of all public posts and return
> matching posts ranked by relevance.

### MB-109 — Preferred content language (Could)

> The system shall remember each user's preferred content language, selectable in the
> user's profile settings, and shall apply it to the interface on all subsequent visits.

### MB-110 — Follower notifications for new posts (Could)

> Users shall be promptly notified when an account they follows publishes a new post.

### MB-111 — Self-service data export (Must)

> The system shall allow a user to download a complete copy of the user's own posts.

## 3. Business glossary

| Term | Meaning as used in this document |
|------|----------------------------------|
| Post | A short public text message published by a user. |
| Timeline | The home-page list of posts from the user and the accounts they follow (also: "home feed", "personalized feed"). |
| Follow | Subscribe to another account's posts. The other direction: "followers". |
| Direct message | A private message between two users (also: "private message", "DM"). |
| Like | A one-tap approval of a post (also: "upvote", "favorite"). |
| Two-factor authentication | Login protection requiring a second proof beyond the password (also: "2FA", "MFA", "two-step verification"). |
| Strong-password policy | Minimum length and character-class rules applied when a password is chosen (also: "password complexity rules"). |
| Full-text search | Keyword search across post text (also: "post search", "search posts"). |
| Preferred content language | The UI language a user selects and the system stores for them (also: "locale setting", "language preference"). |
| Notification | Any in-app signal shown to a user, e.g. the unread-message badge (also: "alert", "badge"). |

## 4. Non-functional notes

- Usability: new capabilities must appear in the existing navigation.
- No changes to third-party service contracts are expected.

## 5. Sign-off

Requested by: Community Platform. Review: Architecture board (pending).
