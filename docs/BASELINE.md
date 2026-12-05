# Modernization baseline

This document records the state of the repository before application behavior is
changed.

## Source compilation

On 2026-12-04, all 41 Java source files compiled with:

```text
scripts/build.sh
```

The original baseline compiled against the older PRISM API in the now-archived
`haiq-analyzer/libprism/prism.jar`. The current branch compiles against an
official PRISM 4.11 installation selected with `PRISM_HOME`. The PRISM 4.5
historical archive exposed a different API and did not compile the current
source unchanged; it is preserved in the legacy tag/archive rather than the
modern branch.

## CLI smoke test

The compiled CLI starts successfully and displays help with the `-h` option.

## Client-server example

The original client-server run reached configuration generation but could not
initialize the checked-in x86_64 macOS native libraries on Apple Silicon. That
bundled-runtime limitation is resolved on the current branch by requiring the
matching official PRISM 4.11 distribution.

## PRISM 4.11 compatibility spike

The official `prism-4.11-mac64-arm` distribution was tested from a temporary
directory. Its `libprism.dylib` is arm64, and PRISM itself initializes
successfully on this machine.

HaiQ also compiles against PRISM 4.11 after a small compatibility update in
`PrismConnector`. Use the official distribution by setting `PRISM_HOME`:

```text
PRISM_HOME=/path/to/prism-4.11-mac64-arm scripts/build.sh
```

The client-server example now completes model checking under PRISM 4.11,
returning `[0.6,0.6]` for `rangeP`. PRISM 4.11 aborts when HaiQ enables its
legacy strategy-generation flag, so strategy generation/export is disabled for
that runtime while the legacy path remains unchanged. Parsing, Alloy
synthesis, translation, S-set generation, and model checking are now covered
by the compatibility smoke test.
