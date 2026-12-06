#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd "$script_dir/../.." && pwd)
cd "$script_dir"

echo "Running TAS - Tele Assistance System"
echo "---------------------------------------------------------------"

exec "$repo_root/scripts/haiq.sh" \
  "-model[$script_dir/tas.haiq]" \
  '-properties[0,1,2]' \
  '-consts[MAX_TIMEOUTS=1:4:1,TIMEOUT_MULT_FACTOR=2:4:1]' \
  '-engine[hybrid]'
