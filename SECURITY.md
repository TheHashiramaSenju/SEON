# Security Policy

## Scope

This policy covers SEON source code, supported releases and project-managed services.

## Reporting

Do not disclose exploitable vulnerabilities in public issues. Use GitHub private
vulnerability reporting when enabled, or contact the designated maintainer through
a separately agreed private channel.

Include the affected component, impact, reproduction steps and suggested mitigation.
Do not include real user credentials, personal information or private datasets.

## Security priorities

- Account provisioning, password verification and session lifecycle.
- Server-side authorization and cross-user isolation.
- File/path handling and artifact access.
- Prompt injection and untrusted tool output.
- Tool authorization and approval workflows.
- Remote execution sandboxing and resource limits.
- Secret management, audit records and backup restoration.

Security-sensitive changes require tests. A successful CI run is not a substitute
for a security review or deployment threat assessment.
