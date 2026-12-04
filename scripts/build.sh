#!/usr/bin/env bash

set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source_dir="$repo_root/haiq-analyzer/src"
build_dir="$repo_root/build/classes"

if ! command -v javac >/dev/null 2>&1; then
  echo "error: javac is required" >&2
  exit 1
fi

mkdir -p "$build_dir"

# The source currently targets the PRISM API bundled in libprism/prism.jar.
# The newer PRISM 4.5 archive in dist-bin is not source-compatible.
classpath="$repo_root/haiq-analyzer/libprism/prism.jar"
while IFS= read -r -d '' jar_file; do
  case "$jar_file" in
    */prism.jar) ;;
    *) classpath="$classpath:$jar_file" ;;
  esac
done < <(find "$repo_root/haiq-analyzer/lib" "$repo_root/haiq-analyzer/libprism" \
  -maxdepth 1 -type f -name '*.jar' -print0)

find "$source_dir" -type f -name '*.java' -print0 | xargs -0 javac \
  -encoding UTF-8 \
  -source 8 \
  -target 8 \
  -sourcepath "$source_dir" \
  -cp "$classpath" \
  -d "$build_dir"

echo "Compiled Java source files into $build_dir"
