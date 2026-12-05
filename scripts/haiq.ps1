$ErrorActionPreference = "Stop"

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$prismHome = $env:PRISM_HOME

if ([string]::IsNullOrWhiteSpace($prismHome)) {
    throw "PRISM_HOME must point to the PRISM 4.11 installation directory"
}

$prismLib = Join-Path $prismHome "lib"

$prismJar = Join-Path $prismLib "prism.jar"
if (-not (Test-Path -LiteralPath $prismJar -PathType Leaf)) {
    throw "PRISM_HOME must contain lib/prism.jar"
}

# Java uses java.library.path to locate the first native library, but Windows
# uses PATH to resolve that library's dependent DLLs (for example jdd.dll).
# Configure both so callers do not need to edit PATH manually.
$env:Path = "$prismLib;$env:Path"

$classes = Join-Path $repoRoot "build\classes"
if (-not (Test-Path -LiteralPath $classes -PathType Container)) {
    $classes = Join-Path $repoRoot "target\classes"
}
if (-not (Test-Path -LiteralPath $classes -PathType Container)) {
    throw "Compiled classes not found; run the Maven build first"
}

$classpath = [System.Collections.Generic.List[string]]::new()
$classpath.Add($classes)
$classpath.Add($prismJar)

foreach ($directory in @($prismLib, (Join-Path $repoRoot "haiq-analyzer\lib"))) {
    if (Test-Path -LiteralPath $directory -PathType Container) {
        Get-ChildItem -LiteralPath $directory -Filter "*.jar" -File |
            Where-Object { $_.FullName -ne $prismJar } |
            ForEach-Object { $classpath.Add($_.FullName) }
    }
}

& java "-Djava.library.path=$prismLib" -cp ($classpath -join ";") org.jcm.haiq.analyzer.HaiQ @args
exit $LASTEXITCODE
