# PBS acceptance tests

## Local/mock tests
- Agent tool-call to validated PBS submission request.
- Script rendering and validation against site policy.
- Mock submission, status transitions, logs, cancellation, and retries.
- Outbox publication and idempotent consumers.
- Restart/reconciliation without duplicate job submission.
- User/project isolation and path traversal rejection.

## Real-cluster smoke test
Submit a harmless short job that reports its job ID, hostname, working directory,
selected environment and exit status. Verify status and logs through SEON.
Only after this succeeds should a small test pipeline be attempted.

## End-to-end acceptance
User signs in -> creates/selects project -> enters a natural-language task -> agent
inspects files and HPC capabilities -> prepares/validates script -> submits PBS job
-> receives job ID -> monitors asynchronously -> registers outputs/provenance ->
researcher sees status/logs/results in the TUI.
