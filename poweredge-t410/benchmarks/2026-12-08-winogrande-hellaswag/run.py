"""Run the packaged llama.cpp scorers from the input directory, one job at a time."""

import argparse
import csv
import os
from pathlib import Path
import re
import subprocess
import time


MODELS = {
    "qwen2.5-0.5b": "pure-q4_0.gguf",
    "lfm2.5-1.2b": "LFM2.5-1.2B-Instruct-QAD-Q4_0.gguf",
}
TASKS = {
    "winogrande": ("winogrande-debiased-eval.csv", 1267),
    "hellaswag": ("hellaswag_val_full.txt", 400),
}


def get_score(text, task, count):
    matches = re.findall(r"^(\d+)\t([\d.]+)(%?)\t(.+)$", text, re.MULTILINE)
    if [int(m[0]) for m in matches] != list(range(1, count + 1)):
        raise ValueError(f"{task}: missing or out-of-order item scores")
    correct = round(float(matches[-1][1]) * count / 100)
    if task == "winogrande":
        labels_correct = sum(m[3].split()[-2] == m[3].split()[-1] for m in matches)
        if correct != labels_correct:
            raise ValueError("WinoGrande prediction and gold counts disagree")
    return correct


def run(output):
    output.mkdir(parents=True, exist_ok=False)
    env = dict(os.environ, LD_LIBRARY_PATH=str(Path("usr/lib").resolve()),
               GGML_BACKEND_PATH=str(Path("usr/lib/ggml/libggml-cpu-sse42.so").resolve()))
    with (output / "scores.csv").open("w") as summary:
        writer = csv.writer(summary, lineterminator="\n")
        writer.writerow(("model", "benchmark", "correct", "evaluated", "percent", "wall_s"))
        for task, (data, count) in TASKS.items():
            for name, model in MODELS.items():
                cmd = ["nice", "-n", "10", "taskset", "-c", "0-23", "usr/bin/llama-perplexity",
                       "-m", model, "-f", data, "--" + task, "--" + task + "-tasks", str(count),
                       "-t", "24", "-tb", "24", "-ngl", "0", "-c", "512", "-b", "512",
                       "-ub", "256", "-np", "8", "--no-warmup"]
                path = output / f"{name}-{task}.log"
                print(f"Running {name} {task}", flush=True)
                start = time.monotonic()
                with path.open("w") as log:
                    subprocess.run(cmd, env=env, stdout=log, stderr=subprocess.STDOUT, check=True)
                elapsed = time.monotonic() - start
                correct = get_score(path.read_text(), task, count)
                writer.writerow((name, task, correct, count, f"{100 * correct / count:.4f}",
                                 f"{elapsed:.2f}"))
                summary.flush()
                print(f"{name} {task}: {correct}/{count} in {elapsed:.1f}s", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="new directory for logs and scores.csv")
    run(parser.parse_args().output)
