"""Transactional outbox operations backed by PostgreSQL.

TODO: Persist event intent in the same transaction as the state change that
caused it. Track publication and retry status without losing committed events.
"""
