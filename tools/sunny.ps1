#!/usr/bin/env pwsh
# Sunny CLI wrapper for the Requirements-Code Gap Wiki.
# Usage:
#   ./tools/sunny.ps1 -Map                    # index the codebase in code/ (MAP workflow)
#   ./tools/sunny.ps1 -Ingest                 # ingest everything in inbox/
#   ./tools/sunny.ps1 -Gaps                   # gap-analyze requirement docs vs code
#   ./tools/sunny.ps1 -Status                 # wiki stats + recent activity
#   ./tools/sunny.ps1 -Prompt "lint the wiki" # send a custom prompt to Sunny

param(
    [switch]$Build,
    [switch]$Ingest,
    [switch]$Map,
    [switch]$Gaps,
    [switch]$Status,
    [string]$Prompt,
    [string]$SunnyCmd = "sunny"
)

$ErrorActionPreference = "Stop"
$WikiRoot = (Resolve-Path "$PSScriptRoot\..").Path

if (!$Build -and !$Ingest -and !$Map -and !$Gaps -and !$Status -and !$Prompt) {
    Write-Host @"
=== Requirements-Code Gap Wiki — Sunny CLI ===

  ./tools/sunny.ps1 -Build                   Full pipeline: convert raw/ -> ingest -> archive
  ./tools/sunny.ps1 -Map                     Index the codebase in code/ (modules, interfaces, terms)
  ./tools/sunny.ps1 -Ingest                  Ingest requirement docs queued in inbox/
  ./tools/sunny.ps1 -Gaps                    Gap-analyze requirement documents against code/
  ./tools/sunny.ps1 -Status                  Show wiki stats and recent activity
  ./tools/sunny.ps1 -Prompt "<message>"      Send a custom prompt to Sunny

Examples:
  ./tools/sunny.ps1 -Map
  ./tools/sunny.ps1 -Gaps
  ./tools/sunny.ps1 -Prompt "lint the wiki"
"@
    exit 0
}

if ($Build) {
    & "$PSScriptRoot\build.ps1" -SunnyCmd $SunnyCmd
    exit $LASTEXITCODE
}

if ($Ingest) {
    & "$PSScriptRoot\ingest.ps1" -SunnyCmd $SunnyCmd
    exit $LASTEXITCODE
}

if ($Map) {
    & "$PSScriptRoot\map-code.ps1" -SunnyCmd $SunnyCmd
    exit $LASTEXITCODE
}

if ($Gaps) {
    & "$PSScriptRoot\analyze-gaps.ps1" -SunnyCmd $SunnyCmd
    exit $LASTEXITCODE
}

if ($Status) {
    Write-Host "=== Requirements-Code Gap Wiki Status ===" -ForegroundColor Cyan
    Write-Host ""

    # Wiki page counts.
    $folders = [ordered]@{
        "Entities"  = "wiki/entities"
        "Concepts"  = "wiki/concepts"
        "Sources"   = "wiki/sources"
        "Gaps"      = "wiki/gaps"
        "Synthesis" = "wiki/synthesis"
    }
    foreach ($kv in $folders.GetEnumerator()) {
        $path = Join-Path $WikiRoot $kv.Value
        $count = if (Test-Path $path) { (Get-ChildItem $path -Filter *.md -File).Count } else { 0 }
        Write-Host ("{0,-10}: {1} pages" -f $kv.Key, $count) -ForegroundColor Green
    }
    Write-Host ""

    # Requirement verdict tally (from requirement page frontmatter).
    $entityDir = Join-Path $WikiRoot "wiki/entities"
    if (Test-Path $entityDir) {
        $reqFiles = Get-ChildItem $entityDir -Filter *.md -File | Where-Object {
            (Get-Content $_.FullName -TotalCount 15) -match '^kind:\s*requirement'
        }
        if ($reqFiles.Count -gt 0) {
            Write-Host "Requirement verdicts:" -ForegroundColor Cyan
            $tally = [ordered]@{ implemented = 0; partial = 0; missing = 0; conflict = 0; ambiguous = 0; unassessed = 0 }
            foreach ($f in $reqFiles) {
                $m = (Get-Content $f.FullName -TotalCount 15 | Select-String -Pattern '^status:\s*(\w+)' | Select-Object -First 1)
                if ($m -and $tally.Contains($m.Matches[0].Groups[1].Value.ToLower())) {
                    $tally[$m.Matches[0].Groups[1].Value.ToLower()]++
                }
            }
            foreach ($kv in $tally.GetEnumerator()) {
                Write-Host ("  {0,-11}: {1}" -f $kv.Key, $kv.Value) -ForegroundColor Gray
            }
            Write-Host ""
        }
    }

    # Code snapshot state.
    $codeDir = Join-Path $WikiRoot "code"
    $codeCount = if (Test-Path $codeDir) { (Get-ChildItem $codeDir -Recurse -File | Where-Object { $_.Name -ne ".gitkeep" }).Count } else { 0 }
    Write-Host "Code snapshot (code/):  $codeCount files" -ForegroundColor Cyan

    # Queue state.
    $inbox = Join-Path $WikiRoot "inbox"
    $proc  = Join-Path $WikiRoot "processed"
    $inboxCount = if (Test-Path $inbox) { (Get-ChildItem $inbox -File | Where-Object { $_.Name -ne ".gitkeep" }).Count } else { 0 }
    $procCount  = if (Test-Path $proc)  { (Get-ChildItem $proc  -File | Where-Object { $_.Name -ne ".gitkeep" }).Count } else { 0 }
    Write-Host "Inbox (awaiting ingest): $inboxCount" -ForegroundColor Yellow
    Write-Host "Processed (archived):    $procCount" -ForegroundColor Gray
    Write-Host ""

    # Recent log entries (parseable by the documented prefix).
    $logPath = Join-Path $WikiRoot "wiki/log.md"
    if (Test-Path $logPath) {
        Write-Host "Recent activity:" -ForegroundColor Cyan
        $recent = Select-String -Path $logPath -Pattern '^## \[' | Select-Object -Last 5
        if ($recent) { $recent | ForEach-Object { Write-Host "  $($_.Line)" -ForegroundColor Gray } }
        else { Write-Host "  No activity yet" -ForegroundColor Gray }
    }
    exit 0
}

if ($Prompt) {
    $cmd = $SunnyCmd
    if (-not (Get-Command $cmd -ErrorAction SilentlyContinue)) {
        if (Get-Command opencode -ErrorAction SilentlyContinue) { $cmd = "opencode" }
        else { Write-Host "Error: neither '$SunnyCmd' nor 'opencode' is on PATH." -ForegroundColor Red; exit 1 }
    }
    Write-Host "=== Sending to Sunny ($cmd) ===" -ForegroundColor Cyan
    Write-Host "Prompt: $Prompt`n" -ForegroundColor Yellow
    Push-Location $WikiRoot
    try { & $cmd run $Prompt } finally { Pop-Location }
    exit $LASTEXITCODE
}
