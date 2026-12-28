#!/usr/bin/env bash
set -Eeuo pipefail
uv run --package seon-server alembic -c apps/server/alembic.ini upgrade head
