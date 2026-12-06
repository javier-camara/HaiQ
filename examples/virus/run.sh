#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd "$script_dir/../.." && pwd)
cd "$script_dir"

echo "Running virus network infection example"
echo "---------------------------------------------------------------"
echo "Identifying configurations for the virus-infection properties:"

exec "$repo_root/scripts/haiq.sh" \
  "-model[$script_dir/virus.haiq]" \
  '-properties[2,4]' \
  '-consts[barrier_detect=0.5:1:0.1,node_detect=0.3:0.6:0.3,infect=0.5]' \
  '-setMaxConfigs[50]' \
  '-mode[iterative]'
