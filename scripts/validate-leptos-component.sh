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

# Catch hardcoded rgb/rgba/hsl/hsla colors (allow inside color-mix() expressions)
# Strip color-mix(...) (one level of nested parens) first, then check remaining text
if sed -E 's/color-mix\([^()]*(\([^()]*\)[^()]*)*\)//g' "${FILE}" | rg -n -e '\b(rgb|rgba|hsl|hsla)\s*\(' >/dev/null 2>&1; then
  echo "Hardcoded rgb/rgba/hsl colors detected. Prefer CSS variables or color-mix()." >&2
  sed -E 's/color-mix\([^()]*(\([^()]*\)[^()]*)*\)//g' "${FILE}" | rg -n -e '\b(rgb|rgba|hsl|hsla)\s*\(' || true
  exit 1
fi

echo "Validation passed."
