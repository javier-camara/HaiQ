# About HaiQ

Formal methods used to validate software designs, like Alloy, OCL, and B, are powerful tools to analyze complex structures (e.g., software architectures, object-relational mappings) captured as sets of relational constraints. 
However, their applicability is limited when software is subject to uncertainty (derived, e.g., from lack of control over third-party components, interaction with physical elements). 
In contrast, quantitative verification has emerged as a powerful way of providing quantitative guarantees about the performance, cost, and reliability of systems operating under uncertainty. 
However, quantitative verification methods do not retain the flexibility of relational modeling in describing structures, forcing engineers to trade structural exploration for analytic capabilities that concern probabilistic and other quantitative guarantees.

HaiQ is a tool that enhances structural modeling/synthesis with quantitative guarantees in the style provided by quantitative verification. 

It includes:

* A language for describing structure and (stochastic) behavior of systems. 
* A temporal logic called *Manifold Probabilistic Computation Tree Logic* (or M-PCTL) that allows checking probability and reward-based properties over sets of feasible design alternatives implicitly described by the relational constraints in a HaiQ model. 

You can read more about these languages and see some examples in the [HaiQ paper](https://doi.org/10.1007/s10270-024-01226-5).

# Getting Started

## Prerequisites

- JDK 17 or later.
- A local PRISM 4.11 distribution matching the operating system and CPU
  architecture. PRISM is not bundled because its native runtime is
  platform-specific.

Alloy 4.2 is included as a dependency JAR and is installed into the local
Maven repository by the provided bootstrap script.

## Installation

Download the source archive from the [latest release](https://github.com/javier-camara/HaiQ/releases)
and follow the platform-specific instructions in
[docs/PLATFORM_SUPPORT.md](docs/PLATFORM_SUPPORT.md). Windows users should
start with [docs/WINDOWS.md](docs/WINDOWS.md), and macOS users with
[docs/MACOS.md](docs/MACOS.md).

HaiQ is distributed as source code. PRISM 4.11 must be installed separately
because its native runtime is platform-specific. The maintained launchers are
`scripts/haiq.sh` for POSIX systems and
`scripts/haiq.ps1` or `scripts/haiq.cmd` for Windows.

## Running the examples

Most examples contain a `run.sh` script with commands for analyzing different
properties. To use one, go into the appropriate example directory and type:

```
./run.sh
```

The Unix launchers use Bash and can be started from any working directory.
On Windows, use the corresponding `run.ps1` PowerShell script or `run.cmd`
wrapper in the example directory.

Alternatively, you can run the maintained launcher directly. For example,
from the client-server example directory:

```
../../scripts/haiq.sh '-model[./clientserver.haiq]' '-properties[0]'
```

This analyzes the first M-PCTL property defined in the client-server model.
The bracketed arguments are quoted so that the command works in zsh as well
as other POSIX shells.

## Reproducible source build

Compile the Java sources against PRISM 4.11 with:

```bash
export PRISM_HOME=/path/to/prism-4.11
scripts/build.sh
```

To compile and run the client-server regression test with an official PRISM
distribution:

```bash
PRISM_HOME=/path/to/prism-4.11-mac64-arm scripts/smoke-test.sh
```

The smoke test checks that two configurations are generated and that the
`rangeP` result is `[0.6,0.6]`. PRISM 4.11 runs model checking successfully,
but its legacy strategy-export interface is disabled by HaiQ for compatibility.

Maven is also supported for dependency-managed compilation. Because Alloy 4.2
is distributed as a standalone JAR and is not published to Maven Central,
bootstrap it into the local Maven repository first:

```bash
scripts/bootstrap-maven.sh
mvn -Dprism.home=/path/to/prism-distribution -DskipTests compile
```

PRISM remains external because its Java API is shipped together with
platform-specific native files.

See [docs/PLATFORM_SUPPORT.md](docs/PLATFORM_SUPPORT.md) for the supported
operating-system and CPU combinations and the current CI coverage.

On macOS, the complete local setup can be checked with:

```bash
export PRISM_HOME=/path/to/prism-4.11-mac64-arm
scripts/setup-macos.sh
```

Use the `mac64-x86` PRISM distribution on Intel Macs. The setup script does
not download PRISM; install the matching official distribution first.

The Maven integration test is opt-in because it requires PRISM’s native
runtime. Pass the PRISM location explicitly to Maven:

```bash
mvn -Dprism.home="$PRISM_HOME" test
```

After compiling, use the maintained launchers from the repository root:

```bash
scripts/haiq.sh '-model[examples/clientserver/clientserver.haiq]' '-properties[0]'
```

On Windows, use `scripts\haiq.cmd` or `scripts\haiq.ps1`. Set `PRISM_HOME`
to the PRISM 4.11 installation directory.

For a clean Windows installation, see [docs/WINDOWS.md](docs/WINDOWS.md).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for development setup, testing, and
pull-request guidance. Bug reports and feature requests can be opened through
the GitHub issue templates.

## License

HaiQ's original code is licensed under the [Apache License, Version 2.0](LICENSE).
The repository also contains third-party libraries. Historical distribution
artifacts are preserved in the `legacy-v0.2a` tag and `legacy-archive` branch;
all remain subject to their own licenses. See
[`docs/DEPENDENCIES.md`](docs/DEPENDENCIES.md) and
[`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).

The current supported runtime is PRISM 4.11. Older bundled PRISM versions are
retained only in the historical archive and are not supported by the modern
build.


# Author

* **Javier Camara** - *ITIS Software, Universidad de Málaga* - [homepage](https://javier-camara.github.io/)
