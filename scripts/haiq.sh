#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
prism_home=${PRISM_HOME:-}

if [[ -z "$prism_home" ]]; then
  echo "error: PRISM_HOME must point to a PRISM distribution containing lib/prism.jar" >&2
  exit 1
fi

prism_lib="$prism_home/lib"
prism_jar="$prism_lib/prism.jar"
if [[ ! -f "$prism_jar" ]]; then
  echo "error: PRISM_HOME must contain lib/prism.jar" >&2
  exit 1
fi

classes_dir="$repo_root/build/classes"
if [[ ! -d "$classes_dir" && -d "$repo_root/target/classes" ]]; then
  classes_dir="$repo_root/target/classes"
fi
if [[ ! -d "$classes_dir" ]]; then
  echo "error: compiled classes not found; run scripts/build.sh or Maven first" >&2
  exit 1
fi

classpath="$classes_dir:$prism_jar"
for jar_file in "$prism_lib"/*.jar "$repo_root/haiq-analyzer/lib"/*.jar; do
  [[ -f "$jar_file" && "$jar_file" != "$prism_jar" ]] || continue
  classpath="$classpath:$jar_file"
done

exec java \
  -Djava.library.path="$prism_lib" \
  -cp "$classpath" \
  org.jcm.haiq.analyzer.HaiQ "$@"
