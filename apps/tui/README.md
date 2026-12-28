# SEON TUI

The Textual-based terminal client. It communicates with the central SEON API via
the shared client SDK. It must not connect directly to PostgreSQL, model-serving
endpoints or execution hosts.

Run during development with `uv run --package seon-tui seon` after workspace sync.
