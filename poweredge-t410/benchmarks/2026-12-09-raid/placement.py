"""Time Qwen4 with identical weights on the T410 system and Plex filesystems."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import sys
import tempfile

qwen_report = Path(__file__).resolve().parent.parent / "2026-12-09-qwen4"
sys.path.insert(0, str(qwen_report))
from startup import measure


def evict(path):
    with path.open("rb") as f:
        os.posix_fadvise(f.fileno(), 0, 0, os.POSIX_FADV_DONTNEED)


def run(args):
    work = args.models.resolve()
    if work.stat().st_dev == args.plex_dir.stat().st_dev:
        raise ValueError("select two different filesystems")
    manifest = {}
    for line in (qwen_report / "SHA256SUMS").read_text().splitlines():
        digest, name = line.split()
        if name.endswith(".gguf"):
            manifest[name] = digest
    assert len(manifest) == 3
    size = sum((work / name).stat().st_size for name in manifest)
    if shutil.disk_usage(args.plex_dir).free < size + 4 * 2**30:
        raise ValueError("insufficient free space for temporary model copy")
    args.output.mkdir()
    runner = work / "llama-b12977"
    os.environ["LD_LIBRARY_PATH"] = str(runner)
    os.environ["GGML_BACKEND_PATH"] = str(runner / "libggml-cpu-sse42.so")
    count = [{"role": "user", "content": "Count upward from 1 to 100, separating numbers with commas. Output only the list."}]
    with tempfile.TemporaryDirectory(dir=args.plex_dir, prefix=".t410-qwen4-") as tmp:
        copy = Path(tmp)
        for name, digest in manifest.items():
            print("Copying and verifying", name, flush=True)
            with (work / name).open("rb") as src, (copy / name).open("xb") as dst:
                shutil.copyfileobj(src, dst, 4 * 2**20)
                dst.flush()
                os.fdatasync(dst.fileno())
            with (copy / name).open("rb") as dst:
                if hashlib.file_digest(dst, "sha256").hexdigest() != digest:
                    raise RuntimeError(f"checksum mismatch for {name}")
        volumes = {"system": work, "plex": copy}
        first_shard = min(manifest)
        for seq, label in enumerate(("system", "plex", "plex", "system"), 1):
            for directory in volumes.values():
                for name in manifest:
                    evict(directory / name)
            run_id = f"{seq}-{label}"
            print("Cold launch", run_id, flush=True)
            with (args.output / (run_id + ".stderr")).open("x") as log:
                row = measure(runner / "llama-server", volumes[label] / first_shard, log,
                              extra_requests=[(count, 64), (count, 64)])
            with (args.output / (run_id + ".json")).open("x") as f:
                json.dump(row, f, indent=2)
                f.write("\n")
            print(run_id, "cold launch to first text",
                  round(row["ready_s"] + row["requests"][0]["first_answer_s"], 2), flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("models", "plex_dir", "output"):
        parser.add_argument(name, type=Path)
    run(parser.parse_args())
