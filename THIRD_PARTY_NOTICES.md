# Third-party notices

HaiQ's original source code is licensed under the Apache License, Version 2.0;
see [`LICENSE`](LICENSE). The libraries listed below are separate works and
remain subject to their own licenses. This file records the dependencies
currently present in the repository and the distinction between the modern
source-build path and the historical bundled distribution.

This is an engineering inventory, not legal advice. Before publishing a
redistributable binary package, verify the exact contents of that package and
include the corresponding license and notice files.

## Dependencies used by the source build

| Component | Version in repository | Usage | License / status | Upstream |
| --- | --- | --- | --- | --- |
| Alloy Analyzer | 4.2 | Alloy model parsing and solving | MIT; the bundled JAR's `README.TXT` identifies the Alloy Analyzer as MIT-licensed and notes additional third-party components | [AlloyTools](https://github.com/AlloyTools/org.alloytools.alloy) |
| EvoChecker | 1.1.0 | Evolutionary model synthesis integration | GPL-2.0; the upstream repository identifies the project as GPL-2.0 | [gerasimou/EvoChecker](https://github.com/gerasimou/EvoChecker) |
| PRISM | External runtime; tested with 4.11 | Probabilistic model checking | GPL-2.0; supplied separately through `PRISM_HOME` for the modern build | [PRISM download and license](https://www.prismmodelchecker.org/download/), [PRISM source](https://github.com/prismmodelchecker/prism) |
| JUNG | 2.0.1 | Graph construction and graph algorithms | BSD-style license; the JUNG source distribution identifies the project as BSD-licensed | [JUNG](https://sourceforge.net/projects/jung/) |
| JSON.simple | 1.1.1 | JSON serialization | Apache-2.0; confirmed by the JAR's embedded Maven POM and manifest | [JSON.simple](https://github.com/fangyidong/json-simple) |
| Collections Generic | 4.01 | Collection utilities on the compile class path | Apache-2.0; confirmed by the embedded `META-INF/LICENSE.txt` | [Larva Labs collections-generic](https://github.com/rtyley/collections-generic) |
| Colt | 1.2.0 | Numerical utilities, including PRISM-related code | BSD-style; PRISM's library documentation identifies Colt 1.2.0 as BSD-style | [PRISM library notices](https://www.prismmodelchecker.org/other-downloads/) |
| Woodstox | 3.2.6 | XML support | Apache-2.0; confirmed by the embedded `LICENSE` and `NOTICE` files | [Woodstox](https://github.com/FasterXML/woodstox) |
| StAX API | 1.0.1 | XML API | License metadata should be retained with any redistributed binary; exact historical notice was not found in the JAR | [StAX](https://stax.java.net/) |
| Java 3D Vecmath | 1.3.1 | Geometry support pulled by the bundled graph libraries | License metadata should be retained with any redistributed binary; exact historical notice was not found in the JAR | [Java 3D](https://java3d.java.net/) |

The source build intentionally selects one PRISM runtime. The modern build
does not combine the legacy PRISM JAR with a PRISM installation supplied via
`PRISM_HOME`.

## Historical distribution and retained binaries

The repository retains `haiq-analyzer/libprism/` and
`haiq-analyzer/dist-bin/` for historical reproducibility. These directories
contain additional PRISM-era libraries and native components, including:

- PRISM and its bundled Colt, EPS Graphics, JAS, JFreeChart, JCommon,
  jhoafparser, Nailgun, lp_solve, PPL, and logging components.
- The legacy `EvoChecker.jar` wrapper and its embedded dependencies.
- Duplicate or older versions of several libraries used by the original
  Eclipse distribution.

PRISM's official library notes identify several of these components as GPL,
LGPL, Apache, or BSD-style licensed. In particular, PRISM itself is GPL-2.0,
EPS Graphics and JAS are GPL-licensed, and lp_solve is LGPL-licensed. The
bundled JARs and the adjacent PRISM README files should be treated as the
authoritative notices for the exact historical distribution.

The legacy binaries are not a declaration that the entire repository is
Apache-2.0. They are retained to preserve the historical state and should not
be repackaged for public redistribution until their complete license and
native-library inventory has been reviewed.

## Release checklist

Before publishing a binary release:

1. Decide whether PRISM and EvoChecker are distributed with the release or
   installed separately by the user.
2. If distributing them, preserve their GPL notices and license texts and
   review the resulting license obligations for the complete combination.
3. Inventory native libraries for the target operating systems, including
   architecture-specific files.
4. Generate the notices for the exact release contents rather than relying
   only on this repository-level inventory.

