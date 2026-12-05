[CmdletBinding()]
param(
    [string]$PrismHome = $env:PRISM_HOME,
    [switch]$SkipTests
)

$ErrorActionPreference = "Stop"

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

function Require-Command([string]$Name, [string]$InstallHint) {
    if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
        throw "$Name was not found on PATH. $InstallHint"
    }
}

Require-Command "java" "Install JDK 17 or later."
Require-Command "javac" "Install a JDK 17 or later (not only a JRE)."
Require-Command "mvn" "Install Apache Maven 3.9 or later."

if ([string]::IsNullOrWhiteSpace($PrismHome)) {
    throw "Set PRISM_HOME to the PRISM 4.11 installation directory, or pass -PrismHome <path>."
}

$PrismHome = (Resolve-Path -LiteralPath $PrismHome).Path
$prismLib = Join-Path $PrismHome "lib"
$prismJar = Join-Path $prismLib "prism.jar"
if (-not (Test-Path -LiteralPath $prismJar -PathType Leaf)) {
    throw "PRISM_HOME must contain lib\prism.jar: $prismJar"
}

$env:PRISM_HOME = $PrismHome
$env:Path = "$prismLib;$env:Path"

Set-Location $repoRoot

$bootstrapArgs = @(
    "--batch-mode", "--non-recursive",
    "org.apache.maven.plugins:maven-install-plugin:3.1.4:install-file",
    "-Dfile=haiq-analyzer\lib\alloy4.2.jar",
    "-DgroupId=org.alloytools",
    "-DartifactId=alloy4",
    "-Dversion=4.2",
    "-Dpackaging=jar",
    "-DgeneratePom=true",
    "-Dprism.home=$PrismHome"
)
& mvn @bootstrapArgs
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

if (-not $SkipTests) {
    & mvn --batch-mode "-Dprism.home=$PrismHome" test
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

Write-Host "HaiQ is configured for PRISM at $PrismHome"
Write-Host "Run: .\scripts\haiq.ps1 '-model[examples\clientserver\clientserver.haiq]' '-properties[0]'"
