#!/usr/bin/env bash
set -Eeuo pipefail
uv run ruff check .
uv run ruff format --check .
