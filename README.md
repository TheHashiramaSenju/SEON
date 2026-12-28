# SEON

**Autonomous AI Engineering Platform**

SEON (Self-hosted engineering and omics node) is a multi-user, terminal-based AI engineering platform. Its first phase
focuses on a secure TUI client, a central application server, a provider-independent
model gateway, a single-agent execution runtime, persistent project workspaces,
Git integration and isolated remote execution.

## Product direction

- **Phase 1 — Personal and multi-user engineering workspace:** TUI, accounts,
  projects, sessions, model adapters, single-agent tools, Git, remote execution,
  context management, security and single-node deployment.
- **Phase 2 — Autonomous multi-agent engineering:** dynamic workers, orchestration,
  specialist agents, advanced evaluation and optional Model Court.
- **Phase 3 — Institute-scale infrastructure:** Kubernetes, HPC, Slurm integration,
  CUDA, distributed computing, observability, LLMOps and statistical intelligence.

The roadmap describes intended capabilities. It must not be read as a claim that
those capabilities are already implemented.

## Phase 1 architecture

- `apps/tui/` — Textual terminal user interface installed on user machines.
- `apps/server/` — central FastAPI control plane and agent runtime.
- `apps/execution-worker/` — separately deployed, isolated command/file worker.
- `packages/contracts/` — shared, versioned data contracts.
- `packages/client-sdk/` — TUI-to-server API client.
- `infra/` — deployment templates and operational scripts.
- `docs/` — product, architecture, security, learning and operations records.

The TUI does not connect directly to PostgreSQL or model-serving endpoints. It
communicates with the central server. The server authenticates users, enforces
ownership and permissions, manages runs, calls model adapters and dispatches
approved work to execution workers.

## Repository status

Architecture and repository foundation under development. See
[`docs/00-product/phase-1-scope.md`](docs/00-product/phase-1-scope.md).

## Development requirements

- Python 3.12
- `uv` for Python workspace and lockfile management
- Git
- PostgreSQL for integration/development environments
- Docker Engine and Docker Compose where needed

See [`docs/05-operations/local-development.md`](docs/05-operations/local-development.md)
and [`CONTRIBUTING.md`](CONTRIBUTING.md).

## Security

Never commit credentials, private keys, production configuration, user data,
model weights or private institutional infrastructure details. Read `SECURITY.md`
and `docs/03-security/` before implementing account, file or execution features.

## License

SEON source code is intended to be distributed under Apache License 2.0. See
[`LICENSE`](LICENSE). Third-party software, models, tokenizers and datasets retain
their own licenses. Confirm project ownership and copyright notices before public
release or distribution.
