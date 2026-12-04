#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/base-test.sh"

python3 - "$ROOT/default/system-stats" <<'PY'
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

sys.dont_write_bytecode = True
sys.path.insert(0, sys.argv[1])
from sample import cpu_percent, cpu_ticks, network_counters, network_rates

with TemporaryDirectory() as tmp:
  stat = Path(tmp, "stat")
  stat.write_text("cpu 100 0 50 150 0 0 0 0 50 0\n")
  previous = cpu_ticks(stat)
  stat.write_text("cpu 105 0 50 160 5 0 0 0 55 0\n")
  assert cpu_percent(previous, cpu_ticks(stat)) == 25
  assert cpu_percent(previous, previous) is None

  net = Path(tmp, "net")
  for name, index, state in [("eth0", 2, "up"), ("eth1", 3, "down"), ("tun0", 4, "up")]:
    iface = net / name
    (iface / "statistics").mkdir(parents=True)
    if name != "tun0":
      (iface / "device").mkdir()
    (iface / "ifindex").write_text(str(index))
    (iface / "operstate").write_text(state)
    (iface / "statistics/tx_bytes").write_text("200")
    (iface / "statistics/rx_bytes").write_text("900")
  assert network_counters(net) == {2: (200, 900)}

previous = {2: (200, 900), 3: (1000, 1000)}
current = {2: (300, 400), 3: (1300, 1200), 4: (50000, 50000)}
assert network_rates(previous, current, 2) == (200, 100)
assert network_rates(current, current, 1) == (0, 0)
assert network_rates(previous, {4: (50000, 50000)}, 1) == (None, None)
PY
pass "system stats account for guest CPU time, physical links, hotplug and counter resets"
