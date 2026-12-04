# Windows installation

This guide verifies HaiQ v0.3.0 from the published source archive on a
64-bit Windows installation.

## Prerequisites

Install the following tools and ensure they are available in a new
PowerShell window:

- JDK 17 or later
- Apache Maven 3.9 or later
- PRISM 4.11 Windows 64-bit installer

Verify Java and Maven:

```powershell
java -version
javac -version
mvn -version
```

Download HaiQ from the [v0.3.0 release](https://github.com/javier-camara/HaiQ/releases/tag/v0.3.0)
and extract it, for example, to `C:\Tools\HaiQ-0.3.0`.

Install PRISM from the [official PRISM downloads](https://www.prismmodelchecker.org/download/),
for example to `C:\Tools\prism-4.11`. Set `PRISM_HOME` to the PRISM root:

```powershell
$env:PRISM_HOME = "C:\Tools\prism-4.11"
Test-Path "$env:PRISM_HOME\lib\prism.jar"
```

The second command must return `True`.

## Build and test

From the HaiQ directory, bootstrap the bundled Alloy 4.2 JAR and run the
Maven tests. The quotes around the `-D` arguments are required by PowerShell.

```powershell
Set-Location C:\Tools\HaiQ-0.3.0

mvn --batch-mode install:install-file `
  "-Dfile=haiq-analyzer\lib\alloy4.2.jar" `
  "-DgroupId=org.alloytools" `
  "-DartifactId=alloy4" `
  "-Dversion=4.2" `
  "-Dpackaging=jar" `
  "-DgeneratePom=true"

mvn --batch-mode test
```

The Windows Maven test validates compilation and the portable test suite. The
optional Unix-shell integration test may be skipped on Windows.

## Run HaiQ with PRISM

Run the client/server example through the maintained PowerShell launcher:

```powershell
$env:HAIQ_TMP_PATH = Join-Path $env:TEMP "haiq"
New-Item -ItemType Directory -Force $env:HAIQ_TMP_PATH

& .\scripts\haiq.ps1 `
  '-model[examples\clientserver\clientserver.haiq]' `
  '-properties[0]'
```

A successful run should report two generated solutions and a `rangeP` result
of `[0.6,0.6]`. The same launcher can be invoked through
`scripts\haiq.cmd` from Command Prompt.
