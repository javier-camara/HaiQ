#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd "$script_dir/../.." && pwd)
cd "$script_dir"

echo "Running client-server example"
echo "---------------------------------------------------------------"
echo "Identifying the configuration that maximizes the probability that all requests are correctly issued by clients and at least one is correctly received by a server:"

exec "$repo_root/scripts/haiq.sh" \
  "-model[$script_dir/clientserver.haiq]" \
  '-properties[1]' \
  '-exportModels' \
  '-mode[combined]' \
  '-engine[explicit]'
