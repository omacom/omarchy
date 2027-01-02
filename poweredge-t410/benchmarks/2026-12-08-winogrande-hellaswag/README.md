# WinoGrande and HellaSwag on a dual Xeon X5650

On my T410, Liquid’s 1.2B model got **47 more WinoGrande questions** and **38 more HellaSwag questions** right than Qwen’s 0.5B model.

| Model (4-bit) | WinoGrande validation | Wall time | HellaSwag validation sample | Wall time |
| --- | ---: | ---: | ---: | ---: |
| Qwen2.5-0.5B-Instruct | 718/1,267 (56.67%) | 4m 48s | 204/400 (51.00%) | 8m 46s |
| LFM2.5-1.2B-Instruct | 765/1,267 (60.38%) | 12m 41s | 242/400 (60.50%) | 25m 48s |

[Score CSV](scores.csv) · [Native logs and speed samples](raw/)

| Model | PP512 (tokens/s) | TG128 (tokens/s) |
| --- | ---: | ---: |
| Qwen2.5-0.5B-Instruct | 171.77 | 24.59 |
| LFM2.5-1.2B-Instruct | 71.77 | 13.38 |

## What ran

Dell PowerEdge T410, two Xeon X5650s, 39 GiB RAM, Omarchy 4.6.0. Both models used llama.cpp build 12359 (`b1b770d90d`) with the SSE4.2 CPU backend and all 24 hardware threads. The inference jobs ran one at a time. Timings include model loading on a live server. MoE weights downloaded during part of Liquid’s HellaSwag run.

- **WinoGrande.** All 1,267 labeled validation questions. Each question has two choices. The native scorer compares their continuation log probabilities. [AI2 benchmark](https://github.com/allenai/winogrande) · [Evaluation CSV](https://huggingface.co/datasets/ikawrakow/winogrande-eval-for-llama.cpp)
- **HellaSwag.** The scorer draws 400 of 10,042 validation items without replacement using its built-in seed of 1. Both models get the same items. It picks one of four endings by mean log probability per scored token (`acc_norm`). [Benchmark](https://rowanzellers.com/hellaswag/) · [Formatted validation set](https://github.com/klosax/hellaswag_text_data)

These are zero-shot likelihood scores. The evaluator scores the supplied choices directly. Qwen used the pure Q4_0 file from the earlier speed test. Liquid used its published QAD Q4_0 file. [Scorer source](https://github.com/ggml-org/llama.cpp/blob/b1b770d90d/tools/perplexity/perplexity.cpp) · [Qwen build steps](../2026-12-08-qwen2.5/#reproduce) · [Liquid model](https://huggingface.co/LiquidAI/LFM2.5-1.2B-Instruct-GGUF)

## Reproduce

Start in the model and package directory from the Qwen test. Set `report` to the absolute path of this benchmark directory. The driver runs WinoGrande and HellaSwag in order, saves native output per model, and checks every item number before writing each score.

```bash
set -eu
report=/absolute/path/to/2026-12-08-winogrande-hellaswag
bsdtar -xf llama-cpp-1.0.0-1-x86_64.pkg.tar.zst usr/bin/llama-perplexity usr/bin/llama-bench
curl -fLO https://huggingface.co/LiquidAI/LFM2.5-1.2B-Instruct-GGUF/resolve/main/LFM2.5-1.2B-Instruct-QAD-Q4_0.gguf
curl -fLO https://raw.githubusercontent.com/klosax/hellaswag_text_data/main/hellaswag_val_full.txt
curl -fLO https://huggingface.co/datasets/ikawrakow/winogrande-eval-for-llama.cpp/resolve/main/winogrande-debiased-eval.csv
sha256sum -c "$report/SHA256SUMS"
python3 "$report/run.py" my-results
```

For the standard llama-bench speed tests, run the two models in sequence. PP512 processes a 512-token prompt. TG128 generates 128 tokens from an empty starting context. Each figure is the mean of five timed runs after warmup.

```bash
export LD_LIBRARY_PATH="$PWD/usr/lib"
export GGML_BACKEND_PATH="$PWD/usr/lib/ggml/libggml-cpu-sse42.so"
for model in pure-q4_0.gguf LFM2.5-1.2B-Instruct-QAD-Q4_0.gguf; do
  nice -n 10 taskset -c 0-23 usr/bin/llama-bench -m "$model" \
    -t 24 -ngl 0 -p 512 -n 128 -r 5 -o json > "my-results/${model%.gguf}-speed.json"
done
```
