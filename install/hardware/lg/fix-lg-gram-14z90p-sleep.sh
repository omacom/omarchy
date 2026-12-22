# Sleep on the LG gram 14Z90P (Tiger Lake, 11th gen Core; 14Z90P-K.AAB8U1).
#
# s2idle on this machine never holds S0ix: package C10 is reached, but only
# ~36% of a closed-lid suspend is spent in hardware sleep (suspend_stats
# last_hw_sleep, 55 s of 153 s) and a night closed costs ~3.2%/hr (~1.9 W).
# Neither the NVMe drives (LTR 3 ms), Wi-Fi (CNV), USB, the touchpad nor
# Tailscale wakeups explain it. S3 (deep) bypasses S0ix and drains ~0.74%/hr
# (~0.45 W), with a clean resume; it is listed in /sys/power/mem_sleep but the
# kernel defaults to s2idle because the firmware advertises Low-power S0 idle.
#
# systemd writes MemorySleepMode to /sys/power/mem_sleep before each suspend, so
# this needs no boot image rebuild and applies on the next suspend. Hibernation
# settings stay with their own owners.

dmi_dir=${OMARCHY_LG_GRAM_14Z90P_DMI_DIR:-/sys/class/dmi/id}
sleep_config_dir=${OMARCHY_LG_GRAM_14Z90P_SLEEP_CONFIG_DIR:-/etc/systemd/sleep.conf.d}

if omarchy-hw-x86 &&
  omarchy-hw-match "14Z90P" &&
  [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "LG Electronics" ]]; then
  mkdir -p "$sleep_config_dir"
  cat >"$sleep_config_dir/lg-gram-14z90p.conf" <<'CONF'
[Sleep]
MemorySleepMode=deep
CONF
fi
