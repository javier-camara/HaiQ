$ErrorActionPreference = "Stop"
$exampleDir = (Resolve-Path $PSScriptRoot).Path
$repoRoot = (Resolve-Path (Join-Path $exampleDir "..\.." )).Path
Set-Location $exampleDir

Write-Host "Running virus network infection example"
Write-Host "---------------------------------------------------------------"
Write-Host "Identifying configurations for the virus-infection properties:"

& (Join-Path $repoRoot "scripts\haiq.ps1") `
  "-model[$exampleDir\virus.haiq]" `
  '-properties[2,4]' `
  '-consts[barrier_detect=0.5:1:0.1,node_detect=0.3:0.6:0.3,infect=0.5]' `
  '-setMaxConfigs[50]' `
  '-mode[iterative]'
exit $LASTEXITCODE
