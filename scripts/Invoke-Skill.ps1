<#
.SYNOPSIS
PowerShell runner for standalone skill repository pro-personal-operating-system-annual.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pro-personal-operating-system-annual'
)

$ErrorActionPreference = 'Stop'
$SkillId = '500'
$SkillSlug = 'pro-personal-operating-system-annual'
$RepoUrl = 'https://github.com/vbc-official/pro-personal-operating-system-annual.git'

$RequiredInputs = @(
    @{ Field = 'Past-Year Artifacts'; Detail = 'Highlights/lowlights from calendar, photos, journal, work wins, and major milestones of the last 12 months.' },
    @{ Field = 'Core Life Pillars'; Detail = 'Satisfaction ratings (1-10) across Career/Craft, Health/Energy, Relationships, Finances, and Fun/Adventure.' },
    @{ Field = 'Non-Negotiable Values'; Detail = '3-5 personal principles that define a life well-lived for the user.' },
    @{ Field = 'Next-Year Constraints'; Detail = 'Known major upcoming events (moves, family changes, big launches, sabbaticals).' }
)
$Checklist = @(
    'Completed Past-Year Highlights, Drains, and Lessons worksheet.',
    'Life Pillars 1-to-10 scorecard and target state definitions.',
    '1-Page Personal Operating System (Values, Theme, Top 3 Priorities, Stop-Doing List).',
    'Calendar-ready Daily/Weekly/Quarterly/Annual review cadence checklist.'
)

$WorkflowSteps = @(
    @{ Step = 'Conduct the Past-Year Calendar & Memory Audit'; Actions = @('Review the past 12 months quarter-by-quarter to list Peak Energy Moments, Energy Drains, Proud Wins, and Costly Mistakes.', 'Extract 3-5 honest personal lessons from the year.') },
    @{ Step = 'Score the 5-to-6 Core Life Pillars'; Actions = @('Rate each pillar (1-10) on current satisfaction and identify the 1-2 lowest-scoring or highest-leverage pillars for next year.', 'Write what a ''9/10'' looks like concretely in each priority pillar.') },
    @{ Step = 'Define Annual Theme, Top 3 Priorities & Stop-Doing List'; Actions = @('Choose a memorable 2-to-4-word Annual Theme (e.g., ''Foundation & Depth'', ''Build & Ship'').', 'Lock at most 3 major annual priorities and 3-5 explicit items for the ''Stop Doing'' list.') },
    @{ Step = 'Assemble the 1-Page Personal OS Charter'; Actions = @('Compile Core Values, Annual Theme, Top 3 Priorities, Daily Non-Negotiables, and Weekly/Quarterly Review cadences into one clean 1-page reference.', 'Save the charter in an easily accessible pinned note so it guides weekly planning decisions.') },
    @{ Step = 'Schedule Quarterly Calibration Checkpoints'; Actions = @('Put four 60-minute Quarterly Review blocks on the calendar (Q1-Q4) to audit alignment and launch each 12-week sprint.', 'Pair each quarterly review with a 5-minute weekly check-in to keep daily actions tied to annual priorities.') }
)
$Rules = @(
    'Peak/Drain Formula: Replicate the conditions of your top 5 Peak Energy Moments and systematically cut the top 5 Energy Drains.',
    'Stop-Doing Rule: For every new major priority added, remove one existing recurring commitment.',
    'Cadence Hierarchy: 5-min Daily -> 45-min Weekly -> 60-min Quarterly -> Half-day Annual Review.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Conducting an Annual Life Review and Designing Your Personal OS'
            Category = 'Career, Productivity & Creator'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
