# macOS installation

HaiQ uses an external PRISM 4.11 installation. Install the PRISM package that
matches the Mac before configuring HaiQ:

- Apple Silicon: `mac64-arm`
- Intel: `mac64-x86`

PRISM is available from the [official PRISM releases](https://github.com/prismmodelchecker/prism/releases).
After unpacking HaiQ and PRISM, open Terminal and run:

```bash
cd /path/to/HaiQ
export PRISM_HOME=/path/to/prism-4.11-mac64-arm  # use mac64-x86 on Intel
scripts/setup-macos.sh
```

The setup script checks the JDK, Maven, PRISM Java API, and PRISM native
library; installs Alloy 4.2 into the local Maven repository; runs the Maven
tests; and runs the client/server PRISM smoke test. It does not download PRISM
or change shell startup files.

To use HaiQ later in the same Terminal session, keep `PRISM_HOME` set and run:

```bash
scripts/haiq.sh '-model[examples/clientserver/clientserver.haiq]' '-properties[0]'
```

To make the setting persistent, add the `export PRISM_HOME=...` line to the
shell profile used by your account, such as `~/.zprofile`.
