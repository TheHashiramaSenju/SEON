#!/usr/bin/env bash
set -Eeuo pipefail

# SEON Phase 1 scaffold
# Run this script FROM the SEON repository root.
# It creates only missing files and never overwrites existing files.
# Generated source files are documentation placeholders, not implementations.

ROOT="${SEON_ROOT:-$PWD}"

if [[ ! -d "$ROOT/apps/server/src/seon_server" || ! -d "$ROOT/packages/contracts/src/seon_contracts" ]]; then
    cat >&2 <<'EOF'
ERROR: This does not look like the SEON repository root.
Run this script with your current directory set to the SEON root, where
apps/server/src/seon_server/ and packages/contracts/src/seon_contracts/ exist.
EOF
    exit 1
fi

created=0
skipped=0

create_file() {
    local relative_path="$1"
    local destination="$ROOT/$relative_path"
    local parent
    parent="$(dirname "$destination")"

    if [[ -e "$destination" ]]; then
        printf 'SKIP    %s (already exists; left unchanged)\n' "$relative_path"
        ((skipped+=1))
        return 0
    fi

    mkdir -p "$parent"
    cat > "$destination"
    printf 'CREATED %s\n' "$relative_path"
    ((created+=1))
}

# -----------------------------------------------------------------------------
# Documentation: contract specification and architecture decision records
# -----------------------------------------------------------------------------

create_file "docs/04-protocols/tool-contracts.md" <<'EOF'
# SEON Tool Contracts

**Status:** Draft  
**Scope:** Phase 1

## 1. Purpose

Describe the common contract for capabilities that the SEON agent may request.
A tool is an agent-facing capability; it is not the underlying infrastructure
connector or the policy engine.

## 2. Tool definition

Document the required identity, description, input schema and execution method.

## 3. Execution context

Document how the authenticated user, project, request identifier and authorized
resource context are supplied. Secrets must not be exposed to the model.

## 4. Invocation lifecycle

Document model tool-call proposal, tool lookup, argument validation,
authorization, execution, result handling and return to the model.

## 5. Results and errors

Specify the normalized success result and expected error categories.

## 6. Authorization and approval

Specify permission checks. Job submission must require a valid, recorded
researcher approval for the exact execution plan being submitted.

## 7. Registration

Document explicit tool registration and duplicate-name handling.

## 8. Security requirements

Document input validation, resource ownership, least privilege, audit events,
timeouts and restrictions on secrets and arbitrary command execution.

## 9. Contract tests

List the tests every built-in tool must pass.

---

This document is a scaffold. Finalize it alongside the Tool interface and tests.
EOF

create_file "docs/decisions/0001-phase1-modular-architecture.md" <<'EOF'
# ADR 0001: Phase 1 Modular Architecture

- **Status:** Accepted
- **Date:** 2027-01-02

## Context

SEON Phase 1 needs a single-agent workflow with model access, controlled tools,
researcher-owned HPC connections and PBS job execution. Provider-specific
behaviour must not leak into the agent or generic execution services.

## Decision

Use explicit, domain-owned interfaces for the model provider, agent tools and
HPC connectors. Generic components depend on these interfaces rather than on
concrete provider implementations. Use explicit registration; do not build a
dynamic plugin loader for Phase 1.

## Consequences

- Implementations can be tested independently through shared contract tests.
- Provider-specific translation stays inside adapters/connectors.
- Contracts may evolve when a genuine new requirement cannot be represented.
- Do not create duplicate interfaces where an existing implementation already
  provides the same responsibility; inspect and consolidate first.

## Alternatives considered

- Direct imports of concrete providers throughout the application.
- A universal connector/plugin framework.
EOF

create_file "docs/decisions/0002-researcher-owned-hpc-connections.md" <<'EOF'
# ADR 0002: Researcher-Owned HPC Connections

- **Status:** Accepted
- **Date:** 2027-01-02

## Context

Researchers need to connect SEON to HPC accounts they are individually
authorized to use. SEON must preserve the researcher's identity and access
boundaries when operating on an external cluster.

## Decision

HPC connections are owned by individual researchers. Each connection is
associated with its owner, scheduler type and non-secret connection metadata.
Credentials are stored and accessed through a protected credential mechanism;
they are never sent to the LLM or written to ordinary logs.

## Consequences

- Every connection operation must enforce ownership and authorization.
- Knowing a connection identifier is not sufficient to access it.
- SEON acts using the researcher's authorized HPC identity.
- Phase 1 supports PBS; other schedulers are outside the current implementation
  scope.

## Alternatives considered

- A centrally shared institutional HPC identity.
- Administrator-managed credentials shared across researchers.
EOF

create_file "docs/decisions/0003-explicit-job-submission-approval.md" <<'EOF'
# ADR 0003: Explicit Researcher Approval Before Job Submission

- **Status:** Accepted
- **Date:** 2027-01-02

## Context

The agent can propose execution plans and resource requirements, but model
output is not an authorization decision and must not directly trigger HPC work.

## Decision

SEON validates an execution plan deterministically and presents it to the
researcher. The researcher must explicitly approve the plan before SEON submits
that plan through the researcher's HPC connection.

Approval must be bound to the specific plan being submitted. Changes to material
execution parameters require renewed validation and approval.

## Consequences

- The LLM proposes; SEON policy validates; the researcher approves; the HPC
  scheduler decides when and where the job runs.
- The submission path must verify a valid approval record.
- Tool availability alone must never authorize job submission.

## Alternatives considered

- Autonomous submission based solely on model output.
- Administrator approval for every individual job.
EOF

create_file "docs/decisions/0004-identity-and-session-management.md" <<'EOF'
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
EOF

# -----------------------------------------------------------------------------
# Server-side interface and provider placeholders
# -----------------------------------------------------------------------------

create_file "apps/server/src/seon_server/models/contracts.py" <<'EOF'
"""Model-provider interface boundary for SEON Phase 1.

TODO: Inspect models/adapters/base.py and models/protocol.py first. Consolidate
any existing provider interface here rather than maintaining duplicate types.
Define the provider contract only after the shared request/response structures
in packages/contracts have been reviewed.
"""
EOF

create_file "apps/server/src/seon_server/tools/contracts.py" <<'EOF'
"""Agent-invokable Tool interface boundary for SEON Phase 1.

TODO: Inspect the existing tools package and shared seon_contracts.tools types.
Specify tool identity, description, input schema, execution context, result and
error behaviour before implementing the interface.
"""
EOF

create_file "apps/server/src/seon_server/execution/hpc/contracts.py" <<'EOF'
"""HPC connector interface boundary for SEON Phase 1.

TODO: Inspect execution/hpc/connector.py and execution/schedulers/base.py.
Choose one authoritative connector contract and reuse the shared HPC data
structures. Do not duplicate an existing interface.
"""
EOF

create_file "apps/server/src/seon_server/execution/hpc/registry.py" <<'EOF'
"""Explicit registry for Phase 1 HPC connector implementations.

TODO: Implement only after the canonical HPC connector contract is agreed.
Registration should be explicit (initially mock and PBS), reject duplicate
provider identifiers and avoid dynamic module discovery.
"""
EOF

create_file "apps/server/src/seon_server/execution/hpc/credentials.py" <<'EOF'
"""Protected access to researcher-owned HPC credentials.

TODO: Define the credential-storage boundary before implementation. Do not
store plaintext private keys in PostgreSQL or expose credentials to the model,
tool descriptions, API responses or logs. Use authenticated encryption and
keep encryption key material outside the database.
"""
EOF

# -----------------------------------------------------------------------------
# Identity, notification and persistence placeholders
# -----------------------------------------------------------------------------

create_file "apps/server/src/seon_server/identity/email_verification.py" <<'EOF'
"""Email ownership verification workflow for SEON accounts.

TODO: Define token generation, hashed token persistence, expiry, single-use
consumption, resend/rate-limit behaviour and the transition to
PENDING_APPROVAL. Keep this separate from administrator approval and login.
"""
EOF

create_file "apps/server/src/seon_server/notifications/email.py" <<'EOF'
"""Email delivery boundary for SEON Phase 1.

TODO: Implement a minimal configured SMTP sender and message templates. Email
sending must happen outside database transactions and must never log raw
verification tokens or other secrets.
"""
EOF

create_file "apps/server/src/seon_server/events/consumers/email_notifications.py" <<'EOF'
"""Outbox consumer for account-related email notifications.

TODO: Integrate with the existing outbox/event conventions. Make delivery
retryable and idempotent where possible; do not create a parallel event system.
"""
EOF

create_file "apps/server/src/seon_server/persistence/models/user.py" <<'EOF'
"""SQLAlchemy user/account model placeholder.

TODO: Inspect the existing persistence model conventions and migration setup.
The model must represent email verification, account status and administrator
approval metadata. Never store a plaintext password.
"""
EOF

create_file "apps/server/src/seon_server/persistence/models/email_verification.py" <<'EOF'
"""SQLAlchemy email-verification token model placeholder.

TODO: Store only a digest of the high-entropy raw token, with user association,
expiry and single-use consumption metadata.
"""
EOF

create_file "apps/server/src/seon_server/persistence/models/session.py" <<'EOF'
"""SQLAlchemy server-side session model placeholder.

TODO: Store only a digest of the opaque session token, with expiry, revocation
and activity metadata. Follow existing persistence conventions.
"""
EOF

create_file "apps/server/src/seon_server/persistence/models/hpc_connection.py" <<'EOF'
"""SQLAlchemy researcher-owned HPC connection model placeholder.

TODO: Store owner, non-secret connection metadata, scheduler type and a secure
credential reference. Do not store plaintext SSH private keys in this model.
"""
EOF

create_file "apps/server/src/seon_server/persistence/repositories/users.py" <<'EOF'
"""Repository boundary for user/account persistence.

TODO: Follow existing repository and transaction conventions; keep SQLAlchemy
queries out of identity business logic.
"""
EOF

create_file "apps/server/src/seon_server/persistence/repositories/email_verifications.py" <<'EOF'
"""Repository boundary for email-verification token persistence.

TODO: Support atomic one-time token consumption and expiry checks.
"""
EOF

create_file "apps/server/src/seon_server/persistence/repositories/sessions.py" <<'EOF'
"""Repository boundary for server-side session persistence.

TODO: Support token-digest lookup, expiry/revocation checks and session revoke.
"""
EOF

create_file "apps/server/src/seon_server/persistence/repositories/hpc_connections.py" <<'EOF'
"""Repository boundary for researcher-owned HPC connections.

TODO: Scope reads and mutations by authenticated owner; never rely on a
connection identifier alone for authorization.
"""
EOF

# -----------------------------------------------------------------------------
# Contract-test placeholders
# -----------------------------------------------------------------------------

create_file "apps/server/tests/contracts/test_model_provider_contract.py" <<'EOF'
"""Contract-conformance tests for ModelProvider implementations.

TODO: Add shared tests after the existing model adapter interface and protocol
have been inspected and consolidated.
"""
EOF

create_file "apps/server/tests/contracts/test_hpc_connector_contract.py" <<'EOF'
"""Contract-conformance tests for HPCConnector implementations.

TODO: Run the same conformance suite against the mock and PBS connectors once
the canonical connector contract has been agreed.
"""
EOF

create_file "apps/server/tests/contracts/test_tool_contract.py" <<'EOF'
"""Contract-conformance tests for registered SEON tools.

TODO: Test schema validation, execution context, authorization, normalized
results and error behaviour once the Tool contract has been agreed.
"""
EOF

printf '\nDone. Created: %d | Skipped (already existed): %d\n' "$created" "$skipped"
printf '\nNo existing files were overwritten. Generated Python files are placeholders, not implementations.\n'
printf 'No Alembic migration was generated: create it only after the actual database models are designed.\n'
printf '\nNext: inspect the six existing model/HPC/tool files before implementing or consolidating any interfaces.\n'
