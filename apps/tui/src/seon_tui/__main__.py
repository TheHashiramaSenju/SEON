"""SEON TUI entry point."""


def main() -> None:
    """Launch the SEON terminal application."""
    from seon_tui.app import SeonApp

    SeonApp().run()


if __name__ == "__main__":
    main()
