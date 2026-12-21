FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates && rm -rf /var/lib/apt/lists/*
COPY --from=ghcr.io/astral-sh/uv:latest /uv /usr/local/bin/uv

# Upstream pins Python ==3.14.10, so uv fetches its own interpreter. Empty FCC_VERSION installs the latest release.
ARG FCC_VERSION=
ENV UV_TOOL_DIR=/opt/uv-tools UV_TOOL_BIN_DIR=/usr/local/bin UV_PYTHON_INSTALL_DIR=/opt/uv-python
RUN uv tool install --python 3.14.10 "free-claude-code${FCC_VERSION:+==$FCC_VERSION}"

# Upstream keeps all state in ~/.fcc. HOME=/data puts it on the volume.
ENV HOME=/data HOST=0.0.0.0 PORT=8082 FCC_OPEN_BROWSER=false
WORKDIR /data
EXPOSE 8082
CMD ["fcc-server"]
