# ADR 0004: Identity and Session Management

- **Status:** Accepted
- **Date:** 2027-01-02

## Context

SEON needs institutional-email registration, email ownership verification,
administrator approval and revocable authentication sessions for TUI users.

## Decision

Use the account lifecycle:

`PENDING_EMAIL_VERIFICATION -> PENDING_APPROVAL -> ACTIVE`

A registration can also be rejected; an active account can be suspended.
Passwords are hashed with Argon2id. Email verification uses a random,
time-limited, single-use token whose hash is stored by the server. After
successful login, the TUI receives an opaque session token; the server stores
its hash and checks session and account status on protected requests.

Administrator approval is an authenticated, authorized server-side action.
The administrator does not send a cookie or session token to the researcher.

## Consequences

- Email verification and administrator approval remain separate checks.
- Session revocation and account suspension take effect server-side.
- Browser cookies are not required for the primary TUI authentication flow.
- Email delivery must occur outside the database transaction; reliable delivery
  and retry behaviour must be specified in the notification implementation.

## Alternatives considered

- Activating accounts immediately after email verification.
- Using browser cookies for the TUI.
- Storing raw verification or session tokens in the database.
