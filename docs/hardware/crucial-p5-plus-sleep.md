# Crucial P5 Plus NVMe dropping off bus after system sleep

## Issue

The Crucial P5 Plus NVMe SSD (c0a9:5407) fails to reliably wake from deep PCIe sleep states (like L1.2) when the machine wakes from suspend in Linux. Because it fails to exit ASPM power-saving states in time, it drops off the hardware bus entirely. 

When it is the root drive, the system crashes on wake. When it is a secondary data drive (as in this case), the system wakes successfully but the drive is missing, `systemd` waits for its UUID, and the mount fails. A warm reboot does not bring it back; it requires a cold power cycle to reset the controller hardware.

## Fix

Disable the deepest PCIe link states (L1.2 / ASPM) for NVMe drives by adding the following kernel parameter:

`nvme_core.default_ps_max_latency_us=0`

This prevents the NVMe controller from dropping into the low-power sleep modes that it struggles to wake from. This slightly increases idle power draw for NVMe drives but ensures they reliably survive suspend/resume cycles.

## Implementation

For systems using systemd-boot (the Omarchy default), add the parameter to `/etc/kernel/cmdline`. 

For Limine, add it to `/boot/limine.conf`.
