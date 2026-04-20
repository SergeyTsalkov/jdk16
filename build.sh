#!/usr/bin/env bash
set -euo pipefail

# Generate version: YYYYMMDD.HHMMSS-1 (UTC)
SEMVER="$(date -u +%Y%m%d.%H%M%S)"

export SEMVER

echo "Building package with version: $SEMVER"

nfpm package -p deb
