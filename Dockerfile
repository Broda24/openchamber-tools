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

# Optional: Debian's Go toolchain. Uncomment when a project needs Go.
# RUN apt-get update \
#  && apt-get install -y --no-install-recommends golang-go \
#  && rm -rf /var/lib/apt/lists/*

LABEL org.opencontainers.image.source="https://github.com/Broda24/openchamber-tools"
LABEL org.opencontainers.image.description="Official OpenChamber image with extra development tools"

USER openchamber
