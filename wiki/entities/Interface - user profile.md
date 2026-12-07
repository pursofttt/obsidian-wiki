---
type: entity
kind: interface
tags: [microblog, web, profile]
created: 2026-12-07
updated: 2026-12-07
---
# Interface - user profile

`GET /user/<username>` and `GET /user/<username>/popup`, `@login_required` —
`code/microblog/app/main/routes.py:71-94`. Templates `user.html`, `user_popup.html`.

## Contract

- Shows the user's avatar (Gravatar URL — `code/microblog/app/models.py:140-142`),
  `about_me`, follower/following counts, and their paginated posts.
- Carries the Follow/Unfollow and Send Message buttons →
  [[Interface - follow and unfollow]], [[Interface - send message]].
- Companion `GET /edit_profile` (:97-111) edits **only username and about_me** —
  `EditProfileForm` `code/microblog/app/main/forms.py:11-26`. There is **no setting for
  preferred language** (relevant to [[REQ-MB-109 - Preferred content language]]) and no
  2FA enrolment screen (relevant to [[REQ-MB-106 - Two-factor authentication]]).

## Related

[[app.main]] · [[User Account]]
