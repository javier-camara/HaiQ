# Modernization baseline

This document records the state of the repository before application behavior is
changed.

## Source compilation

On 2026-12-04, all 41 Java source files compiled with:

```text
scripts/build.sh
```

The source is compatible with the older PRISM API in
`haiq-analyzer/libprism/prism.jar`. The PRISM 4.5 archive under `dist-bin`
exposes a different API and does not compile the current source unchanged.

## CLI smoke test

The compiled CLI starts successfully and displays help with the `-h` option.

## Client-server example

The client-server model parses successfully and reaches configuration
generation. Full analysis cannot currently initialize PRISM on Apple Silicon:
the checked-in macOS native libraries are x86_64, while the host is arm64.

The next platform task is therefore to provide a supported native runtime (or a
documented container/translation path) before changing model semantics.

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
