#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

# 1. omarchy-hw-presence predicate against sysfs fixtures
empty_iio="$tmp_dir/empty_iio"
mkdir -p "$empty_iio"
if OMARCHY_IIO_DIR="$empty_iio" "$ROOT/bin/omarchy-hw-presence"; then
  fail "omarchy-hw-presence fails when no prox device exists"
fi

prox_iio="$tmp_dir/prox_iio/iio:device0"
mkdir -p "$prox_iio/scan_elements" "$prox_iio/events"
echo "prox" >"$prox_iio/name"
echo "0" >"$prox_iio/scan_elements/in_proximity0_en"
echo "0" >"$prox_iio/events/in_proximity0_thresh_falling_value"
OMARCHY_IIO_DIR="$tmp_dir/prox_iio" "$ROOT/bin/omarchy-hw-presence" || fail "omarchy-hw-presence detects prox IIO device"
pass "omarchy-hw-presence matches HID prox IIO fixture"

# 2. omarchy-presence-sensor descriptor parser, config, and sysfs threshold restore
python3 - "$ROOT/bin/omarchy-presence-sensor" "$tmp_dir" <<'PY'
from contextlib import ExitStack
import importlib.machinery
import importlib.util
from pathlib import Path
import sys

script_path, tmp_str = sys.argv[1], sys.argv[2]
tmp = Path(tmp_str)
loader = importlib.machinery.SourceFileLoader("presence_sensor", script_path)
spec = importlib.util.spec_from_loader("presence_sensor", loader)
mod = importlib.util.module_from_spec(spec)
loader.exec_module(mod)

# Real 971-byte HID Human Presence descriptor (Realtek 0bda:55bc)
realtek_desc = bytes.fromhex(
  "05200901a101850105200911a10005200a09031500250275089501a1020a30080a31080a3208b100c0"
  "0a1f031500250375089501a1020ac0090ac1090ac2090ac309b100c00a16031500250575089501a102"
  "0a40080a41080a42080a43080a44080a4508b100c00a19031500250575089501a1020a50080a51080a"
  "52080a53080a54080a5508b100c00a01021500250675089501a1020a00080a01080a02080a03080a04"
  "080a05080a0608b100c00a0e03150027ffffffff752095015500b1020a0403150027ffffffff752095"
  "015500b1020ab124150026feff75109501550db1020ab134150026feff75109501550db1020ab21415"
  "0026feff75109501550db1020ab174150026feff75109501550db1020abe2415a6255a750895015500b"
  "1020abe3415a6255a750895015500b1020abe14150025b4750895015500b1020abf2415a6255a75089"
  "5015500b1020abf3415a6255a750895015500b1020abf14150025b4750895015500b1020ac01415002"
  "66801751095015500b1020ac1141500266801751095015500b1020ac214150025b4750895015500b10"
  "20a0103150026ff7f751095105500b1020a0203150026ff7f751095205500b102850205200a0102150"
  "0250675089501a1020a00080a01080a02080a03080a04080a05080a06088100c00a020215002505750"
  "89501a1020a10080a11080a12080a13080a14080a15088100c00ab1041500250175089501550081020"
  "abd041500250175089501550081020ab204150026feff75109501550d8102050a0901a10205200ab20"
  "4150026feff75109501550d81420abd041500250175089501550081420abe0415a6255a75089501550"
  "081420abf0415a6255a75089501550081420ac00416000026680175109501550081420ac104164cff2"
  "6b40075109501550081420ac20415a6255a75089501550081420ac304150026feff751095015500814"
  "2c0050a0902a10205200ab204150026feff75109501550d81420abd041500250175089501550081420"
  "abe0415a6255a75089501550081420abf0415a6255a75089501550081420ac00416000026680175109"
  "501550081420ac104164cff26b40075109501550081420ac20415a6255a75089501550081420ac3041"
  "50026feff7510950155008142c0050a0903a10205200ab204150026feff75109501550d81420abd041"
  "500250175089501550081420abe0415a6255a75089501550081420abf0415a6255a750895015500814"
  "20ac00416000026680175109501550081420ac104164cff26b40075109501550081420ac20415a6255"
  "a75089501550081420ac304150026feff7510950155008142c0c0c0"
)
field = mod.find_presence_threshold_field(realtek_desc)
assert field == (1, 128, 19, 16, 0, 65534), f"unexpected parsed field: {field}"

# Config parsing
conf = tmp / "presence.conf"
conf.write_text('DETECTION_DISTANCE_MM="1500"\n')
assert mod.configured_distance_mm(conf) == 1500
conf.write_text("DETECTION_DISTANCE_MM=10\n")
assert mod.configured_distance_mm(conf) == 1200

# Sysfs threshold write & restore
sensor = tmp / "prox_iio/iio:device0"
thresh = sensor / "events/in_proximity0_thresh_falling_value"
with ExitStack() as stack:
  mode, reapply = mod.configure_threshold(stack, sensor, 1500)
  assert mode == "sysfs"
  assert thresh.read_text().strip() == "1500"
  # Simulate firmware threshold reset across suspend, then resume reapply.
  thresh.write_text("0\n")
  reapply()
  assert thresh.read_text().strip() == "1500"
assert thresh.read_text().strip() == "0"
PY
pass "omarchy-presence-sensor parses HID descriptor, config, and sysfs threshold cleanly"
