#!/usr/bin/env pwsh
# Index the codebase in code/ into the wiki by invoking Sunny (opencode).
# Sunny follows the MAP workflow in AGENTS.md: module pages, interface pages,
# business-term pages (code wording), glossary rows, index and log updates.
#
# Usage:
#   ./tools/map-code.ps1                      # map all of code/
#   ./tools/map-code.ps1 -Scope "src/billing" # focus on a subtree
#   ./tools/map-code.ps1 -DryRun              # print the prompt, don't call Sunny
#   ./tools/map-code.ps1 -SunnyCmd opencode

param(
    [string]$Scope,
    [switch]$DryRun,
    [string]$SunnyCmd  = "sunny",
    [string]$WikiRoot  = "$PSScriptRoot\.."
)

$ErrorActionPreference = "Stop"
$WikiRoot = (Resolve-Path $WikiRoot).Path
$CodePath = Join-Path $WikiRoot "code"

Write-Host "=== Requirements-Code Gap Wiki — Map Code ===" -ForegroundColor Cyan

if (!(Test-Path $CodePath)) { Write-Host "No code/ folder found." -ForegroundColor Red; exit 1 }
$codeFiles = @(Get-ChildItem -Path $CodePath -Recurse -File | Where-Object { $_.Name -ne ".gitkeep" })
if ($codeFiles.Count -eq 0) {
    Write-Host "code/ is empty — ask the human to place the codebase there first." -ForegroundColor Yellow
    exit 0
}
Write-Host "code/ contains $($codeFiles.Count) file(s)." -ForegroundColor Green

$scopeNote = ""
if ($Scope) { $scopeNote = "`nScope this pass to: $Scope (other pages may reference outside it, but only create/update pages for the scoped subtree)." }

$prompt = @"
Map the codebase into the wiki, following the MAP workflow in AGENTS.md.

The code snapshot lives in code/ (read-only: never modify anything under code/).$scopeNote

Survey the layout, then create/update kind: module pages for the business-relevant
modules, kind: interface pages for externally visible surfaces a requirement could
touch, and kind: term concept pages harvesting the code vocabulary (fields, enums,
constants, DB columns, routes). Fill each term's 'Code wording' list and add rows to
wiki/glossary.md. Re-check requirement pages whose mapped code moved and adjust their
status. Update wiki/index.md and append one code-map entry to wiki/log.md in the
documented prefix format. Every claim needs a code/path:line citation you actually
read. When finished, report modules, interfaces, and terms created/updated, and any
stale requirement evidence you found.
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
    Write-Host "=== Mapping complete — review module/interface/term pages and wiki/glossary.md ===" -ForegroundColor Green
} else {
    Write-Host "Sunny exited with code $exit — review output above." -ForegroundColor Red
}
exit $exit
