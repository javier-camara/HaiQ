#!/usr/bin/env bash

set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source_dir="$repo_root/haiq-analyzer/src"
build_dir="$repo_root/build/classes"
prism_home="${PRISM_HOME:-$repo_root/haiq-analyzer/libprism}"
prism_jar="$prism_home/lib/prism.jar"

if [ -z "${PRISM_HOME:-}" ]; then
  prism_jar="$repo_root/haiq-analyzer/libprism/prism.jar"
fi

if ! command -v javac >/dev/null 2>&1; then
  echo "error: javac is required" >&2
  exit 1
fi

mkdir -p "$build_dir"

# By default, compile against the legacy PRISM API bundled with HaiQ. Set
# PRISM_HOME to an official PRISM distribution to compile against that API.
classpath="$prism_jar"
dependency_dirs=("$prism_home/lib" "$repo_root/haiq-analyzer/lib")
if [ -z "${PRISM_HOME:-}" ]; then
  dependency_dirs+=("$repo_root/haiq-analyzer/libprism")
fi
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
