# Official OpenChamber as the base, with a small set of development tools.
# The official image supplies OpenChamber, OpenCode, Node, bun, git, python3 and ssh.
FROM ghcr.io/openchamber/openchamber:latest

USER root
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
 && apt-get upgrade -y \
 && apt-get install -y --no-install-recommends \
      curl \
      ripgrep \
      jq \
      gh \
      python3-venv \
      python3-pip \
      python3-dev \
      build-essential \
      pkg-config \
      procps \
      unzip \
      zip \
 && rm -rf /var/lib/apt/lists/*

# OpenCode CLI for tools and extensions that call `opencode`.
# The version is taken from the OpenCode server bundled in the base image.
ARG OPENCODE_CLI_FALLBACK_VERSION=2.5.1
RUN set -eux; \
    OPENCODE_VERSION="$(ls -d /home/openchamber/node_modules/.bun/@opencode+server@* 2>/dev/null \
      | sed -E 's|.*/@opencode\+server@([0-9]+\.[0-9]+\.[0-9]+).*|\1|' \
      | sort -V | tail -n 1)"; \
    if [ -z "$OPENCODE_VERSION" ]; then OPENCODE_VERSION="${OPENCODE_CLI_FALLBACK_VERSION}"; fi; \
    echo "Installing OpenCode CLI ${OPENCODE_VERSION}"; \
    curl -fsSL https://opencode.ai/v2/install | bash -s -- --version "$OPENCODE_VERSION" --no-modify-path; \
    install -m 0755 /root/.opencode/bin/opencode /usr/local/bin/opencode; \
    rm -rf /root/.opencode; \
    opencode --version

# Optional: Debian's Go toolchain. Uncomment when a project needs Go.
# RUN apt-get update \
#  && apt-get install -y --no-install-recommends golang-go \
#  && rm -rf /var/lib/apt/lists/*

LABEL org.opencontainers.image.source="https://github.com/Broda24/openchamber-tools"
LABEL org.opencontainers.image.description="Official OpenChamber image with extra development tools"

USER openchamber
