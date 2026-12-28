#!/usr/bin/env bash
set -Eeuo pipefail

# Basic tracked-secret filename guard; use a dedicated secret scanner as well.
if git ls-files | grep -E '(^|/)\.env($|\.)|(^|/)id_rsa$|\.(pem|key|p12|pfx)$'; then
  echo "Potentially sensitive tracked filename detected." >&2
  exit 1
fi

uv run ruff check .
uv run ruff format --check .
uv run pyright
uv run pytest -ra
