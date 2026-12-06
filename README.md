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

## Installation

For prerequisites, installation, platform-specific setup, and launchers, see
[docs/SETUP.md](docs/SETUP.md).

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

For source-build commands and regression testing, see
[docs/BUILD.md](docs/BUILD.md).

## License

HaiQ is licensed under the [Apache License, Version 2.0](LICENSE).
The repository also contains third-party libraries, which remain subject to
their own licenses. See
[`docs/DEPENDENCIES.md`](docs/DEPENDENCIES.md).

# Author

* **Javier Camara** - *ITIS Software, Universidad de Málaga* - [homepage](https://javier-camara.github.io/)
