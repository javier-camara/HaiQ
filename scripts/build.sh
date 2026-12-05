#!/usr/bin/env bash

set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source_dir="$repo_root/haiq-analyzer/src"
build_dir="$repo_root/build/classes"
prism_home="${PRISM_HOME:-}"
prism_jar="$prism_home/lib/prism.jar"

if [ -z "$prism_home" ] || [ ! -f "$prism_jar" ]; then
  echo "error: PRISM_HOME must point to a PRISM distribution containing lib/prism.jar" >&2
  exit 1
fi

if ! command -v javac >/dev/null 2>&1; then
  echo "error: javac is required" >&2
  exit 1
fi

mkdir -p "$build_dir"

# Compile against the official PRISM distribution selected by PRISM_HOME.
classpath="$prism_jar"
dependency_dirs=("$prism_home/lib" "$repo_root/haiq-analyzer/lib")
for dependency_dir in "${dependency_dirs[@]}"; do
  [ -d "$dependency_dir" ] || continue
  while IFS= read -r -d '' jar_file; do
    case "$jar_file" in
      */prism.jar) ;;
      *) classpath="$classpath:$jar_file" ;;
    esac
  done < <(find "$dependency_dir" -maxdepth 1 -type f -name '*.jar' -print0)
done

find "$source_dir" -type f -name '*.java' -print0 | xargs -0 javac \
  -encoding UTF-8 \
  -source 8 \
  -target 8 \
  -sourcepath "$source_dir" \
  -cp "$classpath" \
  -d "$build_dir"

echo "Compiled Java source files into $build_dir"
