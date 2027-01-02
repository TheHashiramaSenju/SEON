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
