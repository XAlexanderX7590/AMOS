#!/usr/bin/env bash
# Builds the AMOS installer ISO. Run as root on Debian 13 (or use build-with-docker.sh).
# Created by Alexandru Micleusescu.
set -euo pipefail
cd "$(dirname "$0")"

if [ "$(id -u)" -ne 0 ]; then echo "Please run as root:  sudo ./build.sh"; exit 1; fi
if ! command -v lb >/dev/null 2>&1; then apt-get update && apt-get install -y live-build; fi

# Files checked out on Windows lose their executable bit and may get CRLF line endings: fix both.
find auto config -type f \( -path '*/hooks/*' -o -path 'auto/*' -o -path '*/usr/bin/*' -o -path '*/usr/lib/amos/*' \) \
	-exec sed -i 's/\r$//' {} + -exec chmod 0755 {} +

lb clean --purge || true
lb config
lb build 2>&1 | tee build.log

iso=$(ls -1 ./*.iso | head -n1)
mv "$iso" AMOS-1.0-amd64.iso
sha256sum AMOS-1.0-amd64.iso > AMOS-1.0-amd64.iso.sha256
echo
echo "Done: $(pwd)/AMOS-1.0-amd64.iso"
