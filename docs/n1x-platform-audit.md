# NVIDIA N1x (aarch64-n1x) Platform Tuning Reference

Unified-memory, DSU L3 cache topology, IRQ affinity, and AC `PlatIdle-DSUOFF` tuning verified on Omarchy 4.6.0-1 (`linux-omarchy 7.3.6-47`, `linux-omarchy-nvidia-open 7.3.6-47`, `nvidia-utils 620.85.02-2`) running on NVIDIA N1x (`GB10` 20-core ARMv9.2 CPU + `GB20B` Blackwell GPU, NVLink-C2C + ARM SMMUv3 ATS, 57.47 GiB usable unified LPDDR5X).

## 1. Unified Memory Pools, Watermark, and ARMv9 64 KiB mTHP

- `install/hardware/gb10/` configures `NVreg_EnableSystemMemoryPools=0` and `vm.watermark_scale_factor=10` for DGX Spark (`aarch64-gb10`), while `install/hardware/n1x.sh` previously left both unset on N1x laptops (`aarch64-n1x`) despite sharing the same unified LPDDR5X + NVIDIA open driver architecture.
- With `NVreg_EnableSystemMemoryPools=1` (driver default on `620.85.02`), stopped GPU and local-AI workloads retain 20-40+ GiB in `KReclaimable`, starving desktop applications until OOM. Writing `/etc/modprobe.d/omarchy-n1x-nvidia-memory-pools.conf` (`options nvidia NVreg_EnableSystemMemoryPools=0`) keeps idle `KReclaimable` near ~70 MiB (`53.91 / 57.47 GiB` available).
- Writing `/etc/sysctl.d/zz-omarchy-n1x-memory.conf` (`vm.watermark_scale_factor=10`, sorting after `99-omarchy-sysctl.conf`) reclaims ~2 GiB of unified memory and prevents premature `kswapd` reclaim under large unified GPU+CPU allocations.
- Writing `/etc/tmpfiles.d/omarchy-n1x-mthp.conf` enables ARMv9 64 KiB Contiguous-PTE mTHP (`hugepages-64kB/enabled=always`, `hugepages-64kB/shmem_enabled=within_size`, `shmem_enabled=advise`), reducing ARM SMMUv3 ATS TLB misses over NVLink-C2C by up to 16x while keeping 2 MiB THP at `madvise` (`etc/tmpfiles.d/omarchy-thp.conf`).
- Existing N1x installs receive these drop-ins (and an initramfs rebuild when `omarchy-n1x-nvidia-memory-pools.conf` is newly added on a managed boot backend) via `migrations/1796918401.sh`.

## 2. Asymmetric DSU L3 IRQ Affinity and Event-Driven AC PlatIdle-DSUOFF Tuning

- The GB10 CPU complex has an asymmetric DSU L3 cache topology: Cluster 0 (`CPUs 0-9`) shares 8 MiB L3 (`0-4` Cortex-A725, `5-9` Cortex-X925), while Cluster 1 (`CPUs 10-19`) shares 16 MiB L3 (`10-14` Cortex-A725, `15-19` Cortex-X925).
- By default, MediaTek `mt7925e` Wi-Fi 7 fires millions of interrupts onto Cortex-X925 performance cores (`CPU 18`), NVIDIA MSI-X interrupts scatter across both clusters, and `PlatIdle-DSUOFF` states (`LPI-2` through `LPI-6`, 574-7576 us wakeup latency) trigger tens of thousands of times while plugged into AC in `performance` profile.
- Unlike DGX Spark (`install/hardware/gb10/cpuidle.sh`, which is mains-only), N1x laptops run on battery. `bin/omarchy-n1x-hw-tune` (run by `default/systemd/system/omarchy-n1x-hw-tune.service`, `WantedBy=graphical.target`, `After=power-profiles-daemon.service upower.service`) monitors `org.freedesktop.UPower.PowerProfiles`, `/org/freedesktop/UPower` (`OnBattery`), and `org.freedesktop.login1` (`PrepareForSleep`) over D-Bus without polling or battery-tick wakeups.
- On startup and resume it pins `mt7925e` IRQs to `1-4` and `nvidia` MSI-X IRQs to `10-14`. It disables `cpuidle/state[2-9]*/disable` only when `ActiveProfile == "performance"` and `OnBattery == false`, immediately re-enabling all deep idle states on battery, profile change (`balanced`/`power-saver`), or service stop (`ExecStopPost=/usr/bin/omarchy-n1x-hw-tune release`).
- `install/hardware/n1x.sh` enables the unit (and starts it with `--no-block` when `OMARCHY_IMAGE_DEFERRED_HARDWARE=1`), and `migrations/1796918402.sh` rolls it out to existing N1x installs while respecting administrator `/dev/null` masks and machine-wide completion state.
