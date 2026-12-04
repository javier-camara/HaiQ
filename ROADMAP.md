# HaiQ roadmap

This roadmap is intentionally short and focuses on making the released
research prototype easier to use and extend.

## Near term

- Complete clean-install validation from the v0.3.0 source archive on Windows.
- Keep the Linux, Windows, macOS Intel, and Apple Silicon CI paths healthy.
- Centralize release versioning so the CLI and Maven metadata cannot diverge.
- Improve diagnostics for missing PRISM installations and native libraries.

## Next feature phase

- Add documented examples for the main M-PCTL and reward-based workflows.
- Separate model generation, translation, and model checking behind clearer
  service interfaces.
- Add focused tests for invalid models, unsupported PRISM configurations, and
  larger example models.
- Define the public extension points needed for new analysis engines.

## Longer term

- Evaluate a supported dependency-management strategy for Alloy and PRISM.
- Provide reproducible platform packages when third-party native licensing and
  distribution requirements permit it.
- Document the relationship between the implementation, the HaiQ language,
  and the accompanying research paper.
