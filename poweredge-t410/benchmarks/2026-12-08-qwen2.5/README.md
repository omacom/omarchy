# llama.cpp vs. Krafla on a Dell PowerEdge T410

I wanted to see what two old Xeon X5650s could do with Qwen2.5-0.5B-Instruct. Six llama.cpp workers on one socket gave me the fastest reply. Using all 24 threads got the first word on screen sooner, but the reply took **5.20 seconds** to finish. Six workers finished it in **3.69 seconds**.

## Chat

Same prompt, 96-token reply cap, three fresh launches per setting. Times include model loading with a warm OS file cache. Busy CPUs = user and system CPU seconds divided by elapsed seconds. [18 runs](chat-scaling.csv) · [Exact prompt and harness](chat.py)

| Engine | Workers | First text (s) | Last text (s) | Mean busy logical CPUs (of 24) |
| --- | ---: | ---: | ---: | ---: |
| llama.cpp | 6 | 1.33 | 3.69 | 4.79 |
| Krafla | 6 | 0.56 | 4.96 | 3.52 |
| llama.cpp | 12 | 1.51 | 4.56 | 8.99 |
| Krafla | 12 | 0.86 | 5.79 | 5.48 |
| llama.cpp | 24 | 1.05 | 5.20 | 20.17 |
| Krafla | 24 | 0.65 | 7.13 | 9.51 |

The first six-core spot check is recorded separately. [Original timings](chat.csv)

## Throughput

Each engine read 64 tokens, then generated 64 more. Figures are tokens/s, mean ± sample standard deviation across three runs. The CSV also includes llama.cpp runs with an empty starting context. [Per-run CSV](throughput.csv) · [Raw logs](raw/)

| Engine | Physical cores | Workers | Prefill (tokens/s) | Decode (tokens/s) |
| --- | ---: | ---: | ---: | ---: |
| llama.cpp | 6 | 6 | 94.03 ± 0.55 | 37.78 ± 0.04 |
| Krafla | 6 | 6 | 180.13 ± 0.64 | 21.41 ± 0.07 |
| llama.cpp | 12 | 12 | 168.88 ± 6.09 | 33.36 ± 0.83 |
| Krafla | 12 | 12 | 148.17 ± 25.46 | 19.10 ± 4.01 |
| llama.cpp | 12 | 24 | 160.26 ± 14.77 | 33.35 ± 2.41 |
| Krafla | 12 | 24 | 197.97 ± 3.45 | 14.30 ± 0.99 |

## Test setup

December 8, 2026. Plex and Home Assistant were running. CPU clocks and NUMA memory placement could vary between runs.

| Item | Tested configuration |
| --- | --- |
| Host | Dell PowerEdge T410, two Intel Xeon X5650 CPUs at a nominal 2.67 GHz, six physical cores per socket, 24 logical CPUs, two NUMA nodes |
| OS and memory | Omarchy 4.6.0, Linux 7.3.6-11-omarchy, 39 GiB of system RAM visible to Linux |
| Inference hardware | CPU only, SSE4.2 available, AVX unavailable |
| Process placement | Six workers on logical CPUs `0,2,4,6,8,10`, twelve on `0-11`, or twenty-four on `0-23`. Nice level 10 for both engines |
| llama.cpp | Arch-format packages `llama-cpp` and `ggml` 1.0.0-1, build 12359 at `b1b770d90d`, CPU backend `libggml-cpu-sse42.so`, default repacking enabled |
| Krafla | Official Linux x86-64 v0.10.1 release, `bin/sse41` executables, default packed weights |
| Cache precision | FP16 keys and values on each engine |

Krafla used its published Q4_0 weights. Qwen’s GGUF ships with a Q8_0 output matrix, so I converted that to Q4_0 for the timing test. The files use different layouts. I measured speed only. [Krafla weights and tokenizer](https://huggingface.co/jonpark0/Qwen2.5-0.5B-Instruct-krafla/tree/main) · [Qwen GGUF](https://huggingface.co/Qwen/Qwen2.5-0.5B-Instruct-GGUF/tree/main) · [File hashes](SHA256SUMS)

Krafla also tested SSE builds on a newer Xeon. [Upstream comparison](https://github.com/JonPark0/krafla/wiki/Comparison-with-llama-cpp)

## Reproduce

Start in an empty directory. Download the two models and tokenizer linked above, plus these three packages. Use the filenames in `SHA256SUMS`. [Krafla v0.10.1](https://github.com/JonPark0/krafla/releases/tag/v0.10.1) · [llama-cpp](https://stable-mirror.omarchy.org/extra/os/x86_64/llama-cpp-1.0.0-1-x86_64.pkg.tar.zst) · [ggml](https://stable-mirror.omarchy.org/extra/os/x86_64/ggml-1.0.0-1-x86_64.pkg.tar.zst)

```bash
set -eu
report=/absolute/path/to/2026-12-08-qwen2.5
# Verify the six downloaded inputs before extraction.
awk '$2 != "pure-q4_0.gguf"' "$report/SHA256SUMS" | sha256sum -c -
tar -xf krafla-0.10.1-linux-x86_64.tar.gz
bsdtar -xf ggml-1.0.0-1-x86_64.pkg.tar.zst usr/lib
bsdtar -xf llama-cpp-1.0.0-1-x86_64.pkg.tar.zst usr/bin usr/lib
export LD_LIBRARY_PATH="$PWD/usr/lib"
export GGML_BACKEND_PATH="$PWD/usr/lib/ggml/libggml-cpu-sse42.so"
usr/bin/llama-quantize --pure --allow-requantize \
  qwen2.5-0.5b-instruct-q4_0.gguf pure-q4_0.gguf Q4_0 4
sha256sum -c "$report/SHA256SUMS"
```

### Use all 24 logical CPUs

Run from the same shell after setup. On another machine, check the CPU numbers with `lscpu -e=CPU,CORE,SOCKET,NODE`.

```bash
taskset -c 0-23 usr/bin/llama-completion -m pure-q4_0.gguf \
  --conversation --interactive-first -t 24 -tb 24 -ngl 0 -c 2048
```

<details>
<summary>Run the throughput and chat benchmarks</summary>

Run each engine in turn. The second llama.cpp pass measures generation with 64 tokens already in context.

```bash
for workers in 6 12 24; do
  case "$workers" in
    6) mask=0,2,4,6,8,10 ;;
    12) mask=0-11 ;;
    24) mask=0-23 ;;
  esac
  runner=(nice -n 10 taskset -c "$mask")
  "${runner[@]}" usr/bin/llama-bench -m pure-q4_0.gguf \
    -t "$workers" -p 64 -n 64 -r 3 -ngl 0 -o json > "llama-$workers.json"
  for trial in 1 2 3; do
    "${runner[@]}" krafla-0.10.1-linux-x86_64/bin/sse41/ml_bench \
      Qwen2.5-0.5B-Instruct-Q4_0.mlb -t "$workers" -n 64 --kv f16 \
      > "krafla-$workers-$trial.log"
  done
done
for workers in 6 12 24; do
  case "$workers" in
    6) mask=0,2,4,6,8,10 ;;
    12) mask=0-11 ;;
    24) mask=0-23 ;;
  esac
  nice -n 10 taskset -c "$mask" usr/bin/llama-bench -m pure-q4_0.gguf \
    -t "$workers" -p 0 -n 64 -d 64 -r 3 -ngl 0 -o json > "llama-depth-$workers.json"
done
python3 "$report/chat.py"
```

Rotate the worker counts across three chat trials. Each CSV contains one row per engine.

```bash
for trial in 1 2 3; do
  case "$trial" in
    1) order=(6 12 24) ;;
    2) order=(12 24 6) ;;
    3) order=(24 6 12) ;;
  esac
  for workers in "${order[@]}"; do
    python3 "$report/chat.py" --threads "$workers" --trial "$trial" \
      > "chat-$workers-$trial.csv"
  done
done
```

</details>
