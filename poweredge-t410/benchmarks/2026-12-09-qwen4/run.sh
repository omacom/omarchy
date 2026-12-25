#!/bin/bash
# Arguments: model and runner directory, benchmark data directory, new output directory, optional MiniCPM5 file.
set -euo pipefail
work=$(realpath "$1")
data=$(realpath "$2")
out=$(realpath -m "$3")
report=$(dirname "$(realpath "$0")")
previous="$report/../2026-12-08-moe"
bin="$work/llama-b12977"
model="$work/Qwen4-35B-A3B-Q4_K_M-00001-of-00003.gguf"
export LD_LIBRARY_PATH="$bin"
export GGML_BACKEND_PATH="$bin/libggml-cpu-sse42.so"
export PYTHONDONTWRITEBYTECODE=1
mkdir "$out"
(cd "$work" && sha256sum -c "$report/SHA256SUMS")
(cd "$data" && rg '  (test.jsonl|hellaswag_val_full.txt|mt_bench-question.jsonl)$' "$previous/SHA256SUMS" | sha256sum -c -)

python3 "$report/startup.py" "$bin/llama-server" "$model" "$out/startup.stderr" > "$out/startup.json"

for threads in 12 24; do
  mask="0-$((threads - 1))"
  nice -n 10 taskset -c "$mask" "$bin/llama-bench" -m "$model" -ngl 0 -t "$threads" \
    -p 512 -n 128 -r 3 --progress -o json > "$out/speed-$threads.json" 2> "$out/speed-$threads.stderr"
done

chat=(python3 "$previous/chat.py" --model "$model" --server "$bin/llama-server" --thinking-off --threads 24)
"${chat[@]}" --data "$data/test.jsonl" --output "$out/gsm8k.jsonl"
"${chat[@]}" --data "$data/test.jsonl" --max-tokens 2048 --retry-from "$out/gsm8k.jsonl" --output "$out/gsm8k-long.jsonl"
"${chat[@]}" --mt-bench --data "$data/mt_bench-question.jsonl" --output "$out/mt-bench.jsonl"

bash "$report/build-scorer.sh" "$work"
hellaswag() {
  local client=$1 weights=$2 tasks=$3 logfile=$4
  nice -n 10 taskset -c 0-23 "$client" -m "$weights" -f "$data/hellaswag_val_full.txt" \
    --hellaswag --hellaswag-tasks "$tasks" -t 24 -tb 24 -ngl 0 -c 512 -b 512 -ub 256 -np 8 --no-warmup \
    > "$logfile" 2>&1
  awk -v tasks="$tasks" '$1 == tasks && $2 ~ /%$/ { found=1; print } END { exit !found }' "$logfile"
}
hellaswag "$work/hellaswag-b12977" "$model" 100 "$out/hellaswag.log"

if [[ -n ${4:-} ]]; then
  baseline=$(realpath "$4")
  (cd "$(dirname "$baseline")" && rg '  MiniCPM5-15B-A2.5B-Q4_K_M.gguf$' "$previous/SHA256SUMS" | sha256sum -c -)
  [[ $(basename "$baseline") == "MiniCPM5-15B-A2.5B-Q4_K_M.gguf" ]]
  hellaswag "$bin/llama-perplexity" "$baseline" 8 "$out/validate-stock.log"
  hellaswag "$work/hellaswag-b12977" "$baseline" 8 "$out/validate-separate.log"
  hellaswag "$work/hellaswag-b12977" "$baseline" 100 "$out/hellaswag-minicpm5.log"
fi
