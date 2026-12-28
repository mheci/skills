Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$agentsDir = Join-Path $HOME '.agents'
$canonical = Join-Path $agentsDir 'AGENTS.md'

if (-not (Test-Path -LiteralPath $agentsDir)) {
  New-Item -ItemType Directory -Path $agentsDir -Force | Out-Null
}

# If run from a repo checkout rather than ~/.agents, stage AGENTS.md, refs/, and sync scripts first.
$resolvedScriptDir = (Resolve-Path -LiteralPath $scriptDir).Path.TrimEnd('\')
$resolvedAgentsDir = (Resolve-Path -LiteralPath $agentsDir).Path.TrimEnd('\')
if ($resolvedScriptDir -ine $resolvedAgentsDir) {
  Copy-Item -LiteralPath (Join-Path $scriptDir 'AGENTS.md') -Destination $canonical -Force
  $srcRefs = Join-Path $scriptDir 'refs'
  if (Test-Path -LiteralPath $srcRefs) {
    $dstRefs = Join-Path $agentsDir 'refs'
    New-Item -ItemType Directory -Path $dstRefs -Force | Out-Null
    Copy-Item -Path (Join-Path $srcRefs '*.md') -Destination $dstRefs -Force
  }
  foreach ($s in @('sync-agents.ps1', 'sync-agents.sh')) {
    $srcScript = Join-Path $scriptDir $s
    if (Test-Path -LiteralPath $srcScript) {
      Copy-Item -LiteralPath $srcScript -Destination (Join-Path $agentsDir $s) -Force
    }
  }
  Write-Output "Staged AGENTS.md and refs/ into $agentsDir"
}

if (-not (Test-Path -LiteralPath $canonical)) {
  throw "Canonical file missing: $canonical"
}

$targets = @(
  (Join-Path $HOME '.config\opencode\AGENTS.md'),
  (Join-Path $HOME '.codex\AGENTS.md'),
  (Join-Path $HOME '.gemini\config\AGENTS.md')
)

foreach ($target in $targets) {
  $dir = Split-Path -Parent $target
  if (-not (Test-Path -LiteralPath $dir)) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
  }
  if (Test-Path -LiteralPath $target) {
    Remove-Item -LiteralPath $target -Force
  }
  try {
    New-Item -ItemType SymbolicLink -Path $target -Target $canonical -Force | Out-Null
    Write-Output "Symlinked: $target -> $canonical"
  } catch {
    New-Item -ItemType HardLink -Path $target -Target $canonical -Force | Out-Null
    Write-Output "Hardlinked: $target <=> $canonical"
  }
}
