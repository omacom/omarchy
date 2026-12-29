#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Integration tests for the ported chwd GPU/VM/fallback profiles in Omarchy's
# hardware leaves: install/hardware/nvidia.sh, amd/gpu.sh, vm-gpu.sh,
# gpu-fallback.sh, and package-list coverage.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

if ! python3 - "$ROOT" "$test_tmp" <<'PY'
import itertools
import json
import os
import subprocess
import sys
from pathlib import Path

ROOT = Path(sys.argv[1])
TMP = Path(sys.argv[2])
sys.path.insert(0, str(ROOT / "install" / "helpers"))

from chwd_profile_engine.profile import parse_profiles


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


def add_pci(root, bdf, vendor, device, class_id):
    base = Path(root) / bdf
    base.mkdir(parents=True, exist_ok=True)
    write_file(base / "vendor", vendor + "\n")
    write_file(base / "device", device + "\n")
    write_file(base / "class", class_id + "\n")


# Shared fixture and stub commands. The real omarchy-pkg-add enqueues packages
# when OMARCHY_PKG_DEFER=1 and OMARCHY_PKG_QUEUE_FILE is set.
stub = TMP / "bin"
stub.mkdir()
write_file(
    stub / "omarchy-hw-vm",
    "#!/bin/bash\n[[ ${IS_VM:-0} == 1 ]]\n",
    executable=True,
)
write_file(
    stub / "omarchy-hw-aarch64-n1x",
    "#!/bin/bash\n[[ ${IS_N1X:-0} == 1 ]]\n",
    executable=True,
)
write_file(
    stub / "omarchy-battery-present",
    "#!/bin/bash\n[[ ${BATTERY_PRESENT:-0} == 1 ]]\n",
    executable=True,
)
write_file(
    stub / "uname",
    '#!/bin/bash\nif [[ ${1:-} == -m && ${FAKE_ARCH:-x86_64} != x86_64 ]]; then echo "$FAKE_ARCH"; exit 0; fi\nexec /usr/bin/uname "$@"\n',
    executable=True,
)
write_file(
    stub / "omarchy-boot-rebuild",
    "#!/bin/bash\nexit 0\n",
    executable=True,
)
write_file(
    stub / "omarchy-boot-cmdline",
    "#!/bin/bash\nexit 0\n",
    executable=True,
)
write_file(
    stub / "systemctl",
    "#!/bin/bash\nexit 0\n",
    executable=True,
)
write_file(
    stub / "omarchy-pkg-present",
    """#!/bin/bash
for pkg in "$@"; do
  [[ ${INSTALLED_PKGS:-} == *" $pkg "* ]] || exit 1
done
exit 0
""",
    executable=True,
)
write_file(
    stub / "pacman",
    """#!/bin/bash
printf 'pacman %s\\n' "$*" >>"${PACMAN_LOG:-/dev/null}"
if [[ " $* " == *" -Qi "* ]]; then
  pkg=${!#}
  if [[ " ${FAKE_INSTALLED:-} " == *" $pkg "* ]]; then
    printf 'Name            : %s\\nVersion         : 1\\n' "$pkg"
    exit 0
  fi
  exit 1
fi
exit 0
""",
    executable=True,
)

MULTILIB_CONF = TMP / "pacman.conf"
write_file(MULTILIB_CONF, "[options]\n[multilib]\n")
NOMULTILIB_CONF = TMP / "pacman-no-multilib.conf"
write_file(NOMULTILIB_CONF, "[options]\n")
NO_IDS = TMP / "no-ids"
NO_CPUINFO = TMP / "no-cpuinfo"
NO_ATOM = TMP / "no-atom"
NO_AMDGPU = TMP / "no-amdgpu"
NO_MODULES = TMP / "no-modules"

COUNTER = itertools.count()


def new_case(name):
    case = TMP / f"{next(COUNTER)}-{name}"
    for sub in ("pci", "dmi", "root", "state", "acpi"):
        (case / sub).mkdir(parents=True, exist_ok=True)
    (case / "root" / "etc" / "mkinitcpio.conf.d").mkdir(parents=True, exist_ok=True)
    write_file(case / "root" / "etc" / "mkinitcpio.conf.d" / "omarchy_hooks.conf", "# test Omarchy hooks\n")
    write_file(case / "root" / "etc" / "profile.d" / "keep", "")
    write_file(case / "root" / "etc" / "environment.d" / "keep", "")
    write_file(case / "root" / "etc" / "modprobe.d" / "keep", "")
    return case


def base_env(case, extra=None, reset_queues=True):
    env = os.environ.copy()
    env.update(
        {
            "PATH": f"{stub}:{ROOT / 'bin'}:{env['PATH']}",
            "OMARCHY_PATH": str(ROOT),
            "OMARCHY_INSTALL": str(ROOT / "install"),
            "OMARCHY_PCI_DEVICES_PATH": str(case / "pci"),
            "OMARCHY_PCI_IDS_PATH": str(case / "pci.ids") if (case / "pci.ids").exists() else str(NO_IDS),
            "OMARCHY_DMI_PATH": str(case / "dmi"),
            "OMARCHY_PROC_CPUINFO": str(NO_CPUINFO),
            "OMARCHY_CPU_ATOM_CPUS": str(NO_ATOM),
            "OMARCHY_AMDGPU_DRIVERS_PATH": str(NO_AMDGPU),
            "OMARCHY_KERNEL_MODULES_DIR": str(case / "modules") if (case / "modules").exists() else str(NO_MODULES),
            "OMARCHY_ENVIRONMENT_TYPE": "none",
            "OMARCHY_ACPI_DEVICES": str(case / "acpi"),
            "OMARCHY_PACMAN_CONF": str(MULTILIB_CONF),
            "OMARCHY_PROFILE_ROOT": str(case / "root"),
            "OMARCHY_PROFILE_STATE_ROOT": str(case / "state"),
            "OMARCHY_PROFILE_ENGINE_ALLOW_NONROOT": "1",
            "OMARCHY_PKG_DEFER": "1",
            "OMARCHY_PKG_QUEUE_FILE": str(case / "queue"),
            "OMARCHY_SERVICE_QUEUE_FILE": str(case / "services"),
            "IS_VM": "0",
            "IS_N1X": "0",
            "BATTERY_PRESENT": "0",
            "FAKE_ARCH": "x86_64",
        }
    )
    if extra:
        env.update({key: str(value) for key, value in extra.items()})
    if reset_queues:
        write_file(case / "queue", "")
        write_file(case / "services", "")
    return env


def run_leaf(leaf, case, extra=None, reset_queues=True):
    env = base_env(case, extra, reset_queues)
    result = subprocess.run(
        ["bash", "-e", "-c", 'source "$1"', "bash", str(ROOT / leaf)],
        env=env,
        capture_output=True,
        text=True,
        check=False,
    )
    queue = case / "queue"
    services = case / "services"
    return result, queue.read_text().splitlines(), services.read_text().splitlines()


def add_nvidia(case, device, name, vendor="0x10de", class_id="0x030000", bdf="0000:01:00.0"):
    add_pci(case / "pci", bdf, vendor, "0x" + device, class_id)
    lines = [f"10de  NVIDIA Corporation", f"\t{device}  {name}"]
    if (case / "pci.ids").exists():
        lines = (case / "pci.ids").read_text().splitlines() + lines[1:]
    write_file(case / "pci.ids", "\n".join(lines) + "\n")


def add_modules(case, *pkgbases):
    for index, pkgbase in enumerate(pkgbases):
        write_file(case / "modules" / f"6.{index}" / "pkgbase", pkgbase + "\n")


def state_text(case):
    files = list((case / "state").rglob("profiles.toml"))
    return "\n".join(path.read_text() for path in files)


# ---------------------------------------------------------------------------
# NVIDIA hardware leaf
# ---------------------------------------------------------------------------

n1x = new_case("n1x")
result, queue, services = run_leaf("install/hardware/nvidia.sh", n1x, {"IS_N1X": "1"})
check("nvidia.sh keeps N1x ownership", result.returncode == 0 and "N1x" in result.stdout and queue == [] and state_text(n1x) == "", (result.returncode, result.stdout, result.stderr, queue))

no_nvidia = new_case("no-nvidia")
add_pci(no_nvidia / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
result, queue, services = run_leaf("install/hardware/nvidia.sh", no_nvidia)
check("nvidia.sh is a no-op without an NVIDIA display device", result.returncode == 0 and queue == [] and state_text(no_nvidia) == "", (result.returncode, result.stdout, result.stderr, queue))

gsp = new_case("nvidia-gsp")
add_nvidia(gsp, "2684", "AD102 [GeForce RTX 4090]")
add_modules(gsp, "linux-omarchy")
result, queue, services = run_leaf("install/hardware/nvidia.sh", gsp)
expected_gsp = [
    "nvidia-utils",
    "egl-wayland",
    "opencl-nvidia",
    "libva-nvidia-driver",
    "vulkan-icd-loader",
    "nvidia-settings",
    "linux-omarchy-nvidia-open",
    "nvidia-container-toolkit",
]
check("nvidia.sh GSP desktop applies the open profile and Omarchy conventions", result.returncode == 0 and queue == expected_gsp and services == [] and not any(p.startswith("lib32-") for p in queue), (result.returncode, result.stderr, queue, services))
check(
    "nvidia.sh writes modprobe/mkinitcpio early KMS and avoids chwd's kms-removal drop-in on Omarchy",
    (gsp / "root" / "etc" / "modprobe.d" / "nvidia.conf").read_text() == "options nvidia_drm modeset=1\n"
    and (gsp / "root" / "etc" / "mkinitcpio.conf.d" / "nvidia.conf").read_text() == "MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)\n"
    and not (gsp / "root" / "etc" / "mkinitcpio.conf.d" / "10-chwd-kms.conf").exists()
    and "nvidia-open-dkms" in state_text(gsp),
    ((gsp / "root" / "etc").rglob("*"), state_text(gsp)),
)

prime = new_case("nvidia-prime")
add_nvidia(prime, "2684", "AD102 [GeForce RTX 4090]")
add_modules(prime, "linux-omarchy")
write_file(prime / "dmi" / "chassis_type", "10\n")
write_file(prime / "dmi" / "product_name", "Test Laptop\n")
write_file(prime / "dmi" / "board_name", "Board\n")
(prime / "acpi" / "NVDA0820:00").mkdir()
result, queue, services = run_leaf("install/hardware/nvidia.sh", prime, {"BATTERY_PRESENT": "1"})
check(
    "nvidia.sh laptop applies .prime, adds nvidia-prime and queues Omarchy powerd/switcheroo services",
    result.returncode == 0
    and "nvidia-prime" in queue
    and "switcheroo-control" in queue
    and "linux-omarchy-nvidia-open" in queue
    and "nvidia-container-toolkit" in queue
    and not any(p.startswith("lib32-") for p in queue)
    and services == ["switcheroo-control.service", "nvidia-powerd.service"]
    and "nvidia-open-dkms.prime" in state_text(prime),
    (result.returncode, result.stderr, queue, services, state_text(prime)),
)

# Rerunning the NVIDIA leaf is idempotent and keeps the same plan.
result2, queue2, services2 = run_leaf("install/hardware/nvidia.sh", prime, {"BATTERY_PRESENT": "1"})
check("nvidia.sh rerun keeps the same plan and state", result2.returncode == 0 and queue2 == queue and services2 == services and "nvidia-open-dkms.prime" in state_text(prime), (result2.returncode, result2.stderr, queue2, services2))

aarch64_open = new_case("nvidia-aarch64-gb10")
add_nvidia(aarch64_open, "2684", "AD102 [GeForce RTX 4090]")
add_modules(aarch64_open, "linux-omarchy")
result, queue, services = run_leaf(
    "install/hardware/nvidia.sh",
    aarch64_open,
    {"FAKE_ARCH": "aarch64", "OMARCHY_PACMAN_CONF": NOMULTILIB_CONF},
)
check(
    "nvidia.sh aarch64 skips x86-only nvidia-settings/nvidia-prime and keeps the prebuilt module",
    result.returncode == 0
    and "linux-omarchy-nvidia-open" in queue
    and "nvidia-container-toolkit" in queue
    and "nvidia-settings" not in queue
    and "nvidia-prime" not in queue
    and not any(p.startswith("lib32-") for p in queue)
    and "nvidia-open-dkms" in state_text(aarch64_open),
    (result.returncode, result.stderr, queue, services, state_text(aarch64_open)),
)

aarch64_prime = new_case("nvidia-aarch64-prime")
add_nvidia(aarch64_prime, "2684", "AD102 [GeForce RTX 4090]")
add_modules(aarch64_prime, "linux-omarchy")
write_file(aarch64_prime / "dmi" / "chassis_type", "10\n")
write_file(aarch64_prime / "dmi" / "product_name", "Test Laptop\n")
write_file(aarch64_prime / "dmi" / "board_name", "Board\n")
result, queue, services = run_leaf(
    "install/hardware/nvidia.sh",
    aarch64_prime,
    {"FAKE_ARCH": "aarch64", "OMARCHY_PACMAN_CONF": NOMULTILIB_CONF},
)
check(
    "nvidia.sh aarch64 .prime skips nvidia-prime/nvidia-settings but keeps switcheroo-control",
    result.returncode == 0
    and "nvidia-open-dkms.prime" in state_text(aarch64_prime)
    and "switcheroo-control" in queue
    and "nvidia-prime" not in queue
    and "nvidia-settings" not in queue
    and "linux-omarchy-nvidia-open" in queue
    and services == ["switcheroo-control.service"],
    (result.returncode, result.stderr, queue, services, state_text(aarch64_prime)),
)

v580 = new_case("nvidia-580")
add_nvidia(v580, "1b80", "GP104 [GeForce GTX 1080]")
add_modules(v580, "linux-omarchy")
write_file(v580 / "dmi" / "chassis_type", "10\n")
write_file(v580 / "dmi" / "product_name", "Test Laptop\n")
write_file(v580 / "dmi" / "board_name", "Board\n")
result, queue, services = run_leaf("install/hardware/nvidia.sh", v580)
expected_580 = [
    "nvidia-580xx-utils",
    "opencl-nvidia-580xx",
    "libva-nvidia-driver",
    "vulkan-icd-loader",
    "switcheroo-control",
    "nvidia-settings",
    "nvidia-prime",
    "linux-omarchy-nvidia-580xx",
    "nvidia-container-toolkit",
]
check("nvidia.sh 580xx laptop selects .prime with Omarchy prebuilt module", result.returncode == 0 and queue == expected_580 and services == ["switcheroo-control.service"] and not any(p.startswith("lib32-") for p in queue) and "nvidia-dkms-580xx.prime" in state_text(v580), (result.returncode, result.stderr, queue, services, state_text(v580)))

for kernel, expected_module in (
    ("linux", "nvidia-open"),
    ("linux-lts", "nvidia-open-lts"),
    ("linux-omarchy-eevdf", "linux-omarchy-eevdf-nvidia-open"),
    ("linux-omarchy-muqss", "linux-omarchy-muqss-nvidia-open"),
    ("linux-omarchy-bore", "nvidia-open-dkms"),
):
    case = new_case(f"nvidia-kernel-{kernel}")
    add_nvidia(case, "2684", "AD102 [GeForce RTX 4090]")
    add_modules(case, kernel)
    result, queue, services = run_leaf("install/hardware/nvidia.sh", case)
    check(f"nvidia.sh maps {kernel} to {expected_module}", result.returncode == 0 and expected_module in queue and "nvidia-container-toolkit" in queue, (result.returncode, result.stderr, queue))

multi_kernel_open = new_case("nvidia-multi-kernel-open")
add_nvidia(multi_kernel_open, "2684", "AD102 [GeForce RTX 4090]")
add_modules(multi_kernel_open, "linux-omarchy", "linux-omarchy-bore")
result, queue, services = run_leaf("install/hardware/nvidia.sh", multi_kernel_open)
check(
    "nvidia.sh keeps the signed linux-omarchy prebuilt module when an unsupported kernel is also installed",
    result.returncode == 0
    and "linux-omarchy-nvidia-open" in queue
    and "nvidia-open-dkms" not in queue,
    (result.returncode, result.stderr, queue),
)

multi_kernel_580 = new_case("nvidia-multi-kernel-580")
add_nvidia(multi_kernel_580, "1b80", "GP104 [GeForce GTX 1080]")
add_modules(multi_kernel_580, "linux-omarchy", "linux-omarchy-bore")
result, queue, services = run_leaf("install/hardware/nvidia.sh", multi_kernel_580)
check(
    "nvidia.sh uses 580xx DKMS when an installed kernel has no matching 580xx prebuilt module",
    result.returncode == 0
    and "nvidia-580xx-dkms" in queue
    and "linux-omarchy-nvidia-580xx" not in queue,
    (result.returncode, result.stderr, queue),
)

lts_580 = new_case("nvidia-580-lts")
add_nvidia(lts_580, "1b80", "GP104 [GeForce GTX 1080]")
add_modules(lts_580, "linux-omarchy", "linux-lts")
result, queue, services = run_leaf("install/hardware/nvidia.sh", lts_580)
check(
    "nvidia.sh 580xx GTX 1080 with linux-omarchy + linux-lts selects nvidia-580xx-dkms",
    result.returncode == 0
    and "nvidia-580xx-dkms" in queue
    and "linux-omarchy-nvidia-580xx" not in queue
    and "nvidia-580xx-utils" in queue,
    (result.returncode, result.stderr, queue),
)

lts_open = new_case("nvidia-open-lts")
add_nvidia(lts_open, "2684", "AD102 [GeForce RTX 4090]")
add_modules(lts_open, "linux-omarchy", "linux-lts")
result, queue, services = run_leaf("install/hardware/nvidia.sh", lts_open)
check(
    "nvidia.sh open RTX 4090 with linux-omarchy + linux-lts covers both kernels with prebuilt modules",
    result.returncode == 0
    and "linux-omarchy-nvidia-open" in queue
    and "nvidia-open-lts" in queue
    and "nvidia-open-dkms" not in queue,
    (result.returncode, result.stderr, queue),
)

multi_kernel_dual = new_case("nvidia-multi-kernel-dual")
add_nvidia(multi_kernel_dual, "2684", "AD102 [GeForce RTX 4090]")
add_modules(multi_kernel_dual, "linux-omarchy-eevdf", "linux-omarchy-muqss")
result, queue, services = run_leaf("install/hardware/nvidia.sh", multi_kernel_dual)
check(
    "nvidia.sh maps every installed supported kernel to its own prebuilt module once",
    result.returncode == 0
    and queue.count("linux-omarchy-eevdf-nvidia-open") == 1
    and queue.count("linux-omarchy-muqss-nvidia-open") == 1
    and "nvidia-open-dkms" not in queue,
    (result.returncode, result.stderr, queue),
)

installed_plus_kernel = new_case("nvidia-installed-plus-supported-kernel")
add_nvidia(installed_plus_kernel, "2684", "AD102 [GeForce RTX 4090]")
add_modules(installed_plus_kernel, "linux-omarchy", "linux")
result, queue, services = run_leaf(
    "install/hardware/nvidia.sh",
    installed_plus_kernel,
    {"INSTALLED_PKGS": " linux-omarchy-nvidia-open "},
)
check(
    "nvidia.sh preserves an installed prebuilt module and also maps another supported kernel",
    result.returncode == 0
    and queue.count("linux-omarchy-nvidia-open") == 1
    and queue.count("nvidia-open") == 1
    and "nvidia-open-dkms" not in queue,
    (result.returncode, result.stderr, queue),
)

eevdf_580 = new_case("nvidia-580-eevdf")
add_nvidia(eevdf_580, "1b80", "GP104 [GeForce GTX 1080]")
add_modules(eevdf_580, "linux-omarchy-eevdf")
result, queue, services = run_leaf("install/hardware/nvidia.sh", eevdf_580, {"INSTALLED_PKGS": "linux-omarchy-eevdf-nvidia-580xx"})
check(
    "nvidia.sh GTX 1080 with installed EEVDF prebuilt module does not queue conflicting DKMS",
    result.returncode == 0
    and "linux-omarchy-eevdf-nvidia-580xx" in queue
    and "nvidia-580xx-dkms" not in queue
    and "linux-omarchy-nvidia-580xx" not in queue,
    (result.returncode, result.stderr, queue),
)
result2, queue2, services2 = run_leaf("install/hardware/nvidia.sh", eevdf_580, {"INSTALLED_PKGS": "linux-omarchy-eevdf-nvidia-580xx"})
check(
    "nvidia.sh EEVDF rerun stays idempotent and keeps the prebuilt module plan",
    result2.returncode == 0
    and queue2 == queue
    and "nvidia-580xx-dkms" not in queue2
    and "nvidia-dkms-580xx" in state_text(eevdf_580),
    (result2.returncode, result2.stderr, queue2, state_text(eevdf_580)),
)

eevdf_580_unknown_kernel = new_case("nvidia-580-eevdf-installed-unknown-kernel")
add_nvidia(eevdf_580_unknown_kernel, "1b80", "GP104 [GeForce GTX 1080]")
add_modules(eevdf_580_unknown_kernel, "linux-omarchy-bore")
result, queue, services = run_leaf(
    "install/hardware/nvidia.sh",
    eevdf_580_unknown_kernel,
    {"INSTALLED_PKGS": " linux-omarchy-eevdf-nvidia-580xx "},
)
check(
    "nvidia.sh preserves an installed prebuilt module package even alongside an unrecognized kernel",
    result.returncode == 0
    and "linux-omarchy-eevdf-nvidia-580xx" in queue
    and "nvidia-580xx-dkms" not in queue,
    (result.returncode, result.stderr, queue),
)

stock_580 = new_case("nvidia-580-stock")
add_nvidia(stock_580, "1b80", "GP104 [GeForce GTX 1080]")
add_modules(stock_580, "linux")
result, queue, services = run_leaf("install/hardware/nvidia.sh", stock_580)
check("nvidia.sh 580xx on a stock Arch kernel falls back to DKMS", result.returncode == 0 and "nvidia-580xx-dkms" in queue and "linux-omarchy-nvidia-580xx" not in queue, (result.returncode, result.stderr, queue))

missing_580_id = new_case("nvidia-580-missing-id")
add_nvidia(missing_580_id, "1ccc", "GP107BM [GeForce GTX 1050 Ti Mobile]")
add_modules(missing_580_id, "linux-omarchy")
result, queue, services = run_leaf("install/hardware/nvidia.sh", missing_580_id)
check(
    "nvidia.sh selects 580xx for Maxwell/Pascal/Volta IDs missing from chwd's ID list",
    result.returncode == 0
    and "linux-omarchy-nvidia-580xx" in queue
    and "nvidia-580xx-utils" in queue
    and "nvidia-open-dkms" not in queue
    and "nvidia-dkms-580xx" in state_text(missing_580_id),
    (result.returncode, result.stderr, queue, state_text(missing_580_id)),
)

nonx86_580 = new_case("nvidia-580-arm")
add_nvidia(nonx86_580, "1b80", "GP104 [GeForce GTX 1080]")
add_modules(nonx86_580, "linux-omarchy")
result, queue, services = run_leaf("install/hardware/nvidia.sh", nonx86_580, {"FAKE_ARCH": "aarch64"})
check("nvidia.sh keeps 580xx x86-only and reports no compatible driver on aarch64", result.returncode == 0 and "No compatible driver" in result.stdout and queue == [] and state_text(nonx86_580) == "", (result.returncode, result.stdout, result.stderr, queue))

nouveau = new_case("nvidia-nouveau")
add_nvidia(nouveau, "0fc6", "GK107 [GeForce GTX 650]")
add_modules(nouveau, "linux-omarchy")
result, queue, services = run_leaf("install/hardware/nvidia.sh", nouveau)
check(
    "nvidia.sh old GPU selects nouveau, filters lib32, adds conditional vulkan-nouveau and runs OpenCL hook",
    result.returncode == 0
    and queue == ["mesa", "linux-firmware-nvidia", "opencl-mesa", "vulkan-nouveau"]
    and services == []
    and "nvidia-container-toolkit" not in queue
    and (nouveau / "root" / "etc" / "profile.d" / "opencl.sh").read_text() == "export RUSTICL_ENABLE=nouveau\n"
    and not (nouveau / "root" / "etc" / "modprobe.d" / "nvidia.conf").exists()
    and not (nouveau / "root" / "etc" / "mkinitcpio.conf.d" / "nvidia.conf").exists()
    and "nouveau" in state_text(nouveau),
    (result.returncode, result.stderr, queue, services, state_text(nouveau)),
)

missing_nouveau_id = new_case("nvidia-nouveau-missing-id")
add_nvidia(missing_nouveau_id, "0fc1", "GK107 [GeForce GT 640]")
add_modules(missing_nouveau_id, "linux-omarchy")
result, queue, services = run_leaf("install/hardware/nvidia.sh", missing_nouveau_id)
check(
    "nvidia.sh selects nouveau for Kepler/older IDs missing from chwd's nouveau list instead of the open driver",
    result.returncode == 0
    and "mesa" in queue
    and "linux-omarchy-nvidia-open" not in queue
    and "nouveau" in state_text(missing_nouveau_id)
    and "nvidia-container-toolkit" not in queue,
    (result.returncode, result.stderr, queue, state_text(missing_nouveau_id)),
)

conflict = new_case("nvidia-conflict")
add_nvidia(conflict, "2684", "AD102 [GeForce RTX 4090]", bdf="0000:01:00.0")
add_nvidia(conflict, "1b80", "GP104 [GeForce GTX 1080]", bdf="0000:02:00.0")
add_modules(conflict, "linux-omarchy")
result, queue, services = run_leaf("install/hardware/nvidia.sh", conflict)
check(
    "nvidia.sh resolves a mixed NVIDIA system through the conflict group's common open driver",
    result.returncode == 0
    and "linux-omarchy-nvidia-open" in queue
    and not any(p.startswith("nvidia-580xx") for p in queue)
    and "nvidia-open-dkms" in state_text(conflict),
    (result.returncode, result.stderr, queue, state_text(conflict)),
)

def run_engine_remove(case, profile, extra=None):
    env = base_env(case, extra, reset_queues=False)
    return subprocess.run(
        [
            sys.executable,
            str(ROOT / "install" / "helpers" / "chwd_profile_engine" / "cli.py"),
            "remove",
            "--profile",
            profile,
            "--backend",
            "pacman",
            "--pmconfig",
            str(MULTILIB_CONF),
        ],
        env=env,
        capture_output=True,
        text=True,
        check=False,
    )

rtx_remove = new_case("nvidia-remove-rtx4090")
add_nvidia(rtx_remove, "2684", "AD102 [GeForce RTX 4090]")
add_modules(rtx_remove, "linux-omarchy")
result, queue, services = run_leaf("install/hardware/nvidia.sh", rtx_remove)
rtx_modprobe = rtx_remove / "root" / "etc" / "modprobe.d" / "nvidia.conf"
rtx_initramfs = rtx_remove / "root" / "etc" / "mkinitcpio.conf.d" / "nvidia.conf"
rtx_dropins_written = rtx_modprobe.is_file() and rtx_initramfs.is_file()
remove_result = run_engine_remove(
    rtx_remove,
    "nvidia-open-dkms",
    {
        "FAKE_INSTALLED": "nvidia-utils egl-wayland opencl-nvidia libva-nvidia-driver vulkan-icd-loader nvidia-settings linux-omarchy-nvidia-open",
        "PACMAN_LOG": str(rtx_remove / "pacman.log"),
    },
)
check(
    "removing nvidia-open-dkms on RTX 4090 removes Omarchy NVIDIA mkinitcpio/modprobe drop-ins",
    result.returncode == 0
    and rtx_dropins_written
    and remove_result.returncode == 0
    and not rtx_modprobe.exists()
    and not rtx_initramfs.exists()
    and state_text(rtx_remove) == "",
    (
        result.returncode,
        result.stderr,
        remove_result.returncode,
        remove_result.stderr,
        rtx_modprobe.exists(),
        rtx_initramfs.exists(),
        state_text(rtx_remove),
    ),
)

preserve_nvidia = new_case("nvidia-preserve-user-dropins")
add_nvidia(preserve_nvidia, "2684", "AD102 [GeForce RTX 4090]")
add_modules(preserve_nvidia, "linux-omarchy")
user_modprobe = preserve_nvidia / "root" / "etc" / "modprobe.d" / "nvidia.conf"
user_initramfs = preserve_nvidia / "root" / "etc" / "mkinitcpio.conf.d" / "nvidia.conf"
user_modprobe_text = "# machine configuration\noptions nvidia_drm modeset=1 modeset_state=user\n"
user_initramfs_text = "MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)\nHOOKS+=(custom)\n"
write_file(user_modprobe, user_modprobe_text)
write_file(user_initramfs, user_initramfs_text)
result, queue, services = run_leaf("install/hardware/nvidia.sh", preserve_nvidia)
check(
    "nvidia.sh preserves pre-existing machine nvidia.conf drop-ins by using omarchy-nvidia.conf",
    result.returncode == 0
    and user_modprobe.read_text() == user_modprobe_text
    and user_initramfs.read_text() == user_initramfs_text
    and (preserve_nvidia / "root" / "etc" / "modprobe.d" / "omarchy-nvidia.conf").read_text()
    == "options nvidia_drm modeset=1\n"
    and (preserve_nvidia / "root" / "etc" / "mkinitcpio.conf.d" / "omarchy-nvidia.conf").read_text()
    == "MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)\n",
    (
        result.returncode,
        result.stderr,
        user_modprobe.read_text(),
        user_initramfs.read_text(),
    ),
)
remove_result = run_engine_remove(
    preserve_nvidia,
    "nvidia-open-dkms",
    {
        "FAKE_INSTALLED": "nvidia-utils egl-wayland opencl-nvidia libva-nvidia-driver vulkan-icd-loader nvidia-settings linux-omarchy-nvidia-open",
        "PACMAN_LOG": str(preserve_nvidia / "pacman.log"),
    },
)
check(
    "removing the profile keeps pre-existing machine drop-ins and deletes only Omarchy alternate files",
    remove_result.returncode == 0
    and user_modprobe.read_text() == user_modprobe_text
    and user_initramfs.read_text() == user_initramfs_text
    and not (preserve_nvidia / "root" / "etc" / "modprobe.d" / "omarchy-nvidia.conf").exists()
    and not (preserve_nvidia / "root" / "etc" / "mkinitcpio.conf.d" / "omarchy-nvidia.conf").exists(),
    (
        remove_result.returncode,
        remove_result.stderr,
        user_modprobe.read_text(),
        user_initramfs.read_text(),
    ),
)

# ---------------------------------------------------------------------------
# AMD hardware leaf
# ---------------------------------------------------------------------------

amd = new_case("amd")
add_pci(amd / "pci", "0000:03:00.0", "0x1002", "0x744c", "0x030000")
write_file(amd / "pci.ids", "1002  AMD\n\t744c  Navi 31 [Radeon RX 7900 XTX]\n")
result, queue, services = run_leaf("install/hardware/amd/gpu.sh", amd)
expected_amd = [
    "mesa",
    "lib32-mesa",
    "vulkan-radeon",
    "lib32-vulkan-radeon",
    "xf86-video-amdgpu",
    "gst-plugin-va",
    "linux-firmware-amdgpu",
    "opencl-mesa",
    "lib32-opencl-mesa",
]
check("amd/gpu.sh applies the ported AMD profile plan", result.returncode == 0 and queue == expected_amd and services == [] and "amd" in state_text(amd), (result.returncode, result.stderr, queue, services, state_text(amd)))

amd_nv = new_case("amd-nvidia")
add_pci(amd_nv / "pci", "0000:03:00.0", "0x1002", "0x744c", "0x030000")
add_pci(amd_nv / "pci", "0000:01:00.0", "0x10de", "0x2684", "0x030000")
write_file(amd_nv / "pci.ids", "1002  AMD\n\t744c  Navi 31\n10de  NVIDIA Corporation\n\t2684  AD102 [GeForce RTX 4090]\n")
result, queue, services = run_leaf("install/hardware/amd/gpu.sh", amd_nv)
check("amd/gpu.sh honors the NVIDIA OpenCL guard", result.returncode == 0 and queue == expected_amd[:7], (result.returncode, result.stderr, queue))

amd_no = new_case("amd-no-hardware")
add_pci(amd_no / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
result, queue, services = run_leaf("install/hardware/amd/gpu.sh", amd_no)
check("amd/gpu.sh is a no-op without an AMD display device", result.returncode == 0 and queue == [] and state_text(amd_no) == "", (result.returncode, queue, result.stderr))

amd_arm = new_case("amd-arm")
add_pci(amd_arm / "pci", "0000:03:00.0", "0x1002", "0x744c", "0x030000")
result, queue, services = run_leaf("install/hardware/amd/gpu.sh", amd_arm, {"FAKE_ARCH": "aarch64"})
check("amd/gpu.sh stays x86-only like the existing AMD hardware leaf policy", result.returncode == 0 and queue == [] and state_text(amd_arm) == "", (result.returncode, queue, result.stderr))

amd_nomulti = new_case("amd-no-multilib")
add_pci(amd_nomulti / "pci", "0000:03:00.0", "0x1002", "0x744c", "0x030000")
write_file(amd_nomulti / "pci.ids", "1002  AMD\n\t744c  Navi 31 [Radeon RX 7900 XTX]\n")
result, queue, services = run_leaf(
    "install/hardware/amd/gpu.sh",
    amd_nomulti,
    {"OMARCHY_PACMAN_CONF": NOMULTILIB_CONF},
)
check(
    "amd/gpu.sh without multilib installs base packages including vulkan-radeon and no lib32 packages",
    result.returncode == 0
    and queue
    == [
        "mesa",
        "vulkan-radeon",
        "xf86-video-amdgpu",
        "gst-plugin-va",
        "linux-firmware-amdgpu",
        "opencl-mesa",
    ]
    and not any(p.startswith("lib32-") for p in queue),
    (result.returncode, result.stderr, queue),
)

# ---------------------------------------------------------------------------
# VM and fallback leaves
# ---------------------------------------------------------------------------

virtualbox = new_case("vm-virtualbox")
add_pci(virtualbox / "pci", "0000:00:02.0", "0x80ee", "0xbeef", "0x030000")
result, queue, services = run_leaf("install/hardware/vm-gpu.sh", virtualbox, {"IS_VM": "1", "OMARCHY_ENVIRONMENT_TYPE": "oracle"})
check(
    "vm-gpu.sh applies virtualbox profile, packages and service queue",
    result.returncode == 0
    and queue == ["virtualbox-guest-utils"]
    and services == ["vboxservice.service"]
    and "virtualbox" in state_text(virtualbox),
    (result.returncode, result.stderr, queue, services, state_text(virtualbox)),
)

vmsvga = new_case("vm-virtualbox-vmsvga")
add_pci(vmsvga / "pci", "0000:00:02.0", "0x15ad", "0x0405", "0x030000")
result, queue, services = run_leaf(
    "install/hardware/vm-gpu.sh",
    vmsvga,
    {"IS_VM": "1", "OMARCHY_ENVIRONMENT_TYPE": "oracle"},
)
check(
    "vm-gpu.sh selects virtualbox guest tools/service for VMSVGA 15ad:0405 in an oracle VM",
    result.returncode == 0
    and queue == ["virtualbox-guest-utils"]
    and services == ["vboxservice.service"]
    and "virtualbox" in state_text(vmsvga)
    and "vmware" not in state_text(vmsvga),
    (result.returncode, result.stderr, queue, services, state_text(vmsvga)),
)

vmware = new_case("vm-vmware")
add_pci(vmware / "pci", "0000:00:02.0", "0x15ad", "0x0405", "0x030000")
result, queue, services = run_leaf("install/hardware/vm-gpu.sh", vmware, {"IS_VM": "1", "OMARCHY_ENVIRONMENT_TYPE": "vmware"})
check(
    "vm-gpu.sh applies vmware profile, packages and service queue",
    result.returncode == 0
    and queue == ["vulkan-swrast", "lib32-vulkan-swrast", "open-vm-tools", "xf86-input-vmmouse"]
    and services == ["vmtoolsd.service"]
    and "vmware" in state_text(vmware),
    (result.returncode, result.stderr, queue, services, state_text(vmware)),
)

vmware_arm = new_case("vm-vmware-arm")
add_pci(vmware_arm / "pci", "0000:00:02.0", "0x15ad", "0x0405", "0x030000")
result, queue, services = run_leaf(
    "install/hardware/vm-gpu.sh",
    vmware_arm,
    {
        "IS_VM": "1",
        "OMARCHY_ENVIRONMENT_TYPE": "vmware",
        "FAKE_ARCH": "aarch64",
        "OMARCHY_PACMAN_CONF": NOMULTILIB_CONF,
    },
)
check(
    "vm-gpu.sh aarch64 keeps vmware's vulkan-swrast fallback but skips x86-only guest tools/service",
    result.returncode == 0
    and queue == ["vulkan-swrast"]
    and services == []
    and "open-vm-tools" not in queue
    and "xf86-input-vmmouse" not in queue
    and "vmware" in state_text(vmware_arm),
    (result.returncode, result.stderr, queue, services, state_text(vmware_arm)),
)

virtualbox_arm = new_case("vm-virtualbox-arm")
add_pci(virtualbox_arm / "pci", "0000:00:02.0", "0x80ee", "0xbeef", "0x030000")
result, queue, services = run_leaf(
    "install/hardware/vm-gpu.sh",
    virtualbox_arm,
    {
        "IS_VM": "1",
        "OMARCHY_ENVIRONMENT_TYPE": "oracle",
        "FAKE_ARCH": "aarch64",
        "OMARCHY_PACMAN_CONF": NOMULTILIB_CONF,
    },
)
check(
    "vm-gpu.sh skips virtualbox guest utilities on aarch64 where the package does not exist",
    result.returncode == 0 and queue == [] and services == [] and state_text(virtualbox_arm) == "",
    (result.returncode, result.stderr, queue, services, state_text(virtualbox_arm)),
)

qemu = new_case("vm-qemu")
add_pci(qemu / "pci", "0000:00:02.0", "0x1af4", "0x1050", "0x030000")
result, queue, services = run_leaf("install/hardware/vm-gpu.sh", qemu, {"IS_VM": "1", "OMARCHY_ENVIRONMENT_TYPE": "kvm"})
check(
    "vm-gpu.sh applies qemu profile and writes its mkinitcpio drop-in",
    result.returncode == 0
    and queue == ["spice-vdagent", "qemu-guest-agent", "vulkan-virtio", "lib32-vulkan-virtio", "gtkmm3"]
    and services == []
    and (qemu / "root" / "etc" / "mkinitcpio.conf.d" / "10-chwd-qemu.conf").is_file()
    and "qemu" in state_text(qemu),
    (result.returncode, result.stderr, queue, services, state_text(qemu)),
)

qemu_env = new_case("vm-qemu-env")
add_pci(qemu_env / "pci", "0000:00:02.0", "0x1234", "0x1111", "0x030000")
result, queue, services = run_leaf("install/hardware/vm-gpu.sh", qemu_env, {"IS_VM": "1", "OMARCHY_ENVIRONMENT_TYPE": "qemu"})
check("vm-gpu.sh matches qemu environment type and 1234 display vendor", result.returncode == 0 and "vulkan-virtio" in queue and "qemu" in state_text(qemu_env), (result.returncode, result.stderr, queue, state_text(qemu_env)))

qemu_0380 = new_case("vm-qemu-0380")
add_pci(qemu_0380 / "pci", "0000:00:02.0", "0x1af4", "0x1050", "0x038000")
result, queue, services = run_leaf("install/hardware/vm-gpu.sh", qemu_0380, {"IS_VM": "1", "OMARCHY_ENVIRONMENT_TYPE": "kvm"})
check(
    "vm-gpu.sh applies qemu packages and Virtio initramfs setup for a 0380 virtio-gpu-pci guest",
    result.returncode == 0
    and queue == ["spice-vdagent", "qemu-guest-agent", "vulkan-virtio", "lib32-vulkan-virtio", "gtkmm3"]
    and (qemu_0380 / "root" / "etc" / "mkinitcpio.conf.d" / "10-chwd-qemu.conf").is_file()
    and "qemu" in state_text(qemu_0380),
    (result.returncode, result.stderr, queue, state_text(qemu_0380)),
)

vm_nvidia = new_case("vm-qemu-nvidia")
add_pci(vm_nvidia / "pci", "0000:00:02.0", "0x1af4", "0x1050", "0x030000")
add_nvidia(vm_nvidia, "2684", "AD102 [GeForce RTX 4090]", bdf="0000:01:00.0")
add_modules(vm_nvidia, "linux-omarchy")
result, queue, services = run_leaf(
    "install/hardware/nvidia.sh", vm_nvidia, {"IS_VM": "1", "OMARCHY_ENVIRONMENT_TYPE": "kvm"}
)
nvidia_queue = list(queue)
result2, queue2, services2 = run_leaf(
    "install/hardware/vm-gpu.sh",
    vm_nvidia,
    {"IS_VM": "1", "OMARCHY_ENVIRONMENT_TYPE": "kvm"},
    reset_queues=False,
)
qemu_only = [p for p in queue2 if p in {"spice-vdagent", "qemu-guest-agent", "vulkan-virtio", "lib32-vulkan-virtio", "gtkmm3"}]
check(
    "vm-gpu.sh with passed-through RTX 4090 adds only qemu and does not reapply NVIDIA with lib32",
    result.returncode == 0
    and result2.returncode == 0
    and "linux-omarchy-nvidia-open" in nvidia_queue
    and not any(p.startswith("lib32-nvidia-") or p.startswith("lib32-opencl-nvidia") for p in queue2)
    and queue2.count("nvidia-utils") == 1
    and queue2.count("linux-omarchy-nvidia-open") == 1
    and qemu_only == ["spice-vdagent", "qemu-guest-agent", "vulkan-virtio", "lib32-vulkan-virtio", "gtkmm3"]
    and (vm_nvidia / "root" / "etc" / "mkinitcpio.conf.d" / "10-chwd-qemu.conf").is_file()
    and "nvidia-open-dkms" in state_text(vm_nvidia)
    and "qemu" in state_text(vm_nvidia),
    (result.returncode, result.stderr, result2.returncode, result2.stderr, nvidia_queue, queue2, state_text(vm_nvidia)),
)

vm_580_arm = new_case("vm-qemu-580-arm")
add_pci(vm_580_arm / "pci", "0000:00:02.0", "0x1af4", "0x1050", "0x038000")
add_nvidia(vm_580_arm, "1b80", "GP104 [GeForce GTX 1080]", bdf="0000:01:00.0")
add_modules(vm_580_arm, "linux-omarchy")
result, queue, services = run_leaf(
    "install/hardware/nvidia.sh",
    vm_580_arm,
    {"IS_VM": "1", "OMARCHY_ENVIRONMENT_TYPE": "kvm", "FAKE_ARCH": "aarch64"},
)
result2, queue2, services2 = run_leaf(
    "install/hardware/vm-gpu.sh",
    vm_580_arm,
    {"IS_VM": "1", "OMARCHY_ENVIRONMENT_TYPE": "kvm", "FAKE_ARCH": "aarch64"},
    reset_queues=False,
)
check(
    "vm-gpu.sh cannot bypass the x86-only 580xx check for a passed-through GTX 1080",
    result.returncode == 0
    and "No compatible driver" in result.stdout
    and result2.returncode == 0
    and "qemu" in state_text(vm_580_arm)
    and "nvidia-dkms-580xx" not in state_text(vm_580_arm)
    and "nvidia-dkms-580xx.prime" not in state_text(vm_580_arm)
    and not any("580xx" in p for p in queue2),
    (result.returncode, result.stdout, result.stderr, result2.returncode, result2.stderr, queue2, state_text(vm_580_arm)),
)

vm_fallback = new_case("vm-fallback")
add_pci(vm_fallback / "pci", "0000:00:02.0", "0x1414", "0x5353", "0x030000")
result, queue, services = run_leaf("install/hardware/vm-gpu.sh", vm_fallback, {"IS_VM": "1", "OMARCHY_ENVIRONMENT_TYPE": "microsoft"})
check(
    "vm-gpu.sh selects the fallback profile for an unrecognized virtual display",
    result.returncode == 0
    and queue == ["mesa", "lib32-mesa", "vulkan-swrast", "lib32-vulkan-swrast", "xf86-video-vesa"]
    and "fallback" in state_text(vm_fallback),
    (result.returncode, result.stderr, queue, state_text(vm_fallback)),
)

not_vm = new_case("vm-not-vm")
add_pci(not_vm / "pci", "0000:00:02.0", "0x80ee", "0xbeef", "0x030000")
result, queue, services = run_leaf("install/hardware/vm-gpu.sh", not_vm, {"IS_VM": "0", "OMARCHY_ENVIRONMENT_TYPE": "oracle"})
check("vm-gpu.sh is a no-op outside a virtual machine", result.returncode == 0 and queue == [] and state_text(not_vm) == "", (result.returncode, queue, state_text(not_vm)))

fallback = new_case("fallback")
add_pci(fallback / "pci", "0000:04:00.0", "0x1106", "0x1234", "0x030000")
result, queue, services = run_leaf("install/hardware/gpu-fallback.sh", fallback)
check(
    "gpu-fallback.sh applies fallback for an unrecognized bare-metal display",
    result.returncode == 0
    and queue == ["mesa", "lib32-mesa", "vulkan-swrast", "lib32-vulkan-swrast", "xf86-video-vesa"]
    and "fallback" in state_text(fallback),
    (result.returncode, result.stderr, queue, state_text(fallback)),
)

fallback_arm = new_case("fallback-arm")
add_pci(fallback_arm / "pci", "0000:04:00.0", "0x1106", "0x1234", "0x030000")
result, queue, services = run_leaf(
    "install/hardware/gpu-fallback.sh",
    fallback_arm,
    {"FAKE_ARCH": "aarch64", "OMARCHY_PACMAN_CONF": NOMULTILIB_CONF},
)
check(
    "gpu-fallback.sh aarch64 skips x86-only xf86-video-vesa but keeps software Vulkan/Mesa",
    result.returncode == 0
    and queue == ["mesa", "vulkan-swrast"]
    and "xf86-video-vesa" not in queue
    and "fallback" in state_text(fallback_arm),
    (result.returncode, result.stderr, queue, state_text(fallback_arm)),
)

fallback_known = new_case("fallback-known")
add_pci(fallback_known / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
result, queue, services = run_leaf("install/hardware/gpu-fallback.sh", fallback_known)
check("gpu-fallback.sh leaves recognized Intel displays to the Intel leaf", result.returncode == 0 and queue == [] and state_text(fallback_known) == "", (result.returncode, queue, state_text(fallback_known)))

fallback_vm = new_case("fallback-vm")
add_pci(fallback_vm / "pci", "0000:04:00.0", "0x1106", "0x1234", "0x030000")
result, queue, services = run_leaf("install/hardware/gpu-fallback.sh", fallback_vm, {"IS_VM": "1"})
check("gpu-fallback.sh leaves VMs to vm-gpu.sh", result.returncode == 0 and queue == [] and state_text(fallback_vm) == "", (result.returncode, queue, state_text(fallback_vm)))

# ---------------------------------------------------------------------------
# Deferred package flush failure rolls back the installed-profile record
# ---------------------------------------------------------------------------

rollback_bin = TMP / "rollback-bin"
rollback_bin.mkdir()
write_file(
    rollback_bin / "pacman",
    """#!/bin/bash
if [[ $1 == "-Q" ]]; then
  pkg="${!#}"
  grep -qxF "$pkg" "$FAKE_INSTALLED_FILE" 2>/dev/null
  exit $?
fi
if [[ $1 == "-S" ]]; then
  [[ ${PACMAN_FAIL:-0} == "1" ]] && exit 1
  for arg in "$@"; do
    [[ $arg == -* ]] && continue
    echo "$arg" >>"$FAKE_INSTALLED_FILE"
  done
  exit 0
fi
exit 1
""",
    executable=True,
)
write_file(rollback_bin / "sudo", '#!/bin/bash\nexec "$@"\n', executable=True)

rollback_case = new_case("deferred-rollback")
add_pci(rollback_case / "pci", "0000:00:02.0", "0x8086", "0x56a5", "0x030000")
rollback_installed = rollback_case / "installed-packages"
write_file(rollback_installed, "")
rollback_journal = rollback_case / "record-journal"
write_file(rollback_journal, "")
rollback_env = {
    "PATH": f"{rollback_bin}:{stub}:{ROOT / 'bin'}:{os.environ['PATH']}",
    "FAKE_INSTALLED_FILE": str(rollback_installed),
    "OMARCHY_PROFILE_RECORD_JOURNAL": str(rollback_journal),
    "OMARCHY_PKG_DEFER": "1",
}
result, queue, services = run_leaf(
    "install/hardware/intel/video-acceleration.sh", rollback_case, rollback_env
)
check(
    "deferred Intel apply queues packages and writes a profile record journal",
    result.returncode == 0
    and "intel-media-driver" in queue
    and "intel" in state_text(rollback_case)
    and rollback_journal.stat().st_size > 0,
    (result.returncode, result.stderr, queue, state_text(rollback_case), rollback_journal.read_text()),
)

def run_flush(case, extra, reset_queues=False):
    flush_env = base_env(case, extra, reset_queues)
    return subprocess.run(
        ["bash", "-eE", str(ROOT / "install" / "helpers" / "flush-packages.sh")],
        env=flush_env,
        capture_output=True,
        text=True,
        check=False,
    )


failed_flush = run_flush(rollback_case, {**rollback_env, "PACMAN_FAIL": "1"})
check(
    "failed deferred package flush rolls back the installed-profile record",
    failed_flush.returncode != 0
    and state_text(rollback_case) == ""
    and rollback_journal.read_text() == ""
    and queue,
    (failed_flush.returncode, failed_flush.stdout, failed_flush.stderr, state_text(rollback_case), queue),
)

plan_after_failure = subprocess.run(
    [
        sys.executable,
        str(ROOT / "install" / "helpers" / "chwd_profile_engine" / "cli.py"),
        "plan",
        "--autoconfigure",
        "--class",
        "03",
        "--json",
    ],
    env=base_env(rollback_case, rollback_env, reset_queues=False),
    capture_output=True,
    text=True,
    check=False,
)
plan_payload = json.loads(plan_after_failure.stdout) if plan_after_failure.returncode == 0 else {}
check(
    "after failed flush autoconfigure can select the profile again",
    plan_after_failure.returncode == 0 and "intel" in plan_payload.get("selected", []),
    (plan_after_failure.returncode, plan_after_failure.stderr, plan_payload),
)

result, queue, services = run_leaf(
    "install/hardware/intel/video-acceleration.sh", rollback_case, rollback_env
)
retry_flush = run_flush(rollback_case, rollback_env)
check(
    "retrying after a failed flush records the installed profile once packages install",
    result.returncode == 0
    and retry_flush.returncode == 0
    and "intel" in state_text(rollback_case)
    and rollback_journal.read_text() == ""
    and "mesa" in rollback_installed.read_text().splitlines(),
    (result.returncode, result.stderr, retry_flush.returncode, retry_flush.stderr, state_text(rollback_case), rollback_installed.read_text()),
)

plan_after_retry = subprocess.run(
    [
        sys.executable,
        str(ROOT / "install" / "helpers" / "chwd_profile_engine" / "cli.py"),
        "plan",
        "--autoconfigure",
        "--class",
        "03",
        "--json",
    ],
    env=base_env(rollback_case, rollback_env, reset_queues=False),
    capture_output=True,
    text=True,
    check=False,
)
retry_payload = json.loads(plan_after_retry.stdout) if plan_after_retry.returncode == 0 else {}
check(
    "strict autoconfigure skips the successfully recorded profile after retry",
    plan_after_retry.returncode == 0 and "intel" not in retry_payload.get("selected", []),
    (plan_after_retry.returncode, plan_after_retry.stderr, retry_payload),
)

# ---------------------------------------------------------------------------
# Package-list and script wiring checks
# ---------------------------------------------------------------------------

def package_list(path):
    return [line.strip() for line in Path(path).read_text().splitlines() if line.strip() and not line.startswith("#")]

other = package_list(ROOT / "install" / "omarchy-other.packages")
base = package_list(ROOT / "install" / "omarchy-base.packages")
check("omarchy-other.packages has no duplicates and does not overlap base packages", len(other) == len(set(other)) and not (set(other) & set(base)), [p for p in other if other.count(p) > 1])
all_package_lists = set(other) | set(base) | set(package_list(ROOT / "install" / "omarchy-aarch64.packages")) | set(package_list(ROOT / "install" / "omarchy-aarch64-n1x.packages")) | set(package_list(ROOT / "install" / "omarchy-aarch64-gb10.packages"))
iso_conditional_packages = [
    "opencl-mesa", "lib32-opencl-mesa", "libva-intel-driver", "intel-media-driver",
    "libvpl", "vpl-gpu-rt", "vulkan-nouveau", "nvidia-open-dkms",
    "linux-omarchy-nvidia-open", "linux-omarchy-nvidia-580xx",
    "nvidia-580xx-dkms", "linux-firmware-nvidia",
]
missing_conditional = sorted(set(iso_conditional_packages) - all_package_lists)
check("omarchy package lists cover ISO-shipped ported profile conditional packages", missing_conditional == [], missing_conditional)
unfiltered_x86_only = {
    "nvidia-open", "nvidia-open-lts", "nvidia-prime", "nvidia-settings",
    "open-vm-tools", "xf86-input-vmmouse", "xf86-video-vesa",
    "virtualbox-guest-utils", "opencl-nvidia-580xx",
    "linux-omarchy-eevdf-nvidia-open", "linux-omarchy-eevdf-nvidia-580xx",
    "linux-omarchy-muqss-nvidia-open", "linux-omarchy-muqss-nvidia-580xx",
}
bad_aarch64_entries = sorted(set(other) & unfiltered_x86_only)
check("omarchy-other.packages has no x86-only or non-ISO entries that break aarch64 ISO builds", bad_aarch64_entries == [], bad_aarch64_entries)

all_sh = (ROOT / "install" / "hardware" / "all.sh").read_text()
for leaf in ("install/hardware/amd/gpu.sh", "install/hardware/vm-gpu.sh", "install/hardware/gpu-fallback.sh", "install/hardware/nvidia.sh", "install/hardware/intel/video-acceleration.sh"):
    relative = leaf.removeprefix("install/")
    check(f"hardware/all.sh runs {leaf}", f'run_logged "$OMARCHY_INSTALL/{relative}"' in all_sh)

print("ok - GPU hardware leaf assertions complete")
PY
then
  fail "chwd hardware GPU integration tests" "see the failed assertion above"
fi
pass "chwd hardware GPU integration tests"
