$ErrorActionPreference = "Stop"
$exampleDir = (Resolve-Path $PSScriptRoot).Path
$repoRoot = (Resolve-Path (Join-Path $exampleDir "..\.." )).Path
Set-Location $exampleDir

& (Join-Path $repoRoot "scripts\haiq.ps1") `
  "-model[$exampleDir\drone30.haiq]" `
  '-properties[0]' `
  '-mode[iterative]' `
  '-engine[explicit]' `
  '-consts[PCOL=0.2]' `
  '-showStats' `
  '-skipModelChecking'
exit $LASTEXITCODE
