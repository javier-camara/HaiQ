# Dependency inventory

The repository contains source-build dependencies. They should not be treated
as one interchangeable classpath.

## Active source-build dependencies

The source build uses:

- Alloy 4.2 (`lib/alloy4.2.jar`) for relational synthesis.
- JUNG 2.0.1 and its graph dependencies for feature extraction. Maven resolves
  these from Maven Central when using `pom.xml`.
- JSON Simple 1.1.1 for configuration and policy serialization. Maven resolves
  this from Maven Central when using `pom.xml`.
- PRISM from an external `PRISM_HOME` for the supported current runtime.

The Maven build uses a normal dependency for Alloy 4.2 after running
`scripts/bootstrap-maven.sh`. Alloy 4.2 is distributed as a standalone
JAR and is not published to Maven Central. PRISM remains a system dependency
paired with its platform-specific native runtime.

The source tree does not bundle PRISM. Setup and runtime instructions are
provided in [SETUP.md](SETUP.md).
