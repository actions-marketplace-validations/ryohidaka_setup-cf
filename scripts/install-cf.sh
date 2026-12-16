#!/usr/bin/env bash
# Installs the cf npm package globally.
#
# Environment:
#   CF_VERSION  Version of cf to install: latest, a version such as 1, 1.1 or 1.1.0,
#               or a prerelease such as 1.0.0-rc.9

set -euo pipefail

# Accept only plain versions, so a spec such as npm:other-pkg cannot install another package as cf.
# A prerelease needs the full major.minor.patch version.
version_pattern='^(latest|[0-9]+(\.[0-9]+){0,2}|[0-9]+\.[0-9]+\.[0-9]+-[0-9A-Za-z.-]+)$'
if [[ ! "$CF_VERSION" =~ $version_pattern ]]; then
	echo "::error::Invalid version: $CF_VERSION (use latest, a version such as 1.1.0 or a prerelease such as 1.0.0-rc.9)"
	exit 1
fi

# Install outside the caller's workspace so its .npmrc does not apply.
cd "$RUNNER_TEMP"
npm install --global --no-audit --no-fund "cf@${CF_VERSION}"

cf --version
