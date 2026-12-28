"""Consume queued agent runs and execute the existing agent runtime.

TODO: A submitted user turn must not tie up the API request while the agent
works. Persist run state, support resume/cancellation, and make processing
idempotent. PBS jobs continue independently after the agent reports submission.
"""
