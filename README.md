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

- JDK 8 or later.
- Alloy 4.2 and a PRISM distribution. The reproducible source build uses the
  bundled legacy PRISM runtime by default; modern PRISM distributions can be
  selected with `PRISM_HOME`.

## Installation 

### Building in Eclipse
* Import the contents of the `haiq-analyzer` folder as a project into your Eclipse development environment. 
* Once the project is built, export a runnable jar file called `haiq.jar` into the `dist-bin/lib` directory.
* Edit the startup script `haiq` in the `dist-bin` directory, setting the value of the `HAIQ_DIR` variable to point to your `dist-bin` directory.
* It is also advisable to add the `dist-bin` directory to your path environment variable.

### Pre-built MacOS binaries

Alternatively, you can download and install a pre-built binary version, which can be downloaded from [here](https://javier-camara.github.io/).
* Unzip the contents of the file in a folder of your choice.
* Edit the startup script `haiq` in the `dist-bin` directory, setting the value of the `HAIQ_DIR` variable to point to your `dist-bin` directory.
* It is also advisable to add the `dist-bin` directory to your path environment variable.

## Running the examples

Every example contains a script to run analysis of different properties. To do that, go into the right example directory, and type

```
./run.sh
```

Alternatively, you can run the analysis directly from the command line. For instance, you can run the following command for the analysis of the simple client-server example

```
haiq -model[clientserver.haiq] -properties[0]
```

The command above run from the client-server example folder will analyze the first M-PCTL property defined in the haiq model file (assuming that the haiq binary folder is in your path environment variable).

## Reproducible source build

Compile the Java sources with:

```bash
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

The Maven integration test is opt-in because it requires PRISM’s native
runtime:

```bash
PRISM_HOME=/path/to/prism-distribution mvn test
```

After compiling, use the maintained launchers from the repository root:

```bash
scripts/haiq.sh -model[examples/clientserver/clientserver.haiq] -properties[0]
```

On Windows, use `scripts\haiq.cmd` or `scripts\haiq.ps1`. Set `PRISM_HOME`
to a platform- and architecture-matched PRISM distribution when using a
modern runtime.

For a clean Windows installation, see [docs/WINDOWS.md](docs/WINDOWS.md).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for development setup, testing, and
pull-request guidance. Bug reports and feature requests can be opened through
the GitHub issue templates.

## License

HaiQ's original code is licensed under the [Apache License, Version 2.0](LICENSE).
The repository also contains third-party libraries and legacy distribution
artifacts that remain subject to their own licenses; see
[`docs/DEPENDENCIES.md`](docs/DEPENDENCIES.md) and
[`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).


# Author

* **Javier Camara** - *ITIS Software, Universidad de Málaga* - [homepage](https://javier-camara.github.io/)
