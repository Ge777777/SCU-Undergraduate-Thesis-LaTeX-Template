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
  if git_root="$(git rev-parse --show-toplevel 2>/dev/null)" && [[ "${git_root}" == "${REPO_ROOT}" ]]; then
    mapfile -d '' package_files < <(git ls-files -z)
    if [[ "${#package_files[@]}" -eq 0 ]]; then
      echo "error: no tracked files found to package" >&2
      exit 1
    fi
    zip -q "${OUTPUT_ZIP}" "${package_files[@]}"
  else
    package_paths=(
      ".gitignore"
      ".latexmkrc"
      "LICENSE"
      "README.md"
      "main.tex"
      "refs.bib"
      "thesis-tocloft-shim.sty"
      "chapters"
      "figures"
      "scripts"
    )
    existing_package_paths=()
    for package_path in "${package_paths[@]}"; do
      if [[ -e "${package_path}" ]]; then
        existing_package_paths+=("${package_path}")
      fi
    done
    zip -qr "${OUTPUT_ZIP}" "${existing_package_paths[@]}" \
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
  fi
)

if [[ ! -f "${OUTPUT_ZIP}" ]]; then
  echo "error: expected package was not generated: ${OUTPUT_ZIP}" >&2
  exit 1
fi

echo "Package: ${OUTPUT_ZIP}"
