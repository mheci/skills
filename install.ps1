[CmdletBinding()]
param(
  [switch]$CoreOnly
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$manifestPath = Join-Path $scriptDir 'skills-manifest.json'

if (-not (Test-Path -LiteralPath $manifestPath)) {
  throw "Manifest missing: $manifestPath"
}

if (-not (Get-Command npx -ErrorAction SilentlyContinue)) {
  throw 'npx is required to install skills via vercel-labs/skills.'
}

$manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
$agentFlags = @()
foreach ($a in $manifest.agents) {
  $agentFlags += '-a'
  $agentFlags += $a
}

foreach ($pack in $manifest.packs) {
  if ($CoreOnly -and $pack.group -ne 'core') {
    continue
  }
  $source = $pack.source
  if ($source -eq 'mheci/skills' -and (Test-Path -LiteralPath (Join-Path $scriptDir 'skills'))) {
    $source = $scriptDir
  }
  Write-Output "`n==> Installing $($pack.name) ($source)"
  & npx --yes skills add $source -g -y --skill '*' @agentFlags
  if ($LASTEXITCODE -ne 0) {
    throw "Failed to install skill pack '$($pack.name)' from '$source' (exit $LASTEXITCODE)."
  }
}

Write-Output "`n==> Syncing global AGENTS.md and refs/"
& (Join-Path $scriptDir 'sync-agents.ps1')

$copyPairs = @(
  @{ Src = (Join-Path $scriptDir 'opencode\agents'); Dst = (Join-Path $HOME '.config\opencode\agents') },
  @{ Src = (Join-Path $scriptDir 'antigravity\agents'); Dst = (Join-Path $HOME '.gemini\config\agents') },
  @{ Src = (Join-Path $scriptDir 'antigravity\rules'); Dst = (Join-Path $HOME '.gemini\config\rules') }
)

foreach ($pair in $copyPairs) {
  if (Test-Path -LiteralPath $pair.Src) {
    New-Item -ItemType Directory -Path $pair.Dst -Force | Out-Null
    Copy-Item -Path (Join-Path $pair.Src '*.md') -Destination $pair.Dst -Force
  }
}

Write-Output "`nDone."
