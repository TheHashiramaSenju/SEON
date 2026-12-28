"""SEON execution worker entry point.

The worker is intentionally not operational in the bootstrap scaffold. Do not
execute model-generated commands until authentication, workspace isolation,
resource limits and sandbox policies have been implemented and reviewed.
"""


def main() -> None:
    """Fail closed until the worker is implemented and secured."""
    raise NotImplementedError(
        "SEON execution worker is a scaffold and is not enabled yet."
    )
