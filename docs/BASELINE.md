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
