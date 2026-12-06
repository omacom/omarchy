#!/bin/bash
# Load XRING O3 second-stage modules (GPU, touch, keyboard, audio, Wi-Fi 7 / BT).
set -u
echo /usr/lib/firmware > /sys/module/firmware_class/parameters/path 2>/dev/null || true

# 1. GPU, audio, SPI touchscreen, pogo keyboard/touchpad, lid sensor
for m in \
    mali_kbase \
    xr_gpufreq \
    xring_audio_hw_soc \
    xring_audio_hw_third \
    xring_audio_asoc \
    xring_usb_adsp_v2 \
    xr_spi_mmio \
    xiaomi_touch_yingtian \
    nt36536e_tc_touch \
    xiaomi_keyboard_driver \
    hall_key \
    xring_sys_pm \
    nanosic_driver \
    dsu_pmu \
    dvfs-gov; do
    modprobe "$m" 2>/dev/null || echo "load-modules: skipped/failed $m"
done

# 1.5. Initialize XR_I2S7_RX (8x SIA91XX) playback and XR_PDM AUDIF AR capture before PipeWire starts.
# Resolve xrsndcard dynamically from /sys/class/sound/card*/id because built-in snd-usb-audio
# may claim card 0 when a USB-C audio device is connected at boot.
# Note: XR_PDM kcontrol reports min=0,max=0 in kernel metadata so amixer/alsaucm cset would clamp
# values to 0 (causing ADSP div-by-zero and disconnecting DAPM); write via raw ALSA ctl ioctl.
# Leave Sipa Power=Off so sia91xx_mute(0) runs sia91xx_smartpa_start() on playback start, and
# toggle XR_I2S7_RX/XR_PDM mixers 0->1 so xr_audio_pinctrl_switch_state muxes MI2S7 and PDM0 pins.
xrsndcard_idx=""
for card_id_file in /sys/class/sound/card*/id; do
    [[ -r "$card_id_file" ]] || continue
    if [[ "$(<"$card_id_file")" == "xrsndcard" ]]; then
        card_dir="${card_id_file%/id}"
        xrsndcard_idx="${card_dir##*/card}"
        break
    fi
done
if [[ -n "$xrsndcard_idx" && -c "/dev/snd/controlC${xrsndcard_idx}" ]]; then
    amixer -c "$xrsndcard_idx" cset name="XR_I2S7_RX Mixer XR_media0" 0 >/dev/null 2>&1 || true
    amixer -c "$xrsndcard_idx" cset name="XR_I2S7_RX Mixer XR_media1" 0 >/dev/null 2>&1 || true
    amixer -c "$xrsndcard_idx" cset name="XR_I2S7_RX Mixer XR_media1" 1 >/dev/null 2>&1 || true
    for ch in 0 1 2 3 4 5 6 7; do
        amixer -c "$xrsndcard_idx" cset name="Spkr_ch_${ch} Sipa Power" Off >/dev/null 2>&1 || true
        amixer -c "$xrsndcard_idx" cset name="Spkr_ch_${ch} Sipa Audio Scene" Playback >/dev/null 2>&1 || true
        amixer -c "$xrsndcard_idx" cset name="Spkr_ch_${ch} Sipa Mute" Off >/dev/null 2>&1 || true
    done
    amixer -c "$xrsndcard_idx" cset name="XR_media2 Mixer XR_PDM" 0 >/dev/null 2>&1 || true
    amixer -c "$xrsndcard_idx" cset name="XR_media1 Mixer XR_PDM" 0 >/dev/null 2>&1 || true
    amixer -c "$xrsndcard_idx" cset name="XR_media0 Mixer XR_PDM" 0 >/dev/null 2>&1 || true
    amixer -c "$xrsndcard_idx" cset name="Pdm Dev Type" PDM0 >/dev/null 2>&1 || true
    python3 - "/dev/snd/controlC${xrsndcard_idx}" <<'EOF' >/dev/null 2>&1 || true
import fcntl, os, struct, sys
fd = os.open(sys.argv[1], os.O_RDWR)
try:
    buf = bytearray(0x4c8)
    struct.pack_into("<IiII44sI", buf, 0, 0, 2, 0, 0, b"XR_PDM", 0)
    struct.pack_into("<5q", buf, 72, 48000, 16, 2, 0, 3)
    fcntl.ioctl(fd, 0xc4c85513, buf)
finally:
    os.close(fd)
EOF
    amixer -c "$xrsndcard_idx" cset name="XR_media0 Mixer XR_PDM" 1 >/dev/null 2>&1 || true
fi

# 2. MediaTek MT6653 Wi-Fi 7 / BT 6.0 prerequisites BEFORE loading wlan_drv
for m in \
    rt6160-regulator \
    pcie_xring \
    mtk_pcie \
    rfkill \
    cfg80211 \
    connfem \
    conninfra; do
    modprobe "$m" 2>/dev/null || echo "load-modules: skipped/failed $m"
done

# Wait for /dev/conninfra_dev and run the conninfra_loader ioctls directly
/usr/lib/loa/busybox mdev -s 2>/dev/null || true
if [[ -c /dev/conninfra_dev ]]; then
    python3 - <<'PY' || true
import fcntl, os
fd = os.open("/dev/conninfra_dev", os.O_RDWR | os.O_NOCTTY)
try:
    r_init = fcntl.ioctl(fd, 0x8004c202, 0)   # CONNINFRA_IOCTL_DO_DRV_INIT
    chip   = fcntl.ioctl(fd, 0x8004c200, 0)   # CONNINFRA_IOCTL_GET_CHIP_ID
    adie   = fcntl.ioctl(fd, 0x8004c203, 0)   # CONNINFRA_IOCTL_GET_ADIE_CHIP_ID (wifi)
    fcntl.ioctl(fd, 0x4004c201, 0)            # CONNINFRA_IOCTL_SET_COREDUMP_MODE(0)
    print(f"conninfra ready: init={r_init} chip=0x{chip:x} adie=0x{adie:x}")
finally:
    os.close(fd)
PY
fi

# 3. Load Wi-Fi 7 & BT drivers AFTER conninfra_dev DO_DRV_INIT
for m in \
    wmt_chrdev_wifi_connac3 \
    wlan_drv_gen4m_eap_6653 \
    mtk_common \
    btmtk_uart_unify; do
    modprobe "$m" 2>/dev/null || echo "load-modules: skipped/failed $m"
done

/usr/lib/loa/busybox mdev -s 2>/dev/null || true

# 4. Upload MT6653 XO + Wi-Fi NVRAM, attach BT UART (for connv3 pre-cal), and power on wlan0
if [[ -c /dev/wmtWifi ]]; then
    python3 - <<'PY' || true
import os
def wmt_write(data):
    fd = os.open("/dev/wmtWifi", os.O_WRONLY)
    try:
        os.write(fd, data)
    finally:
        os.close(fd)

xonv = "/mnt/nvdata/APCFG/APRDEB/CONNXO"
wifi = "/mnt/nvdata/APCFG/APRDEB/WIFI"
if os.path.exists(xonv):
    wmt_write(b"WR-BUF:XONV" + open(xonv, "rb").read())
if os.path.exists(wifi):
    wmt_write(b"WR-BUF:NVRAM" + open(wifi, "rb").read())
PY
    systemctl start --no-block loa-mtk-uart.service 2>/dev/null || true
fi

udevadm trigger --subsystem-match=input --action=add 2>/dev/null || true

# Enable direct GPIO IRQ + irq_set_irq_wake on lid_hall for s2idle cover wake.
[[ -w /sys/class/hall/xiaomi_hall/disable_algo ]] && echo 1 > /sys/class/hall/xiaomi_hall/disable_algo 2>/dev/null || true
udevadm trigger --subsystem-match=hall --action=add 2>/dev/null || true

# 5. Unlock XRING O3 CPU/GPU/DDR/thermal performance.
# Switching to cpufreq_xres calls xr_cpufreq_remove_init_limit(), and writing 0 to
# /dev/xr_cpufreq_qos clears the UEFI boot-limit cap (unlocking policy4 2.13->3.69 GHz
# and policy8 1.11->4.36 GHz). Switching shell-thermal (thermal_zone32) to
# power_allocator (IPA) stops step_wise from throttling all clusters and GPU at 35 C.
for p in 0 4 8; do
    echo xres > "/sys/devices/system/cpu/cpufreq/policy${p}/scaling_governor" 2>/dev/null || true
done
[[ -c /dev/xr_cpufreq_qos ]] && echo 0 > /dev/xr_cpufreq_qos 2>/dev/null || true

if [[ -d /sys/devices/system/cpu/cpufreq/policy0/xres ]]; then
    P0=/sys/devices/system/cpu/cpufreq/policy0/xres
    echo 0 > "$P0/above_hispeed_delay"
    echo 1939200 > "$P0/iowait_upper_limit"
    echo 1497600 > "$P0/rtg_boost_freq"
    echo 4000 > "$P0/min_sample_time"
    echo 1497600 > "$P0/irq_boost_freq"
    echo "50 912000:65 1641600:75 2544000:85" > "$P0/target_loads"
    echo 0 > "$P0/nl"
    echo 1 > "$P0/pl"
    echo 75 > "$P0/hispeed_load"
    echo 200 > "$P0/rate_limit_us"
    echo 1939200 > "$P0/hispeed_freq"
    echo 1939200 > "$P0/ed_boost_freq"
    echo 3148800 > "$P0/pl_max_freq"
    echo 500000 > "$P0/pl_step_limit"
fi 2>/dev/null || true

if [[ -d /sys/devices/system/cpu/cpufreq/policy4/xres ]]; then
    P4=/sys/devices/system/cpu/cpufreq/policy4/xres
    echo 0 > "$P4/above_hispeed_delay"
    echo 2131200 > "$P4/iowait_upper_limit"
    echo 1968000 > "$P4/rtg_boost_freq"
    echo 4000 > "$P4/min_sample_time"
    echo 1651200 > "$P4/irq_boost_freq"
    echo "55 1296000:70 2131200:75 2947200:85" > "$P4/target_loads"
    echo 0 > "$P4/nl"
    echo 1 > "$P4/pl"
    echo 75 > "$P4/hispeed_load"
    echo 200 > "$P4/rate_limit_us"
    echo 2544000 > "$P4/hispeed_freq"
    echo 2131200 > "$P4/ed_boost_freq"
    echo 3686400 > "$P4/pl_max_freq"
    echo 500000 > "$P4/pl_step_limit"
fi 2>/dev/null || true

if [[ -d /sys/devices/system/cpu/cpufreq/policy8/xres ]]; then
    P8=/sys/devices/system/cpu/cpufreq/policy8/xres
    echo 0 > "$P8/above_hispeed_delay"
    echo 2707200 > "$P8/iowait_upper_limit"
    echo 2707200 > "$P8/rtg_boost_freq"
    echo 4000 > "$P8/min_sample_time"
    echo 2371200 > "$P8/irq_boost_freq"
    echo "60 2044800:70 3024000:80 3772800:85" > "$P8/target_loads"
    echo 0 > "$P8/nl"
    echo 1 > "$P8/pl"
    echo 75 > "$P8/hispeed_load"
    echo 200 > "$P8/rate_limit_us"
    echo 3024000 > "$P8/hispeed_freq"
    echo 2707200 > "$P8/ed_boost_freq"
    echo 4358400 > "$P8/pl_max_freq"
    echo 600000 > "$P8/pl_step_limit"
fi 2>/dev/null || true

echo "50 55" > /proc/sys/walt/sched_downmigrate 2>/dev/null || true
echo "65 70" > /proc/sys/walt/sched_upmigrate 2>/dev/null || true
echo power_allocator > /sys/class/thermal/thermal_zone32/policy 2>/dev/null || true
echo 1 > /sys/class/devfreq/gpufreq_core/dynamic/policy_index 2>/dev/null || true
echo 10667000000 > /sys/class/devfreq/ddr_devfreq/max_freq 2>/dev/null || true
echo 4200000000 > /sys/class/devfreq/ddr_devfreq/min_freq 2>/dev/null || true
echo powersave > /sys/class/devfreq/l3_devfreq/governor 2>/dev/null || true

# 6. Enable XRING O3 hardware PMU dynamic L3/DDR/CME scaling, L3/CPU retention,
# and pre-configure stock core_ctl thresholds (toggled per profile by power-profile.sh).
for f in /sys/devices/platform/dvfs_gov/dvfs_gov:memlat/dvfs_gov:memlat:*/dvfs_gov:memlat:*:c*/enable \
         /sys/devices/platform/dvfs_gov/dvfs_gov:cmefreq/dvfs_gov:cmefreq:c*/enable; do
    [[ -w $f ]] && echo 1 > "$f" 2>/dev/null || true
done
[[ -w /sys/devices/platform/l3_lp_ctrl/funcret ]] && echo 6 > /sys/devices/platform/l3_lp_ctrl/funcret 2>/dev/null || true
[[ -w /sys/devices/platform/l3_lp_ctrl/fullret ]] && echo 7 > /sys/devices/platform/l3_lp_ctrl/fullret 2>/dev/null || true
for c in 0 1 2 3; do
    [[ -w /sys/devices/system/cpu/xring_idle/cpu${c}/ret_mode ]] && echo "0 4 4" > "/sys/devices/system/cpu/xring_idle/cpu${c}/ret_mode" 2>/dev/null || true
done
[[ -w /sys/devices/system/cpu/gic_routing/gic_enable_class0 ]] && echo 1 > /sys/devices/system/cpu/gic_routing/gic_enable_class0 2>/dev/null || true

if [[ -d /sys/devices/system/cpu/cpu4/core_ctl ]]; then
    C4=/sys/devices/system/cpu/cpu4/core_ctl
    echo 4 > "$C4/max_cpus"
    echo 0 > "$C4/min_cpus"
    echo 6 > "$C4/task_thres"
    echo 0x3f0 > "$C4/nrrun_cpu_mask"
    echo 0x3f0 > "$C4/nrrun_cpu_misfit_mask"
    echo 0xf > "$C4/assist_cpu_mask"
    echo 0xf > "$C4/assist_cpu_misfit_mask"
    echo 70 > "$C4/busy_up_thres"
    echo 40 > "$C4/busy_down_thres"
    echo "0 0 0 0" > "$C4/not_preferred"
    echo 32 > "$C4/offline_delay_ms"
    echo 0 > "$C4/enable"
fi 2>/dev/null || true

if [[ -d /sys/devices/system/cpu/cpu8/core_ctl ]]; then
    C8=/sys/devices/system/cpu/cpu8/core_ctl
    echo 2 > "$C8/max_cpus"
    echo 0 > "$C8/min_cpus"
    echo 0 > "$C8/min_partial_cpus"
    echo 4 > "$C8/task_thres"
    echo 0x300 > "$C8/nrrun_cpu_mask"
    echo 0x0f0 > "$C8/nrrun_cpu_misfit_mask"
    echo 0x0f0 > "$C8/assist_cpu_mask"
    echo 0xf0 > "$C8/assist_cpu_misfit_mask"
    echo 75 > "$C8/busy_up_thres"
    echo 45 > "$C8/busy_down_thres"
    echo "0 1" > "$C8/not_preferred"
    echo 16 > "$C8/offline_delay_ms"
    echo 0 > "$C8/enable"
fi 2>/dev/null || true

exit 0
