$ErrorActionPreference = "Stop"
$exampleDir = (Resolve-Path $PSScriptRoot).Path
$repoRoot = (Resolve-Path (Join-Path $exampleDir "..\.." )).Path
Set-Location $exampleDir

Write-Host "Running client-server example"
Write-Host "---------------------------------------------------------------"
Write-Host "Identifying the configuration that maximizes the probability that all requests are correctly issued by clients and at least one is correctly received by a server:"

& (Join-Path $repoRoot "scripts\haiq.ps1") `
  "-model[$exampleDir\clientserver.haiq]" `
  '-properties[1]' `
  '-exportModels' `
  '-mode[combined]' `
  '-engine[explicit]'
exit $LASTEXITCODE
