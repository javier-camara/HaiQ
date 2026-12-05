#!/usr/bin/env bash

set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
prism_home=${PRISM_HOME:-}

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "error: setup-macos.sh must be run on macOS" >&2
  exit 1
fi

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "error: $1 is required. $2" >&2
    exit 1
  fi
}

require_command java "Install a JDK 17 or later."
require_command javac "Install a JDK 17 or later, not only a JRE."
require_command mvn "Install Apache Maven 3.9 or later."

if [[ -z "$prism_home" || ! -d "$prism_home" ]]; then
  echo "error: set PRISM_HOME to the local PRISM 4.11 installation directory" >&2
  exit 1
fi

prism_home=$(cd "$prism_home" && pwd)
prism_lib="$prism_home/lib"
prism_jar="$prism_lib/prism.jar"
prism_native="$prism_lib/libprism.dylib"

if [[ ! -f "$prism_jar" ]]; then
  echo "error: PRISM_HOME must contain lib/prism.jar: $prism_jar" >&2
  exit 1
fi
if [[ ! -f "$prism_native" ]]; then
  echo "error: PRISM_HOME must contain lib/libprism.dylib: $prism_native" >&2
  exit 1
fi

host_arch=$(uname -m)
native_info=$(file "$prism_native")
case "$host_arch" in
  arm64)
    expected_arch="arm64"
    ;;
  x86_64)
    expected_arch="x86_64"
    ;;
  *)
    echo "error: unsupported macOS architecture: $host_arch" >&2
    exit 1
    ;;
esac

if [[ "$native_info" != *"$expected_arch"* && "$native_info" != *"universal"* ]]; then
  echo "error: PRISM native library does not appear to match macOS $host_arch:" >&2
  echo "       $native_info" >&2
  exit 1
fi

export PRISM_HOME="$prism_home"
cd "$repo_root"

echo "Using PRISM at $PRISM_HOME ($host_arch)"
scripts/bootstrap-maven.sh
mvn --batch-mode "-Dprism.home=$PRISM_HOME" test
scripts/smoke-test.sh

cat <<EOF

HaiQ is configured successfully.
Run the client/server example with:
  scripts/haiq.sh '-model[examples/clientserver/clientserver.haiq]' '-properties[0]'
EOF
