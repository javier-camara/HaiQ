$ErrorActionPreference = "Stop"
$exampleDir = (Resolve-Path $PSScriptRoot).Path
$repoRoot = (Resolve-Path (Join-Path $exampleDir "..\.." )).Path
Set-Location $exampleDir

& (Join-Path $repoRoot "scripts\haiq.ps1") `
  "-model[$exampleDir\cas.haiq]" `
  '-properties[1,2]' `
  '-mode[iterative]' `
  '-consts[CHANNEL_RELIABILITY=0.2:1:0.2,ATTACK_COST=3:9:2,DETECTION_THRESHOLD=0.2:0.8:0.2]'
exit $LASTEXITCODE
