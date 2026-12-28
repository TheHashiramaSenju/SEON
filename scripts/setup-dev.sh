#!/usr/bin/env bash
set -Eeuo pipefail

command -v uv >/dev/null 2>&1 || {
  echo "uv is required. See https://docs.astral.sh/uv/" >&2
  exit 1
}

uv python install 3.12
uv lock
uv sync --all-packages --all-groups

echo "SEON development environment is installed."
