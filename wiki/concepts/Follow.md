---
type: concept
kind: term
tags: [vocabulary, social]
created: 2026-12-07
updated: 2026-12-07
sources: 1
---
# Follow

One-directional subscription: following an account puts its posts in your timeline.

## Wording

**Request wording**
- "follow", "account the user follows", "followers" (CR-2026-014 MB-101, MB-110)

**Code wording**
- `followers` association table (`follower_id`, `followed_id`) —
  `code/microblog/app/models.py:88-95`
- `User.follow/unfollow/is_following` — models.py:144-154;
  `followers_count/following_count` :156-164
- Routes `POST /follow/<username>`, `POST /unfollow/<username>` —
  `code/microblog/app/main/routes.py:114-153`
- API: read-only followers/following lists — `code/microblog/app/api/users.py:25-43`

## Notes

Mutual-follow, follow requests/privacy, and blocked lists do not exist; the doc doesn't
ask for them. "an account they follows publishes a new post" (MB-110) = a `Post` whose
`author` is in `self.following`.

## Related

[[Interface - follow and unfollow]] · [[Timeline (Home Feed)]] ·
[[REQ-MB-110 - Follower notifications for new posts]] · [[app.models]]
