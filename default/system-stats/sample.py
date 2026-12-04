"""Stream CPU %, memory %, upload B/s and download B/s for the system stats widget."""

import json
import time
from pathlib import Path


def cpu_ticks(path=Path("/proc/stat")):
  with path.open() as stat:
    # guest and guest_nice are already counted in user and nice.
    ticks = [int(field) for field in stat.readline().split()[1:9]]
  return sum(ticks), ticks[3] + ticks[4]


def cpu_percent(previous, current):
  total = current[0] - previous[0]
  idle = current[1] - previous[1]
  if total <= 0:
    return None
  return round(100 * (1 - min(total, max(0, idle)) / total))


def memory_percent():
  memory = {}
  with open("/proc/meminfo") as meminfo:
    for line in meminfo:
      key, value = line.split(":", 1)
      if key in ("MemTotal", "MemAvailable"):
        memory[key] = int(value.split()[0])
        if len(memory) == 2:
          return round(100 * (1 - memory["MemAvailable"] / memory["MemTotal"]))


def network_counters(net=Path("/sys/class/net")):
  counters = {}
  for iface in net.iterdir():
    # Count hardware-backed links once, below any VPN, bridge or VLAN.
    if not (iface / "device").exists():
      continue
    try:
      if (iface / "operstate").read_text().strip() != "up":
        continue
      # An unplugged interface's name can be reused by another adapter.
      index = int((iface / "ifindex").read_text())
      tx = int((iface / "statistics/tx_bytes").read_text())
      rx = int((iface / "statistics/rx_bytes").read_text())
      counters[index] = tx, rx
    except OSError:
      continue  # The link disappeared during this sample.
  return counters


def network_rates(previous, current, elapsed):
  common = previous.keys() & current.keys()
  if not common or elapsed <= 0:
    return None, None
  upload = download = 0
  for index in common:
    old_tx, old_rx = previous[index]
    tx, rx = current[index]
    upload += max(0, tx - old_tx)
    download += max(0, rx - old_rx)
  return round(upload / elapsed), round(download / elapsed)


def main():
  previous_cpu = cpu_ticks()
  previous_network = network_counters()
  previous_time = time.monotonic()

  while True:
    time.sleep(1)
    cpu = cpu_ticks()
    network = network_counters()
    now = time.monotonic()
    rates = network_rates(previous_network, network, now - previous_time)
    print(json.dumps([cpu_percent(previous_cpu, cpu), memory_percent(), *rates]), flush=True)
    previous_cpu, previous_network, previous_time = cpu, network, now


if __name__ == "__main__":
  try:
    main()
  except BrokenPipeError:
    pass
