$ErrorActionPreference = "Stop"
$exampleDir = (Resolve-Path $PSScriptRoot).Path
$repoRoot = (Resolve-Path (Join-Path $exampleDir "..\.." )).Path
Set-Location $exampleDir

Write-Host "Running TAS - Tele Assistance System"
Write-Host "---------------------------------------------------------------"

& (Join-Path $repoRoot "scripts\haiq.ps1") `
  "-model[$exampleDir\tas.haiq]" `
  '-properties[0,1,2]' `
  '-consts[MAX_TIMEOUTS=1:4:1,TIMEOUT_MULT_FACTOR=2:4:1]' `
  '-engine[hybrid]'
exit $LASTEXITCODE
