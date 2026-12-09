#!/bin/bash
# Builds current.json for a release and signs it with Ed25519, following the recipe
# DeployEx documents under "Signing monitored-app releases" in
# https://github.com/deployex/deployex/blob/main/guides/docs/yaml/README.md
#
# Usage: scripts/sign_release.sh <version> <tarball-path> <private-key-path> <output-dir>
#
# Writes <output-dir>/current.json and <output-dir>/current.json.sig. Run it locally
# against a throwaway key to try the recipe, or from CI with the private key written from
# a secret (see .github/workflows/release.yml).
set -euo pipefail

if [[ $# -ne 4 ]]; then
  echo "Usage: $0 <version> <tarball-path> <private-key-path> <output-dir>" >&2
  exit 1
fi

VERSION=$1
TARBALL=$2
PRIVATE_KEY=$3
OUTPUT_DIR=$4

mkdir -p "$OUTPUT_DIR"

CHECKSUM=$(sha256sum "$TARBALL" | awk '{print $1}')

jq -n --arg version "$VERSION" --arg checksum "$CHECKSUM" \
  '{version: $version, checksum: $checksum}' > "$OUTPUT_DIR/current.json"

openssl pkeyutl -sign -rawin -inkey "$PRIVATE_KEY" \
  -in "$OUTPUT_DIR/current.json" -out "$OUTPUT_DIR/current.json.sig"

echo "Wrote $OUTPUT_DIR/current.json and $OUTPUT_DIR/current.json.sig (checksum $CHECKSUM)"
