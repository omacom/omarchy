#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Tests for the ported chwd profile engine and its Intel GPU profile
# integration. The Python portion covers schema parsing, matching filters,
# priority/conflict resolution, conditional packages, hooks and the ported
# Intel profile behavior; the shell portion drives the real hardware leaf.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export CHWD_TEST_TMP="$test_tmp"
export CHWD_TEST_STUB_BIN="$test_tmp/stub-bin"
mkdir -p "$CHWD_TEST_STUB_BIN"

cat >"$CHWD_TEST_STUB_BIN/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf 'add %s\n' "$*" >>"$HOOK_TEST_LOG"
[[ ${PKG_ADD_FAIL:-0} == "1" ]] && exit 1
exit 0
SH
cat >"$CHWD_TEST_STUB_BIN/omarchy-pkg-remove" <<'SH'
#!/bin/bash
printf 'drop %s\n' "$*" >>"$HOOK_TEST_LOG"
exit 0
SH
cat >"$CHWD_TEST_STUB_BIN/omarchy-pkg-drop" <<'SH'
#!/bin/bash
printf 'drop %s\n' "$*" >>"$HOOK_TEST_LOG"
until [[ $# -eq 0 ]]; do
  [[ ${INSTALLED_PKGS:-} == *" $1 "* ]] || exit 1
  shift
done
exit 0
SH
cat >"$CHWD_TEST_STUB_BIN/omarchy-pkg-present" <<'SH'
#!/bin/bash
printf 'present %s\n' "$*" >>"$HOOK_TEST_LOG"
[[ ${INSTALLED_PKGS:-} == *" $1 "* ]]
SH
chmod +x "$CHWD_TEST_STUB_BIN"/*

if ! python3 - "$ROOT" "$test_tmp" "$CHWD_TEST_STUB_BIN" <<'PY'
import contextlib
import json
import os
import subprocess
import sys
from pathlib import Path

ROOT = Path(sys.argv[1])
TMP = Path(sys.argv[2])
STUB = Path(sys.argv[3])
ENGINE = ROOT / "install" / "helpers" / "chwd_profile_engine"
CLI = ENGINE / "cli.py"
sys.path.insert(0, str(ROOT / "install" / "helpers"))

from chwd_profile_engine import data as data_mod
from chwd_profile_engine import device as device_mod
from chwd_profile_engine import hwd_misc
from chwd_profile_engine import profile as profile_mod
from chwd_profile_engine import script as script_mod
from chwd_profile_engine.data import (
    Data,
    EngineError,
    NoMatchingDeviceError,
    get_all_devices_of_profile,
    get_working_profile,
    prepare_autoconfigure,
    resolve_conflict_groups,
)
from chwd_profile_engine.device import Device, discover_pci_devices
from chwd_profile_engine.profile import (
    HardwareID,
    Profile,
    get_invalid_profiles,
    parse_profiles,
    profile_into_toml,
)
from chwd_profile_engine.script import TransactionOptions, compute_packages, run_transaction


def check(description, condition, detail=""):
    if condition:
        print(f"ok - {description}")
        return
    if detail:
        print(detail, file=sys.stderr)
    print(f"not ok - {description}", file=sys.stderr)
    sys.exit(1)


@contextlib.contextmanager
def env(**overrides):
    old = {key: os.environ.get(key) for key in overrides}
    try:
        for key, value in overrides.items():
            if value is None:
                os.environ.pop(key, None)
            else:
                os.environ[key] = str(value)
        yield
    finally:
        for key, value in old.items():
            if value is None:
                os.environ.pop(key, None)
            else:
                os.environ[key] = value


def write_file(path, content, executable=False):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8")
    if executable:
        path.chmod(0o755)
    return path


def add_pci(root, bdf, vendor, device, class_id):
    base = Path(root) / bdf
    base.mkdir(parents=True, exist_ok=True)
    write_file(base / "vendor", vendor + "\n")
    write_file(base / "device", device + "\n")
    write_file(base / "class", class_id + "\n")


def parse_single_profile(text, name="test", ids_dir=None):
    path = TMP / f"single-{name}.toml"
    write_file(path, text)
    profiles = parse_profiles(path, ids_dir=ids_dir)
    assert len(profiles) == 1, profiles
    return profiles[0]


# Keep default environment isolated from the developer host.
BASE_PATH = f"{ROOT / 'bin'}:{os.environ['PATH']}"
DEFAULT_PCI_IDS = TMP / "no-pci-ids"
DEFAULT_MULTILIB_CONF = TMP / "pacman-multilib.conf"
write_file(DEFAULT_MULTILIB_CONF, "[options]\n\n[multilib]\nInclude = /etc/pacman.d/mirrorlist\n")
DEFAULT_NOMULTILIB_CONF = TMP / "pacman-no-multilib.conf"
write_file(DEFAULT_NOMULTILIB_CONF, "[options]\n")
os.environ["PATH"] = BASE_PATH
os.environ["OMARCHY_PCI_IDS_PATH"] = str(DEFAULT_PCI_IDS)
os.environ["OMARCHY_PACMAN_CONF"] = str(DEFAULT_MULTILIB_CONF)
os.environ["OMARCHY_PROFILE_ROOT"] = str(TMP / "hook-root-default")
os.environ["OMARCHY_PROFILE_STATE_ROOT"] = str(TMP / "state-default")
os.environ["OMARCHY_PROFILE_ENGINE_ALLOW_NONROOT"] = "1"
os.environ.pop("OMARCHY_ENVIRONMENT_TYPE", None)

# 1. The ported Intel profile parses with chwd's schema and shows the
# documented Omarchy adaptations.
PORTED_PROFILE = ENGINE / "profiles" / "pci" / "graphic_drivers" / "profiles.toml"
profiles = parse_profiles(PORTED_PROFILE, ids_dir=ENGINE / "ids")
check("ported graphic_drivers profiles parse", len(profiles) == 11, len(profiles))
intel = next(p for p in profiles if p.name == "intel")
check("ported Intel profile keeps chwd name/desc/priority", intel.name == "intel" and intel.desc == "Mesa open source driver for Intel" and intel.priority == 4, intel)
check("ported Intel profile keeps chwd class/vendor/device IDs", intel.hwd_ids[0].class_ids == ["0300", "0302", "0380"] and intel.hwd_ids[0].vendor_ids == ["8086"] and intel.hwd_ids[0].device_ids == ["*"], intel.hwd_ids)
base_packages = intel.packages.split()
check(
    "ported Intel packages are chwd's adapted package list",
    base_packages == ["mesa", "lib32-mesa", "gst-plugin-va", "linux-firmware-intel"],
    base_packages,
)
check("CachyOS-only cachyos-drm-awaiter is adapted out of the profile", "cachyos-drm-awaiter" not in intel.packages)
check("CachyOS-only libva-intel-driver-irql maps to libva-intel-driver", "libva-intel-driver" in intel.conditional_packages and "libva-intel-driver-irql" not in intel.conditional_packages)
check(
    "ported Intel hooks use Omarchy cached-sysfs helpers for OpenCL, Vulkan and VAAPI selection",
    "omarchy-hw-pci --class 03 10de:*" in intel.conditional_packages
    and "omarchy-hw-intel-vulkan-gpu" in intel.conditional_packages
    and "omarchy-hw-intel-vaapi-driver" in intel.conditional_packages
    and "OMARCHY_PACMAN_CONF" in intel.conditional_packages
    and "lspci" not in intel.conditional_packages
    and "lspci" not in intel.post_install,
)
check(
    "ported Intel hooks deliberately use vpl-gpu-rt instead of intel-media-sdk",
    "intel-media-sdk" not in intel.conditional_packages
    and "libvpl vpl-gpu-rt" in intel.conditional_packages
    and "intel-media-sdk" not in intel.packages,
)
check("ported Intel post_install/post_remove keep chwd Rusticl behavior", "RUSTICL_ENABLE=iris" in intel.post_install and "30-opencl.conf" in intel.post_install and "30-opencl.conf" in intel.post_remove)
vaapi_ids = profile_mod.parse_ids_file("intel-vaapi.ids", ids_dir=ENGINE / "ids").split()
media_sdk_ids = profile_mod.parse_ids_file("intel-media-sdk.ids", ids_dir=ENGINE / "ids").split()
check("ported Intel ID files keep chwd's VAAPI and Media SDK memberships", "2a42" in vaapi_ids and "22b1" not in vaapi_ids and "27a2" not in vaapi_ids and "56a5" not in vaapi_ids and "22b1" in media_sdk_ids and "1616" in media_sdk_ids and "56a5" not in media_sdk_ids, (vaapi_ids[:5], media_sdk_ids[:5]))

# 2. Nested profile inheritance mirrors chwd's parse_profiles/merge_table_left.
inheritance_toml = """
[base]
desc = 'Base profile'
class_ids = "0300"
vendor_ids = "10de"
device_ids = "*"
priority = 8
packages = 'base-package'
pre_install = \"\"\"echo base-pre\"\"\"
post_install = \"\"\"echo base-post\"\"\"

[base.child]
desc = 'Child profile'
priority = 9
packages = 'child-package'
pre_install = \"\"\"echo child-pre\"\"\"
"""
inherit_path = TMP / "inheritance.toml"
write_file(inherit_path, inheritance_toml)
inherited = parse_profiles(inherit_path)
check("nested profiles parse child before parent like chwd", [p.name for p in inherited] == ["base.child", "base"], [p.name for p in inherited])
child = inherited[0]
parent = inherited[1]
check(
    "child profile overrides keys and inherits missing keys from parent",
    child.desc == "Child profile" and child.priority == 9 and child.packages == "child-package" and child.pre_install == "echo child-pre" and child.post_install == "echo base-post" and child.hwd_ids[0].class_ids == ["0300"] and child.hwd_ids[0].vendor_ids == ["10de"],
    (child, parent),
)

# 3. External ID files and blacklists.
ids_dir = TMP / "ids"
write_file(ids_dir / "foo.ids", "# comment\n 1234 5678\n")
ids_profile = parse_single_profile(
    """
[id-profile]
class_ids = "0300"
vendor_ids = "10de"
device_ids = '>foo.ids'
blacklisted_device_ids = "9999"
blacklisted_class_ids = "0380"
blacklisted_vendor_ids = "1002"
priority = 1
packages = 'x'
""",
    name="ids",
    ids_dir=ids_dir,
)
hwd = ids_profile.hwd_ids[0]
check("external >ids file parses tokens and ignores comments", hwd.device_ids == ["1234", "5678"], hwd.device_ids)
check("profile parser records blacklist fields", hwd.blacklisted_device_ids == ["9999"] and hwd.blacklisted_class_ids == ["0380"] and hwd.blacklisted_vendor_ids == ["1002"], hwd)
legacy_ids_profile = parse_single_profile(
    """
[legacy-ids]
class_ids = "0300"
vendor_ids = "10de"
device_ids = '>/var/lib/chwd/ids/foo.ids'
packages = 'x'
""",
    name="legacy-ids",
    ids_dir=ids_dir,
)
check("legacy /var/lib/chwd/ids path resolves into Omarchy ids dir", legacy_ids_profile.hwd_ids[0].device_ids == ["1234", "5678"], legacy_ids_profile.hwd_ids)

# Invalid cpu_models without cpu_family are rejected/skipped like chwd.
invalid_path = TMP / "invalid-profiles.toml"
write_file(
    invalid_path,
    """
[cpu-invalid]
class_ids = "0600"
vendor_ids = "8086"
cpu_models = "151 154"
packages = 'x'

[cpu-valid]
class_ids = "0600"
vendor_ids = "8086"
cpu_family = "6"
cpu_models = "151 154"
packages = 'y'
""",
)
invalid_names = get_invalid_profiles(invalid_path)
check("cpu_models without cpu_family is reported invalid", invalid_names == ["cpu-invalid"], invalid_names)
parsed_valid = parse_profiles(invalid_path)
check("invalid profile is skipped while valid profile parses", [p.name for p in parsed_valid] == ["cpu-valid"], [p.name for p in parsed_valid])

# 4. Device discovery from cached sysfs and hwdata pci.ids.
pci_root = TMP / "pci-discover"
add_pci(pci_root, "0000:03:00.0", "0x1002", "0x744c", "0x030000")
add_pci(pci_root, "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
add_pci(pci_root, "0000:00:1f.3", "0x8086", "0x7e28", "0x040380")
# Missing and malformed device files must skip, not guess.
(TMP / "pci-discover" / "0000:00:04.0").mkdir()
write_file(TMP / "pci-discover" / "0000:00:04.0" / "vendor", "0x8086\n")
write_file(TMP / "pci-discover" / "0000:00:04.0" / "device", "not-hex\n")
write_file(TMP / "pci-discover" / "0000:00:04.0" / "class", "0x030000\n")
pci_ids_path = TMP / "pci.ids"
write_file(
    pci_ids_path,
    """8086  Intel Corporation
\t0416  4th Gen Core Processor Integrated Graphics Controller
\t56a5  DG2 [Arc A380]
1002  Advanced Micro Devices, Inc. [AMD/ATI]
\t744c  Navi 31 [Radeon RX 7900 XTX]
C 03  Display controller
\t00  VGA compatible controller
\t80  Display controller
""",
)
with env(OMARCHY_PCI_DEVICES_PATH=pci_root, OMARCHY_PCI_IDS_PATH=pci_ids_path):
    devices = discover_pci_devices()
check("sysfs discovery sorts by bus and skips malformed files", [d.sysfs_busid for d in devices] == ["0000:00:02.0", "0000:00:1f.3", "0000:03:00.0"], [d.sysfs_busid for d in devices])
check("sysfs discovery derives 4-digit class/vendor/device IDs", devices[0].class_id == "0300" and devices[0].vendor_id == "8086" and devices[0].device_id == "56a5" and devices[1].class_id == "0403", devices[:2])
check("pci.ids supplies names for device_name_pattern matching", devices[0].device_name == "DG2 [Arc A380]" and devices[2].device_name == "Navi 31 [Radeon RX 7900 XTX]" and devices[0].vendor_name == "Intel Corporation" and devices[0].class_name == "VGA compatible controller", devices[0])

# 5. Matching filters ported from chwd get_all_devices_of_profile.
devices = [
    Device(
        class_name="VGA compatible controller",
        device_name="AD102 [GeForce RTX 4090]",
        vendor_name="NVIDIA",
        class_id="0300",
        device_id="2684",
        vendor_id="10de",
        sysfs_busid="0000:01:00.0",
    ),
    Device(
        class_name="Display controller",
        device_name="Navi 31 [Radeon RX 7900 XTX]",
        vendor_name="AMD",
        class_id="0380",
        device_id="744c",
        vendor_id="1002",
        sysfs_busid="0000:03:00.0",
    ),
    Device(
        class_name="VGA compatible controller",
        device_name="DG2 [Arc A380]",
        vendor_name="Intel",
        class_id="0300",
        device_id="56a5",
        vendor_id="8086",
        sysfs_busid="0000:00:02.0",
    ),
]
nvidia_match = parse_single_profile(
    """
[nv]
class_ids = "0300 0302 0380"
vendor_ids = "10de"
device_ids = "*"
packages = 'pkg'
""",
    name="nvidia-match",
)
check("class/vendor wildcard matching selects the NVIDIA device", get_all_devices_of_profile(devices, nvidia_match) == [0], get_all_devices_of_profile(devices, nvidia_match))
check("device ID mismatch excludes devices", get_all_devices_of_profile(devices, parse_single_profile("""
[x]
class_ids = "0300"
vendor_ids = "10de"
device_ids = "1234"
packages = 'pkg'
""", name="miss")) == [])
check("blacklisted class/vendor/device excludes matching devices", get_all_devices_of_profile(devices, parse_single_profile("""
[blacklist]
class_ids = "*"
vendor_ids = "*"
device_ids = "*"
blacklisted_device_ids = "2684"
packages = 'pkg'
""", name="blacklist-device")) == [1, 2], get_all_devices_of_profile(devices, parse_single_profile("""
[blacklist]
class_ids = "*"
vendor_ids = "*"
device_ids = "*"
blacklisted_device_ids = "2684"
packages = 'pkg'
""", name="blacklist-device")))
pattern_profile = parse_single_profile(
    """
[pattern]
class_ids = "0300"
vendor_ids = "10de"
device_ids = "*"
device_name_pattern = '(AD)\\w+'
packages = 'pkg'
""",
    name="pattern",
)
check("device_name_pattern matches chwd-style regex against pci.ids name", get_all_devices_of_profile(devices, pattern_profile) == [0], get_all_devices_of_profile(devices, pattern_profile))
check("device_name_pattern rejects devices whose name does not match", get_all_devices_of_profile(devices, parse_single_profile("""
[pattern-miss]
class_ids = "0300"
vendor_ids = "10de"
device_name_pattern = '(GA)\\w+'
packages = 'pkg'
""", name="pattern-miss")) == [])

# DMI/chassis patterns.
dmi_dir = TMP / "dmi"
write_file(dmi_dir / "product_name", "ROG AllyX RC71L\n")
write_file(dmi_dir / "board_name", "MS-1T00\n")
write_file(dmi_dir / "chassis_type", "10\n")
dmi_profile = parse_single_profile(
    """
[dmi]
class_ids = "0300"
vendor_ids = "10de"
device_ids = "*"
hwd_product_name_pattern = '(Ally)\\w+'
board_name_pattern = '(MS-1T)\\w+'
chassis_types = "8 9 10 11 31"
packages = 'pkg'
""",
    name="dmi",
)
with env(OMARCHY_DMI_PATH=dmi_dir):
    check("product/board/chassis DMI filters match", get_all_devices_of_profile(devices, dmi_profile) == [0])
    check("chassis filter rejects a different chassis", get_all_devices_of_profile(devices, parse_single_profile("""
[chassis-miss]
class_ids = "0300"
vendor_ids = "10de"
chassis_types = "3"
packages = 'pkg'
""", name="chassis-miss")) == [])
    write_file(dmi_dir / "product_name", "Other machine\n")
    check("product_name_pattern rejects a non-matching DMI product", get_all_devices_of_profile(devices, dmi_profile) == [])
    write_file(dmi_dir / "product_name", "ROG AllyX RC71L\n")
    (dmi_dir / "board_name").unlink()
    check("missing board_name skips a board-filtered profile", get_all_devices_of_profile(devices, dmi_profile) == [])

# CPU family/model/hybrid filters.
cpuinfo = TMP / "cpuinfo"
write_file(
    cpuinfo,
    """processor\t: 0
vendor_id\t: GenuineIntel
cpu family\t: 6
model\t\t: 154
model name\t: 12th Gen Intel(R) Core(TM) i7-1260P
""",
)
atom_cpus = TMP / "cpu-atom-cpus"
write_file(atom_cpus, "0-7\n")
cpu_profile = parse_single_profile(
    """
[cpu]
class_ids = "0300"
vendor_ids = "10de"
cpu_family = "6"
cpu_models = "151 154"
cpu_hybrid = true
packages = 'pkg'
""",
    name="cpu",
)
with env(OMARCHY_PROC_CPUINFO=cpuinfo, OMARCHY_CPU_ATOM_CPUS=atom_cpus):
    check("CPU family/model/hybrid filters match", get_all_devices_of_profile(devices, cpu_profile) == [0])
    check("CPU model mismatch rejects profile", get_all_devices_of_profile(devices, parse_single_profile("""
[cpu-model-miss]
class_ids = "0300"
vendor_ids = "10de"
cpu_family = "6"
cpu_models = "151"
packages = 'pkg'
""", name="cpu-model-miss")) == [])
    check("hybrid mismatch rejects profile", get_all_devices_of_profile(devices, parse_single_profile("""
[cpu-hybrid-miss]
class_ids = "0300"
vendor_ids = "10de"
cpu_hybrid = false
packages = 'pkg'
""", name="cpu-hybrid-miss")) == [])
    write_file(atom_cpus, "\n")
    check("empty cpu_atom cpus is not hybrid", hwd_misc.is_hybrid_cpu() is False and get_all_devices_of_profile(devices, cpu_profile) == [])

# Environment type filter.
range_profile = parse_single_profile(
    """
[range]
class_ids = "0300"
vendor_ids = "10de"
device_ids = "9999"
device_id_ranges = "1340-1dff 0020-0x133f"
packages = 'pkg'
""",
    name="range",
)
range_devices = [
    Device(class_id="0300", vendor_id="10de", device_id=device_id)
    for device_id in (
        "9999", "1b80", "0fc6", "0020", "133f",
        "1340", "1dff", "1e00", "001f", "abcd",
    )
]
check(
    "device_id_ranges matches inclusive hex ranges and ORs with device_ids",
    get_all_devices_of_profile(range_devices, range_profile)
    == [0, 1, 2, 3, 4, 5, 6],
    get_all_devices_of_profile(range_devices, range_profile),
)
check(
    "profile_into_toml serializes device_id_ranges as normalized hex ranges",
    profile_into_toml(range_profile).get("device_id_ranges") == "1340-1dff 0020-133f",
    profile_into_toml(range_profile).get("device_id_ranges"),
)
invalid_range_path = TMP / "invalid-ranges.toml"
write_file(
    invalid_range_path,
    """
[bad-reversed]
class_ids = "0300"
vendor_ids = "10de"
device_id_ranges = "1dff-1340"
packages = 'x'

[bad-token]
class_ids = "0300"
vendor_ids = "10de"
device_id_ranges = "1340:1dff"
packages = 'x'

[good-range]
class_ids = "0300"
vendor_ids = "10de"
device_id_ranges = "1340-1dff"
packages = 'x'
""",
)
check(
    "invalid device_id_ranges are reported invalid and skipped",
    get_invalid_profiles(invalid_range_path) == ["bad-reversed", "bad-token"]
    and [p.name for p in parse_profiles(invalid_range_path)] == ["good-range"],
    (get_invalid_profiles(invalid_range_path), [p.name for p in parse_profiles(invalid_range_path)]),
)

env_profile = parse_single_profile(
    """
[env]
class_ids = "0300"
vendor_ids = "10de"
environment_types = "kvm qemu"
packages = 'pkg'
""",
    name="env",
)
with env(OMARCHY_ENVIRONMENT_TYPE="kvm"):
    check("environment_types matches systemd-detect-virt value", get_all_devices_of_profile(devices, env_profile) == [0])
with env(OMARCHY_ENVIRONMENT_TYPE="vmware"):
    check("environment_types rejects a different VM", get_all_devices_of_profile(devices, env_profile) == [])

# GC version filter (amdgpu IP discovery).
amdgpu_root = TMP / "amdgpu-drivers"
gc_dir = amdgpu_root / "0000:03:00.0" / "ip_discovery" / "die" / "0" / "GC" / "0"
write_file(gc_dir / "major", "10\n")
write_file(gc_dir / "minor", "1\n")
write_file(gc_dir / "revision", "1\n")
gc_profile = parse_single_profile(
    """
[gc]
class_ids = "*"
vendor_ids = "*"
gc_versions = "10.1.1 10.3.1"
packages = 'pkg'
""",
    name="gc",
)
with env(OMARCHY_AMDGPU_DRIVERS_PATH=amdgpu_root):
    check("gc_versions selects the matching amdgpu bus device", get_all_devices_of_profile(devices, gc_profile) == [1], get_all_devices_of_profile(devices, gc_profile))
    check("gc_versions rejects a non-matching version", get_all_devices_of_profile(devices, parse_single_profile("""
[gc-miss]
class_ids = "*"
vendor_ids = "*"
gc_versions = "11.0.0"
packages = 'pkg'
""", name="gc-miss")) == [])
check("amdgpu path busid parser mirrors chwd", hwd_misc.get_sysfs_busid_from_amdgpu_path("/sys/bus/pci/drivers/amdgpu/0000:c2:00.0/ip_discovery/die/0/GC/0/") == "0000:c2:00.0")

# Multiple HardwareID groups all have to match at least one device.
multi_group = Profile(
    name="multi-group",
    packages="pkg",
    hwd_ids=[
        HardwareID(class_ids=["0300"], vendor_ids=["10de"], device_ids=["*"]),
        HardwareID(class_ids=["0380"], vendor_ids=["1002"], device_ids=["744c"]),
    ],
)
check("all HardwareID groups must match at least one device", get_all_devices_of_profile(devices, multi_group) == [0, 1], get_all_devices_of_profile(devices, multi_group))
multi_group_miss = Profile(
    name="multi-group-miss",
    packages="pkg",
    hwd_ids=[
        HardwareID(class_ids=["0300"], vendor_ids=["10de"], device_ids=["*"]),
        HardwareID(class_ids=["0380"], vendor_ids=["1002"], device_ids=["9999"]),
    ],
)
check("a non-matching HardwareID group clears the match set", get_all_devices_of_profile(devices, multi_group_miss) == [], get_all_devices_of_profile(devices, multi_group_miss))

# 6. Priority sorting, conflict groups and autoconfigure selection.
profiles_root = TMP / "conflict-profiles"
write_file(
    profiles_root / "graphic_drivers" / "profiles.toml",
    """
[nvidia-dkms-580xx]
desc = 'Closed NVIDIA'
class_ids = "0300 0302 0380"
vendor_ids = "10de"
device_ids = "1234"
priority = 12
driver_conflict_group = "nvidia"
packages = 'nvidia-580xx-utils'

[nvidia-open-dkms]
desc = 'Open NVIDIA'
class_ids = "0300 0302 0380"
vendor_ids = "10de"
device_ids = "*"
priority = 10
driver_conflict_group = "nvidia"
packages = 'nvidia-utils'

[amd]
desc = 'AMD'
class_ids = "0300 0302 0380"
vendor_ids = "1002"
device_ids = "*"
priority = 4
packages = 'mesa'

[other]
desc = 'Other class'
class_ids = "0600"
vendor_ids = "8086"
device_ids = "*"
priority = 1
packages = 'other-pkg'
""",
)
conflict_pci = TMP / "pci-conflict"
add_pci(conflict_pci, "0000:01:00.0", "0x10de", "0x1234", "0x030000")
add_pci(conflict_pci, "0000:02:00.0", "0x10de", "0x5678", "0x030000")
add_pci(conflict_pci, "0000:03:00.0", "0x1002", "0x744c", "0x038000")
add_pci(conflict_pci, "0000:00:00.0", "0x8086", "0x1234", "0x060000")
with env(OMARCHY_PCI_DEVICES_PATH=conflict_pci):
    data = Data(profiles_root=profiles_root, pci_devices_path=conflict_pci)
gpu_a = next(d for d in data.pci_devices if d.sysfs_busid == "0000:01:00.0")
gpu_b = next(d for d in data.pci_devices if d.sysfs_busid == "0000:02:00.0")
check("per-device available profiles are priority-sorted descending", [p.name for p in gpu_a.available_profiles] == ["nvidia-dkms-580xx", "nvidia-open-dkms"], [p.name for p in gpu_a.available_profiles])
check("device with only open profile lists it", [p.name for p in gpu_b.available_profiles] == ["nvidia-open-dkms"], [p.name for p in gpu_b.available_profiles])
resolution = resolve_conflict_groups(data.pci_devices)
check(
    "conflict group chooses common open driver when closed does not cover all devices",
    dict(resolution.device_profile_map) == {"0000:01:00.0": "nvidia-open-dkms", "0000:02:00.0": "nvidia-open-dkms"}
    and resolution.skipped_devices == [],
    resolution,
)
# Same fixture with disjoint device support: 1234 closed only, 5678 open only.
disjoint_root = TMP / "conflict-disjoint"
write_file(
    disjoint_root / "graphic_drivers" / "profiles.toml",
    """
[nvidia-dkms-580xx]
class_ids = "0300"
vendor_ids = "10de"
device_ids = "1234"
priority = 12
driver_conflict_group = "nvidia"
packages = 'nvidia-580xx-utils'

[nvidia-open-dkms]
class_ids = "0300"
vendor_ids = "10de"
device_ids = "5678"
priority = 10
driver_conflict_group = "nvidia"
packages = 'nvidia-utils'
""",
)
with env(OMARCHY_PCI_DEVICES_PATH=conflict_pci):
    disjoint = Data(profiles_root=disjoint_root, pci_devices_path=conflict_pci)
disjoint_resolution = resolve_conflict_groups(disjoint.pci_devices)
check(
    "incompatible conflict group keeps primary (higher priority) device and skips secondary",
    disjoint_resolution.device_profile_map == [("0000:01:00.0", "nvidia-dkms-580xx")]
    and disjoint_resolution.skipped_devices == ["0000:02:00.0"]
    and len(disjoint_resolution.warnings) == 1
    and "0000:02:00.0" in disjoint_resolution.warnings[0],
    disjoint_resolution,
)
# Only NVIDIA 1234 + AMD + other-class on the same fixture still conflict with device 5678.
# Autoconfigure picks profiles per device ordered by priority and dedupes names.
selected_names = prepare_autoconfigure(data, class_id="any")
check("autoconfigure selects profiles for every matching device sorted by priority", selected_names == ["nvidia-open-dkms", "amd", "other"], selected_names)
selected_display = prepare_autoconfigure(data, class_id="0380")
check("autoconfigure class filter matches only the requested class_id", selected_display == ["amd"], selected_display)
installed_amd = [p for p in data.all_profiles() if p.name == "amd"]
selected_installed = prepare_autoconfigure(data, class_id="any", installed_profiles=installed_amd)
check("autoconfigure skips installed profiles unless forced", selected_installed == ["nvidia-open-dkms", "other"], selected_installed)
selected_forced = prepare_autoconfigure(data, class_id="any", installed_profiles=installed_amd, force=True)
check("autoconfigure --force reinstalls installed profiles", selected_forced == ["nvidia-open-dkms", "amd", "other"], selected_forced)
check("get_working_profile finds a matched profile", get_working_profile(data, "amd").name == "amd")
try:
    get_working_profile(data, "does-not-exist")
    check("unknown profile raises EngineError", False)
except EngineError as exc:
    check("unknown profile raises EngineError", not isinstance(exc, NoMatchingDeviceError))
# Profile exists in DB but matches no device when only a display device is present.
matchless_pci = TMP / "pci-matchless"
add_pci(matchless_pci, "0000:01:00.0", "0x10de", "0x1234", "0x030000")
matchless_data = Data(profiles_root=profiles_root, pci_devices_path=matchless_pci)
try:
    get_working_profile(matchless_data, "other")
    check("known profile without matching device reports NoMatchingDeviceError", False)
except NoMatchingDeviceError:
    check("known profile without matching device reports NoMatchingDeviceError", True)

# 7. Conditional packages, multilib ordering and hook/transaction semantics.
multi_conf = TMP / "pacman-multilib.conf"
no_multi_conf = TMP / "pacman-no-multilib.conf"
options_multi = TransactionOptions(ids_dir=ENGINE / "ids", pacman_conf=multi_conf, hook_root=str(TMP / "hook-root-a"))
options_nomulti = TransactionOptions(ids_dir=ENGINE / "ids", pacman_conf=no_multi_conf, hook_root=str(TMP / "hook-root-b"))
pkg_profile = parse_single_profile(
    """
[pkg]
class_ids = "0300"
vendor_ids = "10de"
packages = 'alpha lib32-beta gamma'
conditional_packages = \"\"\"echo "cond lib32-cond2"\"\"\"
pre_install = \"\"\"echo pre\"\"\"
post_install = \"\"\"echo post\"\"\"
pre_remove = \"\"\"echo prerem\"\"\"
post_remove = \"\"\"echo postrem\"\"\"
priority = 1
""",
    name="pkg",
)
base_multi, cond_multi, all_multi = compute_packages(pkg_profile, options_multi)
check("multilib enabled keeps base lib32 packages", base_multi == ["alpha", "lib32-beta", "gamma"], base_multi)
base_nomulti, cond_nomulti, all_nomulti = compute_packages(pkg_profile, options_nomulti)
check(
    "multilib disabled strips base lib32 packages but keeps conditional ones like chwd's Lua order",
    base_nomulti == ["alpha", "gamma"] and cond_nomulti == ["cond", "lib32-cond2"] and "lib32-cond2" in all_nomulti,
    (base_nomulti, cond_nomulti),
)

# Hook order and package helper calls through stub commands.
hook_log = TMP / "hook-test.log"
stub_path = f"{STUB}:{ROOT / 'bin'}:{os.environ['PATH']}"
with env(HOOK_TEST_LOG=hook_log, PATH=stub_path, INSTALLED_PKGS=" base-pkg mesa lib32-mesa cond-pkg "):
    hook_profile = parse_single_profile(
        """
[hooks]
class_ids = "0300"
vendor_ids = "10de"
packages = 'base-pkg mesa lib32-mesa'
conditional_packages = \"\"\"printf 'conditional\\n' >>"$HOOK_TEST_LOG"; echo "cond-pkg"\"\"\"
pre_install = \"\"\"printf 'pre_install\\n' >>"$HOOK_TEST_LOG"\"\"\"
post_install = \"\"\"printf 'post_install\\n' >>"$HOOK_TEST_LOG"\"\"\"
pre_remove = \"\"\"printf 'pre_remove\\n' >>"$HOOK_TEST_LOG"\"\"\"
post_remove = \"\"\"printf 'post_remove\\n' >>"$HOOK_TEST_LOG"\"\"\"
priority = 1
""",
        name="hooks",
    )
    options = TransactionOptions(
        ids_dir=ENGINE / "ids",
        pacman_conf=multi_conf,
        hook_root=str(TMP / "hook-root-hooks"),
        pkg_add_command="omarchy-pkg-add",
        pkg_remove_command="omarchy-pkg-drop",
        pkg_present_command="omarchy-pkg-present",
    )
    write_file(hook_log, "")
    ok = run_transaction(hook_profile, "install", options)
    lines = hook_log.read_text().splitlines()
check(
    "install transaction runs hooks and appends conditional packages in chwd order",
    ok
    and lines[0] == "pre_install"
    and lines[1] == "conditional"
    and lines[2] == "add base-pkg mesa lib32-mesa cond-pkg"
    and lines[3] == "post_install",
    lines,
)

with env(HOOK_TEST_LOG=hook_log, PATH=stub_path, INSTALLED_PKGS=" base-pkg mesa lib32-mesa cond-pkg "):
    write_file(hook_log, "")
    ok = run_transaction(hook_profile, "remove", options)
    lines = hook_log.read_text().splitlines()
check(
    "remove transaction excludes mesa/lib32-mesa and runs remove hooks in order",
    ok
    and lines[0] == "pre_remove"
    and lines[1] == "conditional"
    and any(line == "drop base-pkg cond-pkg" for line in lines)
    and lines[-1] == "post_remove"
    and not any("mesa" in line for line in lines if line.startswith("drop ")),
    lines,
)

with env(HOOK_TEST_LOG=hook_log, PATH=stub_path, PKG_ADD_FAIL="1"):
    write_file(hook_log, "")
    ok = run_transaction(hook_profile, "install", options)
    lines = hook_log.read_text().splitlines()
check(
    "failed install runs pre_remove before failing and skips post_install",
    ok is False
    and lines[0] == "pre_install"
    and lines[1] == "conditional"
    and lines[-1] == "pre_remove"
    and "post_install" not in lines,
    lines,
)

named_profile = parse_single_profile(
    """
[hook-name]
class_ids = "0300"
vendor_ids = "10de"
packages = 'x'
conditional_packages = 'printf "%s\\n" "$OMARCHY_PROFILE_NAME"'
""",
    name="hook-name",
)
_, cond_named, _ = compute_packages(named_profile, options_multi)
check(
    "profile hooks receive OMARCHY_PROFILE_NAME for inherited profile matching",
    cond_named == ["hook-name"],
    cond_named,
)

# 8. Ported Intel profile selection through the real CLI and ported data.
cli_env = os.environ.copy()
cli_env["PATH"] = f"{STUB}:{ROOT / 'bin'}:{cli_env['PATH']}"
cli_env["OMARCHY_PACMAN_CONF"] = str(multi_conf)
cli_env["OMARCHY_PROFILE_ROOT"] = str(TMP / "cli-hook-root")
cli_env["HOOK_TEST_LOG"] = str(TMP / "cli-pkg.log")


def run_cli(args, pci_specs, extra_env=None):
    case_root = TMP / f"cli-case-{abs(hash(tuple(args) + tuple(pci_specs) + tuple(sorted((extra_env or {}).items()))))}"
    pci_dir = case_root / "pci"
    if pci_specs:
        for bdf, vendor, device, class_id in pci_specs:
            add_pci(pci_dir, bdf, vendor, device, class_id)
    else:
        pci_dir.mkdir(parents=True, exist_ok=True)
    root_dir = case_root / "root"
    (root_dir / "etc" / "profile.d").mkdir(parents=True, exist_ok=True)
    run_env = cli_env.copy()
    run_env["OMARCHY_PCI_DEVICES_PATH"] = str(pci_dir)
    run_env["OMARCHY_PROFILE_ROOT"] = str(root_dir)
    if extra_env:
        run_env.update(extra_env)
    result = subprocess.run(
        [sys.executable, str(CLI), *args],
        env=run_env,
        capture_output=True,
        text=True,
        check=False,
    )
    return result, root_dir


def plan_packages(pci_specs, extra_env=None):
    result, _ = run_cli(["plan", "--profile", "intel", "--json"], pci_specs, extra_env)
    if result.returncode != 0:
        return result, None
    payload = json.loads(result.stdout)
    return result, payload["profiles"][0]["packages"]


base_intel = ["mesa", "lib32-mesa", "gst-plugin-va", "linux-firmware-intel"]
opencl = ["opencl-mesa", "lib32-opencl-mesa"]
vulkan = ["vulkan-intel", "lib32-vulkan-intel"]
ihd = ["intel-media-driver", "libvpl", "vpl-gpu-rt"]

arc = [("0000:00:02.0", "0x8086", "0x56a5", "0x030000")]
result, packages = plan_packages(arc)
check("Arc A380 selects iHD + oneVPL + Vulkan + OpenCL package plan", result.returncode == 0 and packages == base_intel + opencl + vulkan + ihd, (result.stderr, packages))

broadwell = [("0000:00:02.0", "0x8086", "0x1616", "0x030000")]
result, packages = plan_packages(broadwell)
check("Broadwell keeps Omarchy's iHD + libvpl + vpl-gpu-rt media runtime", result.returncode == 0 and packages == base_intel + opencl + vulkan + ihd, (result.stderr, packages))

haswell = [("0000:00:02.0", "0x8086", "0x0416", "0x030000")]
result, packages = plan_packages(haswell)
check("Haswell selects libva-intel-driver (i965) with Vulkan and no media runtime", result.returncode == 0 and packages == base_intel + opencl + vulkan + ["libva-intel-driver"], (result.stderr, packages))

gm45 = [("0000:00:02.0", "0x8086", "0x2a42", "0x030000")]
result, packages = plan_packages(gm45)
check("GM45 selects libva-intel-driver from the ported intel-vaapi.ids", result.returncode == 0 and packages == base_intel + opencl + ["libva-intel-driver"], (result.stderr, packages))

pre_gm45 = [("0000:00:02.0", "0x8086", "0x27a2", "0x030000")]
result, packages = plan_packages(pre_gm45)
check("pre-GM45 skips unusable VAAPI, media and Vulkan packages", result.returncode == 0 and packages == base_intel + opencl, (result.stderr, packages))

for braswell_id in ("22b0", "22b1", "22b2", "22b3"):
    braswell = [("0000:00:02.0", "0x8086", "0x" + braswell_id, "0x030000")]
    result, packages = plan_packages(braswell)
    check(
        f"CherryView/Braswell {braswell_id} selects i965 libva-intel-driver, not iHD/Media SDK",
        result.returncode == 0 and packages == base_intel + opencl + vulkan + ["libva-intel-driver"],
        (result.stderr, packages),
    )

for skipped_id in ("4108", "8108", "2a02"):
    skipped = [("0000:00:02.0", "0x8086", "0x" + skipped_id, "0x030000")]
    result, packages = plan_packages(skipped)
    check(
        f"unsupported Intel {skipped_id} skips VAAPI/media/Vulkan packages",
        result.returncode == 0 and packages == base_intel + opencl,
        (result.stderr, packages),
    )

ponte_vecchio = [("0000:03:00.0", "0x8086", "0x0be1", "0x030000")]
result, packages = plan_packages(ponte_vecchio)
check(
    "Ponte Vecchio gets Vulkan but no unusable VAAPI/media packages",
    result.returncode == 0 and packages == base_intel + opencl + vulkan,
    (result.stderr, packages),
)

ivy_bridge = [("0000:00:02.0", "0x8086", "0x0166", "0x030000")]
result, packages = plan_packages(ivy_bridge)
check(
    "Ivy Bridge gets Vulkan (Gen7+) and libva-intel-driver",
    result.returncode == 0 and packages == base_intel + opencl + vulkan + ["libva-intel-driver"],
    (result.stderr, packages),
)

alder_lake = [("0000:00:02.0", "0x8086", "0x46a6", "0x030000")]
result, packages = plan_packages(alder_lake)
check(
    "newer iHD Alder Lake gets Vulkan and intel-media-driver + libvpl + vpl-gpu-rt",
    result.returncode == 0 and packages == base_intel + opencl + vulkan + ihd,
    (result.stderr, packages),
)

multi_intel_a = [("0000:00:02.0", "0x8086", "0x0416", "0x030000"), ("0000:01:00.0", "0x8086", "0x56a5", "0x030000")]
result, packages = plan_packages(multi_intel_a)
check(
    "multi-Intel (Haswell first) gets both VAAPI drivers, Vulkan and oneVPL",
    result.returncode == 0 and packages == base_intel + opencl + vulkan + ihd + ["libva-intel-driver"],
    (result.stderr, packages),
)

multi_intel_b = [("0000:00:02.0", "0x8086", "0x56a5", "0x030000"), ("0000:01:00.0", "0x8086", "0x0416", "0x030000")]
result, packages = plan_packages(multi_intel_b)
check(
    "multi-Intel (Arc first) still gets both VAAPI drivers and Vulkan",
    result.returncode == 0 and packages == base_intel + opencl + vulkan + ihd + ["libva-intel-driver"],
    (result.stderr, packages),
)

intel_nvidia = [("0000:00:02.0", "0x8086", "0x56a5", "0x030000"), ("0000:01:00.0", "0x10de", "0x2684", "0x030000")]
result, packages = plan_packages(intel_nvidia)
check("Intel + NVIDIA guard omits opencl-mesa packages", result.returncode == 0 and packages == base_intel + vulkan + ihd, (result.stderr, packages))

intel_amd = [("0000:00:02.0", "0x8086", "0x56a5", "0x030000"), ("0000:01:00.0", "0x1002", "0x744c", "0x030000")]
result, packages = plan_packages(intel_amd)
check("Intel + AMD keeps Intel OpenCL packages (chwd only guards NVIDIA)", result.returncode == 0 and packages == base_intel + opencl + vulkan + ihd, (result.stderr, packages))

display0380 = [("0000:03:00.0", "0x8086", "0x56a5", "0x038000")]
result, packages = plan_packages(display0380)
check("Intel class 0380 display controller matches the Intel profile", result.returncode == 0 and packages == base_intel + opencl + vulkan + ihd, (result.stderr, packages))

result, packages = plan_packages(arc, extra_env={"OMARCHY_PACMAN_CONF": str(no_multi_conf)})
check(
    "non-multilib pacman.conf strips base lib32 packages (chwd multilib semantics)",
    result.returncode == 0
    and packages == ["mesa", "gst-plugin-va", "linux-firmware-intel", "opencl-mesa", "lib32-opencl-mesa", "vulkan-intel", "intel-media-driver", "libvpl", "vpl-gpu-rt"],
    (result.stderr, packages),
)

nvidia_only = [("0000:01:00.0", "0x10de", "0x2684", "0x030000")]
result, _ = plan_packages(nvidia_only)
check("Intel profile rejects a machine with no Intel display device", result.returncode != 0 and "matches no device" in result.stderr, (result.returncode, result.stderr))

result, _ = plan_packages([])
check("Intel profile rejects a machine with no PCI devices", result.returncode != 0 and "matches no device" in result.stderr, (result.returncode, result.stderr))

bad_device = TMP / "pci-bad-device"
add_pci(bad_device, "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
write_file(bad_device / "0000:00:02.0" / "device", "not-hex\n")
result, _ = run_cli(["plan", "--profile", "intel", "--json"], [], extra_env={"OMARCHY_PCI_DEVICES_PATH": str(bad_device), "OMARCHY_PROFILE_ROOT": str(TMP / "bad-root")})
check("non-hex sysfs device ID is skipped, not treated as Intel", result.returncode != 0 and "matches no device" in result.stderr, (result.returncode, result.stderr))

# 9. Apply integration: hook files and idempotence, then remove.
result, apply_root = run_cli(["apply", "--profile", "intel"], arc)
env_files = [apply_root / "etc" / "profile.d" / "opencl.sh", apply_root / "etc" / "environment.d" / "30-opencl.conf"]
check(
    "Intel profile apply writes chwd Rusticl OpenCL files under the hook root",
    result.returncode == 0
    and env_files[0].read_text() == "export RUSTICL_ENABLE=iris\n"
    and env_files[1].read_text() == "RUSTICL_ENABLE=iris\n",
    (result.returncode, result.stderr, [path.exists() for path in env_files]),
)
first_contents = [path.read_text() for path in env_files]
# Reuse the exact same case dir so the hook files are updated in place.
apply_env = cli_env.copy()
case_pci = TMP / f"cli-case-{abs(hash(tuple(['apply', '--profile', 'intel']) + tuple(arc) + ()))}" / "pci"
apply_env["OMARCHY_PCI_DEVICES_PATH"] = str(case_pci)
apply_env["OMARCHY_PROFILE_ROOT"] = str(apply_root)
second = subprocess.run([sys.executable, str(CLI), "apply", "--profile", "intel"], env=apply_env, capture_output=True, text=True, check=False)
check(
    "Intel profile apply is idempotent on repeated runs",
    second.returncode == 0 and [path.read_text() for path in env_files] == first_contents,
    (second.returncode, second.stderr),
)

result, nvidia_root = run_cli(["apply", "--profile", "intel"], intel_nvidia)
check(
    "Intel + NVIDIA apply does not write the Intel Rusticl OpenCL files",
    result.returncode == 0
    and not (nvidia_root / "etc" / "profile.d" / "opencl.sh").exists()
    and not (nvidia_root / "etc" / "environment.d" / "30-opencl.conf").exists(),
    (result.returncode, result.stderr),
)

remove_env = apply_env.copy()
remove_env["INSTALLED_PKGS"] = " mesa lib32-mesa gst-plugin-va linux-firmware-intel opencl-mesa lib32-opencl-mesa vulkan-intel lib32-vulkan-intel intel-media-driver libvpl vpl-gpu-rt "
remove_env["PATH"] = f"{STUB}:{ROOT / 'bin'}:{os.environ['PATH']}"
remove_log = TMP / "remove-cli.log"
write_file(remove_log, "")
remove_env["HOOK_TEST_LOG"] = str(remove_log)
removed = subprocess.run([sys.executable, str(CLI), "remove", "--profile", "intel"], env=remove_env, capture_output=True, text=True, check=False)
remove_text = remove_log.read_text()
drop_lines = [line for line in remove_text.splitlines() if line.startswith("drop ")]
check(
    "Intel profile remove runs its post_remove hook and removes the OpenCL files",
    removed.returncode == 0
    and not env_files[0].exists()
    and not env_files[1].exists()
    and drop_lines
    and "intel-media-driver" in drop_lines[0]
    and " mesa" not in f" {drop_lines[0]} ",
    (removed.returncode, removed.stderr, remove_text),
)
PY
then
  fail "chwd profile engine unit and CLI tests" "see the failed assertion above"
fi
pass "chwd profile engine unit and CLI tests"

# ---- Hardware leaf integration tests -------------------------------------

leaf="$ROOT/install/hardware/intel/video-acceleration.sh"

add_leaf_pci() {
  local dir=$1 bdf=$2 vendor=$3 device=$4 class_id=$5
  mkdir -p "$dir/$bdf"
  printf '%s\n' "$vendor" >"$dir/$bdf/vendor"
  printf '%s\n' "$device" >"$dir/$bdf/device"
  printf '%s\n' "$class_id" >"$dir/$bdf/class"
}

leaf_pacman="$test_tmp/leaf-pacman.conf"
printf '[options]\n[multilib]\n' >"$leaf_pacman"

run_leaf() {
  local pci_dir=$1 root_dir=$2 queue_file=$3
  : >"$queue_file"
  mkdir -p "$root_dir/etc/profile.d"
  OMARCHY_PKG_DEFER=1 \
    OMARCHY_PKG_QUEUE_FILE="$queue_file" \
    OMARCHY_PCI_DEVICES_PATH="$pci_dir" \
    OMARCHY_PACMAN_CONF="$leaf_pacman" \
    OMARCHY_PROFILE_ROOT="$root_dir" \
    OMARCHY_PROFILE_STATE_ROOT="$test_tmp/leaf-state" \
    OMARCHY_PROFILE_ENGINE_ALLOW_NONROOT=1 \
    PATH="$ROOT/bin:$PATH" \
    bash -e -c 'source "$1"' bash "$leaf"
}

leaf_arc="$test_tmp/leaf-arc"
add_leaf_pci "$leaf_arc" 0000:00:02.0 0x8086 0x56a5 0x030000
leaf_arc_root="$test_tmp/leaf-arc-root"
leaf_arc_queue="$test_tmp/leaf-arc-queue"
run_leaf "$leaf_arc" "$leaf_arc_root" "$leaf_arc_queue"
expected_arc="mesa lib32-mesa gst-plugin-va linux-firmware-intel opencl-mesa lib32-opencl-mesa vulkan-intel lib32-vulkan-intel intel-media-driver libvpl vpl-gpu-rt"
actual=$(paste -sd' ' "$leaf_arc_queue")
[[ $actual == "$expected_arc" ]] || fail "video-acceleration.sh queues the ported Intel profile plan" "expected: [$expected_arc], actual: [$actual]"
[[ $(<"$leaf_arc_root/etc/profile.d/opencl.sh") == "export RUSTICL_ENABLE=iris" ]] ||
  fail "video-acceleration.sh runs the ported post_install hook" "$(<"$leaf_arc_root/etc/profile.d/opencl.sh")"
[[ $(<"$leaf_arc_root/etc/environment.d/30-opencl.conf") == "RUSTICL_ENABLE=iris" ]] ||
  fail "video-acceleration.sh writes the environment.d OpenCL file" "$(<"$leaf_arc_root/etc/environment.d/30-opencl.conf")"
pass "video-acceleration.sh applies the ported Intel profile for an Intel GPU"

# Rerunning the leaf keeps the same plan and hook file contents.
run_leaf "$leaf_arc" "$leaf_arc_root" "$leaf_arc_queue"
actual=$(paste -sd' ' "$leaf_arc_queue")
[[ $actual == "$expected_arc" ]] || fail "video-acceleration.sh rerun keeps the same queued plan" "actual: [$actual]"
[[ $(<"$leaf_arc_root/etc/profile.d/opencl.sh") == "export RUSTICL_ENABLE=iris" ]] ||
  fail "video-acceleration.sh rerun keeps the OpenCL hook file idempotent"
pass "video-acceleration.sh is idempotent on rerun"

leaf_hybrid="$test_tmp/leaf-hybrid"
add_leaf_pci "$leaf_hybrid" 0000:00:02.0 0x8086 0x56a5 0x030000
add_leaf_pci "$leaf_hybrid" 0000:01:00.0 0x10de 0x2684 0x030000
leaf_hybrid_root="$test_tmp/leaf-hybrid-root"
leaf_hybrid_queue="$test_tmp/leaf-hybrid-queue"
run_leaf "$leaf_hybrid" "$leaf_hybrid_root" "$leaf_hybrid_queue"
expected_hybrid="mesa lib32-mesa gst-plugin-va linux-firmware-intel vulkan-intel lib32-vulkan-intel intel-media-driver libvpl vpl-gpu-rt"
actual=$(paste -sd' ' "$leaf_hybrid_queue")
[[ $actual == "$expected_hybrid" ]] || fail "video-acceleration.sh honors the Intel+NVIDIA OpenCL guard" "expected: [$expected_hybrid], actual: [$actual]"
[[ ! -e $leaf_hybrid_root/etc/profile.d/opencl.sh && ! -e $leaf_hybrid_root/etc/environment.d/30-opencl.conf ]] ||
  fail "video-acceleration.sh Intel+NVIDIA skips the Rusticl OpenCL hook files"
pass "video-acceleration.sh honors the Intel+NVIDIA OpenCL guard"

leaf_nvidia="$test_tmp/leaf-nvidia"
add_leaf_pci "$leaf_nvidia" 0000:01:00.0 0x10de 0x2684 0x030000
leaf_nvidia_root="$test_tmp/leaf-nvidia-root"
leaf_nvidia_queue="$test_tmp/leaf-nvidia-queue"
run_leaf "$leaf_nvidia" "$leaf_nvidia_root" "$leaf_nvidia_queue"
[[ ! -s $leaf_nvidia_queue ]] || fail "video-acceleration.sh is a no-op without an Intel GPU" "queue: $(paste -sd' ' "$leaf_nvidia_queue")"
[[ ! -e $leaf_nvidia_root/etc/profile.d/opencl.sh && ! -e $leaf_nvidia_root/etc/environment.d/30-opencl.conf ]] ||
  fail "video-acceleration.sh no-op writes no OpenCL hook files"
pass "video-acceleration.sh is a no-op without an Intel GPU"
