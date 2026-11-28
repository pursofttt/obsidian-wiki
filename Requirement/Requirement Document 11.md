# Requirement Document 11 — Login & Account Security

> Summary: Specifies the login page and account security features — authentication, password reset, session management, and account lockout — extending earlier authentication requirements (FR-6, FR-8) and applying [[Architecture Spec]] for session handling.

## 1. Overview

- **Purpose:** Specify the login page and account security features for the web application.
- **Extends:** Authentication requirements introduced in earlier documents — FR-6 ([[Requirement Document 3]]) and FR-8 ([[Requirement Document 4]]).
- **Applies:** [[Architecture Spec]] for session handling.
- **Scope:**
  - Login page
  - Password reset
  - Session management
  - Account lockout
- **Out of scope:**
  - Single sign-on
  - Social login providers (planned for a later release)

## 2. Functional Requirements

1. **FR-9 (Must):** Authenticate users with email and password and create a session per the Architecture Spec.
2. **FR-10 (Must):** Offer a 'Forgot password' flow that emails a reset link valid for 30 minutes.
3. **FR-11 (Must):** Lock the account for 15 minutes after 5 consecutive failed logins and notify the user by email.
4. **FR-12 (Should):** View and revoke active sessions from an account security page.
5. **FR-13 (Could):** Display a home dashboard banner prompting users to change passwords older than 180 days.

## 3. Non-Functional Requirements

1. **NFR-4 (Must):** Keep the login endpoint p95 response time under 1.5 seconds at 500 concurrent users.
2. **NFR-5 (Must):** Hash all credentials with bcrypt (cost factor >= 12) and never log them.
3. **NFR-6 (Should):** Meet WCAG 2.1 AA accessibility level on the login page.

## 4. User Flows

### Primary login flow

1. Open the login page and enter email and password.
2. Validate credentials against the user store.
3. On success, issue a session token per the Architecture Spec and redirect to the home dashboard.
4. On failure, show a generic error and record the failed attempt for lockout tracking.

### Password reset flow

1. Request a reset from the login page.
2. Email a single-use link that expires after 30 minutes.
   - Reuse the login page styling on the reset page.

## 5. Acceptance Criteria

- Redirect to the home dashboard within 2 seconds for valid credentials.
- Trigger lockout and a notification email on the fifth failed login.
- Show an error with the option to request a new link for expired reset links.

## 6. Open Questions

- Lockout duration configurable per tenant? (Owner: Product, due 5 Dec)
- CAPTCHA required after 3 failed attempts? (Owner: Security)

## Related notes

- [[Architecture Spec]] — basis for session handling in FR-9 and the primary login flow.
- [[Requirement Document 9]] — same login and account security scope (FR-9 to FR-13, NFR-4 to NFR-6).
- [[Requirement Document 8]] — same login and account security scope (FR-9 to FR-13, NFR-4 to NFR-6).
- [[Requirement Document 7]] — same login and account security scope (FR-9 to FR-13, NFR-4 to NFR-6).
- [[Requirement Document 6]] — same login and account security scope (FR-9 to FR-13, NFR-4 to NFR-6).
- [[Requirement Document 5]] — same login and account security scope (FR-9 to FR-13, NFR-4 to NFR-6).
- [[Requirement Document 4]] — FR-7 email/password sign-in and FR-8 rate-limited failed logins, extended by FR-9 and FR-11.
- [[Requirement Document 3]] — FR-6 authentication and the home dashboard referenced by FR-9 and FR-13.
- [[Requirement Document 10]] — document upload storage requirement (FR-100).
- [[Requirement Document 1]] — FR-1 web-form document upload for the same web application.
