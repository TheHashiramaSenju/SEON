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
