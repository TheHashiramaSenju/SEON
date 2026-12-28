"""Smoke tests for the initial repository scaffold."""

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def test_root_readme_exists() -> None:
    assert (ROOT / "README.md").is_file()


def test_phase_one_scope_document_exists() -> None:
    assert (ROOT / "docs/00-product/phase-1-scope.md").is_file()


def test_license_is_apache_two() -> None:
    license_text = (ROOT / "LICENSE").read_text(encoding="utf-8")
    assert "Apache License" in license_text
    assert "Version 2.0" in license_text
