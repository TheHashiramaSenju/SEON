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
