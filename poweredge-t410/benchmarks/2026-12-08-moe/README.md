# Mixture-of-experts models on two Xeon X5650s

For chat on my 39 GiB T410, I’d start with MiniCPM5 15B and turn thinking off. It led the three MoEs on HellaSwag (72/100) and gave the correct answer to 15 of 16 GSM8K questions after checking the units. Raising the output limit from 512 to 2,048 did not change that score. It used 8.83 GiB of resident memory. Liquid 8B generated tokens faster. Liquid 1.2B was the quickest to finish both turns of the email task.

On December 9 I tested Qwen4 against MiniCPM5 with the same HellaSwag scorer. Qwen4 scored 80/100 and MiniCPM5 scored 74/100. [Follow-up and per-question results](../2026-12-09-qwen4/)

## Accuracy with room to finish

I reran every GSM8K question that hit 512 tokens, starting from the original prompt and allowing 2,048 tokens. For questions that stopped on their own, I kept the original answer even if it was wrong. The table counts all 16 questions for every model. The reviewed column credits an explicit correct answer when a trailing number fooled the automatic check. The median end time uses the attempt counted for each question. [Grading notes](grading.csv) · [Rerun outputs](gsm8k-long/) · [Scores, rerun counts and latency](gsm8k-long.csv)

| Model | Reviewed | Last number | Requested format | Hit 2,048 cap | Median end |
| --- | ---: | ---: | ---: | ---: | ---: |
| MiniCPM5 15B, thinking off | 15/16 | 14/16 | 11/16 | 1 | 25.8s |
| MiniCPM5 15B | 13/16 | 13/16 | 7/16 | 3 | 42.2s |
| Liquid 24B | 13/16 | 13/16 | 13/16 | 3 | 163.7s |
| Liquid 1.2B | 12/16 | 12/16 | 12/16 | 0 | 15.0s |
| Liquid 8B | 12/16 | 12/16 | 8/16 | 4 | 69.6s |
| Qwen2.5 0.5B | 3/16 | 2/16 | 0/16 | 2 | 14.1s |

## One socket or two?

| Model | 6 cores, one socket | 12 cores, both sockets | 24 threads, both sockets |
| --- | ---: | ---: | ---: |
| Liquid 8B | 10.83 / 7.72 | 21.56 / 11.44 | 23.93 / 10.49 |
| Liquid 24B | 6.86 / 5.30 | 13.69 / 8.24 | 15.38 / 7.22 |
| MiniCPM5 15B | 6.56 / 4.89 | 12.94 / 6.93 | 14.27 / 7.05 |

Each cell gives **prompt / generation** in tokens/s. PP512 processes a 512-token prompt. TG128 generates 128 tokens from an empty context. Each figure is the mean of three llama-bench runs after warmup. Six workers used CPUs 0,2,4,6,8,10. Twelve used 0–11 and 24 used 0–23. Linux handled memory placement. Plex and Home Assistant were running. [CSV](speed.csv) · [Raw samples](speed/)

## How long before it answers?

| Model | Correct (strict / last number) | Visible reply | Hit cap | First text | First visible | End | Peak RSS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Liquid 8B | 5 / 7 | 7/16 | 9 | 4.1s | 37.7s | 55.4s | 5.06 GiB |
| Liquid 24B | 3 / 3 | 3/16 | 13 | 6.3s | 64.7s | 77.3s | 13.91 GiB |
| MiniCPM5 15B | 6 / 12 | 12/16 | 4 | 6.9s | 26.7s | 42.2s | 8.87 GiB |
| MiniCPM5 15B, thinking off | 11 / 14 | 16/16 | 1 | 6.8s | 6.8s | 25.8s | 8.83 GiB |
| Qwen2.5 0.5B | 0 / 2 | 16/16 | 2 | 0.7s | 0.7s | 14.1s | 0.52 GiB |
| Liquid 1.2B | 12 / 12 | 16/16 | 1 | 1.5s | 1.5s | 15.0s | 0.81 GiB |

I picked 16 GSM8K test questions with seed 410 and gave each model the same questions in fresh chats. One question moves the score by 6.25 points. The strict check looks for the requested `#### number` ending. The second check takes the last number in the visible reply. Each question had a 512-token budget, including reasoning. [GSM8K](https://github.com/openai/grade-school-math) · [Exact prompts and grader](chat.py) · [Scores and timing CSV](gsm8k.csv) · [Per-question results](chat/)

I also checked the final answers where the numeric extraction was in doubt. MiniCPM5 with thinking off gives 227 minutes on item 968, followed by the equivalent 3 hours 47 minutes. Qwen gives $75 on item 36, followed by “over 30 days.” Counting these brings their short-budget totals to 15/16 and 3/16. [Grading notes](grading.csv)

Times are medians from a warm llama-server with one slot, 24 workers and a 4,096-token context. “First text” includes streamed reasoning. “First visible” starts when the model writes something outside the reasoning stream, and only counts requests that produced visible text. “End” includes every request. Peak RSS is the highest resident memory recorded for each server process.

## A two-turn conversation

MT-Bench question 82 asks for a short email requesting feedback on a report. The follow-up asks the model to critique the email it just wrote. I sent its own visible reply back with turn two. If it had nothing to show at the cap, I stopped there. Both turns used the same 512-token limit as GSM8K. These are individual timings for one writing prompt. [Original MT-Bench questions](https://github.com/lm-sys/FastChat/blob/main/fastchat/llm_judge/data/mt_bench/question.jsonl) · [Visible replies](mt-bench/) · [Timings](mt-bench.csv)

| Model | Draft, first text / end | Follow-up, first text / end |
| --- | ---: | ---: |
| Liquid 8B | 19.5s / 25.9s | no visible text / 58.0s |
| Liquid 24B | no visible text / 74.6s | no first reply to critique |
| MiniCPM5 15B | 46.0s / 58.1s | no visible text / 101.5s |
| MiniCPM5 15B, thinking off | 4.9s / 29.5s | 16.5s / 112.5s |
| Liquid 1.2B | 1.2s / 7.2s | 2.6s / 6.9s |

MiniCPM5 with thinking off drafted the email and gave specific criticism about the deadline and file location. Its critique reached the cap mid-sentence. The dense Liquid 1.2B finished both turns in about seven seconds each, though its critique mostly praised its own draft.

## HellaSwag

| Model | HellaSwag correct out of 100 |
| --- | ---: |
| Liquid 8B | 55 |
| Liquid 24B | 64 |
| MiniCPM5 15B | 72 |

These are 100 of 10,042 validation items. The llama.cpp scorer draws the same sample for each model with seed 1, then picks one of four endings by mean log probability per scored token. A single item is one percentage point. The logs use `<runner>/` for the local installation path. [HellaSwag](https://rowanzellers.com/hellaswag/) · [Per-item CSV](hellaswag.csv) · [Head-to-head counts](hellaswag-pairs.csv) · [Scorer output](hellaswag/) · [400-item dense comparison](../2026-12-08-winogrande-hellaswag/)

## Models

| Official Q4_K_M weights | Download | Published active parameters per token |
| --- | ---: | ---: |
| Liquid LFM2.5-8B-A1B | 5.16 GB | 1.5B |
| OpenBMB MiniCPM5-15B-A2.5B | 9.12 GB | 2.5B |
| Liquid LFM2.5-24B-A2B | 14.53 GB | ~2B |

Liquid publishes device benchmarks and OpenBMB documents the MiniCPM5 thinking switch. All three MoEs here use the same official llama.cpp b12847 Linux x86-64 build with its SSE4.2 backend. [Liquid 8B](https://huggingface.co/LiquidAI/LFM2.5-8B-A1B) · [OpenBMB 15B](https://huggingface.co/openbmb/MiniCPM5-15B-A2.5B) · [Liquid 24B](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B) · [Runner release](https://github.com/ggml-org/llama.cpp/releases/tag/b12847)

## Run MiniCPM5 locally

Run this from the directory containing the weights and extracted runner. The CLI uses a local port.

```bash
bin="$PWD/llama-b12847"
export LD_LIBRARY_PATH="$bin"
export GGML_BACKEND_PATH="$bin/libggml-cpu-sse42.so"
taskset -c 0-23 "$bin/llama-cli" -m MiniCPM5-15B-A2.5B-Q4_K_M.gguf \
  -ngl 0 -t 24 -tb 24 -c 4096 --offline --chat-template-kwargs '{"enable_thinking":false}'
```

For measured clock speeds and model-drive throughput, see the [December 9 follow-up](../2026-12-09-clocks/).

## Stock cooling under load

On December 9 I sampled the CPU sensors once a second for 30 seconds while MiniCPM5 generated a reply with the CLI settings above. The hottest reading was **67 °C** and no exposed CPU thermal-throttle counter increased. This covers one generation window. I would keep the stock fan and shroud for this workload. [Sensor readings](thermal.csv) · [Sampler](thermal.py)

To repeat the check, ask the CLI for a long reply, then run `python3 thermal.py my-thermal.csv` in a second terminal while it generates. I asked for twelve questions to ask before buying a used server, set a 256-token cap and ended the run at its 180-second wall limit while it was still writing. The chat latency tables above use separate completed server measurements.

## Reproduce

Check socket and core numbers with `lscpu -e=CPU,CORE,SOCKET` before reusing the affinity masks in `speed.sh`. From one working directory, download the official model files and the runner, then verify them against the manifest. For the dense chat baselines, use the two files from the [dense benchmark setup](../2026-12-08-winogrande-hellaswag/#reproduce).

```bash
set -eu
report=/absolute/path/to/2026-12-08-moe
for model in LFM2.5-8B-A1B LFM2.5-24B-A2B; do
  curl -fLO "https://huggingface.co/LiquidAI/$model-GGUF/resolve/main/$model-Q4_K_M.gguf"
done
curl -fLO https://huggingface.co/openbmb/MiniCPM5-15B-A2.5B-GGUF/resolve/main/MiniCPM5-15B-A2.5B-Q4_K_M.gguf
curl -fLO https://github.com/ggml-org/llama.cpp/releases/download/b12847/llama-b12847-bin-ubuntu-x64.tar.gz
curl -fLO https://raw.githubusercontent.com/klosax/hellaswag_text_data/main/hellaswag_val_full.txt
curl -fLO https://raw.githubusercontent.com/openai/grade-school-math/master/grade_school_math/data/test.jsonl
curl -fLo mt_bench-question.jsonl https://raw.githubusercontent.com/lm-sys/FastChat/main/fastchat/llm_judge/data/mt_bench/question.jsonl
sha256sum -c "$report/SHA256SUMS"
tar -xf llama-b12847-bin-ubuntu-x64.tar.gz
bin="$PWD/llama-b12847"
bash "$report/speed.sh" "$bin" my-speed
bash "$report/chat-runs.sh" "$bin" my-chats
bash "$report/hellaswag.sh" "$bin" my-hellaswag
bash "$report/mt-bench.sh" "$bin" my-mt-bench
bash "$report/gsm8k-long.sh" "$bin" my-chats my-long
```
