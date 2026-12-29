#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Comprehensive parity tests for the completed chwd profile-engine port:
# profile inventory/GPL headers, USB discovery, installed-profile database,
# chwd CLI flags and raw pacman options, AI SDK mode, state lifecycle, and
# every profile category.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/stub-bin"
stub="$test_tmp/stub-bin"

cat >"$stub/omarchy-pkg-add" <<'EOF'
#!/bin/bash
printf 'add %s\n' "$*" >>"$HOOK_TEST_LOG"
[[ ${PKG_ADD_FAIL:-0} == "1" ]] && exit 1
exit 0
EOF
cat >"$stub/omarchy-pkg-drop" <<'EOF'
#!/bin/bash
printf 'drop %s\n' "$*" >>"$HOOK_TEST_LOG"
until [[ $# -eq 0 ]]; do
  [[ ${INSTALLED_PKGS:-} == *" $1 "* ]] || exit 1
  shift
done
exit 0
EOF
cat >"$stub/omarchy-pkg-present" <<'EOF'
#!/bin/bash
printf 'present %s\n' "$*" >>"$HOOK_TEST_LOG"
[[ ${INSTALLED_PKGS:-} == *" $1 "* ]]
EOF
cat >"$stub/pacman" <<'EOF'
#!/bin/bash
printf 'pacman %s\n' "$*" >>"$PACMAN_LOG"
args=("$@")
root=""
for ((i = 0; i < ${#args[@]}; i++)); do
  if [[ ${args[i]} == "-r" ]]; then
    root=${args[i + 1]:-}
  fi
done
installed="${PACMAN_INSTALLED:-}"
required_by_file="${PACMAN_REQUIRED_BY_FILE:-}"
if [[ -n $root && $root != "/" ]]; then
  if [[ -n ${PACMAN_TARGET_INSTALLED+x} ]]; then
    installed=$PACMAN_TARGET_INSTALLED
  fi
  if [[ -n ${PACMAN_TARGET_REQUIRED_BY_FILE+x} ]]; then
    required_by_file=$PACMAN_TARGET_REQUIRED_BY_FILE
  fi
fi
if [[ " $* " == *" -Ssq "* || "${!#}" == "-Ssq" ]]; then
  for pkg in ${PACMAN_OFFLINE_PKGS:-}; do
    printf '%s\n' "$pkg"
  done
  exit 0
fi
if [[ " $* " == *" -Qo "* ]]; then
  path=${!#}
  if [[ -n ${PACMAN_OWNED_FILES:-} && " ${PACMAN_OWNED_FILES} " == *" $path "* ]]; then
    printf '%s is owned by kernel 1-1\n' "$path"
    exit 0
  fi
  exit 1
fi
if [[ " $* " == *" -Qi "* || " $* " == *" -Q "* ]]; then
  pkg=${!#}
  if [[ -n $installed && " $installed " == *" $pkg "* ]]; then
    if [[ " $* " != *" -Qi "* ]]; then
      exit 0
    fi
    name_label="Name"
    if [[ ${LANG:-} == fr_* && ${LC_ALL:-} != "C" ]]; then
      name_label="Nom"
    fi
    printf '%s            : %s\nVersion         : 1\n' "$name_label" "$pkg"
    if [[ -n $required_by_file && -f $required_by_file ]]; then
      while IFS='=' read -r field_pkg field_required; do
        if [[ $field_pkg == "$pkg" ]]; then
          printf 'Required By      : %s\n' "${field_required:-None}"
        fi
      done <"$required_by_file"
    fi
    exit 0
  fi
  exit 1
fi
exit "${PACMAN_STATUS:-0}"
EOF
cat >"$stub/systemctl" <<'EOF'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$HOOK_TEST_LOG"
exit "${SYSTEMCTL_STATUS:-0}"
EOF
cat >"$stub/omarchy-boot-rebuild" <<'EOF'
#!/bin/bash
printf 'boot-rebuild %s\n' "$*" >>"$HOOK_TEST_LOG"
exit 0
EOF
cat >"$stub/omarchy-boot-cmdline" <<'EOF'
#!/bin/bash
printf 'boot-cmdline %s\n' "$*" >>"$HOOK_TEST_LOG"
exit 0
EOF
cat >"$stub/mkinitcpio" <<'EOF'
#!/bin/bash
printf 'mkinitcpio %s\n' "$*" >>"$HOOK_TEST_LOG"
exit 0
EOF
cat >"$stub/omarchy-hw-x86" <<'EOF'
#!/bin/bash
[[ ${FAKE_ARCH:-x86_64} == x86_64 ]]
EOF
cat >"$stub/arch-chroot" <<'EOF'
#!/bin/bash
printf 'arch-chroot %s\n' "$*" >>"$HOOK_TEST_LOG"
exit 0
EOF
chmod +x "$stub"/*

if ! python3 - "$ROOT" "$test_tmp" "$stub" <<'PY'
import contextlib
import itertools
import json
import os
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(sys.argv[1])
TMP = Path(sys.argv[2])
STUB = Path(sys.argv[3])
ENGINE = ROOT / "install" / "helpers" / "chwd_profile_engine"
CLI = ENGINE / "cli.py"
sys.path.insert(0, str(ROOT / "install" / "helpers"))

from chwd_profile_engine import cli as cli_mod
from chwd_profile_engine import data as data_mod
from chwd_profile_engine import device as device_mod
from chwd_profile_engine import profile as profile_mod
from chwd_profile_engine import script as script_mod
from chwd_profile_engine.data import (
    Data,
    EngineError,
    NoMatchingDeviceError,
    get_all_devices_of_profile,
    get_working_profile,
    prepare_autoconfigure,
    select_autoconfigure_profiles,
)
from chwd_profile_engine.device import Device, discover_pci_devices, discover_usb_devices
from chwd_profile_engine.profile import (
    HardwareID,
    Profile,
    get_invalid_profiles,
    parse_profiles,
    remove_profile_from_file,
    upsert_profile_to_file,
    write_profile_to_file,
)
from chwd_profile_engine.script import (
    TransactionOptions,
    filter_lib32,
    plan_profile,
    run_transaction,
)
from chwd_profile_engine.transactions import Action, Status, perform_transaction


def check(description, condition, detail=""):
    if condition:
        print(f"ok - {description}")
        return
    if detail:
        print(detail, file=sys.stderr)
    print(f"not ok - {description}", file=sys.stderr)
    sys.exit(1)


def write_file(path, content, executable=False):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8")
    if executable:
        path.chmod(0o755)
    return path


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


def add_pci(root, bdf, vendor, device, class_id):
    base = Path(root) / bdf
    base.mkdir(parents=True, exist_ok=True)
    write_file(base / "vendor", vendor + "\n")
    write_file(base / "device", device + "\n")
    write_file(base / "class", class_id + "\n")


def add_usb(root, busid, vendor, product, class_id="00", manufacturer=None, product_name=None):
    base = Path(root) / busid
    base.mkdir(parents=True, exist_ok=True)
    write_file(base / "idVendor", vendor + "\n")
    write_file(base / "idProduct", product + "\n")
    write_file(base / "bDeviceClass", class_id + "\n")
    if manufacturer is not None:
        write_file(base / "manufacturer", manufacturer + "\n")
    if product_name is not None:
        write_file(base / "product", product_name + "\n")


# Global isolated defaults.
BASE_PATH = f"{STUB}:{ROOT / 'bin'}:{os.environ['PATH']}"
MULTILIB_CONF = TMP / "pacman-multilib.conf"
write_file(MULTILIB_CONF, "[options]\n\n[multilib]\nInclude = /etc/pacman.d/mirrorlist\n")
NOMULTILIB_CONF = TMP / "pacman-no-multilib.conf"
write_file(NOMULTILIB_CONF, "[options]\n")
NO_PCI_IDS = TMP / "no-pci-ids"
NO_USB_IDS = TMP / "no-usb-ids"
NO_CPUINFO = TMP / "no-cpuinfo"
NO_ATOM = TMP / "no-atom"
NO_AMDGPU = TMP / "no-amdgpu"
NO_MODULES = TMP / "no-modules"

CASE_COUNTER = itertools.count()


def new_case():
    case = TMP / f"case-{next(CASE_COUNTER)}"
    for sub in ("pci", "usb", "root", "state", "dmi", "amdgpu"):
        (case / sub).mkdir(parents=True, exist_ok=True)
    return case


def run_cli(args, case, extra_env=None):
    env_vars = os.environ.copy()
    env_vars.update(
        {
            "PATH": BASE_PATH,
            "OMARCHY_PCI_DEVICES_PATH": str(case / "pci"),
            "OMARCHY_USB_DEVICES_PATH": str(case / "usb"),
            "OMARCHY_PCI_IDS_PATH": str(case / "pci.ids") if (case / "pci.ids").exists() else str(NO_PCI_IDS),
            "OMARCHY_USB_IDS_PATH": str(case / "usb.ids") if (case / "usb.ids").exists() else str(NO_USB_IDS),
            "OMARCHY_DMI_PATH": str(case / "dmi"),
            "OMARCHY_PROC_CPUINFO": str(case / "cpuinfo") if (case / "cpuinfo").exists() else str(NO_CPUINFO),
            "OMARCHY_CPU_ATOM_CPUS": str(case / "atom") if (case / "atom").exists() else str(NO_ATOM),
            "OMARCHY_AMDGPU_DRIVERS_PATH": str(case / "amdgpu") if any((case / "amdgpu").iterdir()) else str(NO_AMDGPU),
            "OMARCHY_KERNEL_MODULES_DIR": str(case / "modules") if (case / "modules").exists() else str(NO_MODULES),
            "OMARCHY_ENVIRONMENT_TYPE": "none",
            "OMARCHY_PACMAN_CONF": str(case / "pacman.conf") if (case / "pacman.conf").exists() else str(MULTILIB_CONF),
            "OMARCHY_PROFILE_ROOT": str(case / "root"),
            "OMARCHY_PROFILE_STATE_ROOT": str(case / "state"),
            "OMARCHY_PROFILE_ENGINE_ALLOW_NONROOT": "1",
            "HOOK_TEST_LOG": str(case / "hook.log"),
            "PACMAN_LOG": str(case / "pacman.log"),
        }
    )
    env_vars.pop("OMARCHY_PKG_QUEUE_FILE", None)
    env_vars.pop("OMARCHY_SERVICE_QUEUE_FILE", None)
    env_vars.pop("OMARCHY_IMAGE_BOOT_REBUILD", None)
    env_vars.pop("OMARCHY_PKG_DEFER", None)
    if extra_env:
        for key, value in extra_env.items():
            if value is None:
                env_vars.pop(key, None)
            else:
                env_vars[key] = str(value)
    write_file(case / "hook.log", "")
    write_file(case / "pacman.log", "")
    result = subprocess.run(
        [sys.executable, str(CLI), *args],
        env=env_vars,
        capture_output=True,
        text=True,
        check=False,
    )
    return result, env_vars


def hook_lines(case):
    return (case / "hook.log").read_text().splitlines()


def pacman_lines(case):
    return (case / "pacman.log").read_text().splitlines()


# ---------------------------------------------------------------------------
# 1. Profile inventory, GPL headers, provenance, and field fidelity
# ---------------------------------------------------------------------------

rev = "5ef1c2a6f11b5055dac84dab40a71de91e8c1c86"
notice = (ROOT / "NOTICE.md").read_text()
license_text = (ROOT / "LICENSE").read_text()
docs = (ROOT / "docs" / "chwd-profile-engine.md").read_text()
check("NOTICE records CachyOS revision, GPL-3.0-only and attribution", rev in notice and "GPL-3.0-only" in notice and "CachyOS" in notice and "LICENSE-GPL-3.0" in notice)
check("LICENSE points GPL consumers to the ported tree and license text", "GPL-3.0-only" in license_text and "chwd_profile_engine" in license_text and "LICENSE-GPL-3.0" in license_text)
check("docs describe the completed engine and profile database", "profiles/pci" in docs and "profiles/usb" in docs and "GPL-3.0-only" in docs)
check("LICENSE-GPL-3.0 is present", (ROOT / "LICENSE-GPL-3.0").is_file())

for py_file in sorted(ENGINE.glob("*.py")):
    content = py_file.read_text()
    check(f"{py_file.name} has GPL header and attribution", "SPDX-License-Identifier: GPL-3.0-only" in content and "GNU General Public License" in content and rev in content and "CachyOS" in content, py_file)
for toml_file in sorted((ENGINE / "profiles").rglob("profiles.toml")):
    content = toml_file.read_text()
    check(f"{toml_file.relative_to(ENGINE)} has GPL header and provenance", "SPDX-License-Identifier: GPL-3.0-only" in content and rev in content and "CachyOS" in content, toml_file)
for ids_file in sorted((ENGINE / "ids").glob("*.ids")):
    content = ids_file.read_text()
    check(f"{ids_file.name} has GPL header and provenance", "SPDX-License-Identifier: GPL-3.0-only" in content and rev in content and "CachyOS" in content, ids_file)

PROFILES_ROOT = ENGINE / "profiles"
IDS_DIR = ENGINE / "ids"
all_profiles_list = []
for toml_file in sorted(PROFILES_ROOT.rglob("profiles.toml")):
    all_profiles_list.extend(parse_profiles(toml_file, ids_dir=IDS_DIR))
profiles_by_name = {p.name: p for p in all_profiles_list}
expected_profiles = {
    "nvidia-open-dkms", "nvidia-open-dkms.prime",
    "nvidia-dkms-580xx", "nvidia-dkms-580xx.prime",
    "nouveau", "intel", "amd", "fallback", "virtualbox", "vmware", "qemu",
    "nvidia-ai-sdk", "rocm-ai-sdk", "framework-laptop-12", "broadcom-wl",
    "marvell-wifi", "intel-lpmd", "macbook-t2", "handheld",
    "handheld.steam-deck", "handheld.rog-ally", "handheld.msi-claw", "fprint",
}
check("all 23 chwd profiles across every category are ported", set(profiles_by_name) == expected_profiles, sorted(set(profiles_by_name) ^ expected_profiles))

cachyos_only_packages = [
    "cachyos-drm-awaiter", "nouveau-fw", "chatbox", "steamos-manager",
    "steamos-powerbuttond", "jupiter-fan-control", "steamdeck-dsp",
    "cachyos-handheld", "libva-intel-driver-irql",
]
for token in cachyos_only_packages:
    offenders = []
    for profile in all_profiles_list:
        emitted = "\n".join(
            line for line in profile.conditional_packages.splitlines()
            if "echo" in line and not line.lstrip().startswith("#")
        )
        if token in profile.packages.split() or token in emitted.replace('"', " ").replace("'", " ").split():
            offenders.append(profile.name)
    check(f"CachyOS-only {token} is adapted out of every profile's package plan", offenders == [], offenders)
check(
    "galileo-mura is not emitted by the Steam Deck conditional hook",
    not any("echo" in line and "galileo-mura" in line for line in profiles_by_name["handheld.steam-deck"].conditional_packages.splitlines()),
)

for profile in all_profiles_list:
    hook_text = " ".join(
        value for value in (
            profile.conditional_packages, profile.pre_install, profile.post_install,
            profile.pre_remove, profile.post_remove,
        )
    )
    check(f"{profile.name}: hooks avoid lspci and /var/lib/chwd paths", "lspci" not in hook_text and "/var/lib/chwd" not in hook_text, profile.name)

open_profile = profiles_by_name["nvidia-open-dkms"]
check("nvidia-open-dkms keeps chwd priority/conflict group/classes/vendor", open_profile.priority == 10 and open_profile.driver_conflict_group == "nvidia" and open_profile.hwd_ids[0].class_ids == ["0300", "0302", "0380"] and open_profile.hwd_ids[0].vendor_ids == ["10de"] and open_profile.hwd_ids[0].device_ids == ["*"])
check("nvidia-open-dkms packages are chwd's minus cachyos-drm-awaiter and x86-only nvidia-settings", open_profile.packages.split() == ["nvidia-utils", "egl-wayland", "opencl-nvidia", "lib32-opencl-nvidia", "lib32-nvidia-utils", "libva-nvidia-driver", "vulkan-icd-loader", "lib32-vulkan-icd-loader"], open_profile.packages)
check("nvidia-open-dkms emits nvidia-settings only on x86 and nvidia-prime only for inherited .prime profiles", "omarchy-hw-x86" in open_profile.conditional_packages and "nvidia-settings" in open_profile.conditional_packages and "OMARCHY_PROFILE_NAME" in open_profile.conditional_packages and "*.prime" in open_profile.conditional_packages and "nvidia-prime" in open_profile.conditional_packages)
for expected_kernel in (
    "linux-omarchy-nvidia-open",
    "linux-omarchy-eevdf-nvidia-open",
    "linux-omarchy-muqss-nvidia-open",
    "nvidia-open",
    "nvidia-open-lts",
    "nvidia-open-dkms",
):
    check(f"nvidia-open-dkms maps Omarchy/Arch kernels to {expected_kernel}", expected_kernel in open_profile.conditional_packages)
check("nvidia-open-dkms conditional no longer uses linux-cachyos packages", "linux-cachyos" not in open_profile.conditional_packages)
open_prime = profiles_by_name["nvidia-open-dkms.prime"]
check("nvidia-open-dkms.prime keeps prime chassis/priority/inheritance and x86-guarded nvidia-prime", open_prime.priority == 11 and open_prime.chassis_types == ["8", "9", "10", "11", "31"] and "nvidia-prime" not in open_prime.packages and "nvidia-settings" not in open_prime.packages and "switcheroo-control" in open_prime.packages and open_prime.hwd_ids[0].vendor_ids == ["10de"] and "nvidia-prime" in open_prime.conditional_packages and "linux-omarchy-nvidia-open" in open_prime.conditional_packages, open_prime)

v580 = profiles_by_name["nvidia-dkms-580xx"]
check("nvidia-dkms-580xx keeps chwd priority/conflict group/IDs and adapted packages", v580.priority == 12 and v580.driver_conflict_group == "nvidia" and len(v580.hwd_ids[0].device_ids) == 162 and "cachyos-drm-awaiter" not in v580.packages)
check("nvidia-dkms-580xx adds the 0x1340-0x1dff generation range for missing Maxwell/Pascal/Volta IDs", v580.hwd_ids[0].device_id_ranges == [(0x1340, 0x1dff)] and "omarchy-hw-x86" in v580.conditional_packages and "nvidia-settings" in v580.conditional_packages, v580.hwd_ids[0].device_id_ranges)
check("nvidia-dkms-580xx maps Omarchy kernels and fallback DKMS", "linux-omarchy-nvidia-580xx" in v580.conditional_packages and "nvidia-580xx-dkms" in v580.conditional_packages and "linux-cachyos" not in v580.conditional_packages)
check(
    "nvidia-dkms-580xx maps EEVDF and MUQSS kernels to their prebuilt module packages",
    "linux-omarchy-eevdf-nvidia-580xx" in v580.conditional_packages
    and "linux-omarchy-muqss-nvidia-580xx" in v580.conditional_packages,
)
v580_prime = profiles_by_name["nvidia-dkms-580xx.prime"]
check("nvidia-dkms-580xx.prime keeps priority 13, chassis filter, inherited range and x86-guarded nvidia-prime", v580_prime.priority == 13 and "nvidia-prime" not in v580_prime.packages and "nvidia-prime" in v580_prime.conditional_packages and v580_prime.hwd_ids[0].device_id_ranges == [(0x1340, 0x1dff)] and v580_prime.chassis_types == ["8", "9", "10", "11", "31"] and len(v580_prime.hwd_ids[0].device_ids) == 162)

nouveau = profiles_by_name["nouveau"]
check("nouveau keeps priority 18, 717 ID list, pre-Maxwell range, display class 0380 and adapted packages", nouveau.priority == 18 and len(nouveau.hwd_ids[0].device_ids) == 717 and nouveau.hwd_ids[0].device_id_ranges == [(0x0020, 0x133f)] and nouveau.hwd_ids[0].class_ids == ["0300", "0302", "0380"] and "linux-firmware-nvidia" in nouveau.packages and "nouveau-fw" not in nouveau.packages)
check("nouveau conditional and hooks use ported ids and sysfs helpers", "vulkan-nouveau" in nouveau.conditional_packages and "nvidia-470.ids" in nouveau.conditional_packages and "omarchy-hw-pci-id 10de 03" in nouveau.conditional_packages and "nvidia-390.ids" in nouveau.post_install and "RUSTICL_ENABLE=nouveau" in nouveau.post_install and "20-nouveau-nvboost.conf" in nouveau.post_install)

amd = profiles_by_name["amd"]
check("amd keeps chwd priority/IDs and drops cachyos-drm-awaiter", amd.priority == 4 and amd.hwd_ids[0].vendor_ids == ["1002"] and amd.hwd_ids[0].class_ids == ["0300", "0302", "0380"] and "cachyos-drm-awaiter" not in amd.packages and "vulkan-radeon" in amd.packages and "linux-firmware-amdgpu" in amd.packages)
check("amd conditional keeps chwd's NVIDIA guard through cached sysfs", "omarchy-hw-pci --class 03 10de:*" in amd.conditional_packages and "opencl-mesa lib32-opencl-mesa" in amd.conditional_packages)
fallback = profiles_by_name["fallback"]
check("fallback profile keeps priority/software packages and x86-only vesa", fallback.priority == 3 and fallback.packages.split() == ["mesa", "lib32-mesa", "vulkan-swrast", "lib32-vulkan-swrast"] and "omarchy-hw-x86" in fallback.conditional_packages and "xf86-video-vesa" in fallback.conditional_packages)
for name, vendor, class_id, env_types, expected_pkg in (
    ("virtualbox", ["80EE", "15AD"], ["0300"], ["oracle"], "virtualbox-guest-utils"),
    ("vmware", ["15AD"], ["0300"], ["vmware"], "vulkan-swrast"),
    ("qemu", ["1af4", "1b36", "1013", "1234"], ["0300", "0380"], ["kvm", "qemu"], "vulkan-virtio"),
):
    profile = profiles_by_name[name]
    check(f"{name} keeps vendor/class/environment/packages", profile.hwd_ids[0].vendor_ids == vendor and profile.hwd_ids[0].class_ids == class_id and profile.environment_types == env_types and expected_pkg in profile.packages and "cachyos-drm-awaiter" not in profile.packages, profile)
vmware_profile = profiles_by_name["vmware"]
check("vmware gates missing aarch64 guest tools and vmtoolsd enable behind omarchy-hw-x86", "open-vm-tools" in vmware_profile.conditional_packages and "xf86-input-vmmouse" in vmware_profile.conditional_packages and "omarchy-hw-x86" in vmware_profile.post_install, vmware_profile)
check("qemu hook writes config and uses Omarchy boot rebuild adaptively", "10-chwd-qemu.conf" in profiles_by_name["qemu"].post_install and "omarchy-boot-rebuild" in profiles_by_name["qemu"].post_install)
check("virtualbox/vmware hooks prefer Omarchy service queue and keep systemctl fallback", "OMARCHY_SERVICE_QUEUE_FILE" in profiles_by_name["virtualbox"].post_install and "vboxservice.service" in profiles_by_name["virtualbox"].post_install and "systemctl enable --now --no-block vboxservice.service" in profiles_by_name["virtualbox"].post_install and "vmtoolsd.service" in profiles_by_name["vmware"].post_install)

for ai_name, expected_fragment in (("nvidia-ai-sdk", "cuda"), ("rocm-ai-sdk", "rocm-hip-sdk")):
    profile = profiles_by_name[ai_name]
    check(f"{ai_name} keeps ai_sdk fields and valid packages", profile.is_ai_sdk and expected_fragment in profile.packages and "chatbox" not in profile.packages)
check("rocm-ai-sdk keeps chwd gc_versions", profiles_by_name["rocm-ai-sdk"].gc_versions == ["12.0.1", "12.0.0", "11.0.3", "11.0.1", "11.0.0", "10.3.0", "9.5.0", "9.4.3", "9.4.2", "9.4.1"])
check("nvidia-ai-sdk keeps device_name_pattern", profiles_by_name["nvidia-ai-sdk"].device_name_pattern == "(GB|AD|GV|TU|GA|GH|GM|GP)\\w+")
check("framework-laptop-12 keeps DMI/class/priority/package", profiles_by_name["framework-laptop-12"].hwd_product_name_pattern == "^Laptop 12 \\(.*\\)$" and profiles_by_name["framework-laptop-12"].packages == "iio-sensor-proxy")
check("handheld keeps DMI pattern, inputplumber and fwupd conditional", profiles_by_name["handheld"].packages == "inputplumber" and "fwupd" in profiles_by_name["handheld"].conditional_packages and "OMARCHY_DMI_PATH" in profiles_by_name["handheld"].conditional_packages)
check("handheld.steam-deck inherits inputplumber and adapts service/resource assumptions", profiles_by_name["handheld.steam-deck"].packages == "inputplumber" and "list-unit-files" in profiles_by_name["handheld.steam-deck"].post_install)
check("handheld rog-ally/msi-claw guard CachyOS resource directory and are idempotent", "/usr/share/cachyos-handheld" in profiles_by_name["handheld.rog-ally"].post_install and "ln -sf" in profiles_by_name["handheld.rog-ally"].post_install and "/usr/share/cachyos-handheld" in profiles_by_name["handheld.msi-claw"].post_install and "ln -sf" in profiles_by_name["handheld.msi-claw"].post_install)
check("network broadcom-wl keeps packages and Omarchy boot/root hooks", profiles_by_name["broadcom-wl"].packages.split() == ["broadcom-wl-dkms", "linux-firmware-broadcom"] and "omarchy-boot-rebuild" in profiles_by_name["broadcom-wl"].post_install and "OMARCHY_PROFILE_ROOT" in profiles_by_name["broadcom-wl"].post_install)
check("marvell-wifi keeps class/vendor/packages", profiles_by_name["marvell-wifi"].packages == "linux-firmware-marvell" and profiles_by_name["marvell-wifi"].hwd_ids[0].vendor_ids == ["11AB"])
lpmd = profiles_by_name["intel-lpmd"]
check("intel-lpmd keeps CPU/hybrid/portable chassis filters", lpmd.cpu_family == "6" and lpmd.cpu_hybrid is True and lpmd.chassis_types == ["8", "9", "10", "11", "14", "30", "31", "32"] and lpmd.packages == "intel-lpmd")
t2 = profiles_by_name["macbook-t2"]
check(
    "macbook-t2 keeps class/vendor/device/packages, optional T2 modules, profile-owned modules-load file and Omarchy boot adaptation",
    t2.hwd_ids[0].class_ids == ["0000"]
    and t2.hwd_ids[0].vendor_ids == ["106b"]
    and t2.hwd_ids[0].device_ids == ["1801", "1802"]
    and t2.packages.split() == ["apple-t2-audio-config", "t2fanrd"]
    and "MODULES+=(t2bce_dma? t2bce_core? t2bce_vhci?)" in t2.post_install
    and "modules-load.d/chwd-t2.conf" in t2.post_install
    and "modules-load.d/t2.conf" not in t2.post_install
    and "modules-load.d/chwd-t2.conf" in t2.post_remove
    and "modules-load.d/t2.conf" not in t2.post_remove
    and "omarchy-boot-cmdline set chwd-t2" in t2.post_install
    and "sudo tee" not in t2.post_install
    and "grub-mkconfig" not in t2.post_install,
    t2,
)
fprint = profiles_by_name["fprint"]
check(
    "fprint keeps vendor list, class wildcard, fprintd, ported ID membership and explicit sensor pairs",
    "27c6" in fprint.hwd_ids[0].vendor_ids
    and fprint.hwd_ids[0].class_ids == ["*"]
    and fprint.packages == "fprintd"
    and "00bb" in fprint.hwd_ids[0].device_ids
    and "1010" in fprint.hwd_ids[0].device_ids
    and len(fprint.hwd_ids[0].device_ids) > 200
    and fprint.vendor_device_pairs is not None
    and ("06cb", "0129") in fprint.vendor_device_pairs
    and ("0bda", "5813") in fprint.vendor_device_pairs
    and ("0bda", "0129") not in fprint.vendor_device_pairs
    and len(fprint.vendor_device_pairs) == len(fprint.hwd_ids[0].device_ids),
    (len(fprint.hwd_ids[0].device_ids), None if fprint.vendor_device_pairs is None else len(fprint.vendor_device_pairs)),
)


def package_list(path):
    return {line.strip() for line in Path(path).read_text().splitlines() if line.strip() and not line.startswith("#")}


known_packages = set()
for name in ("omarchy-base.packages", "omarchy-other.packages", "omarchy-aarch64.packages",
             "omarchy-aarch64-n1x.packages", "omarchy-aarch64-gb10.packages"):
    known_packages |= package_list(ROOT / "install" / name)
# CLI-only profiles, --omit-lib32 NVIDIA multilib packages, and x86-only
# packages not yet filtered by omarchy-iso's aarch64-package-filter.sh stay out
# of install/omarchy-other.packages so aarch64 ISO builds resolve cleanly.
excluded_from_other = {
    "fprintd",
    "iio-sensor-proxy",
    "inputplumber",
    "lib32-nvidia-580xx-utils",
    "lib32-nvidia-utils",
    "lib32-opencl-nvidia",
    "lib32-opencl-nvidia-580xx",
    "opencl-nvidia-580xx",
    "virtualbox-guest-utils",
}
missing_packages = {}
for profile in all_profiles_list:
    if profile.is_ai_sdk:
        continue
    missing = sorted(set(profile.packages.split()) - known_packages - excluded_from_other)
    if missing:
        missing_packages[profile.name] = missing
check("omarchy package lists cover every ISO-shipped non-AI profile package", missing_packages == {}, missing_packages)
other_packages = package_list(ROOT / "install" / "omarchy-other.packages")
unfiltered_x86_only = {
    "nvidia-open",
    "nvidia-open-lts",
    "nvidia-prime",
    "nvidia-settings",
    "open-vm-tools",
    "xf86-input-vmmouse",
    "xf86-video-vesa",
    "virtualbox-guest-utils",
    "opencl-nvidia-580xx",
    "linux-omarchy-eevdf-nvidia-open",
    "linux-omarchy-eevdf-nvidia-580xx",
    "linux-omarchy-muqss-nvidia-open",
    "linux-omarchy-muqss-nvidia-580xx",
}
bad_aarch64_entries = sorted(other_packages & unfiltered_x86_only)
check("omarchy-other.packages omits x86-only and non-ISO packages that break aarch64 ISO builds", bad_aarch64_entries == [], bad_aarch64_entries)

# ---------------------------------------------------------------------------
# 2. USB discovery and the fprint profile
# ---------------------------------------------------------------------------

usb_root = TMP / "usb-discover"
add_usb(usb_root, "3-2", "0bda", "5816", "ef", "Realtek", "Generic USB Hub")
add_usb(usb_root, "1-1", "27c6", "5840", "00", "Goodix", "Goodix Fingerprint")
add_usb(usb_root, "1-10", "045e", "00bb", "00", "Microsoft", "Surface Fingerprint")
add_usb(usb_root, "usb1", "1d6b", "0002", "09", "Linux", "Root Hub")
(TMP / "usb-discover" / "1-1:1.0").mkdir()
write_file(TMP / "usb-discover" / "1-1:1.0" / "bInterfaceClass", "03\n")
add_usb(usb_root, "2-1", "1234", "zzzz", "00")
usb_ids_path = TMP / "usb.ids"
write_file(
    usb_ids_path,
    """# test usb.ids
1d6b  Linux Foundation
\t0002  2.0 root hub
27c6  Goodix Technology
\t5840  Goodix Fingerprint Sensor
0bda  Realtek Semiconductor Corp.
\t5816  802.11ac NIC
""",
)
with env(OMARCHY_USB_DEVICES_PATH=usb_root, OMARCHY_USB_IDS_PATH=usb_ids_path):
    usb_devices = discover_usb_devices()
check(
    "USB sysfs discovery skips root hubs/interfaces/malformed and sorts naturally",
    [d.sysfs_busid for d in usb_devices] == ["1-1", "1-10", "3-2"],
    [(d.sysfs_busid, d.vendor_id, d.device_id, d.class_id, d.vendor_name, d.device_name) for d in usb_devices],
)
by_bus = {d.sysfs_busid: d for d in usb_devices}
check(
    "USB discovery resolves usb.ids names and sysfs-descriptor fallbacks",
    by_bus["1-1"].vendor_name == "Goodix Technology"
    and by_bus["1-1"].device_name == "Goodix Fingerprint Sensor"
    and by_bus["1-1"].class_id == "00"
    and by_bus["3-2"].vendor_name == "Realtek Semiconductor Corp."
    and by_bus["3-2"].device_id == "5816"
    and by_bus["3-2"].class_id == "ef"
    and by_bus["1-10"].vendor_name == "Microsoft"
    and by_bus["1-10"].device_name == "Surface Fingerprint",
    by_bus,
)

fprint_case = new_case()
add_usb(fprint_case / "usb", "1-1", "27c6", "5840", "00")
write_file(fprint_case / "root" / "etc" / "pam.d" / "sudo", "auth required pam_unix.so\n")
result, env_f = run_cli(["plan", "--profile", "fprint", "--json"], fprint_case)
payload = json.loads(result.stdout) if result.returncode == 0 else {}
check(
    "USB fprint profile matches a USB fingerprint reader and plans fprintd",
    result.returncode == 0
    and [p["name"] for p in payload.get("profiles", [])] == ["fprint"]
    and payload["profiles"][0]["packages"] == ["fprintd"]
    and any(d["busid"] == "1-1" for d in payload.get("devices", [])),
    (result.returncode, result.stderr, result.stdout),
)

card_reader_case = new_case()
add_usb(card_reader_case / "usb", "1-1", "0bda", "0129", "08")
result, _ = run_cli(["plan", "--profile", "fprint"], card_reader_case)
check(
    "fprint rejects a Realtek 0bda:0129 card reader instead of cross-matching Synaptics 0129",
    result.returncode != 0 and "matches no device" in result.stderr,
    (result.returncode, result.stdout, result.stderr),
)
synaptics_case = new_case()
add_usb(synaptics_case / "usb", "1-1", "06cb", "0129", "00")
result, _ = run_cli(["plan", "--profile", "fprint", "--json"], synaptics_case)
synaptics_payload = json.loads(result.stdout) if result.returncode == 0 else {}
check(
    "fprint matches a real Synaptics 06cb:0129 fingerprint sensor",
    result.returncode == 0
    and [p["name"] for p in synaptics_payload.get("profiles", [])] == ["fprint"]
    and synaptics_payload["profiles"][0]["packages"] == ["fprintd"],
    (result.returncode, result.stderr, result.stdout),
)
result, _ = run_cli(["apply", "--profile", "fprint"], fprint_case)
pam = fprint_case / "root" / "etc" / "pam.d" / "sudo"
check(
    "fprint apply installs into USB state DB and edits PAM under hook root",
    result.returncode == 0
    and (fprint_case / "state" / "local" / "usb" / "fprint" / "profiles.toml").is_file()
    and pam.read_text().count("chwd-fprintd") == 1
    and "auth sufficient pam_fprintd.so # chwd-fprintd" in pam.read_text(),
    (result.returncode, result.stderr, pam.read_text() if pam.exists() else None),
)
result, _ = run_cli(["apply", "--profile", "fprint"], fprint_case)
check("fprint PAM hook is idempotent on reapply", result.returncode == 0 and pam.read_text().count("chwd-fprintd") == 1)
result, _ = run_cli(["remove", "--profile", "fprint"], fprint_case)
check(
    "fprint remove drops the USB state record and removes the PAM line",
    result.returncode == 0 and "chwd-fprintd" not in pam.read_text(),
    (result.returncode, result.stderr),
)

# ---------------------------------------------------------------------------
# 3. Profile DB serialization and installed-profile state lifecycle
# ---------------------------------------------------------------------------

fixture_source = TMP / "profile-write-source.toml"
write_file(
    fixture_source,
    '''[test-profile]
ai_sdk = false
class_ids = "0300"
desc = "Test profile"
device_ids = "1435 163f"
device_name_pattern = '(AD)\\w+'
hwd_product_name_pattern = '(Ally)\\w+'
packages = "opencl-mesa lib32-opencl-mesa rocm-opencl-runtime"
post_install = """
    echo "Steam Deck chwd installing..."
    username=$(id -nu 1000)
    services=("steam-powerbuttond")
    kernelparams="amd_iommu=off amdgpu.gttsize=8128 spi_amd.speed_dev=1 audit=0 iomem=relaxed amdgpu.ppfeaturemask=0xffffffff"
    echo "Enabling services..."
    for service in ${services[@]}; do
        systemctl enable --now "${service}.service"
    done
    echo "Adding required kernel parameters..."
    sed -i "s/LINUX_OPTIONS="[^"]*/& ${kernelparams}/" /etc/sdboot-manage.conf
"""
post_remove = """
    echo "Steam deck chwd removing..."
    username=$(id -nu 1000)
    services=("steam-powerbuttond")
    kernelparams="amd_iommu=off amdgpu.gttsize=8128 spi_amd.speed_dev=1 audit=0 iomem=relaxed amdgpu.ppfeaturemask=0xffffffff"
    echo "Disabling services..."
    for service in ${services[@]}; do
        systemctl disable "${service}.service"
    done
    echo "Removing kernel parameters..."
    sed -i "s/${kernelparams}//" /etc/sdboot-manage.conf
"""
priority = 6
vendor_ids = "1002"
''',
)
source_profiles = parse_profiles(fixture_source)
write_target = TMP / "write-target.toml"
check("write_profile_to_file writes chwd's exact TOML layout", write_profile_to_file(write_target, source_profiles[0]) and write_target.read_text() == fixture_source.read_text())
write_children = TMP / "write-children.toml"
write_file(
    write_children,
    '''[handheld]
desc = 'Fallback handheld profile'
class_ids = "0601"
priority = 3
packages = 'steamos-manager inputplumber steamos-powerbuttond cachyos-handheld'

[handheld.exact]
desc = "Exact"
hwd_product_name_pattern= "82SN"
priority = 4
packages = "fastfetch"
''',
)
children_profiles = parse_profiles(write_children)
child = next(p for p in children_profiles if p.name == "handheld.exact")
parent = next(p for p in children_profiles if p.name == "handheld")
serialized_inherited = TMP / "inherited-output.toml"
expected_inherited = '''[handheld.exact]
ai_sdk = false
class_ids = "0601"
desc = "Exact"
device_ids = "*"
hwd_product_name_pattern = "82SN"
packages = "fastfetch"
priority = 4
vendor_ids = "*"
'''
write_profile_to_file(serialized_inherited, child)
check("child profile write matches chwd inherited fixture", serialized_inherited.read_text() == expected_inherited, serialized_inherited.read_text())
check("remove_profile_from_file removes matching profile and refuses missing", remove_profile_from_file(serialized_inherited, child.name) and not remove_profile_from_file(serialized_inherited, child.name))
upsert_test = TMP / "upsert.toml"
upsert_profile_to_file(upsert_test, child)
upsert_profile_to_file(upsert_test, child)
check("upsert_profile_to_file updates a profile idempotently", upsert_test.read_text() == expected_inherited)

state_case = new_case()
add_pci(state_case / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
write_file(state_case / "pci.ids", "8086  Intel Corporation\n\t56a5  DG2 [Arc A380]\nC 03  Display controller\n\t00  VGA compatible controller\n")
write_file(state_case / "root" / "etc" / "profile.d" / "keep", "")
result, _ = run_cli(["plan", "--profile", "intel", "--json"], state_case)
check("plan does not write installed state", result.returncode == 0 and not list((state_case / "state").rglob("profiles.toml")))
result, _ = run_cli(["check", "--profile", "intel"], state_case)
check("check succeeds for a matching profile", result.returncode == 0, result.stderr)
result, _ = run_cli(["check", "--profile", "missing"], state_case)
check("check rejects an unknown profile", result.returncode != 0 and "does not exist" in result.stderr, result.stderr)
result, _ = run_cli(["check", "--profile", "amd"], state_case)
check("check rejects a profile with no matching device", result.returncode != 0 and "matches no device" in result.stderr, result.stderr)

result, _ = run_cli(["install", "--profile", "intel"], state_case)
state_file = state_case / "state" / "local" / "pci" / "graphic_drivers" / "profiles.toml"
check("install writes the installed-profile database", result.returncode == 0 and state_file.is_file(), (result.returncode, result.stderr))
listed = parse_profiles(state_file, ids_dir=IDS_DIR)
check("installed-profile database round-trips the profile", [p.name for p in listed] == ["intel"] and listed[0].packages == profiles_by_name["intel"].packages, [p.name for p in listed])
result, _ = run_cli(["list", "--installed", "--json"], state_case)
installed_json = json.loads(result.stdout)
check("list --installed reads the installed database", result.returncode == 0 and [p["name"] for p in installed_json["installed"]] == ["intel"], result.stdout)
result, _ = run_cli(["detail", "--profile", "intel"], state_case)
check("detail prints profile details", result.returncode == 0 and "intel" in result.stdout and "Priority" in result.stdout and "Mesa open source driver for Intel" in result.stdout, result.stdout)
result, _ = run_cli(["install", "--profile", "intel"], state_case)
check("strict install refuses an already installed profile", result.returncode != 0 and "already installed" in result.stderr, result.stderr)
write_file(state_case / "hook.log", "")
result, _ = run_cli(["install", "--profile", "intel", "--force"], state_case)
force_log = hook_lines(state_case)
check("install --force removes then reinstalls", result.returncode == 0 and any(line.startswith("add ") for line in force_log), (result.returncode, result.stderr, force_log))
result, _ = run_cli(["remove", "--profile", "intel"], state_case)
removed_list = json.loads(run_cli(["list", "--installed", "--json"], state_case)[0].stdout) if result.returncode == 0 else {}
check("remove clears the installed profile record", result.returncode == 0 and removed_list.get("installed") == [], (result.returncode, result.stderr, removed_list))
result, _ = run_cli(["remove", "--profile", "intel"], state_case)
check("removing a profile that is not installed fails", result.returncode != 0 and "not installed" in result.stderr, result.stderr)

apply_case = new_case()
add_pci(apply_case / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
write_file(apply_case / "pci.ids", "8086  Intel Corporation\n\t56a5  DG2 [Arc A380]\n")
result, _ = run_cli(["apply", "--profile", "intel"], apply_case)
result2, _ = run_cli(["apply", "--profile", "intel"], apply_case)
check("apply is idempotent and keeps the installed record", result.returncode == 0 and result2.returncode == 0 and (apply_case / "state" / "local" / "pci" / "graphic_drivers" / "profiles.toml").is_file(), (result.returncode, result.stderr, result2.returncode, result2.stderr))
result, _ = run_cli(["apply", "--profile", "intel", "--dry-run", "--json"], apply_case)
check("apply --dry-run prints a JSON plan", result.returncode == 0 and json.loads(result.stdout)["selected"] == ["intel"])
flag_state = TMP / "flag-state"
result, _ = run_cli(["apply", "--profile", "intel", "--state-root", str(flag_state)], apply_case)
check("--state-root configures the installed database location", result.returncode == 0 and (flag_state / "local" / "pci" / "graphic_drivers" / "profiles.toml").is_file(), (result.returncode, result.stderr))

legacy_installed = TMP / "legacy-installed"
write_file(legacy_installed / "graphic_drivers" / "profiles.toml", "")
write_profile_to_file(legacy_installed / "graphic_drivers" / "profiles.toml", profiles_by_name["intel"], ids_dir=IDS_DIR)
legacy_case = new_case()
add_pci(legacy_case / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
result, _ = run_cli(["list", "--installed", "--json", "--installed-root", str(legacy_installed)], legacy_case)
check("legacy --installed-root reads a chwd-style installed tree", result.returncode == 0 and [p["name"] for p in json.loads(result.stdout)["installed"]] == ["intel"], (result.returncode, result.stderr, result.stdout))
result, _ = run_cli(["list", "--installed", "--json"], legacy_case, {"OMARCHY_PROFILE_STATE_ROOT": None, "OMARCHY_PROFILE_INSTALLED_ROOT": str(legacy_installed)})
check("OMARCHY_PROFILE_INSTALLED_ROOT reads a chwd-style installed tree", result.returncode == 0 and [p["name"] for p in json.loads(result.stdout)["installed"]] == ["intel"], (result.returncode, result.stderr))

root_case = new_case()
add_pci(root_case / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
write_file(root_case / "pci.ids", "8086  Intel Corporation\n\t56a5  DG2 [Arc A380]\n")
old_is_root = cli_mod._is_root
old_allow = os.environ.pop("OMARCHY_PROFILE_ENGINE_ALLOW_NONROOT", None)
try:
    cli_mod._is_root = lambda: False
    root_args = [
        "install", "--profile", "intel",
        "--pci-devices-path", str(root_case / "pci"),
        "--pci-ids-path", str(root_case / "pci.ids"),
        "--state-root", str(root_case / "state"),
        "--root", str(root_case / "root"),
        "--pacman-conf", str(MULTILIB_CONF),
        "--backend", "pacman",
    ]
    with env(PATH=BASE_PATH, HOOK_TEST_LOG=str(root_case / "hook.log"), PACMAN_LOG=str(root_case / "pacman.log"), OMARCHY_PCI_IDS_PATH=str(NO_PCI_IDS), OMARCHY_KERNEL_MODULES_DIR=str(NO_MODULES), OMARCHY_ENVIRONMENT_TYPE="none", OMARCHY_DMI_PATH=str(root_case / "dmi")):
        root_rc = cli_mod.main(root_args)
    check("non-root install is refused by chwd's root check", root_rc == 1 and not list((root_case / "state").rglob("profiles.toml")), root_rc)
finally:
    cli_mod._is_root = old_is_root
    if old_allow is not None:
        os.environ["OMARCHY_PROFILE_ENGINE_ALLOW_NONROOT"] = old_allow

try:
    Data(profiles_root=TMP / "does-not-exist", state_root=TMP / "no-state")
    check("missing profile root raises an engine error", False)
except EngineError as exc:
    check("missing profile root raises an engine error", "does not exist" in str(exc), exc)
missing_ids_file = TMP / "missing-ids.toml"
write_file(missing_ids_file, "[id-missing]\nclass_ids = \"0300\"\nvendor_ids = \"10de\"\ndevice_ids = '>missing.ids'\npackages = 'x'\n")
check("missing external ID file skips profile and reports it invalid", parse_profiles(missing_ids_file, ids_dir=TMP) == [] and get_invalid_profiles(missing_ids_file, ids_dir=TMP) == ["id-missing"])
bad_regex_profile = Profile(name="bad-regex", packages="x", device_name_pattern="(", hwd_ids=[HardwareID(class_ids=["0300"], vendor_ids=["10de"], device_ids=["*"])])
try:
    get_all_devices_of_profile([Device(class_id="0300", vendor_id="10de", device_id="0001", device_name="")], bad_regex_profile)
    check("malformed profile regex raises an explained engine error", False)
except EngineError as exc:
    check("malformed profile regex raises an explained engine error", "device_name_pattern" in str(exc), exc)

# ---------------------------------------------------------------------------
# 4. CLI UX: list, detail, check, autoconfigure, AI SDK, raw pacman
# ---------------------------------------------------------------------------

ux_case = new_case()
add_pci(ux_case / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
write_file(ux_case / "pci.ids", "8086  Intel Corporation\n\t56a5  DG2 [Arc A380]\nC 03  Display controller\n\t00  VGA compatible controller\n")
result, _ = run_cli(["list", "--all", "--json"], ux_case)
all_json = json.loads(result.stdout)
check("list --all --json includes every non-AI profile", result.returncode == 0 and set(p["name"] for p in all_json["all"]) == expected_profiles - {"nvidia-ai-sdk", "rocm-ai-sdk"} and not any(p["is_ai_sdk"] for p in all_json["all"]))
result, _ = run_cli(["list", "--all"], ux_case)
check("list --all text includes PCI and USB profile headings", result.returncode == 0 and "All PCI profiles:" in result.stdout and "All USB profiles:" in result.stdout and "nvidia-open-dkms" in result.stdout)
result, _ = run_cli(["list", "--available", "--json"], ux_case)
avail_json = json.loads(result.stdout)
check("list --available --json reports matched device profiles sorted by priority", result.returncode == 0 and avail_json["available"][0]["busid"] == "0000:00:02.0" and avail_json["available"][0]["available_profiles"] == ["intel", "fallback"], result.stdout)
result, _ = run_cli(["detail"], ux_case)
check("detail lists available device profiles in detail", result.returncode == 0 and "AVAILABLE" in result.stdout and "0000:00:02.0" in result.stdout and "intel" in result.stdout, result.stdout)
result, _ = run_cli(["--list-all"], ux_case)
check("legacy --list-all matches chwd listing", result.returncode == 0 and "All PCI profiles:" in result.stdout and "nouveau" in result.stdout)
result, _ = run_cli([], ux_case)
check("legacy no-argument invocation lists available profiles like chwd", result.returncode == 0 and "0000:00:02.0" in result.stdout and "intel" in result.stdout)
result, _ = run_cli(["-d", "--list"], ux_case)
check("legacy -d --list prints device detail", result.returncode == 0 and "AVAILABLE" in result.stdout and "VendorIDS" in result.stdout, result.stdout)
result, _ = run_cli(["-d"], ux_case)
check("legacy --detail without a listing fails like clap", result.returncode != 0 and "--detail requires a listing option" in result.stderr, result.stderr)
result, _ = run_cli(["-c", "intel"], ux_case)
check("legacy -c checks a matching profile", result.returncode == 0)
result, _ = run_cli(["-c", "amd"], ux_case)
check("legacy -c rejects a non-matching profile", result.returncode != 0 and "matches no device" in result.stderr, result.stderr)

result, _ = run_cli(["--ai_sdk", "--list-all"], ux_case)
check("legacy --ai_sdk lists only AI SDK profiles", result.returncode == 0 and "nvidia-ai-sdk" in result.stdout and "rocm-ai-sdk" in result.stdout and "intel" not in result.stdout, result.stdout)
result, _ = run_cli(["list", "--all", "--json", "--ai_sdk"], ux_case)
ai_json = json.loads(result.stdout)
check("subcommand --ai_sdk lists only AI SDK profiles in JSON", result.returncode == 0 and set(p["name"] for p in ai_json["all"]) == {"nvidia-ai-sdk", "rocm-ai-sdk"})
result, _ = run_cli(["plan", "--profile", "nvidia-ai-sdk"], ux_case)
check("AI SDK profile is unavailable without --ai_sdk", result.returncode != 0 and "does not exist" in result.stderr, result.stderr)

ai_case = new_case()
add_pci(ai_case / "pci", "0000:01:00.0", "0x10de", "0x2684", "0x030000")
write_file(ai_case / "pci.ids", "10de  NVIDIA Corporation\n\t2684  AD102 [GeForce RTX 4090]\n")
result, _ = run_cli(["plan", "--profile", "nvidia-ai-sdk", "--ai_sdk", "--json"], ai_case)
ai_plan = json.loads(result.stdout) if result.returncode == 0 else {}
check(
    "nvidia-ai-sdk matches by device_name_pattern and plans valid AI packages",
    result.returncode == 0
    and [p["name"] for p in ai_plan["profiles"]] == ["nvidia-ai-sdk"]
    and "cuda" in ai_plan["profiles"][0]["packages"]
    and "chatbox" not in ai_plan["profiles"][0]["packages"],
    (result.returncode, result.stderr, result.stdout),
)

rocm_case = new_case()
add_pci(rocm_case / "pci", "0000:03:00.0", "0x1002", "0x744c", "0x030000")
gc_base = rocm_case / "amdgpu" / "0000:03:00.0" / "ip_discovery" / "die" / "0" / "GC" / "0"
write_file(gc_base / "major", "10\n")
write_file(gc_base / "minor", "3\n")
write_file(gc_base / "revision", "0\n")
result, _ = run_cli(["plan", "--profile", "rocm-ai-sdk", "--ai_sdk", "--json"], rocm_case)
rocm_plan = json.loads(result.stdout) if result.returncode == 0 else {}
check(
    "rocm-ai-sdk matches by gc_versions and plans ROCm AI packages",
    result.returncode == 0
    and [p["name"] for p in rocm_plan["profiles"]] == ["rocm-ai-sdk"]
    and "rocm-hip-sdk" in rocm_plan["profiles"][0]["packages"],
    (result.returncode, result.stderr, result.stdout),
)

ac_case = new_case()
add_pci(ac_case / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
add_pci(ac_case / "pci", "0000:01:00.0", "0x1002", "0x744c", "0x038000")
add_pci(ac_case / "pci", "0000:00:00.0", "0x8086", "0x1234", "0x060000")
write_file(ac_case / "pci.ids", "8086  Intel Corporation\n\t56a5  DG2 [Arc A380]\n1002  AMD\n\t744c  Navi 31 [Radeon RX 7900 XTX]\n")
result, _ = run_cli(["plan", "--autoconfigure", "--class", "03", "--json"], ac_case)
class_plan = json.loads(result.stdout)
check("autoconfigure class prefix selects all display classes 0300 and 0380", result.returncode == 0 and set(class_plan["selected"]) == {"intel", "amd"}, class_plan.get("selected"))
result, _ = run_cli(["plan", "--autoconfigure", "--class", "0300", "--json"], ac_case)
exact_plan = json.loads(result.stdout)
check("autoconfigure exact class id behaves like chwd", result.returncode == 0 and exact_plan["selected"] == ["intel"], exact_plan.get("selected"))
result, _ = run_cli(["plan", "--autoconfigure", "--class", "03", "--vendor", "1002", "--json"], ac_case)
vendor_plan = json.loads(result.stdout)
check("autoconfigure vendor filter restricts selection", result.returncode == 0 and vendor_plan["selected"] == ["amd"], vendor_plan.get("selected"))
result, _ = run_cli(["apply", "--profile", "intel"], ac_case)
result, _ = run_cli(["autoconfigure", "--class", "03", "--dry-run", "--json"], ac_case)
skip_plan = json.loads(result.stdout)
check("strict autoconfigure skips installed profiles unless --force", result.returncode == 0 and "intel" not in skip_plan["selected"] and "amd" in skip_plan["selected"], skip_plan.get("selected"))
result, _ = run_cli(["autoconfigure", "--class", "03", "--force", "--dry-run", "--json"], ac_case)
force_plan = json.loads(result.stdout)
check("autoconfigure --force includes installed profiles", result.returncode == 0 and set(force_plan["selected"]) == {"intel", "amd"})

pac_case = new_case()
add_pci(pac_case / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
write_file(pac_case / "pci.ids", "8086  Intel Corporation\n\t56a5  DG2 [Arc A380]\n")
pac_conf = pac_case / "pacman.conf"
write_file(pac_conf, "[options]\n[multilib]\n")
result, _ = run_cli(
    ["-i", "intel", "--pmcachedir", str(pac_case / "cache"), "--pmroot", str(pac_case / "pmroot"), "--pmconfig", str(pac_conf)],
    pac_case,
)
commands = pacman_lines(pac_case)
expected_install_prefix = f"pacman --noconfirm --cachedir {pac_case / 'cache'} -r {pac_case / 'pmroot'} --config {pac_conf} --needed -Sy "
check("legacy -i uses chwd's raw pacman command and pm options", result.returncode == 0 and len(commands) == 1 and commands[0].startswith(expected_install_prefix) and "mesa" in commands[0] and "vulkan-intel" in commands[0] and "lib32-mesa" in commands[0], (result.returncode, result.stderr, commands))
result, _ = run_cli(
    ["-i", "intel", "--pmcachedir", str(pac_case / "cache"), "--pmroot", str(pac_case / "pmroot"), "--pmconfig", str(pac_conf)],
    pac_case,
)
check("legacy -i refuses an already installed profile", result.returncode != 0 and "already installed" in result.stderr, result.stderr)
write_file(pac_case / "hook.log", "")
result, _ = run_cli(
    ["-i", "intel", "-f", "--pmcachedir", str(pac_case / "cache"), "--pmroot", str(pac_case / "pmroot"), "--pmconfig", str(pac_conf)],
    pac_case,
    {"PACMAN_INSTALLED": "mesa vulkan-intel lib32-mesa lib32-vulkan-intel gst-plugin-va linux-firmware-intel opencl-mesa lib32-opencl-mesa intel-media-driver vpl-gpu-rt"},
)
force_commands = pacman_lines(pac_case)
qi = [line for line in force_commands if " -Qi " in line]
rdd = [line for line in force_commands if " -Rdd " in line]
install = [line for line in force_commands if " --needed -Sy " in line]
expected_pm_prefix = f"pacman --noconfirm --cachedir {pac_case / 'cache'} -r {pac_case / 'pmroot'} --config {pac_conf} "
check(
    "legacy -f uses chwd's -Qi check and -Rdd removal with matching pm options and excludes mesa/lib32-mesa",
    result.returncode == 0
    and any("vulkan-intel" in line for line in qi)
    and all(line.startswith(expected_pm_prefix) for line in qi)
    and len(rdd) == 1
    and rdd[0].startswith(expected_pm_prefix)
    and "vulkan-intel" in rdd[0]
    and " mesa " not in f" {rdd[0]} "
    and "lib32-mesa" not in rdd[0]
    and len(install) == 1,
    (result.returncode, result.stderr, force_commands),
)
result, _ = run_cli(
    ["-r", "intel", "--pmcachedir", str(pac_case / "cache"), "--pmroot", str(pac_case / "pmroot"), "--pmconfig", str(pac_conf)],
    pac_case,
    {"PACMAN_TARGET_INSTALLED": "mesa vulkan-intel opencl-mesa intel-media-driver"},
)
remove_commands = pacman_lines(pac_case)
remove_rdd = [line for line in remove_commands if " -Rdd " in line]
check(
    "legacy -r removes only installed non-mesa packages with -Rdd",
    result.returncode == 0 and len(remove_rdd) == 1 and "vulkan-intel" in remove_rdd[0] and "intel-media-driver" in remove_rdd[0] and "lib32-vulkan-intel" not in remove_rdd[0] and " mesa " not in f" {remove_rdd[0]} ",
    (result.returncode, result.stderr, remove_commands),
)
result, _ = run_cli(
    ["-r", "intel", "--pmcachedir", str(pac_case / "cache"), "--pmroot", str(pac_case / "pmroot"), "--pmconfig", str(pac_conf)],
    pac_case,
)
check("legacy -r fails when the profile is not installed", result.returncode != 0 and "not installed" in result.stderr, result.stderr)

target_case = new_case()
add_pci(target_case / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
write_file(target_case / "pci.ids", "8086  Intel Corporation\n\t56a5  DG2 [Arc A380]\n")
target_conf = target_case / "pacman.conf"
write_file(target_conf, "[options]\n[multilib]\n")
target_root = target_case / "mnt"
write_file(target_root / "etc" / "profile.d" / "keep", "")
result, _ = run_cli(
    [
        "-i",
        "intel",
        "--pmcachedir",
        str(target_case / "cache"),
        "--pmroot",
        str(target_root),
        "--pmconfig",
        str(target_conf),
    ],
    target_case,
)
write_file(target_case / "pacman.log", "")
result, _ = run_cli(
    [
        "remove",
        "--profile",
        "intel",
        "--backend",
        "pacman",
        "--pmcachedir",
        str(target_case / "cache"),
        "--pmroot",
        str(target_root),
        "--pmconfig",
        str(target_conf),
    ],
    target_case,
    {"PACMAN_TARGET_INSTALLED": "mesa vulkan-intel opencl-mesa intel-media-driver"},
)
target_commands = pacman_lines(target_case)
target_prefix = f"pacman --noconfirm --cachedir {target_case / 'cache'} -r {target_root} --config {target_conf} "
target_qi = [line for line in target_commands if " -Qi " in line]
target_rdd = [line for line in target_commands if " -Rdd " in line]
check(
    "subcommand remove --backend pacman queries and removes target pmroot packages with matching options",
    result.returncode == 0
    and target_qi
    and all(line.startswith(target_prefix) for line in target_qi)
    and len(target_rdd) == 1
    and target_rdd[0].startswith(target_prefix)
    and "vulkan-intel" in target_rdd[0]
    and "intel-media-driver" in target_rdd[0]
    and " mesa " not in f" {target_rdd[0]} ",
    (result.returncode, result.stderr, target_commands),
)

auto_case = new_case()
add_pci(auto_case / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
add_pci(auto_case / "pci", "0000:01:00.0", "0x1002", "0x744c", "0x038000")
write_file(auto_case / "pci.ids", "8086  Intel Corporation\n\t56a5  DG2 [Arc A380]\n1002  AMD\n\t744c  Navi 31 [Radeon RX 7900 XTX]\n")
write_file(auto_case / "pacman.conf", "[options]\n[multilib]\n")
result, _ = run_cli(["-a", "03", "--pmconfig", str(auto_case / "pacman.conf")], auto_case)
auto_commands = pacman_lines(auto_case)
sync_cmds = [line for line in auto_commands if " --needed -Sy " in line]
nosync_cmds = [line for line in auto_commands if " --needed -S " in line]
check(
    "legacy -a installs every autoconfigured profile, syncing only the first",
    result.returncode == 0 and len(sync_cmds) == 1 and len(nosync_cmds) == 1,
    (result.returncode, result.stderr, auto_commands),
)
state_names = sorted(p.name for p in parse_profiles(auto_case / "state" / "local" / "pci" / "graphic_drivers" / "profiles.toml", ids_dir=IDS_DIR))
check("legacy -a records every installed profile in the state database", state_names == ["amd", "intel"], state_names)

# Locale-independent raw pacman queries.
locale_case = new_case()
add_usb(locale_case / "usb", "1-1", "27c6", "5840", "00")
write_file(locale_case / "root" / "etc" / "pam.d" / "sudo", "auth required pam_unix.so\n")
locale_conf = locale_case / "pacman.conf"
write_file(locale_conf, "[options]\n[multilib]\n")
result, _ = run_cli(
    ["-i", "fprint", "--pmconfig", str(locale_conf)],
    locale_case,
)
write_file(locale_case / "pacman.log", "")
result, _ = run_cli(
    ["-r", "fprint", "--pmconfig", str(locale_conf)],
    locale_case,
    {"LANG": "fr_FR.UTF-8", "PACMAN_INSTALLED": "fprintd"},
)
locale_removes = [line for line in pacman_lines(locale_case) if " -Rdd " in line]
check(
    "raw pacman remove parses package presence under localized LANG",
    result.returncode == 0
    and len(locale_removes) == 1
    and "fprintd" in locale_removes[0]
    and all(
        not path.read_text().strip()
        for path in (locale_case / "state").rglob("profiles.toml")
    ),
    (result.returncode, result.stderr, pacman_lines(locale_case)),
)

# Profile removal keeps base-required firmware.
amd_remove_case = new_case()
add_pci(amd_remove_case / "pci", "0000:03:00.0", "0x1002", "0x744c", "0x030000")
write_file(amd_remove_case / "pci.ids", "1002  AMD\n\t744c  Navi 31 [Radeon RX 7900 XTX]\n")
amd_remove_conf = amd_remove_case / "pacman.conf"
write_file(amd_remove_conf, "[options]\n[multilib]\n")
result, _ = run_cli(["-i", "amd", "--pmconfig", str(amd_remove_conf)], amd_remove_case)
write_file(amd_remove_case / "pacman.log", "")
amd_required_by = amd_remove_case / "required-by.txt"
write_file(amd_required_by, "linux-firmware-amdgpu=linux-firmware\n")
result, _ = run_cli(
    ["-r", "amd", "--pmconfig", str(amd_remove_conf)],
    amd_remove_case,
    {
        "PACMAN_INSTALLED": "mesa lib32-mesa vulkan-radeon lib32-vulkan-radeon xf86-video-amdgpu gst-plugin-va linux-firmware-amdgpu opencl-mesa lib32-opencl-mesa",
        "PACMAN_REQUIRED_BY_FILE": str(amd_required_by),
    },
)
amd_rdd = [line for line in pacman_lines(amd_remove_case) if " -Rdd " in line]
check(
    "AMD removal preserves linux-firmware-amdgpu required by base linux-firmware while removing profile packages",
    result.returncode == 0
    and len(amd_rdd) == 1
    and "vulkan-radeon" in amd_rdd[0]
    and "xf86-video-amdgpu" in amd_rdd[0]
    and "linux-firmware-amdgpu" not in amd_rdd[0]
    and all(
        not path.read_text().strip()
        for path in (amd_remove_case / "state").rglob("profiles.toml")
    ),
    (result.returncode, result.stderr, pacman_lines(amd_remove_case)),
)

# Target-root package and kernel evaluation for NVIDIA profiles.
real_present_bin = TMP / "real-pkg-present"
real_present_bin.mkdir()
(real_present_bin / "omarchy-pkg-present").symlink_to(ROOT / "bin" / "omarchy-pkg-present")
target_path = f"{real_present_bin}:{BASE_PATH}"

target_open_case = new_case()
add_pci(target_open_case / "pci", "0000:01:00.0", "0x10de", "0x2684", "0x030000")
write_file(target_open_case / "pci.ids", "10de  NVIDIA Corporation\n\t2684  AD102 [GeForce RTX 4090]\n")
host_modules = target_open_case / "host-modules" / "6.1"
write_file(host_modules / "pkgbase", "linux-omarchy\n")
target_mnt = target_open_case / "mnt"
write_file(target_mnt / "usr" / "lib" / "modules" / "6.1" / "pkgbase", "linux-lts\n")
target_pac_conf = target_open_case / "pacman.conf"
write_file(target_pac_conf, "[options]\n[multilib]\n")
write_file(target_open_case / "pacman.log", "")
result, _ = run_cli(
    [
        "plan",
        "--profile",
        "nvidia-open-dkms",
        "--pmroot",
        str(target_mnt),
        "--pmconfig",
        str(target_pac_conf),
        "--json",
    ],
    target_open_case,
    {
        "PATH": target_path,
        "OMARCHY_KERNEL_MODULES_DIR": str(host_modules.parent),
        "PACMAN_INSTALLED": "linux-omarchy-nvidia-open",
        "PACMAN_TARGET_INSTALLED": "",
    },
)
target_open_packages = (
    json.loads(result.stdout)["profiles"][0]["packages"]
    if result.returncode == 0
    else []
)
target_q_lines = [line for line in pacman_lines(target_open_case) if " -Q " in line]
check(
    "target pmroot NVIDIA open plan uses target linux-lts and target package presence",
    result.returncode == 0
    and "nvidia-open-lts" in target_open_packages
    and "linux-omarchy-nvidia-open" not in target_open_packages
    and target_q_lines
    and all(str(target_mnt) in line for line in target_q_lines),
    (
        result.returncode,
        result.stderr,
        target_open_packages,
        target_q_lines,
    ),
)

target_580_case = new_case()
add_pci(target_580_case / "pci", "0000:01:00.0", "0x10de", "0x1b80", "0x030000")
write_file(target_580_case / "pci.ids", "10de  NVIDIA Corporation\n\t1b80  GP104 [GeForce GTX 1080]\n")
target_580_mnt = target_580_case / "mnt"
write_file(target_580_mnt / "usr" / "lib" / "modules" / "6.1" / "pkgbase", "linux-lts\n")
write_file(target_580_case / "host-modules" / "6.1" / "pkgbase", "linux-omarchy\n")
target_580_conf = target_580_case / "pacman.conf"
write_file(target_580_conf, "[options]\n[multilib]\n")
write_file(target_580_case / "pacman.log", "")
result, _ = run_cli(
    [
        "plan",
        "--profile",
        "nvidia-dkms-580xx",
        "--pmroot",
        str(target_580_mnt),
        "--pmconfig",
        str(target_580_conf),
        "--json",
    ],
    target_580_case,
    {
        "PATH": target_path,
        "OMARCHY_KERNEL_MODULES_DIR": str(target_580_case / "host-modules"),
        "PACMAN_INSTALLED": "linux-omarchy-nvidia-580xx",
        "PACMAN_TARGET_INSTALLED": "",
    },
)
target_580_packages = (
    json.loads(result.stdout)["profiles"][0]["packages"]
    if result.returncode == 0
    else []
)
check(
    "target pmroot NVIDIA 580xx plan evaluates target kernels and chooses DKMS for linux-lts",
    result.returncode == 0
    and "nvidia-580xx-dkms" in target_580_packages
    and "linux-omarchy-nvidia-580xx" not in target_580_packages,
    (result.returncode, result.stderr, target_580_packages),
)

# Target-root fprint install keeps host config and state untouched.
target_fprint_case = new_case()
add_usb(target_fprint_case / "usb", "1-1", "27c6", "5840", "00")
host_sudo = target_fprint_case / "root" / "etc" / "pam.d" / "sudo"
host_sudo_text = "auth required pam_unix.so\n"
write_file(host_sudo, host_sudo_text)
target_fprint_mnt = target_fprint_case / "mnt"
target_sudo = target_fprint_mnt / "etc" / "pam.d" / "sudo"
write_file(target_sudo, host_sudo_text)
target_fprint_conf = target_fprint_case / "pacman.conf"
write_file(target_fprint_conf, "[options]\n[multilib]\n")
result, _ = run_cli(
    [
        "-i",
        "fprint",
        "--pmroot",
        str(target_fprint_mnt),
        "--pmconfig",
        str(target_fprint_conf),
    ],
    target_fprint_case,
)
target_state_file = (
    target_fprint_mnt
    / "var"
    / "lib"
    / "omarchy"
    / "chwd-profile-engine"
    / "local"
    / "usb"
    / "fprint"
    / "profiles.toml"
)
check(
    "target pmroot fprint install edits target PAM and target state only",
    result.returncode == 0
    and "chwd-fprintd" in target_sudo.read_text()
    and host_sudo.read_text() == host_sudo_text
    and not list((target_fprint_case / "state").rglob("profiles.toml"))
    and target_state_file.is_file(),
    (
        result.returncode,
        result.stderr,
        target_sudo.read_text(),
        host_sudo.read_text(),
        list((target_fprint_case / "state").rglob("profiles.toml")),
        target_state_file.exists(),
    ),
)
host_install = run_cli(
    ["install", "--profile", "fprint", "--backend", "pacman"],
    target_fprint_case,
    {"PACMAN_INSTALLED": ""},
)[0]
check(
    "a later host install does not see the target installed-profile record",
    host_install.returncode == 0
    and "chwd-fprintd" in host_sudo.read_text()
    and (target_fprint_case / "state" / "local" / "usb" / "fprint" / "profiles.toml").is_file(),
    (host_install.returncode, host_install.stderr, host_sudo.read_text()),
)

# ---------------------------------------------------------------------------
# 5. Category matching and hooks: framework, lpmd, network, t2, handheld, VM
# ---------------------------------------------------------------------------

framework_case = new_case()
add_pci(framework_case / "pci", "0000:00:1f.0", "0x8086", "0x7a04", "0x060100")
write_file(framework_case / "dmi" / "product_name", "Laptop 12 (13th Gen Intel)\n")
result, _ = run_cli(["plan", "--profile", "framework-laptop-12", "--json"], framework_case)
check("framework-laptop-12 matches the Framework 12 DMI product", result.returncode == 0 and json.loads(result.stdout)["profiles"][0]["packages"] == ["iio-sensor-proxy"])
write_file(framework_case / "dmi" / "product_name", "Laptop 13 (AMD)\n")
result, _ = run_cli(["plan", "--profile", "framework-laptop-12"], framework_case)
check("framework-laptop-12 rejects other DMI products", result.returncode != 0 and "matches no device" in result.stderr)

lpmd_case = new_case()
add_pci(lpmd_case / "pci", "0000:00:00.0", "0x8086", "0x4668", "0x060000")
write_file(lpmd_case / "cpuinfo", "vendor_id\t: GenuineIntel\ncpu family\t: 6\nmodel\t\t: 154\n")
write_file(lpmd_case / "atom", "0-7\n")
write_file(lpmd_case / "dmi" / "chassis_type", "10\n")
result, _ = run_cli(["plan", "--profile", "intel-lpmd", "--json"], lpmd_case)
check("intel-lpmd matches hybrid family-6 CPU on a portable chassis", result.returncode == 0 and json.loads(result.stdout)["profiles"][0]["packages"] == ["intel-lpmd"])
write_file(lpmd_case / "dmi" / "chassis_type", "3\n")
result, _ = run_cli(["plan", "--profile", "intel-lpmd"], lpmd_case)
check("intel-lpmd rejects a desktop chassis", result.returncode != 0)
write_file(lpmd_case / "dmi" / "chassis_type", "10\n")
write_file(lpmd_case / "atom", "\n")
result, _ = run_cli(["plan", "--profile", "intel-lpmd"], lpmd_case)
check("intel-lpmd rejects a non-hybrid CPU", result.returncode != 0)

wifi_case = new_case()
add_pci(wifi_case / "pci", "0000:02:00.0", "0x14e4", "0x43a0", "0x028000")
write_file(wifi_case / "root" / "etc" / "modprobe.d" / "keep", "")
result, _ = run_cli(["apply", "--profile", "broadcom-wl"], wifi_case)
blacklist = wifi_case / "root" / "etc" / "modprobe.d" / "01-chwd-net-blacklist.conf"
check("broadcom-wl applies its modprobe blacklist and calls boot rebuild", result.returncode == 0 and blacklist.is_file() and "blacklist brcmfmac" in blacklist.read_text() and any(line.startswith("boot-rebuild") for line in hook_lines(wifi_case)), (result.returncode, result.stderr, blacklist.read_text() if blacklist.exists() else None, hook_lines(wifi_case)))
write_file(wifi_case / "hook.log", "")
result, _ = run_cli(["apply", "--profile", "broadcom-wl"], wifi_case)
check("broadcom-wl hook is idempotent on reapply", result.returncode == 0 and blacklist.read_text().count("blacklist brcmfmac") == 1)
result, _ = run_cli(["remove", "--profile", "broadcom-wl"], wifi_case)
check("broadcom-wl removal deletes the blacklist", result.returncode == 0 and not blacklist.exists())
write_file(wifi_case / "pci" / "0000:02:00.0" / "vendor", "0x11ab\n")
write_file(wifi_case / "pci" / "0000:02:00.0" / "device", "0x2b38\n")
write_file(wifi_case / "pci" / "0000:02:00.0" / "class", "0x028000\n")
result, _ = run_cli(["plan", "--profile", "marvell-wifi", "--json"], wifi_case)
check("marvell-wifi matches its vendor/class profile", result.returncode == 0 and json.loads(result.stdout)["profiles"][0]["packages"] == ["linux-firmware-marvell"])

t2_case = new_case()
add_pci(t2_case / "pci", "0000:00:1f.0", "0x106b", "0x1801", "0x000000")
write_file(t2_case / "root" / "etc" / "mkinitcpio.conf.d" / "keep", "")
write_file(t2_case / "root" / "etc" / "modules-load.d" / "t2.conf", "t2bce_vhci\nhci_bcm4377\n")
result, _ = run_cli(["apply", "--profile", "macbook-t2"], t2_case)
t2_root = t2_case / "root"
t2_log = hook_lines(t2_case)
check(
    "macbook-t2 writes root-prefixed hooks and uses Omarchy boot commands",
    result.returncode == 0
    and (t2_root / "etc" / "mkinitcpio.conf.d" / "11-chwd.conf").read_text().endswith(
        "MODULES+=(t2bce_dma? t2bce_core? t2bce_vhci?)\n"
    )
    and (t2_root / "etc" / "modules-load.d" / "chwd-t2.conf").read_text() == "t2bce_vhci\n"
    and (t2_root / "etc" / "modules-load.d" / "t2.conf").read_text() == "t2bce_vhci\nhci_bcm4377\n"
    and (t2_root / "etc" / "modprobe.d" / "chwd-t2-brcmfmac.conf").is_file()
    and not (t2_root / "etc" / "modprobe.d" / "brcmfmac.conf").exists()
    and (t2_root / "etc" / "udev" / "rules.d" / "99-network-t2-ncm.rules").is_file()
    and (t2_root / "etc" / "NetworkManager" / "conf.d" / "99-network-t2-ncm.conf").is_file()
    and "boot-cmdline set chwd-t2 intel_iommu=on iommu=pt pcie_ports=compat" in t2_log
    and any(line.startswith("boot-rebuild") for line in t2_log)
    and not any("mkinitcpio " in line or "grub" in line for line in t2_log),
    (result.returncode, result.stderr, t2_log),
)
write_file(t2_case / "hook.log", "")
result, _ = run_cli(["remove", "--profile", "macbook-t2"], t2_case)
t2_remove_log = hook_lines(t2_case)
check(
    "macbook-t2 removal cleans only profile-owned files, preserves machine module config and unsets the boot cmdline",
    result.returncode == 0
    and not (t2_root / "etc" / "mkinitcpio.conf.d" / "11-chwd.conf").exists()
    and not (t2_root / "etc" / "modules-load.d" / "chwd-t2.conf").exists()
    and (t2_root / "etc" / "modules-load.d" / "t2.conf").read_text() == "t2bce_vhci\nhci_bcm4377\n"
    and not (t2_root / "etc" / "modprobe.d" / "chwd-t2-brcmfmac.conf").exists()
    and "boot-cmdline unset chwd-t2" in t2_remove_log,
    (result.returncode, result.stderr, t2_remove_log),
)

t2_existing_brcmfmac = new_case()
add_pci(t2_existing_brcmfmac / "pci", "0000:00:1f.0", "0x106b", "0x1801", "0x000000")
existing_brcmfmac = t2_existing_brcmfmac / "root" / "etc" / "modprobe.d" / "brcmfmac.conf"
existing_brcmfmac_text = (
    "# Broadcom's firmware supplicant and authenticator fail the WPA four-way\n"
    "# handshake on Apple hardware, which surfaces as a rejected password. Disable\n"
    "# both so wpa_supplicant performs the handshake instead.\n"
    "options brcmfmac feature_disable=0x82000\n"
)
write_file(existing_brcmfmac, existing_brcmfmac_text)
result, _ = run_cli(["apply", "--profile", "macbook-t2"], t2_existing_brcmfmac)
check(
    "macbook-t2 preserves an existing fix-brcmfmac-supplicant brcmfmac.conf on apply",
    result.returncode == 0
    and existing_brcmfmac.read_text() == existing_brcmfmac_text
    and not (t2_existing_brcmfmac / "root" / "etc" / "modprobe.d" / "chwd-t2-brcmfmac.conf").exists(),
    (result.returncode, result.stderr, existing_brcmfmac.read_text()),
)
result, _ = run_cli(["remove", "--profile", "macbook-t2"], t2_existing_brcmfmac)
check(
    "macbook-t2 removal never deletes machine-owned brcmfmac.conf",
    result.returncode == 0 and existing_brcmfmac.read_text() == existing_brcmfmac_text,
    (result.returncode, result.stderr, existing_brcmfmac.read_text()),
)

handheld_case = new_case()
add_pci(handheld_case / "pci", "0000:00:14.0", "0x8086", "0x7e28", "0x060100")
write_file(handheld_case / "dmi" / "product_name", "83E1\n")
write_file(handheld_case / "dmi" / "bios_vendor", "LENOVO\n")
write_file(handheld_case / "dmi" / "board_name", "Board\n")
result, _ = run_cli(["plan", "--profile", "handheld", "--json"], handheld_case)
hh = json.loads(result.stdout) if result.returncode == 0 else {}
check("handheld profile matches DMI product and Lenovo conditional fwupd", result.returncode == 0 and hh["profiles"][0]["packages"] == ["inputplumber", "fwupd"], (result.returncode, result.stderr, result.stdout))
write_file(handheld_case / "dmi" / "product_name", "Jupiter\n")
write_file(handheld_case / "dmi" / "bios_vendor", "Valve\n")
result, _ = run_cli(["plan", "--profile", "handheld.steam-deck", "--json"], handheld_case)
check("handheld.steam-deck matches Jupiter and inherits inputplumber", result.returncode == 0 and json.loads(result.stdout)["profiles"][0]["packages"] == ["inputplumber"])
result, _ = run_cli(["apply", "--profile", "handheld.steam-deck"], handheld_case)
check("handheld.steam-deck hook handles absent CachyOS services safely", result.returncode == 0, result.stderr)
write_file(handheld_case / "dmi" / "product_name", "ROG Ally RC71L\n")
write_file(handheld_case / "dmi" / "board_name", "RC71L\n")
handheld_share = handheld_case / "root" / "usr" / "share" / "cachyos-handheld"
write_file(handheld_share / "rog-ally" / "pipewire" / "filter-chain.conf", "pw\n")
write_file(handheld_share / "rog-ally" / "wireplumber" / "alsa-card0.conf", "wp0\n")
write_file(handheld_share / "common" / "wireplumber" / "alsa-card1.conf", "wp1\n")
result, _ = run_cli(["apply", "--profile", "handheld.rog-ally"], handheld_case)
rog_link = handheld_case / "root" / "etc" / "wireplumber" / "wireplumber.conf.d" / "alsa-card0.conf"
check("handheld.rog-ally links CachyOS resources only when present and is idempotent", result.returncode == 0 and rog_link.is_symlink() and (handheld_case / "root" / "etc" / "pipewire" / "pipewire.conf.d" / "filter-chain.conf").is_symlink(), (result.returncode, result.stderr))
result, _ = run_cli(["apply", "--profile", "handheld.rog-ally"], handheld_case)
check("handheld.rog-ally symlink hook reruns cleanly", result.returncode == 0 and rog_link.is_symlink())
result, _ = run_cli(["remove", "--profile", "handheld.rog-ally"], handheld_case)
check("handheld.rog-ally removal cleans its symlinks", result.returncode == 0 and not rog_link.exists(), (result.returncode, result.stderr, rog_link.is_symlink(), list((handheld_case / "state").rglob("profiles.toml"))))
write_file(handheld_case / "dmi" / "product_name", "ROG Ally RC71L\n")
write_file(handheld_case / "dmi" / "board_name", "RC71L\n")
shutil.rmtree(handheld_share)
result, _ = run_cli(["apply", "--profile", "handheld.rog-ally"], handheld_case)
check("handheld.rog-ally is a no-op without the CachyOS resource directory", result.returncode == 0, result.stderr)

vm_case = new_case()
add_pci(vm_case / "pci", "0000:00:02.0", "0x80ee", "0xbeef", "0x030000")
result, _ = run_cli(["plan", "--profile", "virtualbox", "--json"], vm_case, {"OMARCHY_ENVIRONMENT_TYPE": "oracle"})
check("virtualbox profile matches oracle VM vendor", result.returncode == 0 and json.loads(result.stdout)["profiles"][0]["packages"] == ["virtualbox-guest-utils"])
result, _ = run_cli(["plan", "--profile", "virtualbox"], vm_case)
check("virtualbox profile rejects a non-VirtualBox environment", result.returncode != 0 and "matches no device" in result.stderr)
service_queue = vm_case / "services"
write_file(service_queue, "")
result, _ = run_cli(["apply", "--profile", "virtualbox"], vm_case, {"OMARCHY_ENVIRONMENT_TYPE": "oracle", "OMARCHY_SERVICE_QUEUE_FILE": str(service_queue)})
check("virtualbox hook queues vboxservice when Omarchy has a service queue", result.returncode == 0 and service_queue.read_text().splitlines() == ["vboxservice.service"], (result.returncode, result.stderr, service_queue.read_text()))
result, _ = run_cli(["remove", "--profile", "virtualbox"], vm_case, {"OMARCHY_ENVIRONMENT_TYPE": "oracle", "OMARCHY_SERVICE_QUEUE_FILE": str(service_queue)})
check("virtualbox removal disables vboxservice", result.returncode == 0 and any("systemctl disable --now vboxservice.service" in line for line in hook_lines(vm_case)), hook_lines(vm_case))

vmware_case = new_case()
add_pci(vmware_case / "pci", "0000:00:02.0", "0x15ad", "0x0405", "0x030000")
result, _ = run_cli(["plan", "--profile", "vmware", "--json"], vmware_case, {"OMARCHY_ENVIRONMENT_TYPE": "vmware"})
check("vmware profile matches vmware environment/vendor", result.returncode == 0 and "open-vm-tools" in json.loads(result.stdout)["profiles"][0]["packages"])

vmsvga_case = new_case()
add_pci(vmsvga_case / "pci", "0000:00:02.0", "0x15ad", "0x0405", "0x030000")
result, _ = run_cli(
    ["plan", "--autoconfigure", "--class", "03", "--json"],
    vmsvga_case,
    {"OMARCHY_ENVIRONMENT_TYPE": "oracle"},
)
vmsvga_plan = json.loads(result.stdout) if result.returncode == 0 else {}
check(
    "VirtualBox VMSVGA (15ad:0405) with oracle environment selects virtualbox",
    result.returncode == 0
    and vmsvga_plan.get("selected") == ["virtualbox"]
    and "virtualbox-guest-utils" in vmsvga_plan["profiles"][0]["packages"],
    (result.returncode, result.stderr, vmsvga_plan.get("selected")),
)
result, _ = run_cli(
    ["plan", "--autoconfigure", "--class", "03", "--json"],
    vmsvga_case,
    {"OMARCHY_ENVIRONMENT_TYPE": "vmware"},
)
vmware_plan = json.loads(result.stdout) if result.returncode == 0 else {}
check(
    "VMware's 15ad:0405 with vmware environment still selects vmware",
    result.returncode == 0 and vmware_plan.get("selected") == ["vmware"],
    (result.returncode, result.stderr, vmware_plan.get("selected")),
)

qemu_case = new_case()
add_pci(qemu_case / "pci", "0000:00:02.0", "0x1af4", "0x1050", "0x030000")
result, _ = run_cli(["plan", "--profile", "qemu", "--json"], qemu_case, {"OMARCHY_ENVIRONMENT_TYPE": "kvm"})
check("qemu profile matches kvm environment and virtio vendor", result.returncode == 0 and "vulkan-virtio" in json.loads(result.stdout)["profiles"][0]["packages"])
result, _ = run_cli(["plan", "--profile", "qemu", "--json"], qemu_case, {"OMARCHY_ENVIRONMENT_TYPE": "qemu"})
check("qemu profile matches qemu environment type", result.returncode == 0)
qemu_0380 = new_case()
add_pci(qemu_0380 / "pci", "0000:00:02.0", "0x1af4", "0x1050", "0x038000")
result, _ = run_cli(["plan", "--autoconfigure", "--class", "03", "--json"], qemu_0380, {"OMARCHY_ENVIRONMENT_TYPE": "kvm"})
check(
    "qemu profile matches the 0380 display class exposed by virtio-gpu-pci",
    result.returncode == 0
    and json.loads(result.stdout)["selected"] == ["qemu"]
    and "vulkan-virtio" in json.loads(result.stdout)["profiles"][0]["packages"],
    (result.returncode, result.stderr, result.stdout),
)
write_file(qemu_case / "root" / "etc" / "mkinitcpio.conf.d" / "keep", "")
result, _ = run_cli(["apply", "--profile", "qemu"], qemu_case, {"OMARCHY_ENVIRONMENT_TYPE": "kvm", "OMARCHY_IMAGE_BOOT_REBUILD": str(qemu_case / "rebuild-marker")})
qemu_conf = qemu_case / "root" / "etc" / "mkinitcpio.conf.d" / "10-chwd-qemu.conf"
check(
    "qemu hook writes its modules and requests the deferred image rebuild",
    result.returncode == 0 and qemu_conf.is_file() and "MODULES+=(virtio virtio_blk virtio_pci virtio_net)" in qemu_conf.read_text() and (qemu_case / "rebuild-marker").exists() and not any(line.startswith("boot-rebuild") for line in hook_lines(qemu_case)),
    (result.returncode, result.stderr, qemu_conf.read_text() if qemu_conf.exists() else None, hook_lines(qemu_case)),
)
write_file(qemu_case / "hook.log", "")
result, _ = run_cli(["remove", "--profile", "qemu"], qemu_case, {"OMARCHY_ENVIRONMENT_TYPE": "kvm"})
check("qemu removal deletes its mkinitcpio drop-in", result.returncode == 0 and not qemu_conf.exists())
write_file(qemu_case / "hook.log", "")
result, _ = run_cli(["apply", "--profile", "qemu"], qemu_case, {"OMARCHY_ENVIRONMENT_TYPE": "kvm"})
check("qemu hook outside the installer calls omarchy-boot-rebuild when available", result.returncode == 0 and any(line.startswith("boot-rebuild") for line in hook_lines(qemu_case)), (result.returncode, result.stderr, hook_lines(qemu_case)))

# ---------------------------------------------------------------------------
# 6. NVIDIA/AMD engine profile selection and hooks
# ---------------------------------------------------------------------------

def nvidia_case(device_id, kernel="linux-omarchy", chassis=None, name=None, pci_ids_name=None):
    case = new_case()
    add_pci(case / "pci", "0000:01:00.0", "0x10de", "0x" + device_id, "0x030000")
    if chassis is not None:
        write_file(case / "dmi" / "chassis_type", chassis + "\n")
        write_file(case / "dmi" / "product_name", "Test Laptop\n")
        write_file(case / "dmi" / "board_name", "Test Board\n")
    write_file(case / "pci.ids", f"10de  NVIDIA Corporation\n\t{device_id}  {name or 'NVIDIA GPU'}\n")
    if kernel:
        write_file(case / "modules" / "6.1" / "pkgbase", kernel + "\n")
    return case


nvidia_open_case = nvidia_case("2684", name="AD102 [GeForce RTX 4090]")
result, _ = run_cli(["plan", "--autoconfigure", "--class", "03", "--vendor", "10de", "--json"], nvidia_open_case)
open_plan = json.loads(result.stdout)
check(
    "NVIDIA desktop selects nvidia-open-dkms and linux-omarchy-nvidia-open",
    result.returncode == 0
    and open_plan["selected"] == ["nvidia-open-dkms"]
    and "linux-omarchy-nvidia-open" in open_plan["profiles"][0]["packages"]
    and "nvidia-settings" in open_plan["profiles"][0]["packages"]
    and "nvidia-prime" not in open_plan["profiles"][0]["packages"],
    (result.returncode, result.stderr, open_plan.get("selected"), open_plan.get("profiles", [{}])[0].get("packages")),
)
nvidia_prime_case = nvidia_case("2684", chassis="10", name="AD102 [GeForce RTX 4090]")
result, _ = run_cli(["plan", "--autoconfigure", "--class", "03", "--vendor", "10de", "--json"], nvidia_prime_case)
prime_plan = json.loads(result.stdout)
check(
    "NVIDIA laptop chassis selects the .prime profile with nvidia-prime",
    result.returncode == 0
    and prime_plan["selected"] == ["nvidia-open-dkms.prime"]
    and "nvidia-prime" in prime_plan["profiles"][0]["packages"]
    and "nvidia-settings" in prime_plan["profiles"][0]["packages"]
    and "linux-omarchy-nvidia-open" in prime_plan["profiles"][0]["packages"],
    (result.returncode, result.stderr, prime_plan.get("selected")),
)
nvidia_580_case = nvidia_case("1b80", chassis="10", name="GP104 [GeForce GTX 1080]")
result, _ = run_cli(["plan", "--autoconfigure", "--class", "03", "--vendor", "10de", "--json"], nvidia_580_case)
nv580_plan = json.loads(result.stdout)
check(
    "NVIDIA Maxwell/Pascal IDs select nvidia-dkms-580xx.prime with prebuilt module",
    result.returncode == 0
    and nv580_plan["selected"] == ["nvidia-dkms-580xx.prime"]
    and "nvidia-580xx-utils" in nv580_plan["profiles"][0]["packages"]
    and "nvidia-prime" in nv580_plan["profiles"][0]["packages"]
    and "linux-omarchy-nvidia-580xx" in nv580_plan["profiles"][0]["packages"]
    and "cachyos-drm-awaiter" not in nv580_plan["profiles"][0]["packages"],
    (result.returncode, result.stderr, nv580_plan.get("selected"), nv580_plan.get("profiles", [{}])[0].get("packages")),
)
for kernel, expected_module in (
    ("linux", "nvidia-open"),
    ("linux-lts", "nvidia-open-lts"),
    ("linux-omarchy-eevdf", "linux-omarchy-eevdf-nvidia-open"),
    ("linux-omarchy-muqss", "linux-omarchy-muqss-nvidia-open"),
    ("linux-omarchy-bore", "nvidia-open-dkms"),
    (None, "nvidia-open-dkms"),
):
    case = nvidia_case("2684", kernel=kernel, name="AD102 [GeForce RTX 4090]")
    result, _ = run_cli(["plan", "--profile", "nvidia-open-dkms", "--json"], case)
    packages = json.loads(result.stdout)["profiles"][0]["packages"] if result.returncode == 0 else []
    check(f"NVIDIA open kernel mapping for {kernel or 'no pkgbase'} -> {expected_module}", result.returncode == 0 and expected_module in packages, (kernel, result.stderr, packages))
for kernel, expected_module in (
    ("linux-omarchy", "linux-omarchy-nvidia-580xx"),
    ("linux-omarchy-eevdf", "linux-omarchy-eevdf-nvidia-580xx"),
    ("linux-omarchy-muqss", "linux-omarchy-muqss-nvidia-580xx"),
    ("linux", "nvidia-580xx-dkms"),
    ("linux-omarchy-bore", "nvidia-580xx-dkms"),
    (None, "nvidia-580xx-dkms"),
):
    case = nvidia_case("1b80", kernel=kernel, name="GP104 [GeForce GTX 1080]")
    result, _ = run_cli(["plan", "--profile", "nvidia-dkms-580xx", "--json"], case)
    packages = json.loads(result.stdout)["profiles"][0]["packages"] if result.returncode == 0 else []
    check(f"NVIDIA 580 kernel mapping for {kernel or 'no pkgbase'} -> {expected_module}", result.returncode == 0 and expected_module in packages, (kernel, result.stderr, packages))
dual_open_case = nvidia_case("2684", kernel=None, name="AD102 [GeForce RTX 4090]")
write_file(dual_open_case / "modules" / "6.0" / "pkgbase", "linux-omarchy\n")
write_file(dual_open_case / "modules" / "6.1" / "pkgbase", "linux-omarchy-bore\n")
result, _ = run_cli(["plan", "--profile", "nvidia-open-dkms", "--json"], dual_open_case)
dual_open_packages = json.loads(result.stdout)["profiles"][0]["packages"] if result.returncode == 0 else []
check(
    "NVIDIA open keeps the signed linux-omarchy prebuilt module alongside an unsupported kernel",
    result.returncode == 0
    and "linux-omarchy-nvidia-open" in dual_open_packages
    and "nvidia-open-dkms" not in dual_open_packages,
    (result.returncode, result.stderr, dual_open_packages),
)
dual_580_case = nvidia_case("1b80", kernel=None, name="GP104 [GeForce GTX 1080]")
write_file(dual_580_case / "modules" / "6.0" / "pkgbase", "linux-omarchy\n")
write_file(dual_580_case / "modules" / "6.1" / "pkgbase", "linux-omarchy-bore\n")
result, _ = run_cli(["plan", "--profile", "nvidia-dkms-580xx", "--json"], dual_580_case)
dual_580_packages = json.loads(result.stdout)["profiles"][0]["packages"] if result.returncode == 0 else []
check(
    "NVIDIA 580 uses DKMS when an installed kernel has no matching 580xx prebuilt module",
    result.returncode == 0
    and "nvidia-580xx-dkms" in dual_580_packages
    and "linux-omarchy-nvidia-580xx" not in dual_580_packages,
    (result.returncode, result.stderr, dual_580_packages),
)

lts_580_case = nvidia_case("1b80", kernel=None, name="GP104 [GeForce GTX 1080]")
write_file(lts_580_case / "modules" / "6.0" / "pkgbase", "linux-omarchy\n")
write_file(lts_580_case / "modules" / "6.1" / "pkgbase", "linux-lts\n")
result, _ = run_cli(["plan", "--profile", "nvidia-dkms-580xx", "--json"], lts_580_case)
lts_580_packages = json.loads(result.stdout)["profiles"][0]["packages"] if result.returncode == 0 else []
check(
    "NVIDIA 580 chooses DKMS for linux-omarchy + linux-lts so both kernels are covered",
    result.returncode == 0
    and "nvidia-580xx-dkms" in lts_580_packages
    and "linux-omarchy-nvidia-580xx" not in lts_580_packages,
    (result.returncode, result.stderr, lts_580_packages),
)

lts_open_case = nvidia_case("2684", kernel=None, name="AD102 [GeForce RTX 4090]")
write_file(lts_open_case / "modules" / "6.0" / "pkgbase", "linux-omarchy\n")
write_file(lts_open_case / "modules" / "6.1" / "pkgbase", "linux-lts\n")
result, _ = run_cli(["plan", "--profile", "nvidia-open-dkms", "--json"], lts_open_case)
lts_open_packages = json.loads(result.stdout)["profiles"][0]["packages"] if result.returncode == 0 else []
check(
    "NVIDIA open linux-omarchy + linux-lts maps both prebuilt kernel modules",
    result.returncode == 0
    and "linux-omarchy-nvidia-open" in lts_open_packages
    and "nvidia-open-lts" in lts_open_packages
    and "nvidia-open-dkms" not in lts_open_packages,
    (result.returncode, result.stderr, lts_open_packages),
)

nouveau_case = nvidia_case("0fc6", kernel="linux-omarchy", name="GK107 [GeForce GTX 650]")
result, _ = run_cli(["plan", "--autoconfigure", "--class", "03", "--vendor", "10de", "--json"], nouveau_case)
nouveau_plan = json.loads(result.stdout)
check(
    "nouveau profile matches old NVIDIA IDs and keeps its adapted package plan",
    result.returncode == 0
    and nouveau_plan["selected"] == ["nouveau"]
    and "mesa" in nouveau_plan["profiles"][0]["packages"]
    and "linux-firmware-nvidia" in nouveau_plan["profiles"][0]["packages"]
    and "nouveau-fw" not in nouveau_plan["profiles"][0]["packages"],
    (result.returncode, result.stderr, nouveau_plan.get("selected"), nouveau_plan.get("profiles", [{}])[0].get("packages")),
)
for device_id, expected_profile, description in (
    ("1ccc", "nvidia-dkms-580xx", "Pascal mobile ID missing from nvidia-580.ids"),
    ("1676", "nvidia-dkms-580xx", "Maxwell mobile ID missing from nvidia-580.ids"),
    ("0fc1", "nouveau", "Kepler ID missing from nouveau.ids"),
    ("05f1", "nouveau", "older GeForce ID missing from nouveau.ids"),
):
    case = nvidia_case(device_id, name="NVIDIA GPU")
    result, _ = run_cli(["plan", "--autoconfigure", "--class", "03", "--vendor", "10de", "--json"], case)
    plan = json.loads(result.stdout) if result.returncode == 0 else {}
    check(
        f"NVIDIA generation range selects {expected_profile} for {device_id} ({description})",
        result.returncode == 0 and plan.get("selected") == [expected_profile],
        (result.returncode, result.stderr, plan.get("selected")),
    )
old_display_0380 = new_case()
add_pci(old_display_0380 / "pci", "0000:01:00.0", "0x10de", "0x0fc1", "0x038000")
result, _ = run_cli(["plan", "--autoconfigure", "--class", "03", "--vendor", "10de", "--json"], old_display_0380)
old_display_plan = json.loads(result.stdout) if result.returncode == 0 else {}
check(
    "nouveau range also covers old class-0380 display controllers instead of the open profile",
    result.returncode == 0 and old_display_plan.get("selected") == ["nouveau"],
    (result.returncode, result.stderr, old_display_plan.get("selected")),
)
nouveau_apply = nvidia_case("0fc6", kernel="linux-omarchy", name="GK107 [GeForce GTX 650]")
write_file(nouveau_apply / "root" / "etc" / "profile.d" / "keep", "")
write_file(nouveau_apply / "root" / "etc" / "environment.d" / "keep", "")
write_file(nouveau_apply / "root" / "etc" / "modprobe.d" / "keep", "")
result, _ = run_cli(["apply", "--profile", "nouveau"], nouveau_apply)
check(
    "nouveau apply writes OpenCL files and conditional Fermi/Vulkan behavior",
    result.returncode == 0
    and (nouveau_apply / "root" / "etc" / "profile.d" / "opencl.sh").read_text() == "export RUSTICL_ENABLE=nouveau\n"
    and (nouveau_apply / "root" / "etc" / "environment.d" / "30-opencl.conf").read_text() == "RUSTICL_ENABLE=nouveau\n",
    (result.returncode, result.stderr),
)
result, _ = run_cli(["remove", "--profile", "nouveau"], nouveau_apply)
check("nouveau removal cleans its OpenCL environment files", result.returncode == 0 and not (nouveau_apply / "root" / "etc" / "profile.d" / "opencl.sh").exists())

prime_hook_case = nvidia_case("1f08", chassis="10", name="TU106 [GeForce RTX 2060]")
write_file(prime_hook_case / "root" / "etc" / "mkinitcpio.conf.d" / "omarchy_hooks.conf", "# Omarchy hooks\n")
write_file(prime_hook_case / "root" / "etc" / "modprobe.d" / "keep", "")
service_queue = prime_hook_case / "services"
write_file(service_queue, "")
result, _ = run_cli(["apply", "--profile", "nvidia-open-dkms.prime"], prime_hook_case, {"OMARCHY_SERVICE_QUEUE_FILE": str(service_queue)})
check(
    "NVIDIA prime hook preserves Omarchy kms hook, writes Turing modprobe, queues switcheroo only",
    result.returncode == 0
    and not (prime_hook_case / "root" / "etc" / "mkinitcpio.conf.d" / "10-chwd-kms.conf").exists()
    and "NVreg_DynamicPowerManagement=0x02" in (prime_hook_case / "root" / "etc" / "modprobe.d" / "chwd-nvidia.conf").read_text()
    and service_queue.read_text().splitlines() == ["switcheroo-control.service"]
    and "nvidia-powerd.service" not in service_queue.read_text(),
    (result.returncode, result.stderr, service_queue.read_text()),
)
result, _ = run_cli(["remove", "--profile", "nvidia-open-dkms.prime"], prime_hook_case, {"OMARCHY_SERVICE_QUEUE_FILE": str(service_queue)})
check("NVIDIA prime removal removes its modprobe drop-in", result.returncode == 0 and not (prime_hook_case / "root" / "etc" / "modprobe.d" / "chwd-nvidia.conf").exists())

amd_case = new_case()
add_pci(amd_case / "pci", "0000:03:00.0", "0x1002", "0x744c", "0x030000")
result, _ = run_cli(["plan", "--profile", "amd", "--json"], amd_case)
amd_plan = json.loads(result.stdout) if result.returncode == 0 else {}
check("amd profile plans Vulkan/VAAPI/firmware plus OpenCL without NVIDIA", result.returncode == 0 and "vulkan-radeon" in amd_plan["profiles"][0]["packages"] and "opencl-mesa" in amd_plan["profiles"][0]["packages"] and "lib32-opencl-mesa" in amd_plan["profiles"][0]["packages"], amd_plan)
add_pci(amd_case / "pci", "0000:01:00.0", "0x10de", "0x2684", "0x030000")
result, _ = run_cli(["plan", "--profile", "amd", "--json"], amd_case)
amd_nv_plan = json.loads(result.stdout) if result.returncode == 0 else {}
check("amd + NVIDIA omits OpenCL packages like chwd", result.returncode == 0 and "opencl-mesa" not in amd_nv_plan["profiles"][0]["packages"], amd_nv_plan)

# Non-multilib behavior and omit-lib32 policy remain separate.
base_no_multi, cond_no_multi, all_no_multi = script_mod.compute_packages(
    profiles_by_name["intel"],
    TransactionOptions(ids_dir=IDS_DIR, pacman_conf=NOMULTILIB_CONF, hook_root=str(TMP / "root-b")),
)
check(
    "non-multilib strips lib32 packages from base and conditional plans",
    "lib32-mesa" not in base_no_multi
    and "lib32-opencl-mesa" not in cond_no_multi
    and "opencl-mesa" in cond_no_multi,
    (base_no_multi, cond_no_multi),
)
omit_options = TransactionOptions(ids_dir=IDS_DIR, pacman_conf=MULTILIB_CONF, hook_root=str(TMP / "root-c"), omit_lib32=True)
omit_plan = plan_profile(profiles_by_name["nvidia-open-dkms"], omit_options)
check("omit_lib32 drops all lib32 packages from a plan without changing profile data", not any(p.startswith("lib32-") for p in omit_plan["packages"]) and any(p.startswith("lib32-") for p in profiles_by_name["nvidia-open-dkms"].packages.split()), omit_plan["packages"])

# ---------------------------------------------------------------------------
# 8. Regression checks: NVIDIA --force reinstall, stale kernel-modules-hook
#    trees, non-/ --pmroot backend/hook/service isolation, and offline mirrors.
# ---------------------------------------------------------------------------

# 8a. -i nvidia-open-dkms --force recreates Omarchy's early-KMS drop-ins in
# pre_install so reinstall never rebuilds the initramfs without NVIDIA modules,
# while custom user nvidia.conf stays untouched via omarchy-nvidia.conf.
reinstall_case = nvidia_case("2684", kernel="linux-omarchy", name="AD102 [GeForce RTX 4090]")
write_file(reinstall_case / "root" / "etc" / "mkinitcpio.conf.d" / "omarchy_hooks.conf", "# Omarchy hooks\n")
r_first, _ = run_cli(
    ["-i", "nvidia-open-dkms", "--root", str(reinstall_case / "root"), "--state-root", str(reinstall_case / "state")],
    reinstall_case,
)
check(
    "first -i nvidia-open-dkms writes Omarchy early-KMS modprobe and mkinitcpio drop-ins",
    r_first.returncode == 0
    and (reinstall_case / "root" / "etc" / "modprobe.d" / "nvidia.conf").read_text().strip() == "options nvidia_drm modeset=1"
    and (reinstall_case / "root" / "etc" / "mkinitcpio.conf.d" / "nvidia.conf").read_text().strip() == "MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)",
    (r_first.returncode, r_first.stderr),
)
r_force, _ = run_cli(
    ["-i", "nvidia-open-dkms", "--force", "--root", str(reinstall_case / "root"), "--state-root", str(reinstall_case / "state")],
    reinstall_case,
    {"PACMAN_INSTALLED": "nvidia-utils egl-wayland opencl-nvidia libva-nvidia-driver vulkan-icd-loader nvidia-settings linux-omarchy-nvidia-open"},
)
check(
    "-i nvidia-open-dkms --force preserves early-KMS NVIDIA modules across remove+reinstall",
    r_force.returncode == 0
    and (reinstall_case / "root" / "etc" / "modprobe.d" / "nvidia.conf").read_text().strip() == "options nvidia_drm modeset=1"
    and (reinstall_case / "root" / "etc" / "mkinitcpio.conf.d" / "nvidia.conf").read_text().strip() == "MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)",
    (r_force.returncode, r_force.stderr),
)
custom_reinstall_case = nvidia_case("2684", kernel="linux-omarchy", name="AD102 [GeForce RTX 4090]")
write_file(custom_reinstall_case / "root" / "etc" / "mkinitcpio.conf.d" / "nvidia.conf", "MODULES+=(nvidia custom_mod)\n")
write_file(custom_reinstall_case / "root" / "etc" / "modprobe.d" / "nvidia.conf", "options nvidia_drm modeset=1 fbdev=1\n")
r_custom_1, _ = run_cli(
    ["-i", "nvidia-open-dkms", "--root", str(custom_reinstall_case / "root"), "--state-root", str(custom_reinstall_case / "state")],
    custom_reinstall_case,
)
r_custom_2, _ = run_cli(
    ["-i", "nvidia-open-dkms", "--force", "--root", str(custom_reinstall_case / "root"), "--state-root", str(custom_reinstall_case / "state")],
    custom_reinstall_case,
    {"PACMAN_INSTALLED": "nvidia-utils linux-omarchy-nvidia-open"},
)
check(
    "-i nvidia-open-dkms --force keeps user nvidia.conf untouched and recreates omarchy-nvidia.conf",
    r_custom_1.returncode == 0
    and r_custom_2.returncode == 0
    and (custom_reinstall_case / "root" / "etc" / "mkinitcpio.conf.d" / "nvidia.conf").read_text().strip() == "MODULES+=(nvidia custom_mod)"
    and (custom_reinstall_case / "root" / "etc" / "mkinitcpio.conf.d" / "omarchy-nvidia.conf").read_text().strip() == "MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)"
    and (custom_reinstall_case / "root" / "etc" / "modprobe.d" / "nvidia.conf").read_text().strip() == "options nvidia_drm modeset=1 fbdev=1"
    and (custom_reinstall_case / "root" / "etc" / "modprobe.d" / "omarchy-nvidia.conf").read_text().strip() == "options nvidia_drm modeset=1",
    (r_custom_1.returncode, r_custom_2.returncode, r_custom_2.stderr),
)

# 8b. Stale kernel-modules-hook linux-lts tree after switching to linux-omarchy
# must not force unsigned nvidia-580xx-dkms on Secure Boot or queue nvidia-open-lts.
stale_580_case = nvidia_case("1b80", kernel=None, name="GP104 [GeForce GTX 1080]")
write_file(stale_580_case / "modules" / "6.12.0-lts" / "pkgbase", "linux-lts\n")
write_file(stale_580_case / "modules" / "6.19.0-omarchy" / "pkgbase", "linux-omarchy\n")
r_stale_580, _ = run_cli(
    ["plan", "--profile", "nvidia-dkms-580xx", "--json"],
    stale_580_case,
    {"INSTALLED_PKGS": " linux-omarchy "},
)
stale_580_pkgs = json.loads(r_stale_580.stdout)["profiles"][0]["packages"] if r_stale_580.returncode == 0 else []
check(
    "NVIDIA 580 ignores stale kernel-modules-hook linux-lts tree when only linux-omarchy is installed",
    r_stale_580.returncode == 0
    and "linux-omarchy-nvidia-580xx" in stale_580_pkgs
    and "nvidia-580xx-dkms" not in stale_580_pkgs,
    (r_stale_580.returncode, r_stale_580.stderr, stale_580_pkgs),
)
r_both_580, _ = run_cli(
    ["plan", "--profile", "nvidia-dkms-580xx", "--json"],
    stale_580_case,
    {"INSTALLED_PKGS": " linux-omarchy linux-lts "},
)
both_580_pkgs = json.loads(r_both_580.stdout)["profiles"][0]["packages"] if r_both_580.returncode == 0 else []
check(
    "NVIDIA 580 still selects DKMS when both linux-omarchy and linux-lts are actually installed",
    r_both_580.returncode == 0
    and "nvidia-580xx-dkms" in both_580_pkgs
    and "linux-omarchy-nvidia-580xx" not in both_580_pkgs,
    (r_both_580.returncode, r_both_580.stderr, both_580_pkgs),
)
stale_open_case = nvidia_case("2684", kernel=None, name="AD102 [GeForce RTX 4090]")
write_file(stale_open_case / "modules" / "6.12.0-lts" / "pkgbase", "linux-lts\n")
write_file(stale_open_case / "modules" / "6.19.0-omarchy" / "pkgbase", "linux-omarchy\n")
r_stale_open, _ = run_cli(
    ["plan", "--profile", "nvidia-open-dkms", "--json"],
    stale_open_case,
    {"INSTALLED_PKGS": " linux-omarchy "},
)
stale_open_pkgs = json.loads(r_stale_open.stdout)["profiles"][0]["packages"] if r_stale_open.returncode == 0 else []
check(
    "NVIDIA open ignores stale kernel-modules-hook linux-lts tree when only linux-omarchy is installed",
    r_stale_open.returncode == 0
    and "linux-omarchy-nvidia-open" in stale_open_pkgs
    and "nvidia-open-lts" not in stale_open_pkgs,
    (r_stale_open.returncode, r_stale_open.stderr, stale_open_pkgs),
)

# 8c. Subcommands with non-/ --pmroot automatically switch from omarchy backend
# to raw pacman -r <target> so host packages are never touched.
def read_hook_log(case_dir):
    log_path = case_dir / "hook.log"
    return log_path.read_text() if log_path.exists() else ""


subcmd_pmroot = new_case()
add_usb(subcmd_pmroot / "usb", "1-1", "27c6", "5840", "00")
target_subroot = subcmd_pmroot / "target"
write_file(target_subroot / "etc" / "pam.d" / "sudo", "#%PAM-1.0\nauth include system-auth\n")
r_sub_i, _ = run_cli(
    ["install", "--profile", "fprint", "--pmroot", str(target_subroot)],
    subcmd_pmroot,
)
log_sub_i = read_hook_log(subcmd_pmroot)
pac_sub_i = (subcmd_pmroot / "pacman.log").read_text() if (subcmd_pmroot / "pacman.log").exists() else ""
check(
    "subcommand install --pmroot switches to pacman -r <target> and never calls host omarchy-pkg-add",
    r_sub_i.returncode == 0
    and "add " not in log_sub_i
    and f"-r {target_subroot}" in pac_sub_i
    and "fprintd" in pac_sub_i
    and "chwd-fprintd" in (target_subroot / "etc" / "pam.d" / "sudo").read_text(),
    (r_sub_i.returncode, r_sub_i.stderr, log_sub_i, pac_sub_i),
)
r_sub_r, _ = run_cli(
    ["remove", "--profile", "fprint", "--pmroot", str(target_subroot)],
    subcmd_pmroot,
    {"PACMAN_TARGET_INSTALLED": "fprintd"},
)
log_sub_r = read_hook_log(subcmd_pmroot)
pac_sub_r = (subcmd_pmroot / "pacman.log").read_text() if (subcmd_pmroot / "pacman.log").exists() else ""
check(
    "subcommand remove --pmroot removes packages from target via pacman -r and never calls host omarchy-pkg-drop",
    r_sub_r.returncode == 0
    and "drop " not in log_sub_r
    and f"-r {target_subroot}" in pac_sub_r
    and "-Rdd fprintd" in pac_sub_r
    and "chwd-fprintd" not in (target_subroot / "etc" / "pam.d" / "sudo").read_text(),
    (r_sub_r.returncode, r_sub_r.stderr, log_sub_r, pac_sub_r),
)

# 8d. Target hooks for virtualbox (VMSVGA 15ad:0405 in oracle), macbook-t2,
# qemu and intel-lpmd operate on --pmroot without changing the running host.
vbox_target_case = new_case()
add_pci(vbox_target_case / "pci", "0000:00:02.0", "0x15ad", "0x0405", "0x030000")
vbox_target = vbox_target_case / "target"
vbox_target.mkdir(parents=True, exist_ok=True)
r_vbox_t, _ = run_cli(
    ["-i", "virtualbox", "--pmroot", str(vbox_target)],
    vbox_target_case,
    {"OMARCHY_ENVIRONMENT_TYPE": "oracle"},
)
log_vbox_t = read_hook_log(vbox_target_case)
check(
    "-i virtualbox --pmroot enables vboxservice.service on target via systemctl --root without --now",
    r_vbox_t.returncode == 0
    and f"systemctl --root={vbox_target} enable vboxservice.service" in log_vbox_t
    and "systemctl enable --now" not in log_vbox_t,
    (r_vbox_t.returncode, r_vbox_t.stderr, log_vbox_t),
)

t2_target_case = new_case()
add_pci(t2_target_case / "pci", "0000:00:01.0", "0x106b", "0x1801", "0x000000")
t2_target = t2_target_case / "target"
write_file(t2_target / "usr" / "bin" / "omarchy-boot-rebuild", "#!/bin/bash\nexit 0\n")
os.chmod(t2_target / "usr" / "bin" / "omarchy-boot-rebuild", 0o755)
# Use real bin/omarchy-boot-cmdline (ahead of stub) so we verify actual target
# drop-in file writes and zero host modifications.
real_cmdline_dir = t2_target_case / "real-cmdline-bin"
real_cmdline_dir.mkdir(parents=True, exist_ok=True)
os.symlink(ROOT / "bin" / "omarchy-boot-cmdline", real_cmdline_dir / "omarchy-boot-cmdline")
os.symlink(ROOT / "bin" / "omarchy-boot-backend", real_cmdline_dir / "omarchy-boot-backend")
os.symlink(ROOT / "bin" / "omarchy-cmd-present", real_cmdline_dir / "omarchy-cmd-present")
os.symlink(ROOT / "bin" / "omarchy-hw-aarch64-apple", real_cmdline_dir / "omarchy-hw-aarch64-apple")
os.symlink(ROOT / "bin" / "omarchy-hw-platform", real_cmdline_dir / "omarchy-hw-platform")
t2_path = f"{real_cmdline_dir}:{STUB}:{ROOT / 'bin'}:{os.environ.get('PATH', '')}"
r_t2_t, _ = run_cli(
    ["-i", "macbook-t2", "--pmroot", str(t2_target)],
    t2_target_case,
    {"PATH": t2_path},
)
log_t2_t = read_hook_log(t2_target_case)
check(
    "-i macbook-t2 --pmroot writes target boot cmdline and uses arch-chroot for boot rebuild without touching host",
    r_t2_t.returncode == 0
    and (t2_target / "etc" / "limine-entry-tool.d" / "chwd-t2.conf").is_file()
    and "intel_iommu=on iommu=pt pcie_ports=compat" in (t2_target / "etc" / "limine-entry-tool.d" / "chwd-t2.conf").read_text()
    and f"arch-chroot {t2_target} omarchy-boot-rebuild" in log_t2_t
    and "boot-rebuild " not in log_t2_t
    and "boot-cmdline " not in log_t2_t,
    (r_t2_t.returncode, r_t2_t.stderr, log_t2_t),
)

qemu_target_case = new_case()
add_pci(qemu_target_case / "pci", "0000:00:02.0", "0x1af4", "0x1050", "0x038000")
qemu_target = qemu_target_case / "target"
qemu_target.mkdir(parents=True, exist_ok=True)
r_qemu_t, _ = run_cli(
    ["-i", "qemu", "--pmroot", str(qemu_target)],
    qemu_target_case,
    {"OMARCHY_ENVIRONMENT_TYPE": "kvm"},
)
log_qemu_t = read_hook_log(qemu_target_case)
check(
    "-i qemu --pmroot writes target mkinitcpio drop-in and never runs host omarchy-boot-rebuild",
    r_qemu_t.returncode == 0
    and (qemu_target / "etc" / "mkinitcpio.conf.d" / "10-chwd-qemu.conf").is_file()
    and "boot-rebuild " not in log_qemu_t
    and "mkinitcpio " not in log_qemu_t,
    (r_qemu_t.returncode, r_qemu_t.stderr, log_qemu_t),
)

lpmd_target_case = new_case()
add_pci(lpmd_target_case / "pci", "0000:00:00.0", "0x8086", "0x7d00", "0x060000")
write_file(lpmd_target_case / "dmi" / "chassis_type", "10\n")
write_file(lpmd_target_case / "cpuinfo", "vendor_id\t: GenuineIntel\ncpu family\t: 6\nmodel\t\t: 170\n")
write_file(lpmd_target_case / "atom", "8-15\n")
lpmd_target = lpmd_target_case / "target"
lpmd_target.mkdir(parents=True, exist_ok=True)
r_lpmd_t, _ = run_cli(
    ["-i", "intel-lpmd", "--pmroot", str(lpmd_target)],
    lpmd_target_case,
)
log_lpmd_t = read_hook_log(lpmd_target_case)
check(
    "-i intel-lpmd --pmroot enables intel_lpmd.service on target via systemctl --root without --now",
    r_lpmd_t.returncode == 0
    and f"systemctl --root={lpmd_target} enable intel_lpmd.service" in log_lpmd_t
    and "systemctl enable --now" not in log_lpmd_t,
    (r_lpmd_t.returncode, r_lpmd_t.stderr, log_lpmd_t),
)

# 8e. [offline]-only ISO pacman.conf filters out packages absent from the
# offline mirror (e.g. nvidia-settings, virtualbox-guest-utils) cleanly.
offline_conf = TMP / "pacman-offline.conf"
write_file(offline_conf, "[options]\nArchitecture = auto\n[offline]\nSigLevel = Never\nServer = file:///var/cache/omarchy/mirror/offline\n")
offline_nv_case = nvidia_case("2684", kernel="linux-omarchy", name="AD102 [GeForce RTX 4090]")
r_offline_nv, _ = run_cli(
    ["plan", "--profile", "nvidia-open-dkms", "--pacman-conf", str(offline_conf), "--omit-lib32", "--json"],
    offline_nv_case,
    {
        "PACMAN_OFFLINE_PKGS": "nvidia-utils egl-wayland opencl-nvidia libva-nvidia-driver vulkan-icd-loader linux-omarchy-nvidia-open",
    },
)
offline_nv_pkgs = json.loads(r_offline_nv.stdout)["profiles"][0]["packages"] if r_offline_nv.returncode == 0 else []
check(
    "offline-only pacman.conf skips nvidia-settings absent from the ISO offline mirror",
    r_offline_nv.returncode == 0
    and "linux-omarchy-nvidia-open" in offline_nv_pkgs
    and "nvidia-utils" in offline_nv_pkgs
    and "nvidia-settings" not in offline_nv_pkgs,
    (r_offline_nv.returncode, r_offline_nv.stderr, offline_nv_pkgs),
)
offline_vbox_case = new_case()
add_pci(offline_vbox_case / "pci", "0000:00:02.0", "0x15ad", "0x0405", "0x030000")
r_offline_vbox, _ = run_cli(
    ["apply", "--profile", "virtualbox", "--pacman-conf", str(offline_conf)],
    offline_vbox_case,
    {
        "OMARCHY_ENVIRONMENT_TYPE": "oracle",
        "PACMAN_OFFLINE_PKGS": "mesa vulkan-swrast",
    },
)
log_offline_vbox = read_hook_log(offline_vbox_case)
check(
    "offline-only pacman.conf skips missing virtualbox-guest-utils and does not enable vboxservice",
    r_offline_vbox.returncode == 0
    and "add " not in log_offline_vbox
    and "vboxservice.service" not in log_offline_vbox,
    (r_offline_vbox.returncode, r_offline_vbox.stderr, log_offline_vbox),
)

print("ok - chwd profile engine parity assertions complete")
PY
then
  fail "chwd profile engine parity tests" "see the failed assertion above"
fi
pass "chwd profile engine parity unit and CLI tests"
