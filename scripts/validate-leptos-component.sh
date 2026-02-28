#!/usr/bin/env bash
set -euo pipefail

FILE="${1:-}"

if [[ -z "${FILE}" ]]; then
  echo "Usage: $0 <path-to-rust-component>" >&2
  exit 1
fi

if [[ ! -f "${FILE}" ]]; then
  echo "File not found: ${FILE}" >&2
  exit 1
fi

echo "Validating ${FILE}"

if ! rg -q '#\[component\]' "${FILE}"; then
  echo "Missing #[component] attribute." >&2
  exit 1
fi

if ! rg -q -- '->\s*impl\s+IntoView' "${FILE}"; then
  echo "Missing '-> impl IntoView' return type." >&2
  exit 1
fi

if rg -n -e 'className=' -e 'React\.' -e 'useState\(' -e 'useEffect\(' "${FILE}" >/dev/null; then
  echo "React-specific syntax detected. Remove JSX/React artifacts." >&2
  rg -n -e 'className=' -e 'React\.' -e 'useState\(' -e 'useEffect\(' "${FILE}" || true
  exit 1
fi

if rg -n '#[0-9A-Fa-f]{3,8}\b' "${FILE}" >/dev/null; then
  echo "Hardcoded hex colors detected. Prefer CSS variables/theme classes." >&2
  rg -n '#[0-9A-Fa-f]{3,8}\b' "${FILE}" || true
  exit 1
fi

echo "Validation passed."
