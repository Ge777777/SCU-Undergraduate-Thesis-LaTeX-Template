#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
DIST_DIR="${REPO_ROOT}/dist"
OUTPUT_ZIP="${DIST_DIR}/scu-undergraduate-thesis-latex-template.zip"

if ! command -v zip >/dev/null 2>&1; then
  echo "error: zip not found in PATH" >&2
  exit 1
fi

mkdir -p "${DIST_DIR}"
rm -f "${OUTPUT_ZIP}"

(
  cd "${REPO_ROOT}"
  zip -qr "${OUTPUT_ZIP}" . \
    -x ".git/*" \
    -x "dist/*" \
    -x "main.pdf" \
    -x "*.aux" \
    -x "*.bbl" \
    -x "*.blg" \
    -x "*.fdb_latexmk" \
    -x "*.fls" \
    -x "*.log" \
    -x "*.out" \
    -x "*.pdf" \
    -x "*.toc" \
    -x "*.xdv"
)

if [[ ! -f "${OUTPUT_ZIP}" ]]; then
  echo "error: expected package was not generated: ${OUTPUT_ZIP}" >&2
  exit 1
fi

echo "Package: ${OUTPUT_ZIP}"
