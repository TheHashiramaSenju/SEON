.PHONY: install lock lint format typecheck test check

install:
	uv sync --all-packages --all-groups

lock:
	uv lock

lint:
	uv run ruff check .

format:
	uv run ruff format .

format-check:
	uv run ruff format --check .

typecheck:
	uv run pyright

test:
	uv run pytest -ra

check: lint format-check typecheck test
