"""Reconcile persisted SEON jobs with the authoritative PBS scheduler state.

Never blindly resubmit a job because SEON lost its connection or restarted.
"""
