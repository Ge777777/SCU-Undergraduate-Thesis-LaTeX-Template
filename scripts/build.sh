#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
MAIN_TEX="${REPO_ROOT}/main.tex"
PDF_PATH="${REPO_ROOT}/main.pdf"

configure_thesis_font_dir() {
  local font_root="${XDG_DATA_HOME:-${HOME}/.local/share}"
  local font_dir=""
  local candidate
  local candidates=()

  if [[ -n "${SCU_THESIS_FONT_DIR:-}" ]]; then
    candidates+=("${SCU_THESIS_FONT_DIR}")
  else
    candidates+=("${font_root}/fonts/scu-thesis-windows")
    candidates+=("${font_root}/fonts/windows-compat")
  fi

  for candidate in "${candidates[@]}"; do
    if [[ -d "${candidate}" ]]; then
      font_dir="${candidate}"
      break
    fi
  done

  if [[ -n "${font_dir}" ]]; then
    export OSFONTDIR="${font_dir}${OSFONTDIR:+:${OSFONTDIR}}"
  fi
}

usage() {
  cat <<'EOF'
Usage: scripts/build.sh [build|clean|rebuild|help]

Without arguments, build main.tex with XeLaTeX.
EOF
}

if ! command -v latexmk >/dev/null 2>&1; then
  echo "error: latexmk not found in PATH" >&2
  exit 1
fi

if [[ ! -f "${MAIN_TEX}" ]]; then
  echo "error: thesis template entry file not found: ${MAIN_TEX}" >&2
  exit 1
fi

configure_thesis_font_dir

action="${1:-build}"

cd "${REPO_ROOT}"

case "${action}" in
  build)
    latexmk -silent -xelatex -bibtex -interaction=nonstopmode -halt-on-error main.tex
    ;;
  clean)
    latexmk -c main.tex
    ;;
  rebuild)
    latexmk -c main.tex
    latexmk -silent -xelatex -bibtex -interaction=nonstopmode -halt-on-error main.tex
    ;;
  help|-h|--help)
    usage
    exit 0
    ;;
  *)
    usage >&2
    exit 1
    ;;
esac

if [[ "${action}" != "clean" ]]; then
  if [[ ! -f "${PDF_PATH}" ]]; then
    echo "error: expected PDF was not generated: ${PDF_PATH}" >&2
    exit 1
  fi
  echo "PDF: ${PDF_PATH}"
fi
