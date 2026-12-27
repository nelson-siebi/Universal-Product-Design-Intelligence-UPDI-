#!/usr/bin/env bash
set -euo pipefail

# Cross-platform Linux/macOS installer for UPDI (and optional Engineering Team Protocol companion skill)

MODE=""
PROJECT_PATH=""
INCLUDE_ETP=false
DRY_RUN=false

usage() {
  cat <<'EOF'
Usage: ./scripts/install.sh --mode <global|project> [--project-path <path>] [--include-engineering-team] [--dry-run]

Options:
  --mode <global|project>       Install globally (~/.gemini/config/skills/) or per-project (<path>/.agents/skills/)
  --project-path <path>         Target project root (required when --mode project)
  --include-engineering-team    Also install companion skill: engineering-team-protocol
  --dry-run                     Preview planned operations without modifying disk
  -h, --help                    Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mode)
      MODE="${2:-}"
      shift 2
      ;;
    --project-path)
      PROJECT_PATH="${2:-}"
      shift 2
      ;;
    --include-engineering-team)
      INCLUDE_ETP=true
      shift
      ;;
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "UPDI Install Error: Unknown argument '$1'" >&2
      usage >&2
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

if [[ "${MODE}" != "global" && "${MODE}" != "project" ]]; then
  echo "UPDI Install Error: --mode must be 'global' or 'project'." >&2
  exit 1
fi

if [[ "${MODE}" == "global" ]]; then
  SKILLS_ROOT="${HOME}/.gemini/config/skills"
else
  if [[ -z "${PROJECT_PATH}" ]]; then
    echo "UPDI Install Error: --project-path is required when --mode is 'project'." >&2
    exit 1
  fi
  if [[ ! -d "${PROJECT_PATH}" ]]; then
    echo "UPDI Install Error: Target project path does not exist or is not a directory: '${PROJECT_PATH}'." >&2
    exit 1
  fi
  RESOLVED_PROJECT="$(cd "${PROJECT_PATH}" && pwd)"
  SKILLS_ROOT="${RESOLVED_PROJECT}/.agents/skills"
fi

copy_payload() {
  local src_root="$1"
  local target_dir="$2"
  local label="$3"

  echo "Installing ${label} -> ${target_dir}"
  if [[ "${DRY_RUN}" == true ]]; then
    echo "  [DRY-RUN] Create directory: ${target_dir}"
    echo "  [DRY-RUN] Copy: SKILL.md"
  else
    mkdir -p "${target_dir}"
    cp "${src_root}/SKILL.md" "${target_dir}/SKILL.md"
  fi

  for subdir in modules resources; do
    if [[ -d "${src_root}/${subdir}" ]]; then
      if [[ "${DRY_RUN}" == true ]]; then
        for f in "${src_root}/${subdir}"/*.md; do
          [[ -e "$f" ]] && echo "  [DRY-RUN] Copy: ${subdir}/$(basename "$f")"
        done
      else
        mkdir -p "${target_dir}/${subdir}"
        for f in "${src_root}/${subdir}"/*.md; do
          [[ -e "$f" ]] && cp "$f" "${target_dir}/${subdir}/$(basename "$f")"
        done
      fi
    fi
  done
}

copy_payload "${REPO_ROOT}" "${SKILLS_ROOT}/universal-product-design-intelligence" "UPDI"

if [[ "${INCLUDE_ETP}" == true ]]; then
  ETP_SRC="${REPO_ROOT}/companion-skills/engineering-team-protocol"
  if [[ ! -f "${ETP_SRC}/SKILL.md" ]]; then
    echo "UPDI Install Error: Companion skill not found at '${ETP_SRC}'." >&2
    exit 1
  fi
  copy_payload "${ETP_SRC}" "${SKILLS_ROOT}/engineering-team-protocol" "Engineering Team Protocol (ETP)"
fi

if [[ "${DRY_RUN}" == true ]]; then
  echo "Dry-run completed successfully."
else
  echo "Installation completed successfully."
fi
