#!/usr/bin/env bash
# Scaffold private local org state in ~/.gemini/config/org/ without overwriting existing files.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="${SCRIPT_DIR}/../templates/org"
TARGET_DIR="${HOME}/.gemini/config/org"

mkdir -p "${TARGET_DIR}"

for src in "${TEMPLATE_DIR}"/*.md; do
  name="$(basename "${src}")"
  dest="${TARGET_DIR}/${name}"
  if [ -e "${dest}" ]; then
    echo "SKIP (exists): ${dest}"
  else
    cp "${src}" "${dest}"
    echo "CREATED:       ${dest}"
  fi
done

echo ""
echo "Done. Edit the markdown files in ${TARGET_DIR} with your company's private details."
echo "Keep ${TARGET_DIR} local — never commit your private org state to a public repo."
