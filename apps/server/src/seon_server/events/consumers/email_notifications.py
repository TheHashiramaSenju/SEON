"""Outbox consumer for account-related email notifications.

TODO: Integrate with the existing outbox/event conventions. Make delivery
retryable and idempotent where possible; do not create a parallel event system.
"""
