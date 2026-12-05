"""Hardware and GPU detection for choosing Omarchy Voice's lite vs power profile.

Mirrors omarchy-local-ai's GPU rules:
- NVIDIA discrete/GB10/N1x GPUs -> cuda (CDI: nvidia.com/gpu=all)
- AMD ROCm GPUs with >= 8 compute units (excluding 2-CU display iGPUs like Radeon 610M) -> rocm
- Everything else (laptops, CPU-only, small iGPUs) -> cpu (lite profile)
"""

from __future__ import annotations

from dataclasses import dataclass
import os
from pathlib import Path
import shutil
import subprocess


@dataclass(frozen=True)
class HardwareProfile:
  gpu_backend: str  # "cuda" | "rocm" | "cpu"
  recommended_profile: str  # "power" | "lite"
  reason: str
  ram_gib: float


def read_ram_gib() -> float:
  try:
    for line in Path("/proc/meminfo").read_text(encoding="utf-8").splitlines():
      if line.startswith("MemTotal:"):
        kb = int(line.split()[1])
        return round(kb / (1024 * 1024), 1)
  except OSError:
    pass
  return 0.0


def _has_nvidia_gpu(pci_root: Path | None = None) -> bool:
  if shutil.which("omarchy-hw-nvidia"):
    proc = subprocess.run(["omarchy-hw-nvidia"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=False)
    if proc.returncode == 0:
      return True
  for helper in ("omarchy-hw-aarch64-gb10", "omarchy-hw-aarch64-n1x"):
    if shutil.which(helper):
      proc = subprocess.run([helper], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=False)
      if proc.returncode == 0:
        return True
  root = pci_root or Path(os.environ.get("OMARCHY_PCI_DEVICES_PATH", "/sys/bus/pci/devices"))
  if root.is_dir():
    for dev in root.iterdir():
      try:
        vendor = (dev / "vendor").read_text(encoding="utf-8").strip().lower()
        cls = (dev / "class").read_text(encoding="utf-8").strip().lower()
      except OSError:
        continue
      if vendor == "0x10de" and cls.startswith("0x03"):
        return True
  return False


def _has_capable_rocm_gpu(kfd_nodes_root: Path | None = None) -> tuple[bool, int]:
  """Return (capable, max_cu_count). Excludes tiny display iGPUs (< 8 CUs, e.g. Radeon 610M)."""
  if not Path("/dev/kfd").exists() and kfd_nodes_root is None:
    return False, 0
  nodes_dir = kfd_nodes_root or Path("/sys/class/kfd/kfd/topology/nodes")
  if not nodes_dir.is_dir():
    return False, 0

  max_cus = 0
  for node in nodes_dir.iterdir():
    props_file = node / "properties"
    if not props_file.is_file():
      continue
    props: dict[str, int] = {}
    try:
      for line in props_file.read_text(encoding="utf-8").splitlines():
        parts = line.split()
        if len(parts) == 2 and parts[1].isdigit():
          props[parts[0]] = int(parts[1])
    except OSError:
      continue
    # GPU nodes report simd_count > 0; CUs = simd_count / simd_per_cu (typically 4 or 2).
    simd_count = props.get("simd_count", 0)
    simd_per_cu = max(1, props.get("simd_per_cu", 4))
    if simd_count > 0:
      cus = simd_count // simd_per_cu
      if cus > max_cus:
        max_cus = cus

  return max_cus >= 8, max_cus


def detect_hardware(
  pci_root: Path | None = None,
  kfd_nodes_root: Path | None = None,
) -> HardwareProfile:
  ram_gib = read_ram_gib()
  override = os.environ.get("OMARCHY_VOICE_GPU", "").strip().lower()
  if override in ("cuda", "rocm"):
    return HardwareProfile(
      gpu_backend=override,
      recommended_profile="power",
      reason=f"forced via OMARCHY_VOICE_GPU={override}",
      ram_gib=ram_gib,
    )
  if override == "cpu":
    return HardwareProfile(
      gpu_backend="cpu",
      recommended_profile="lite",
      reason="forced via OMARCHY_VOICE_GPU=cpu",
      ram_gib=ram_gib,
    )

  if _has_nvidia_gpu(pci_root=pci_root):
    return HardwareProfile(
      gpu_backend="cuda",
      recommended_profile="power",
      reason="NVIDIA GPU detected (CUDA/CDI)",
      ram_gib=ram_gib,
    )

  rocm_ok, cus = _has_capable_rocm_gpu(kfd_nodes_root=kfd_nodes_root)
  if rocm_ok:
    return HardwareProfile(
      gpu_backend="rocm",
      recommended_profile="power",
      reason=f"AMD ROCm GPU detected ({cus} compute units)",
      ram_gib=ram_gib,
    )

  if cus > 0:
    return HardwareProfile(
      gpu_backend="cpu",
      recommended_profile="lite",
      reason=f"AMD iGPU has only {cus} CUs (< 8); using CPU lite profile",
      ram_gib=ram_gib,
    )

  return HardwareProfile(
    gpu_backend="cpu",
    recommended_profile="lite",
    reason="No discrete/high-CU compute GPU detected; using CPU lite profile",
    ram_gib=ram_gib,
  )


def resolve_profile(configured: str, hw: HardwareProfile | None = None) -> str:
  if configured in ("lite", "power"):
    return configured
  detected = hw or detect_hardware()
  return detected.recommended_profile
