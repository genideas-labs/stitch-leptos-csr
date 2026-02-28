#!/usr/bin/env bash
set -euo pipefail

URL="${1:-}"
OUTPUT="${2:-}"

if [[ -z "${URL}" || -z "${OUTPUT}" ]]; then
  echo "Usage: $0 <signed-url> <output-file>" >&2
  exit 1
fi

mkdir -p "$(dirname "${OUTPUT}")"
echo "Downloading Stitch asset..."

curl \
  --fail \
  --silent \
  --show-error \
  --location \
  --compressed \
  --connect-timeout 10 \
  "${URL}" \
  --output "${OUTPUT}"

echo "Saved: ${OUTPUT}"
