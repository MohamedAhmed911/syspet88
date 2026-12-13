#!/bin/bash
# Starts everything: collector, brain, guard dog. Stop with Ctrl+C.
cd "$(dirname "$0")"
set -a; . ./config.env; set +a
export DATA="$PWD/data"; mkdir -p "$DATA"
pids=()
bash collector/collect.sh & pids+=($!)
bash brain/brain.sh >/dev/null & pids+=($!)
bash guard/guard.sh >> "$DATA/guard.log" 2>&1 & pids+=($!)
trap 'echo; echo "stopping..."; kill "${pids[@]}" 2>/dev/null; exit 0' INT TERM
echo "SysPet is running. Open this file in your browser:  file://$PWD/web/index.html   (Ctrl+C to stop)"
xdg-open "$PWD/web/index.html" >/dev/null 2>&1 || true
wait
