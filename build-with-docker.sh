#!/usr/bin/env bash
# Builds the AMOS ISO inside a Debian 13 container. Works on any Linux, on WSL2 and on
# Windows/macOS with Docker Desktop. Needs ~25 GB free disk space and an internet connection.
set -euo pipefail
cd "$(dirname "$0")"
docker run --rm --privileged -v "$PWD":/amos -w /amos debian:trixie \
	bash -c "apt-get update && apt-get install -y live-build && bash ./build.sh"
