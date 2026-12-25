#!/bin/bash
set -eu
bin=$(realpath "$1")
out=$2
mkdir "$out"
export LD_LIBRARY_PATH="$bin"
export GGML_BACKEND_PATH="$bin/libggml-cpu-sse42.so"
for model in LFM2.5-8B-A1B-Q4_K_M LFM2.5-24B-A2B-Q4_K_M MiniCPM5-15B-A2.5B-Q4_K_M; do
  nice -n 10 taskset -c 0-23 "$bin/llama-perplexity" -m "$model.gguf" \
    -f hellaswag_val_full.txt --hellaswag --hellaswag-tasks 100 \
    -t 24 -tb 24 -ngl 0 -c 512 -b 512 -ub 256 -np 8 --no-warmup \
    > "$out/$model.log" 2>&1
  awk '$1 == 100 && $2 ~ /%$/ { found=1; print } END { exit !found }' "$out/$model.log"
done
