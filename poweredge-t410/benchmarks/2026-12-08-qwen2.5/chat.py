"""Time a single chat turn per engine with the benchmark artifacts in the cwd."""

import argparse
import csv
import os
from pathlib import Path
import resource
import subprocess
import sys
import time


def child_cpu_seconds():
    usage = resource.getrusage(resource.RUSAGE_CHILDREN)
    return usage.ru_utime + usage.ru_stime


def measure(engine, arguments, mask, log_suffix):
    chunks = []
    with Path(f"{engine}-turn{log_suffix}.log").open("wb") as log:
        cpu_before = child_cpu_seconds()
        start = time.monotonic()
        with subprocess.Popen(
            ["nice", "-n", "10", "taskset", "-c", mask, *arguments],
            stdout=subprocess.PIPE, stderr=log,
        ) as process:
            while data := os.read(process.stdout.fileno(), 8192):
                if data.strip():
                    chunks.append(time.monotonic() - start)
            if process.wait():
                raise RuntimeError(f"{engine} failed; see {log.name}")
        exit_time = time.monotonic() - start
    if not chunks:
        raise RuntimeError(f"{engine} produced no text")
    cpu_time = child_cpu_seconds() - cpu_before
    return (f"{chunks[0]:.3f}", f"{chunks[-1]:.3f}", f"{exit_time:.2f}",
            f"{cpu_time:.4f}", f"{cpu_time / exit_time:.3f}")


prompt = (
    "Explain how a bicycle stays upright to an interested beginner. "
    "Give a short, plain-English explanation with an example."
)
system = "You are a helpful assistant."
chatml = (
    f"<|im_start|>system\n{system}<|im_end|>\n"
    f"<|im_start|>user\n{prompt}<|im_end|>\n<|im_start|>assistant\n"
)
layouts = {6: "0,2,4,6,8,10", 12: "0-11", 24: "0-23"}
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--threads", type=int, choices=layouts,
                    help="record CPU usage with this T410 worker layout")
parser.add_argument("--trial", type=int, default=1, help="trial number for the CSV")
args = parser.parse_args()
threads = args.threads or 6
workers = str(threads)
commands = {
    "llama": [
        "usr/bin/llama-completion", "-m", "pure-q4_0.gguf", "-ngl", "0",
        "-t", workers, "-tb", workers, "-c", "2048", "-n", "96", "--temp", "0",
        "-p", chatml, "--perf", "--no-warmup", "--no-display-prompt",
        "--no-conversation", "--simple-io",
    ],
    "krafla": [
        "krafla-0.10.1-linux-x86_64/bin/sse41/ml_run",
        "Qwen2.5-0.5B-Instruct-Q4_0.mlb", "-z", "tokenizer.mlt",
        "--chat", "qwen", "--system", system, "-i", prompt, "--ctx", "2048",
        "-n", "96", "-T", "0", "-t", workers, "--kv", "f16",
    ],
}
writer = csv.writer(sys.stdout, lineterminator="\n")
columns = ["engine", "physical_cores", "trial", "output_token_limit",
           "first_text_s", "last_text_s", "process_exit_s"]
log_suffix = ""
if args.threads:
    columns.extend(["worker_threads", "cpu_time_s", "mean_busy_logical_cpus"])
    log_suffix = f"-{threads}-{args.trial}"
writer.writerow(columns)
for engine, arguments in commands.items():
    first, last, elapsed, cpu, busy = measure(engine, arguments, layouts[threads], log_suffix)
    name = "llama.cpp" if engine == "llama" else "Krafla"
    row = [name, min(threads, 12), args.trial, 96, first, last, elapsed]
    if args.threads:
        row.extend([threads, cpu, busy])
    writer.writerow(row)
