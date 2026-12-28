# NATS JetStream configuration

SEON uses PostgreSQL as the authoritative record store and NATS JetStream for
asynchronous event delivery. Publish event intent through the transactional
outbox; consumers must be idempotent. Configure persistence, retention, limits,
authentication, TLS, and backups for the institution's deployment environment.
