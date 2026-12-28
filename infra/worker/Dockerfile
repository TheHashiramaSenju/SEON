# Worker image scaffold only; not a security boundary by itself.
# The final worker must run non-root with explicit resource, filesystem and
# network restrictions enforced by the container runtime/host policy.
FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

RUN useradd --create-home --uid 10001 seon
WORKDIR /app
COPY --chown=seon:seon . /app
USER 10001:10001

# Add the reviewed worker installation and entry point when implemented.
CMD ["python", "-m", "seon_worker.main"]
