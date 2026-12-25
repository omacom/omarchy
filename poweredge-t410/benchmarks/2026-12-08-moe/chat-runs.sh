#!/bin/bash
# Run from the model directory with the five models and GSM8K test.jsonl.
set -eu
bin=$(realpath "$1")
out=$2
report=$(dirname "$(realpath "$0")")
mkdir "$out"
export LD_LIBRARY_PATH="$bin"
export GGML_BACKEND_PATH="$bin/libggml-cpu-sse42.so"
for model in LFM2.5-8B-A1B-Q4_K_M LFM2.5-24B-A2B-Q4_K_M MiniCPM5-15B-A2.5B-Q4_K_M pure-q4_0 LFM2.5-1.2B-Instruct-QAD-Q4_0; do
  python3 "$report/chat.py" --model "$model.gguf" --server "$bin/llama-server" --data test.jsonl --output "$out/$model.jsonl"
done
python3 "$report/chat.py" --model MiniCPM5-15B-A2.5B-Q4_K_M.gguf --server "$bin/llama-server" \
  --data test.jsonl --thinking-off --output "$out/MiniCPM5-15B-A2.5B-direct.jsonl"
