# Contributing to HaiQ

Thank you for helping improve HaiQ. The project is being modernized from its
original research-prototype distribution, so small, focused changes are easier
to review and preserve the historical behavior.

## Development setup

1. Install JDK 17 or later and Alloy 4.2.
2. Obtain an official PRISM distribution appropriate for your platform.
3. Set `PRISM_HOME` to the PRISM distribution root.
4. Compile and run the regression test:

   ```bash
   PRISM_HOME=/path/to/prism-distribution scripts/smoke-test.sh
   ```

The modern build requires `PRISM_HOME` and does not fall back to a bundled
PRISM runtime. The legacy runtime remains available in the historical tag and
archive for compatibility testing.

## Making changes

- Create a topic branch from `modernization/bootstrap`.
- Keep generated files, build output, and local PRISM installations out of
  commits.
- Add or update a regression test when behavior changes.
- Preserve the legacy archive; do not rewrite `legacy-archive` or the
  `legacy-v0.2a` tag.
- Run `git diff --check`, `scripts/build.sh`, and the PRISM smoke test before
  opening a pull request.

## Pull requests

Describe the motivation, the user-visible behavior, the PRISM version and
platform tested, and any compatibility limitations. If a change affects
results from the examples or the accompanying paper, include before/after
results.

## Scope and licensing

HaiQ's original code is licensed under Apache License 2.0. Contributions must
be submitted only if you have the right to license them under those terms.
Third-party libraries and legacy distribution artifacts retain their own
licenses.
