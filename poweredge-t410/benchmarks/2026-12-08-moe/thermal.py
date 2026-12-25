"""Record a 30-second Linux core temperature and throttle-counter sample."""
import argparse
import csv
from pathlib import Path
import time

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("output", type=Path, help="new CSV file")
args = parser.parse_args()
sensors = sorted(p for p in Path("/sys/class/hwmon").glob("hwmon*/temp*_input")
                 if (p.parent / "name").read_text().strip() == "coretemp")
counters = sorted(Path("/sys/devices/system/cpu").glob("cpu*/thermal_throttle/*throttle_count"))
if not sensors or not counters:
    raise SystemExit("This check needs Linux coretemp and CPU throttle counters.")

with args.output.open("x", buffering=1, newline="") as f:
    rows = csv.writer(f, lineterminator="\n")
    rows.writerow(["elapsed_s", "hottest_coretemp_c", "max_throttle_counter_delta"])
    baseline = [int(p.read_text()) for p in counters]
    start = time.monotonic()
    for i in range(31):
        peak = max(int(p.read_text()) for p in sensors) / 1000
        delta = max(int(p.read_text()) - n for p, n in zip(counters, baseline))
        rows.writerow([round(time.monotonic() - start, 2), peak, delta])
        if i < 30:
            time.sleep(1)
