# Source build and verification

These commands are intended for contributors and release verification. For
installation and platform-specific setup, see [SETUP.md](SETUP.md).

## Direct compilation

Set `PRISM_HOME` to an official PRISM distribution matching the host, then
compile the Java sources:

```bash
export PRISM_HOME=/path/to/prism-distribution
scripts/build.sh
```

## Regression smoke test

Run the client-server regression test:

```bash
PRISM_HOME=/path/to/prism-distribution scripts/smoke-test.sh
```

The smoke test checks that two configurations are generated and that the
`rangeP` result is `[0.6,0.6]`.

The current implementation has been tested with PRISM 4.11.

## Maven build

Alloy 4.2 is included as a standalone JAR and must first be installed into the
local Maven repository:

```bash
scripts/bootstrap-maven.sh
mvn -Dprism.home="$PRISM_HOME" test
```

PRISM remains external because its Java API is shipped together with
platform-specific native files.
