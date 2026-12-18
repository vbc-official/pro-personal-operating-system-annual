import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
