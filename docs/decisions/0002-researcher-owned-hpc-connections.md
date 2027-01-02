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
