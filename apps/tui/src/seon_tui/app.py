"""Main SEON Textual application."""

from textual.app import App, ComposeResult
from textual.widgets import Footer, Header, Static


class SeonApp(App[None]):
    """Initial SEON TUI shell; screens are added incrementally."""

    TITLE = "SEON"
    SUB_TITLE = "Autonomous AI Engineering Platform"

    def compose(self) -> ComposeResult:
        yield Header()
        yield Static(
            "SEON repository scaffold is ready.\n"
            "Authentication, API connectivity and workspace views are not yet implemented.",
            id="welcome",
        )
        yield Footer()
