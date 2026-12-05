#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd "$script_dir/../.." && pwd)
cd "$script_dir"

exec "$repo_root/scripts/haiq.sh" \
  "-model[$script_dir/drone30.haiq]" \
  '-properties[0]' \
  '-mode[iterative]' \
  '-engine[explicit]' \
  '-consts[PCOL=0.2]' \
  '-showStats' \
  '-skipModelChecking'
