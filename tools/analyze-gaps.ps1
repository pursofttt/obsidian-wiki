#!/usr/bin/env pwsh
# Run GAP-ANALYZE (AGENTS.md) over requirement-change sources by invoking Sunny.
# Compares requirements against the codebase in code/ and writes gap reports into
# wiki/gaps/, updating requirement page statuses.
#
# Usage:
#   ./tools/analyze-gaps.ps1                          # all requirement sources without a current gap report
#   ./tools/analyze-gaps.ps1 -Source "CR-2026-014"    # one source (match on title/ID in wiki/sources/)
#   ./tools/analyze-gaps.ps1 -All                     # re-analyze every requirement source
#   ./tools/analyze-gaps.ps1 -DryRun                  # print the prompt, don't call Sunny

param(
    [string]$Source,
    [switch]$All,
    [switch]$DryRun,
    [string]$SunnyCmd  = "sunny",
    [string]$WikiRoot  = "$PSScriptRoot\.."
)

$ErrorActionPreference = "Stop"
$WikiRoot   = (Resolve-Path $WikiRoot).Path
$SourcesDir = Join-Path $WikiRoot "wiki/sources"
$GapsDir    = Join-Path $WikiRoot "wiki/gaps"
$CodePath   = Join-Path $WikiRoot "code"

Write-Host "=== Requirements-Code Gap Wiki — Gap Analysis ===" -ForegroundColor Cyan

if (!(Test-Path $SourcesDir) -or @(Get-ChildItem $SourcesDir -Filter *.md -File).Count -eq 0) {
    Write-Host "wiki/sources/ is empty — ingest a requirement document first (./tools/ingest.ps1)." -ForegroundColor Yellow
    exit 0
}

$codeFiles = @(Get-ChildItem -Path $CodePath -Recurse -File -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne ".gitkeep" })
if ($codeFiles.Count -eq 0) {
    Write-Host "Warning: code/ is empty — verdicts will be 'unassessed'. Place the codebase and run ./tools/map-code.ps1 first." -ForegroundColor Yellow
}

if ($Source) {
    $found = @(Get-ChildItem $SourcesDir -Filter *.md -File | Where-Object { $_.BaseName -like "*$Source*" })
    if ($found.Count -eq 0) {
        Write-Host "No source in wiki/sources/ matches '$Source'. Available:" -ForegroundColor Red
        Get-ChildItem $SourcesDir -Filter *.md -File | ForEach-Object { Write-Host "  - $($_.BaseName)" }
        exit 1
    }
    $targetLines = ($found | ForEach-Object { "- wiki/sources/$($_.Name)" }) -join "`n"
    $targetNote  = "Analyze exactly these source document(s):"
} elseif ($All) {
    $targetLines = "- ALL requirement-change/enhancement sources in wiki/sources/ (re-run the analysis even if a gap report already exists; update the reports)."
    $targetNote  = "Scope:"
} else {
    $targetLines = "- All requirement-change/enhancement sources in wiki/sources/ that do not yet have a current gap report in wiki/gaps/ (check wiki/log.md: a source is 'current' only if its latest gap-analysis entry post-dates its ingest entry)."
    $targetNote  = "Scope:"
}

$prompt = @"
Run the GAP-ANALYZE workflow from AGENTS.md.

$targetNote
$targetLines

For each requirement: resolve request wording to code wording via its concept pages and
wiki/glossary.md (search code/ for synonyms if a term is unmapped), trace into the actual
code under code/ (read it — path:line evidence or an explicit record of the searches you
ran), assign a verdict (implemented | partial | missing | conflict | ambiguous |
unassessed), update the requirement page (status, Mapped code, Gap), and note undocumented
code behavior found along the way. Write or update one Gap Report - <doc>.md per document
in wiki/gaps/ with the summary table, per-requirement findings, and recommended actions.
Update wiki/glossary.md and wiki/index.md, and append a gap-analysis entry to wiki/log.md
in the documented prefix format. When finished, report the verdict totals per document and
the top gaps by risk.
"@

if ($DryRun) {
    Write-Host "----- PROMPT (dry run) -----" -ForegroundColor DarkGray
    Write-Host $prompt
    exit 0
}

$cmd = $SunnyCmd
if (-not (Get-Command $cmd -ErrorAction SilentlyContinue)) {
    if (Get-Command opencode -ErrorAction SilentlyContinue) {
        $cmd = "opencode"
        Write-Host "'$SunnyCmd' not found; using 'opencode'." -ForegroundColor Yellow
    } else {
        Write-Host "Error: neither '$SunnyCmd' nor 'opencode' is on PATH." -ForegroundColor Red
        Write-Host "`nCopy this prompt into Sunny manually:" -ForegroundColor Yellow
        Write-Host "------------------------------------------------------------"
        Write-Host $prompt
        Write-Host "------------------------------------------------------------"
        exit 1
    }
}

Write-Host "Calling '$cmd run' from $WikiRoot ..." -ForegroundColor Yellow
Write-Host ""
Push-Location $WikiRoot
try {
    & $cmd run $prompt
    $exit = $LASTEXITCODE
} finally {
    Pop-Location
}

Write-Host ""
if ($exit -eq 0) {
    Write-Host "=== Gap analysis complete — review the reports in wiki/gaps/ ===" -ForegroundColor Green
} else {
    Write-Host "Sunny exited with code $exit — review output above." -ForegroundColor Red
}
exit $exit
