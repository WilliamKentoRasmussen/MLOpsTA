# Base image
FROM ghcr.io/astral-sh/uv:python3.12-trixie-slim

# Refresh the package index before installing build tools.
RUN apt update && \
    apt install --no-install-recommends -y build-essential gcc && \
    apt clean && rm -rf /var/lib/apt/lists/*

#Sets wd and copy with the same name
WORKDIR /
COPY uv.lock uv.lock
COPY pyproject.toml pyproject.toml

ENV UV_LINK_MODE=copy
RUN --mount=type=cache,target=/root/.cache/uv uv sync --locked --no-install-project
#RUN uv sync --locked --no-cache --no-install-project

COPY LICENSE LICENSE
COPY README.md README.md
COPY src/ src/
COPY data/ data/
RUN uv sync --locked --no-cache

ENTRYPOINT ["uv", "run", "--no-sync", "src/example_project/evaluate.py"]
