#!/usr/bin/env python3
"""Python runner and input validator for pro-personal-operating-system-annual."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "500",
  "slug": "pro-personal-operating-system-annual",
  "title": "Conducting an Annual Life Review and Designing Your Personal OS",
  "description": "Guides a comprehensive Annual Life Review across core life domains and synthesizes insights into a lightweight, actionable Personal Operating System (values, annual themes, and quarterly cadences).",
  "category": "Career, Productivity & Creator",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Past-Year Artifacts",
      "detail": "Highlights/lowlights from calendar, photos, journal, work wins, and major milestones of the last 12 months."
    },
    {
      "field": "Core Life Pillars",
      "detail": "Satisfaction ratings (1-10) across Career/Craft, Health/Energy, Relationships, Finances, and Fun/Adventure."
    },
    {
      "field": "Non-Negotiable Values",
      "detail": "3-5 personal principles that define a life well-lived for the user."
    },
    {
      "field": "Next-Year Constraints",
      "detail": "Known major upcoming events (moves, family changes, big launches, sabbaticals)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Conduct the Past-Year Calendar & Memory Audit",
      "actions": [
        "Review the past 12 months quarter-by-quarter to list Peak Energy Moments, Energy Drains, Proud Wins, and Costly Mistakes.",
        "Extract 3-5 honest personal lessons from the year."
      ]
    },
    {
      "stepTitle": "Score the 5-to-6 Core Life Pillars",
      "actions": [
        "Rate each pillar (1-10) on current satisfaction and identify the 1-2 lowest-scoring or highest-leverage pillars for next year.",
        "Write what a '9/10' looks like concretely in each priority pillar."
      ]
    },
    {
      "stepTitle": "Define Annual Theme, Top 3 Priorities & Stop-Doing List",
      "actions": [
        "Choose a memorable 2-to-4-word Annual Theme (e.g., 'Foundation & Depth', 'Build & Ship').",
        "Lock at most 3 major annual priorities and 3-5 explicit items for the 'Stop Doing' list."
      ]
    },
    {
      "stepTitle": "Assemble the 1-Page Personal OS Charter",
      "actions": [
        "Compile Core Values, Annual Theme, Top 3 Priorities, Daily Non-Negotiables, and Weekly/Quarterly Review cadences into one clean 1-page reference.",
        "Save the charter in an easily accessible pinned note so it guides weekly planning decisions."
      ]
    },
    {
      "stepTitle": "Schedule Quarterly Calibration Checkpoints",
      "actions": [
        "Put four 60-minute Quarterly Review blocks on the calendar (Q1-Q4) to audit alignment and launch each 12-week sprint.",
        "Pair each quarterly review with a 5-minute weekly check-in to keep daily actions tied to annual priorities."
      ]
    }
  ],
  "rules": [
    "Peak/Drain Formula: Replicate the conditions of your top 5 Peak Energy Moments and systematically cut the top 5 Energy Drains.",
    "Stop-Doing Rule: For every new major priority added, remove one existing recurring commitment.",
    "Cadence Hierarchy: 5-min Daily -> 45-min Weekly -> 60-min Quarterly -> Half-day Annual Review."
  ],
  "pitfalls": [
    "Writing 25 New Year's resolutions with zero system or calendar cadence to revisit them.",
    "Judging yourself harshly during the review instead of treating past data like a curious scientist.",
    "Building a 40-page Notion Life OS dashboard that never gets opened after January.",
    "Setting goals based on social status ('what sounds impressive') rather than genuine personal values."
  ],
  "checklist": [
    "Completed Past-Year Highlights, Drains, and Lessons worksheet.",
    "Life Pillars 1-to-10 scorecard and target state definitions.",
    "1-Page Personal Operating System (Values, Theme, Top 3 Priorities, Stop-Doing List).",
    "Calendar-ready Daily/Weekly/Quarterly/Annual review cadence checklist."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
