# Conducting an Annual Life Review and Designing Your Personal OS (Tổng kết năm Annual Life Review và thiết kế Hệ điều hành cá nhân)

> **Category / Danh mục:** Career, Productivity & Creator | **Repository:** `vbc-official/pro-personal-operating-system-annual` | **License:** MIT

- **EN:** Guides a comprehensive Annual Life Review across core life domains and synthesizes insights into a lightweight, actionable Personal Operating System (values, annual themes, and quarterly cadences).
- **VI:** **Tổng kết năm Annual Life Review và thiết kế Hệ điều hành cá nhân** - Hướng dẫn thực hiện tổng kết năm toàn diện trên các khía cạnh cuộc sống cốt lõi và tổng hợp thành Hệ điều hành cá nhân tinh gọn gồm giá trị, chủ đề năm và nhịp đánh giá quý.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Conducting an Annual Life Review and Designing Your Personal OS** (**Tổng kết năm Annual Life Review và thiết kế Hệ điều hành cá nhân**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Closing out a calendar year or birthday milestone with structured reflection instead of vague resolutions.
- Realigning career, health, relationships, and finances after a major life transition.
- Designing a cohesive Personal Operating System (Personal OS) connecting daily habits to 3-year direction.
- Replacing scattered goals with an integrated yearly theme, 'Stop Doing' list, and quarterly review cadence.

**Sample Prompts (EN / VI):**
- *"Use `pro-personal-operating-system-annual` to execute Conducting an Annual Life Review and Designing Your Personal OS for my current project."*
- *"Áp dụng skill `pro-personal-operating-system-annual` (Tổng kết năm Annual Life Review và thiết kế Hệ điều hành cá nhân) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Conducting an Annual Life Review and Designing Your Personal OS."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Reflect Before Planning: Looking honestly at the past 12 months reveals what actually energizes or drains you.
- Balance Across Life Pillars: Optimizing career at 100% while health and relationships decay is a losing trade.
- Lightweight Living System: A Personal OS fails if it takes 5 hours a week to maintain; keep it to 1-2 pages plus simple cadences.
- Subtraction Creates Space: Every great year starts with an explicit 'Stop Doing' list before adding new ambitions.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Past-Year Artifacts** | Highlights/lowlights from calendar, photos, journal, work wins, and major milestones of the last 12 months. |
| **Core Life Pillars** | Satisfaction ratings (1-10) across Career/Craft, Health/Energy, Relationships, Finances, and Fun/Adventure. |
| **Non-Negotiable Values** | 3-5 personal principles that define a life well-lived for the user. |
| **Next-Year Constraints** | Known major upcoming events (moves, family changes, big launches, sabbaticals). |

**Sample JSON Payload (`input.json`):**
```json
{
  "Past-Year Artifacts": "<Highlights/lowlights from calendar, photos, jour>",
  "Core Life Pillars": "<Satisfaction ratings (1-10) across Career/Craft,>",
  "Non-Negotiable Values": "<3-5 personal principles that define a life well->",
  "Next-Year Constraints": "<Known major upcoming events (moves, family chang>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Conduct the Past-Year Calendar & Memory Audit
  - Review the past 12 months quarter-by-quarter to list Peak Energy Moments, Energy Drains, Proud Wins, and Costly Mistakes.
  - Extract 3-5 honest personal lessons from the year.

### Step 2: Score the 5-to-6 Core Life Pillars
  - Rate each pillar (1-10) on current satisfaction and identify the 1-2 lowest-scoring or highest-leverage pillars for next year.
  - Write what a '9/10' looks like concretely in each priority pillar.

### Step 3: Define Annual Theme, Top 3 Priorities & Stop-Doing List
  - Choose a memorable 2-to-4-word Annual Theme (e.g., 'Foundation & Depth', 'Build & Ship').
  - Lock at most 3 major annual priorities and 3-5 explicit items for the 'Stop Doing' list.

### Step 4: Assemble the 1-Page Personal OS Charter
  - Compile Core Values, Annual Theme, Top 3 Priorities, Daily Non-Negotiables, and Weekly/Quarterly Review cadences into one clean 1-page reference.
  - Save the charter in an easily accessible pinned note so it guides weekly planning decisions.

### Step 5: Schedule Quarterly Calibration Checkpoints
  - Put four 60-minute Quarterly Review blocks on the calendar (Q1-Q4) to audit alignment and launch each 12-week sprint.
  - Pair each quarterly review with a 5-minute weekly check-in to keep daily actions tied to annual priorities.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Peak/Drain Formula: Replicate the conditions of your top 5 Peak Energy Moments and systematically cut the top 5 Energy Drains.
- Stop-Doing Rule: For every new major priority added, remove one existing recurring commitment.
- Cadence Hierarchy: 5-min Daily -> 45-min Weekly -> 60-min Quarterly -> Half-day Annual Review.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Writing 25 New Year's resolutions with zero system or calendar cadence to revisit them.
- [!] Judging yourself harshly during the review instead of treating past data like a curious scientist.
- [!] Building a 40-page Notion Life OS dashboard that never gets opened after January.
- [!] Setting goals based on social status ('what sounds impressive') rather than genuine personal values.

### Verification Checklist
- [ ] Completed Past-Year Highlights, Drains, and Lessons worksheet.
- [ ] Life Pillars 1-to-10 scorecard and target state definitions.
- [ ] 1-Page Personal Operating System (Values, Theme, Top 3 Priorities, Stop-Doing List).
- [ ] Calendar-ready Daily/Weekly/Quarterly/Annual review cadence checklist.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pro-personal-operating-system-annual.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pro-personal-operating-system-annual` (Windows) or `~/.gemini/config/plugins/pro-personal-operating-system-annual` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pro-personal-operating-system-annual/` into `.agents/skills/pro-personal-operating-system-annual` or `.claude/skills/pro-personal-operating-system-annual`.

### Repository Layout / Cấu trúc tệp
```text
pro-personal-operating-system-annual/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pro-personal-operating-system-annual/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
