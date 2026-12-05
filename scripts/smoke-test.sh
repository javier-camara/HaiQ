#!/usr/bin/env bash

set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
prism_home=${PRISM_HOME:-}

if [[ -z "$prism_home" || ! -f "$prism_home/lib/prism.jar" ]]; then
  echo "error: PRISM_HOME must point to a PRISM distribution containing lib/prism.jar" >&2
  exit 1
fi

"$repo_root/scripts/build.sh"

classpath="$repo_root/build/classes:$prism_home/lib/prism.jar"
while IFS= read -r -d '' jar_file; do
  case "$jar_file" in
    */prism.jar) ;;
    *) classpath="$classpath:$jar_file" ;;
  esac
done < <(find "$prism_home/lib" "$repo_root/haiq-analyzer/lib" -maxdepth 1 -type f -name '*.jar' -print0)

tmp_path=$(mktemp -d "${TMPDIR:-/tmp}/haiq-smoke.XXXXXX")
trap 'rm -rf "$tmp_path"' EXIT

output=$(PATH="$prism_home/lib:$PATH" HAIQ_TMP_PATH="$tmp_path" java \
  -Djava.library.path="$prism_home/lib" \
  -cp "$classpath" \
  org.jcm.haiq.analyzer.HaiQ \
  "-model[$repo_root/examples/clientserver/clientserver.haiq]" \
  '-properties[0]' '-mode[iterative]' '-engine[explicit]' 2>&1)

printf '%s\n' "$output"

grep -Fq '2 solutions generated' <<<"$output"
grep -Fq 'Result for M-PCTL property rangeP' <<<"$output"
grep -Fq '[0.6,0.6]' <<<"$output"

echo "Smoke test passed"
