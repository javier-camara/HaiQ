# Dependency inventory

HaiQ is still distributed as a research prototype, so the repository contains
both source-build dependencies and files from the original Eclipse/binary
distribution. They should not be treated as one interchangeable classpath.

## Active source-build dependencies

The source build uses:

- Alloy 4.2 (`haiq-analyzer/lib/alloy4.2.jar`) for relational synthesis.
- JUNG 2.0.1 and its graph dependencies for feature extraction. Maven resolves
  these from Maven Central when using `pom.xml`.
- JSON Simple 1.1.1 for configuration and policy serialization. Maven resolves
  this from Maven Central when using `pom.xml`.
- PRISM 4.11 from an external `PRISM_HOME` for the supported current runtime.

The Maven build uses a normal dependency for Alloy 4.2 after running
`scripts/bootstrap-maven.sh`. Alloy 4.2 is distributed as a standalone legacy
JAR and is not published to Maven Central. PRISM remains a system dependency
paired with its platform-specific native runtime.

The modern source tree does not bundle PRISM. `scripts/build.sh`,
`scripts/haiq.sh`, and the Windows launcher require `PRISM_HOME` to point to an
official PRISM 4.11 distribution and use only that distribution's `lib`
directory.

## Historical distribution files

The obsolete `haiq-analyzer/dist-bin` pre-built package was removed from the
modern branch. It included PRISM 4.5, historical source jars, and
platform-specific native libraries, but was not used by the modern source
build. The original files remain available in the `legacy-v0.2a` tag and
`legacy-archive` branch.

The former `haiq-analyzer/libprism` directory was removed from the modern
branch because it duplicated an outdated, platform-specific PRISM runtime. It
remains available in the `legacy-v0.2a` tag/`legacy-archive` branch.

## Runtime guidance

For current development, use an official PRISM 4.11 distribution and set
`PRISM_HOME` to its root. The Windows launcher configures the native DLL
search path automatically. The local regression command is:

```bash
PRISM_HOME=/path/to/prism-distribution scripts/smoke-test.sh
```

Do not place multiple PRISM versions on the same runtime classpath. The
property parser has a small compatibility adapter for the historical bundled
runtime and PRISM 4.11, but the latter is the supported current version.
