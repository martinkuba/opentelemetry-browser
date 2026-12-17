#!/usr/bin/env bash
#
# Generates TypeScript constants for the client-side semantic conventions into
# "src/semconv/" of each package listed in PACKAGES.
#
# Usage: scripts/semconv/generate.sh
#
# Requires Docker. To upgrade, bump REGISTRY_VERSION (and WEAVER_VERSION to the
# one pinned in the registry's versions.env), rerun, and commit the result.

set -euo pipefail

# Release tag of https://github.com/open-telemetry/semantic-conventions-client-side
REGISTRY_VERSION=v0.2.0-dev
# Weaver release used by the registry at REGISTRY_VERSION (see its versions.env)
WEAVER_VERSION=v0.29.0

PACKAGES=(instrumentation sdk)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/../.." && pwd)"
REGISTRY_URL="https://github.com/open-telemetry/semantic-conventions-client-side@${REGISTRY_VERSION}[model]"

OUT_DIR="$(mktemp -d)"
trap 'rm -rf "${OUT_DIR}"' EXIT

docker run --rm --platform linux/amd64 \
  --user "$(id -u):$(id -g)" \
  -e HOME=/tmp \
  -v "${SCRIPT_DIR}/templates:/weaver/templates:ro" \
  -v "${OUT_DIR}:/output" \
  "otel/weaver:${WEAVER_VERSION}" \
  registry generate \
  --v2 \
  --registry="${REGISTRY_URL}" \
  --templates=/weaver/templates \
  --param "registry_url=${REGISTRY_URL}" \
  ts \
  /output/

for package in "${PACKAGES[@]}"; do
  dest="${ROOT_DIR}/packages/${package}/src/semconv"
  rm -rf "${dest}"
  mkdir -p "${dest}"
  cp "${OUT_DIR}"/*.ts "${dest}/"
done

cd "${ROOT_DIR}"
npx biome format --write $(printf 'packages/%s/src/semconv ' "${PACKAGES[@]}")
