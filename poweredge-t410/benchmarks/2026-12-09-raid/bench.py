"""Compare regular-file I/O on two mounted RAID volumes. No raw device writes."""

import argparse
import contextlib
import csv
import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import time

TESTS = ("write", "read", "randread", "randwrite")
COLUMNS = ("round", "volume", "test", "bytes", "io_count", "mib_s", "iops", "runtime_ms",
           "wall_s", "disk_read_mib", "disk_write_mib")


def counters(disk):
    fields = Path("/sys/class/block", disk, "stat").read_text().split()
    return int(fields[2]), int(fields[6])


def run_job(fio, path, volume, disk, test, trial):
    random_io = test.startswith("rand")
    block_size = "4k" if random_io else "1M"
    amount = "4M" if random_io else "2G"
    cmd = [fio, "--name=" + test, "--filename=" + str(path), "--rw=" + test,
           "--ioengine=psync", "--direct=1", "--iodepth=1", "--numjobs=1",
           "--size=2G", "--io_size=" + amount, "--bs=" + block_size,
           "--fallocate=none", "--refill_buffers=1", "--randseed=" + str(410 + trial),
           "--output-format=json", "--eta=never"]
    if "write" in test:
        cmd.append("--end_fsync=1")
    if test == "randwrite":
        cmd.append("--fdatasync=1")
    before = counters(disk)
    start = time.monotonic()
    result = subprocess.run(cmd, check=True, stdout=subprocess.PIPE, text=True)
    wall = time.monotonic() - start
    after = counters(disk)
    job, = json.loads(result.stdout)["jobs"]
    direction = "write" if "write" in test else "read"
    stats = job[direction]
    expected = (4 if random_io else 2048) * 2**20
    if job["error"] or stats["io_bytes"] != expected:
        raise RuntimeError(f"incomplete {volume} {test}: {stats['io_bytes']} bytes")
    return (trial, volume, test, expected, stats["total_ios"], stats["bw_bytes"]/2**20,
            stats["iops"], stats["runtime"], round(wall, 4),
            (after[0] - before[0])/2048, (after[1] - before[1])/2048)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("fio")
    parser.add_argument("system_dir", type=Path)
    parser.add_argument("plex_dir", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    volumes = [("system", "sda", args.system_dir), ("plex", "sdb", args.plex_dir)]
    if args.system_dir.stat().st_dev == args.plex_dir.stat().st_dev:
        parser.error("choose directories on two different mounted filesystems")
    with contextlib.ExitStack() as stack:
        files = {}
        for volume, disk, mount in volumes:
            if shutil.disk_usage(mount).free < 5 * 2**30:
                raise ValueError(f"less than 5 GiB free on {volume}")
            tmp = Path(stack.enter_context(tempfile.TemporaryDirectory(dir=mount, prefix=".t410-fio-")))
            if subprocess.check_output(["findmnt", "-no", "FSTYPE", "-T", str(tmp)], text=True).strip() == "btrfs":
                subprocess.run(["chattr", "+C", str(tmp)], check=True)
            files[volume] = tmp / "sample.bin"
        with args.output.open("x", newline="", buffering=1) as f:
            writer = csv.writer(f, lineterminator="\n")
            writer.writerow(COLUMNS)
            for trial in (1, 2, 3):
                order = volumes if trial % 2 else volumes[::-1]
                for test in TESTS:
                    for volume, disk, _ in order:
                        row = run_job(args.fio, files[volume], volume, disk, test, trial)
                        writer.writerow(row)
                        print(f"{trial} {volume} {test}: {row[5]:.2f} MiB/s, {row[6]:.1f} IOPS", flush=True)
                for path in files.values():
                    path.unlink()


if __name__ == "__main__":
    main()
