# --- Python dependencies ---
FROM python:3.15-slim AS builder

COPY --from=ghcr.io/astral-sh/uv:0.13.15@sha256:9e1afff0fa28872489c48436636abdb8b81f1a7cb4ad2052e73cb28b834f0027 /uv /usr/local/bin/uv

WORKDIR /app

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project

# --- Runtime ---
FROM python:3.15-slim

WORKDIR /app

# L'image de base retarde de plusieurs points Debian sur libc, perl et zlib ;
# sans cette montée, le scan Grype bloquant du CI refuse chaque build.
RUN apt-get update && \
    apt-get upgrade -y --no-install-recommends && \
    rm -rf /var/lib/apt/lists/*

RUN groupadd --gid 10001 landing && \
    useradd --uid 10001 --gid landing --no-create-home --shell /usr/sbin/nologin landing

COPY --from=builder /app/.venv .venv/
COPY app/ app/

ENV PATH="/app/.venv/bin:$PATH"

EXPOSE 8000

USER 10001

CMD ["gunicorn", "--bind", "0.0.0.0:8000", "--workers", "1", "--no-control-socket", "app:create_app()"]
