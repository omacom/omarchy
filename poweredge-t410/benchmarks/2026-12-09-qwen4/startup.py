"""Measure a file-cold server start and two requests in the same 4k slot on Linux."""

import argparse
import http.client
import json
import os
from pathlib import Path
import socket
import subprocess
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "2026-12-08-moe"))
from chat import ask, memory


def resident_bytes(shards):
    rows = subprocess.check_output(
        ["fincore", "--bytes", "--raw", "--noheadings", "--output", "RES", *shards],
        text=True,
    )
    return sum(int(row) for row in rows.splitlines())


def process_read_bytes(pid):
    for line in Path(f"/proc/{pid}/io").read_text().splitlines():
        if line.startswith("read_bytes:"):
            return int(line.split()[1])
    raise RuntimeError("process I/O accounting unavailable")


def measure(server, model, log, extra_requests=()):
    shards = sorted(model.parent.glob(model.name.replace("00001-of-", "*-of-")))
    if len(shards) != 3:
        raise ValueError("expected the three Q4_K_M shards")
    for shard in shards:
        with shard.open("rb") as file:
            os.posix_fadvise(file.fileno(), 0, 0, os.POSIX_FADV_DONTNEED)
    result = {"initial_cached_bytes": resident_bytes(shards)}
    with socket.socket() as reservation:
        reservation.bind(("127.0.0.1", 0))
        port = reservation.getsockname()[1]
    args = ["nice", "-n", "10", "taskset", "-c", "0-23", str(server.resolve()),
            "-m", str(model.resolve()), "-ngl", "0", "-t", "24", "-tb", "24",
            "-c", "4096", "-np", "1", "--host", "127.0.0.1", "--port", str(port),
            "--alias", "benchmark", "--offline", "--no-webui", "--threads-http", "1"]
    start = time.monotonic()
    proc = subprocess.Popen(args, stdout=log, stderr=subprocess.STDOUT)
    try:
        while time.monotonic() - start < 600:
            if proc.poll() is not None:
                raise RuntimeError(f"server exited with status {proc.returncode}")
            conn = http.client.HTTPConnection("127.0.0.1", port, timeout=2)
            try:
                conn.request("GET", "/health")
                if conn.getresponse().status == 200:
                    break
            except OSError:
                pass
            finally:
                conn.close()
            time.sleep(0.25)
        else:
            raise TimeoutError("server did not become ready")
        result["ready_s"] = time.monotonic() - start
        messages = [{"role": "user", "content": "What is 17 times 19? Answer with the number only."}]
        result["requests"] = []
        for prompt, limit in [(messages, 32), (messages, 32), *extra_requests]:
            before = process_read_bytes(proc.pid)
            row = ask(port, prompt, True, limit=limit)
            row["process_read_bytes"] = process_read_bytes(proc.pid) - before
            row.update(memory(proc.pid))
            result["requests"].append(row)
        result["final_cached_bytes"] = resident_bytes(shards)
        return result
    finally:
        proc.terminate()
        try:
            proc.wait(timeout=15)
        except subprocess.TimeoutExpired:
            proc.kill()
            proc.wait()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("server", type=Path)
    parser.add_argument("model", type=Path)
    parser.add_argument("log", type=Path)
    args = parser.parse_args()
    with args.log.open("x") as log:
        print(json.dumps(measure(args.server, args.model, log), indent=2))
