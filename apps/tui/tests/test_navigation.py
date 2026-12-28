"""Initial TUI smoke tests."""

from seon_tui.app import SeonApp


def test_app_title() -> None:
    assert SeonApp.TITLE == "SEON"
