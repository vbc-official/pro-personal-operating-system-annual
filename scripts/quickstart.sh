#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="500"
SKILL_SLUG="pro-personal-operating-system-annual"
REPO_URL="https://github.com/vbc-official/pro-personal-operating-system-annual.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Past-Year Artifacts" "Highlights/lowlights from calendar, photos, journal, work wins, and major milestones of the last 12 months."
  printf '  - %s: %s\n' "Core Life Pillars" "Satisfaction ratings (1-10) across Career/Craft, Health/Energy, Relationships, Finances, and Fun/Adventure."
  printf '  - %s: %s\n' "Non-Negotiable Values" "3-5 personal principles that define a life well-lived for the user."
  printf '  - %s: %s\n' "Next-Year Constraints" "Known major upcoming events (moves, family changes, big launches, sabbaticals)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Completed Past-Year Highlights, Drains, and Lessons worksheet."
  printf '%s\n' "2. [ ] Life Pillars 1-to-10 scorecard and target state definitions."
  printf '%s\n' "3. [ ] 1-Page Personal Operating System (Values, Theme, Top 3 Priorities, Stop-Doing List)."
  printf '%s\n' "4. [ ] Calendar-ready Daily/Weekly/Quarterly/Annual review cadence checklist."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
