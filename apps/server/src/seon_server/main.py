"""SEON central API server entry point."""

import uvicorn
from fastapi import FastAPI

app = FastAPI(
    title="SEON API",
    version="0.1.0",
    description="Central API for the SEON engineering platform",
)


@app.get("/health", tags=["health"])
async def health() -> dict[str, str]:
    """Return basic process health; not a full dependency readiness check."""
    return {"status": "ok", "service": "seon-server"}


def run() -> None:
    """Run the local development server."""
    uvicorn.run("seon_server.main:app", host="127.0.0.1", port=8000, reload=True)
