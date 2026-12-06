# Installation and setup

HaiQ is distributed as Java source plus an external PRISM runtime. The Java
build and Maven test suite are intended to run on Java 17 (and later Java
versions compatible with the configured Java 8 source level) on Linux, macOS,
and Windows.

## Prerequisites

Install the following tools:

- JDK 17 or later;
- Apache Maven 3.9 or later;
- a PRISM distribution matching the host operating system and CPU
  architecture.

PRISM is available from the [official PRISM releases](https://github.com/prismmodelchecker/prism/releases).
HaiQ does not download or bundle PRISM. Its Java archive and native library
must be available through the `PRISM_HOME` environment variable.

The supported platform distributions are:

| Platform | PRISM distribution | Automated native smoke test |
| --- | --- | --- |
| Linux x86-64 | `linux64-x86` | Yes |
| Linux Arm64 | `linux64-arm` | Manual/CI environment dependent |
| macOS Intel | `mac64-x86` | Yes (`macos-15-intel`) |
| macOS Apple Silicon | `mac64-arm` | Yes (`macos-latest`) |
| Windows x86-64 | `win64-x86-installer.exe` | Java/Maven CI only; native smoke test manual |

## Linux and general setup

Download HaiQ from the [latest release](https://github.com/javier-camara/HaiQ/releases)
and set `PRISM_HOME` to the unpacked PRISM distribution:

```bash
cd /path/to/HaiQ
export PRISM_HOME=/path/to/prism-distribution
```

The source-build and regression commands are documented in
[BUILD.md](BUILD.md). After compiling, run HaiQ with:

```bash
scripts/haiq.sh '-model[examples/clientserver/clientserver.haiq]' '-properties[0]'
```

## macOS

Install the PRISM package matching the Mac:

- Apple Silicon: `mac64-arm`;
- Intel: `mac64-x86`.

Then run:

```bash
cd /path/to/HaiQ
export PRISM_HOME=/path/to/prism-mac64-arm  # use mac64-x86 on Intel
scripts/setup-macos.sh
```

The setup script checks the JDK, Maven, PRISM Java API, and PRISM native
library; installs Alloy 4.2 into the local Maven repository; runs the Maven
tests; and runs the client/server smoke test. It does not download PRISM or
change shell startup files.

To use HaiQ later in the same Terminal session, keep `PRISM_HOME` set and run:

```bash
scripts/haiq.sh '-model[examples/clientserver/clientserver.haiq]' '-properties[0]'
```

To make the setting persistent, add the `export PRISM_HOME=...` line to the
shell profile used by your account, such as `~/.zprofile`.

## Windows

This guide verifies a HaiQ source release on a 64-bit Windows installation.
Ensure the following tools are available in a new PowerShell window:

- JDK 17 or later;
- Apache Maven 3.9 or later;
- the PRISM Windows 64-bit distribution.

Verify Java and Maven:

```powershell
java -version
javac -version
mvn -version
```

Download HaiQ from the [latest release](https://github.com/javier-camara/HaiQ/releases)
and extract it, for example, to `C:\Tools\HaiQ`. Install PRISM, for example,
to `C:\Tools\prism`, and set `PRISM_HOME`:

```powershell
$env:PRISM_HOME = "C:\Tools\prism"
Test-Path "$env:PRISM_HOME\lib\prism.jar"
```

The second command must return `True`.

From the HaiQ directory, run the setup script:

```powershell
Set-Location C:\Tools\HaiQ
.\scripts\setup-windows.cmd
```

It checks Java, Maven, and PRISM, bootstraps the bundled Alloy 4.2 JAR,
configures native DLL lookup, and runs the Maven tests. The `.cmd` wrapper
bypasses PowerShell's script-policy restriction. To configure the current
session without running tests, use `-SkipTests`.

Run the client/server example through the maintained PowerShell launcher. It
automatically adds PRISM's native `lib` directory to `PATH`:

```powershell
$env:HAIQ_TMP_PATH = Join-Path $env:TEMP "haiq"
New-Item -ItemType Directory -Force $env:HAIQ_TMP_PATH

& .\scripts\haiq.ps1 `
  '-model[examples\clientserver\clientserver.haiq]' `
  '-properties[0]'
```

A successful run should report two generated solutions and a `rangeP` result
of `[0.6,0.6]`. The launcher can also be invoked through
`scripts\haiq.cmd` from Command Prompt.
