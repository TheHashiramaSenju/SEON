# Contributing to SEON

## Engineering principles

1. Preserve the boundaries between TUI, central server, model adapters and worker.
2. The LLM may propose actions; application policy code authorizes them.
3. Never trust client-supplied user IDs or resource ownership claims.
4. Scope every project, session, artifact and execution to an authenticated owner.
5. Never execute untrusted commands on the central application host.
6. Add tests with implementation and update documentation when behaviour changes.
7. Record significant architecture choices as Architecture Decision Records (ADRs).
8. Keep user data, credentials, model weights and runtime files out of Git.

## Development setup

Use Python 3.12 and `uv`. Follow `docs/05-operations/local-development.md`.

```bash
uv sync --all-packages --all-groups
uv run ruff check .
uv run ruff format --check .
uv run pyright
uv run pytest
```

## Branch naming

- `feat/<short-description>`
- `fix/<short-description>`
- `docs/<short-description>`
- `refactor/<short-description>`
- `test/<short-description>`
- `security/<short-description>`

## Commit messages

Use Conventional Commit prefixes: `feat:`, `fix:`, `docs:`, `test:`,
`refactor:`, `chore:` and `security:`.

Example: `feat(agent): add bounded tool execution loop`.

## Changes and reviews

A change should explain its motivation, implementation, tests, security impact,
operational impact and any database migration. Do not merge code that bypasses
ownership checks, tool policies or execution isolation.

## Dependencies

Review maintenance status, license, security advisories and transitive dependencies
before adding a package. Update lockfiles and third-party notices as appropriate.

## Security reports

Do not publish exploitable vulnerability details in public issues. Follow
[`SECURITY.md`](SECURITY.md).
