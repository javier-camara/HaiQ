# Platform support

HaiQ is distributed as Java source plus an external PRISM runtime. The Java
build and Maven test suite are intended to run on Java 17 (and later Java
versions compatible with the configured Java 8 source level) on Linux, macOS,
and Windows.

The native PRISM runtime must match the host operating system and CPU:

| Platform | PRISM 4.11 distribution | Automated native smoke test |
| --- | --- | --- |
| Linux x86-64 | `linux64-x86` | Yes |
| Linux Arm64 | `linux64-arm` | Manual/CI environment dependent |
| macOS Intel | `mac64-x86` | Yes (`macos-15-intel`) |
| macOS Apple Silicon | `mac64-arm` | Yes (`macos-latest`) |
| Windows x86-64 | `win64-x86-installer.exe` | Java/Maven CI only; native smoke test manual |

Install PRISM 4.11 from the [official PRISM releases](https://github.com/prismmodelchecker/prism/releases)
and set `PRISM_HOME` to the unpacked/installed distribution. HaiQ does not
download or bundle PRISM: the launcher uses the PRISM Java archive and native
library from that directory.

On macOS, the recommended setup is:

```bash
export PRISM_HOME=/path/to/prism-4.11-mac64-arm  # use mac64-x86 on Intel
scripts/setup-macos.sh
```

The repository's CI runs the client/server smoke test against PRISM 4.11 on
Linux x86-64 and both current GitHub-hosted macOS architectures. Windows is
covered by the Java/Maven portability job; its PRISM installer is currently
not installed automatically in CI.
