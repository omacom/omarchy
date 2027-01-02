#!/bin/bash
# Run from the model directory. Arguments: extracted b12847 directory, new results directory.
set -eu
bin=$(realpath "$1")
out=$2
mkdir "$out"
export LD_LIBRARY_PATH="$bin"
export GGML_BACKEND_PATH="$bin/libggml-cpu-sse42.so"
models=(LFM2.5-8B-A1B-Q4_K_M MiniCPM5-15B-A2.5B-Q4_K_M LFM2.5-24B-A2B-Q4_K_M)
for threads in 24 6 12; do
  case "$threads" in
    6) mask=0,2,4,6,8,10 ;;
    12) mask=0-11 ;;
    24) mask=0-23 ;;
  esac
  for model in "${models[@]}"; do
    echo "$model $threads workers"
    nice -n 10 taskset -c "$mask" "$bin/llama-bench" -m "$model.gguf" \
      -t "$threads" -ngl 0 -p 512 -n 128 -r 3 -o json > "$out/$model-$threads.json"
  done
done
