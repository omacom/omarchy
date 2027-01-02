#!/bin/bash
set -eu
bin=$(realpath "$1")
short=$2
out=$3
report=$(dirname "$(realpath "$0")")
mkdir "$out"
export LD_LIBRARY_PATH="$bin"
export GGML_BACKEND_PATH="$bin/libggml-cpu-sse42.so"
for model in LFM2.5-8B-A1B-Q4_K_M LFM2.5-24B-A2B-Q4_K_M MiniCPM5-15B-A2.5B-Q4_K_M MiniCPM5-15B-A2.5B-direct pure-q4_0 LFM2.5-1.2B-Instruct-QAD-Q4_0; do
  gguf="$model.gguf"
  options=()
  if [[ $model == "MiniCPM5-15B-A2.5B-direct" ]]; then
    gguf=MiniCPM5-15B-A2.5B-Q4_K_M.gguf
    options+=(--thinking-off)
  fi
  python3 "$report/chat.py" --model "$gguf" --server "$bin/llama-server" --data test.jsonl \
    --retry-from "$short/$model.jsonl" --max-tokens 2048 "${options[@]}" --output "$out/$model.jsonl"
done
