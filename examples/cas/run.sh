#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd "$script_dir/../.." && pwd)
cd "$script_dir"

exec "$repo_root/scripts/haiq.sh" \
  "-model[$script_dir/cas.haiq]" \
  '-properties[1,2]' \
  '-mode[iterative]' \
  '-consts[CHANNEL_RELIABILITY=0.2:1:0.2,ATTACK_COST=3:9:2,DETECTION_THRESHOLD=0.2:0.8:0.2]'
