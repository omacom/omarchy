"""Measure a warm, single-user llama-server on GSM8K or a two-turn MT-Bench sample."""

import argparse
import decimal
import hashlib
import http.client
import json
from pathlib import Path
import random
import re
import socket
import subprocess
import time


DATA_SHA256 = "3730d312f6e3440559ace48831e51066acaca737f6eabec99bccb9e4b3c39d14"
MASK = {6: "0,2,4,6,8,10", 12: "0-11", 24: "0-23"}
SYSTEM = "Solve the math problem. End your answer with #### followed by the final number."
LIMIT = 512


def ask(port, messages, thinking_off, limit=LIMIT):
    payload = dict(model="benchmark", messages=messages, stream=True, temperature=0,
                   max_tokens=limit, seed=410, cache_prompt=False, min_p=0,
                   stream_options={"include_usage": True})
    if thinking_off:
        payload["chat_template_kwargs"] = {"enable_thinking": False}

    conn = http.client.HTTPConnection("127.0.0.1", port, timeout=600)
    chunks = []
    first_output = finish = usage = None
    start = time.monotonic()
    try:
        conn.request("POST", "/v1/chat/completions", json.dumps(payload),
                     {"Content-Type": "application/json"})
        response = conn.getresponse()
        if response.status != 200:
            raise RuntimeError(f"chat HTTP {response.status}: {response.read(1000)!r}")
        done = False
        for line in response:
            if not line.startswith(b"data:"):
                continue
            data = line[5:].strip()
            if data == b"[DONE]":
                done = True
                break
            event = json.loads(data)
            if "error" in event:
                raise RuntimeError(str(event["error"]))
            usage = event.get("usage") or usage
            for choice in event.get("choices", []):
                delta = choice.get("delta", {})
                content = delta.get("content") or ""
                reasoning = delta.get("reasoning_content") or delta.get("reasoning") or ""
                elapsed = time.monotonic() - start
                if first_output is None and (content.strip() or reasoning.strip()):
                    first_output = elapsed
                if content:
                    chunks.append((elapsed, content))
                finish = choice.get("finish_reason") or finish
        end = time.monotonic() - start
    finally:
        conn.close()
    if not done or finish not in ("stop", "length") or not usage:
        raise ValueError(f"incomplete stream: done={done}, finish={finish}, usage={usage}")
    # Some templates return literal thought tags in content. Time only text after the tag.
    text = "".join(piece for _, piece in chunks)
    closing = text.rfind("</think>")
    offset = closing + len("</think>") if closing >= 0 else 0
    if "<think>" in text[offset:]:
        offset = len(text)
    visible = []
    position = 0
    for elapsed, piece in chunks:
        if piece[max(0, offset - position):].strip():
            visible.append(elapsed)
        position += len(piece)
    return dict(first_output_s=first_output, first_answer_s=visible[0] if visible else None,
                last_answer_s=visible[-1] if visible else None, end_s=end, answer=text[offset:],
                finish=finish, prompt_tokens=usage["prompt_tokens"],
                completion_tokens=usage["completion_tokens"])


def memory(pid):
    status = Path(f"/proc/{pid}/status").read_text()
    return {label: int(re.search(rf"^{key}:\s+(\d+) kB", status, re.M)[1])
            for key, label in (("VmHWM", "peak_rss_kib"), ("VmSwap", "swap_kib"))}


def score(text, gold):
    # Strictly require a final #### line. Also keep a last-number score for formatting misses.
    number = r"[-+]?(?:\d[\d,]*(?:\.\d+)?|\.\d+)"
    strict = re.search(r"####\s*(" + number + r")\s*\.?\s*$", text)
    numbers = re.findall(number, text)
    expected = decimal.Decimal(gold.replace(",", ""))
    def matches(value):
        return value is not None and decimal.Decimal(value.replace(",", "")) == expected
    return matches(strict[1] if strict else None), matches(numbers[-1] if numbers else None)


def retry_indices(args, count):
    indices = sorted(random.Random(410).sample(range(count), 16))
    if not args.retry_from:
        return indices
    rows = [json.loads(line) for line in args.retry_from.read_text().splitlines()]
    if [row["item"] for row in rows] != indices or not all(
        row["model"] == args.model.name and row["thinking_off"] == args.thinking_off
        and row["workers"] == args.threads and row["finish"] in ("length", "stop")
        and (row["finish"] == "stop" or row["completion_tokens"] == LIMIT) for row in rows
    ):
        raise ValueError("expected the matching 16-question, 512-token baseline")
    return [row["item"] for row in rows if row["finish"] == "length"]


def gsm8k(port, items, args):
    for index in retry_indices(args, len(items)):
        gold = items[index]["answer"].rsplit("#### ", 1)[1].strip()
        messages = [{"role": "system", "content": SYSTEM},
                    {"role": "user", "content": items[index]["question"]}]
        row = ask(port, messages, args.thinking_off, args.max_tokens)
        strict, flexible = score(row["answer"], gold)
        yield dict(row, item=index, gold=gold, strict=strict, flexible=flexible)


def mt_bench(port, items, args):
    question = next(q for q in items if q["question_id"] == 82)
    history = []
    for turn, prompt in enumerate(question["turns"], start=1):
        history.append({"role": "user", "content": prompt})
        row = ask(port, history, args.thinking_off, args.max_tokens)
        yield dict(row, item=82, turn=turn)
        if not row["answer"].strip():
            break
        history.append({"role": "assistant", "content": row["answer"]})


def run(args):
    data = args.data.read_bytes()
    mt_digest = "119565adbab82227089cefdb44c8d7e2cf04dc0a0ec233634c82e7d4e2a944f7"
    if hashlib.sha256(data).hexdigest() != (mt_digest if args.mt_bench else DATA_SHA256):
        raise ValueError("benchmark input checksum mismatch")
    items = [json.loads(line) for line in data.splitlines()]
    with socket.socket() as reservation:
        reservation.bind(("127.0.0.1", 0))
        port = reservation.getsockname()[1]
    cmd = ["nice", "-n", "10", "taskset", "-c", MASK[args.threads], str(args.server.resolve()),
           "-m", str(args.model.resolve()), "--offline", "--alias", "benchmark", "-ngl", "0",
           "--host", "127.0.0.1", "--port", str(port), "-np", "1", "-c", "4096",
           "-t", str(args.threads), "-tb", str(args.threads), "--no-webui",
           "--reasoning-format", "deepseek", "--threads-http", "1"]
    with args.output.open("x", buffering=1) as results, args.output.with_suffix(".stderr").open("x") as log:
        process = subprocess.Popen(cmd, stdout=log, stderr=subprocess.STDOUT)
        try:
            deadline = time.monotonic() + 300
            while time.monotonic() < deadline:
                if process.poll() is not None:
                    raise RuntimeError("server exited before it was ready; see stderr")
                conn = http.client.HTTPConnection("127.0.0.1", port, timeout=3)
                try:
                    conn.request("GET", "/health")
                    ready = conn.getresponse().status == 200
                except OSError:
                    ready = False
                finally:
                    conn.close()
                if ready:
                    break
                time.sleep(0.5)
            else:
                raise TimeoutError("server readiness timeout")
            questions = mt_bench if args.mt_bench else gsm8k
            for row in questions(port, items, args):
                row.update(workers=args.threads, model=args.model.name, thinking_off=args.thinking_off,
                           **memory(process.pid))
                results.write(json.dumps(row, ensure_ascii=False) + "\n")
                print(f"{row['item']}: {row['finish']} {row['end_s']:.1f}s", flush=True)
        finally:
            process.terminate()
            try:
                process.wait(timeout=12)
            except subprocess.TimeoutExpired:
                process.kill()
                process.wait()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--model", type=Path, required=True)
    parser.add_argument("--server", type=Path, required=True)
    parser.add_argument("--data", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--threads", type=int, choices=MASK, default=24)
    parser.add_argument("--thinking-off", action="store_true")
    parser.add_argument("--mt-bench", action="store_true", help="use the two turns of MT-Bench question 82")
    parser.add_argument("--max-tokens", type=int, default=LIMIT, choices=(512, 2048))
    parser.add_argument("--retry-from", type=Path, help="only retry GSM8K items that reached the original cap")
    args = parser.parse_args()
    if args.retry_from and (args.mt_bench or args.max_tokens <= LIMIT):
        parser.error("--retry-from requires GSM8K and a larger token limit")
    run(args)
