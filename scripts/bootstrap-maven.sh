#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ALLOY_JAR="$REPO_ROOT/haiq-analyzer/lib/alloy4.2.jar"
PRISM_HOME="${PRISM_HOME:-}"

if [[ ! -f "$ALLOY_JAR" ]]; then
  echo "Alloy 4.2 JAR not found: $ALLOY_JAR" >&2
  exit 1
fi

if [[ -z "$PRISM_HOME" || ! -f "$PRISM_HOME/lib/prism.jar" ]]; then
  echo "PRISM_HOME must point to a PRISM distribution containing lib/prism.jar" >&2
  exit 1
fi

if ! command -v mvn >/dev/null 2>&1; then
  echo "Maven is required to bootstrap the local Alloy dependency." >&2
  exit 1
fi

mvn --batch-mode --non-recursive \
  org.apache.maven.plugins:maven-install-plugin:3.1.4:install-file \
  "-Dprism.home=$PRISM_HOME" \
  "-Dfile=$ALLOY_JAR" \
  "-DgroupId=org.alloytools" \
  "-DartifactId=alloy4" \
  "-Dversion=4.2" \
  "-Dpackaging=jar" \
  "-DgeneratePom=true"

echo "Installed Alloy 4.2 into the local Maven repository."
