# Snapdragon Laptop Compatibility and Bring-Up

Read this before bringing up a new Qualcomm Snapdragon laptop (`aarch64-qualcomm`: X1 Hamoa/Purwa and X2 Glymur/Mahua/Kalambo) across `omacom/omarchy-pkgs` and `omacom/omarchy`. Pair this guide with [`snapdragon-power-tuning.md`](snapdragon-power-tuning.md) for idle wattage and sleep tuning, [`audio-tuning.md`](audio-tuning.md) for speaker EQ/crossover tuning, [`install-scripts.md`](install-scripts.md) for setup leaves, and [`migrations.md`](migrations.md) for migrations.

## 1. Extract Firmware and Capture Hardware Identity Before Wiping Windows

Never wipe the Windows partition until every board-specific firmware image is extracted, checksummed, and verified on Linux:

- **Capture exact identity strings immediately.** Record `/sys/class/dmi/id/{sys_vendor,product_name,product_family,board_name,product_sku}`, `/sys/firmware/devicetree/base/compatible`, and `/sys/firmware/devicetree/base/model`. Exact strings matter:
  - udev DMI guards (`ATTR{[dmi/id]product_family}`) and ALSA UCM `${var:DMI_info}` regexes must match the literal sysfs value (for example, Lenovo `83RL` reports `product_family` as `IdeaPad Slim 5 15Q8Y11`, without a `Lenovo ` prefix).
  - Hexagon NPU YAML mappings (`/usr/share/qcom/conf.d/hexagon-dsp-binaries-*.yaml`) key on the exact `/sys/firmware/devicetree/base/model` string.
- **Extract from `Windows/System32/DriverStore/FileRepository`:**
  - **ADSP:** `qcadsp*.mbn`, `adsp_dtbs.elf`, `adspr.jsn`, `adsps.jsn`, `adspua.jsn`.
  - **CDSP & Hexagon NPU user-PD shells:** `qccdsp*.mbn`, `cdsp_dtbs.elf`, plus `fastrpc_shell_3`, `fastrpc_shell_unsigned_3`, `libc++.so.1`, and `libc++abi.so.1` (keep the shells matched to the packaged CDSP build).
  - **Iris hardware video codec (X2):** `qcvss8480*.mbn` — prefer Qualcomm's production-signed `vfw-3.6:rel0048` (`qcvss8480-rel0048.mbn` from the Qualcomm Adreno driver bundle) when the board's Windows image ships an older or differently signed binary.
  - **Any board-specific Wi-Fi, Bluetooth, touch, or sensor firmware** referenced by `/sys/firmware/devicetree/base/` or `dmesg`.
- **Back up the stock DTB and UCM config** on the test laptop before experimenting so you can always diff or revert cleanly.

## 2. Boot, DTB Selection, and CHID Priority (`linux-omarchy-dtbs`)

- **Boot loops or wrong DTB selected at GRUB/Limine/UKI:** Inspect the CHID JSON entries in `omarchy-pkgs/pkgbuilds/linux-omarchy-dtbs/`. UEFI `dtbloader` / `systemd-stub` matches CHIDs by specificity: if a new board matches a generic vendor CHID for an older laptop (for example, Acer Swift Spin 14 AI `SFSP14-Q51T` hitting `sc7180-acer-aspire1`), add higher-priority CHIDs (using `Manufacturer + Family + ProductName + ProductSku`) so the new board wins deterministically.
- **Scope DTB patches strictly to the verified board's `.dts`.** When multiple SKUs share a `.dtsi` (such as Lenovo `15Q8Y11` vs untested `13Q8Y11` sharing `kalambo-lenovo-ideapad-slim5x.dtsi`), keep all overrides inside the verified `.dts` so untested siblings with different panels, backlights, or audio codecs are never regressed.
- **Keep `linux-omarchy-efi-signed` in lockstep.** Every `linux-omarchy-dtbs` bump in `omarchy-pkgs` must also bump `pkgbuilds/linux-omarchy-efi-signed/PKGBUILD` (`pkgrel`) and update its `.omarchy/package.json` `rebuilt_against` pin in the same PR.
- **Verify `linux-omarchy-dtbs` `b2sums` programmatically.** CHID `.json` files sit *after* the `.patch` entries in `source=()` / `b2sums=()`. Never edit the tail of `b2sums` by eye; loop over `${!source[@]}` in Bash and compare every local file against `b2sum` before pushing.

## 3. Display, Early Boot Unlock Screen, Backlight, and GPU Clocks

- **No display / Hyprland `SIGABRT` (`get_param failed! -6`):** Check whether `&gpu` and `&gmu` are still `status = "disabled"` in the board's `.dts` (common in initial upstream DTS drops).
- **Dead backlight (`dp_aux_backlight` with `max_brightness = 0`):** Probe eDP DPCD `0x702` on `/dev/drm_dp_aux*`. When the panel does not support DPCD AUX brightness (for example, `0x81` on AUO `B153UAX01.H`), wire PMK8850 PWM (`&pmk8850_pwm`, such as `gpio5` `func3`, 12-bit at 19.2 MHz = `213333` ns) and the TLMM backlight-enable GPIO in a `pwm-backlight` node, and point `&mdss_dp3`'s `panel` node at `backlight = <&backlight>;` (deleting `enable-gpios` / `pinctrl-*` from `panel`).
- **Keep the LUKS unlock screen visible on PWM-backlight boards:** Switching `panel-edp` to `pwm-backlight` makes it defer probe until `leds_qcom_lpg` and `pwm_bl` load. Because neither `glymur-display.sh` nor `kms` includes them, add a boot leaf (`install/hardware/<vendor>/fix-<board>-boot.sh`) and migration writing `MODULES+=(leds_qcom_lpg? pwm_bl?)` to `/etc/mkinitcpio.conf.d/<board>-initramfs.conf` and rebuilding the initramfs (see `fix-acer-swift-spin-14-ai-boot.sh` and `fix-lenovo-ideapad-slim-5-15q8y11-boot.sh`).
- **Check real GPU clocks with DRM `fdinfo`, not just sysfs `cur_freq`:** On X2 Kalambo boards (`Adreno X2-45`), `qcom,opp-acd-level` on the upper OPPs (760 / 820 / 915 MHz) can silently halve actual hardware clocks (380 / 410 / 457.5 MHz measured via `drm-cycles-gpu` / `drm-engine-gpu`). Deleting `qcom,opp-acd-level` on affected OPPs in the board's `.dts` restores full peak clocks (see `0159` on Yoga Slim 7x Gen 11 and `0181` on IdeaPad Slim 5 15Q8Y11).

## 4. Audio (AudioReach Topology, SoundWire, UCM, and Speakers)

- **Give each board its own `/sound` `model` when sharing a `.dtsi`:** The kernel loads `/usr/lib/firmware/qcom/<soc>/<model>-tplg.bin` from `/sound`'s `model` property. If two boards inherit the same `model` from a shared `.dtsi`, override `model` in the verified board's `.dts` and name its topology `<model>-tplg.bin` so installing `<board>-audio` never replaces an untested sibling's topology with incompatible DAPM endpoints.
- **WCD9378 ("Tambora", `sdw20217011000`) SDCA combo jack on X2:** Wire multi-master SoundWire (`&swr2` primary + `&swr1` dependent on DATA lanes 2/3), the TLMM reset GPIO, `vreg_bob1_e0` mic-bias supply (`RPMH_REGULATOR_MODE_AUTO`), and `wcd-playback-dai-link` (`RX_CODEC_DMA_RX_0`) + `wcd-capture-dai-link` (`TX_CODEC_DMA_TX_3`) in `/sound`.
- **USB-C DisplayPort audio (`DISPLAY_PORT_RX_*`):** Inspect the compiled DTB's `/sound` DAI links to see the exact enabled DisplayPort controller indices for the board (for example, `DP0`/`DP1` on IdeaPad Slim 5 `15Q8Y11`, `DP0`/`DP2` on Acer Swift Spin 14 AI `SFSP14-Q51T`; on X1 boards with `qcom,x1e80100-sndcard` or `dell,xps13-9345-sndcard`, `linux-omarchy-dtbs`'s `_monitor_sound_links()` synthesizes missing DP DAI links for the enabled controllers). Match the AudioReach `.m4` topology backends and ALSA UCM `HDMI*` devices to those exact indices.
- **Install topology under `/usr/lib/firmware/updates/qcom/<soc>/`:** Overrides any future `linux-firmware-qcom` file cleanly without pacman file conflicts.
- **Couple `<board>-audio` runtime dependencies explicitly:** In `package_<board>-audio()` (not top-level `depends`, so CI can build before new versions are published), declare:
  - `alsa-ucm-conf>=<pkgver>-<pkgrel>`
  - `linux-omarchy-dtbs>=<pkgver>-<pkgrel>`
  - `qcom-firmware-<soc>-<vendor>-<board>` — ensures both fresh installs and existing machines running the audio migration automatically pull in the board's ADSP/CDSP/Iris firmware package.
- **Test audio quietly:** Never play loud audible test tones on remote laptops. Validate playback with silent `pw-play` streams, capture with `arecord` + RMS checks, verify `alsaucm -c hw:0 list _devices/HiFi`, and confirm zero SoundWire/PA faults in `dmesg`. For multi-speaker crossover/EQ work (such as 4-speaker woofer/tweeter boards like Dell XPS 13 9345), follow [`audio-tuning.md`](audio-tuning.md).

## 5. Board Firmware Packaging and `qcom-firmware-extract`

- **Use `provides=('qcom-firmware-<soc>-<vendor>-<board>')`:** `omarchy-iso` (`builder/qcom-oem-firmware.sh`) discovers `qcom-firmware-*` packages automatically. Put only `<board>-audio` in `install/omarchy-other-aarch64.packages`; do not add `<board>-firmware` there.
- **Compress packaged firmware under `/usr/lib/firmware/` with `xz -C crc32`:** Lets upstream `linux-firmware` take over later with zero file conflicts.
- **Keep ADSP, CDSP, and Iris OUT of `provided.d`:** `/usr/share/qcom-firmware-extract/provided.d/<compatible>.list` is strictly for firmware that UEFI starts before Linux and Linux never loads (such as `soccp.mbn` and `soccp_dtb.mbn`).
  - `qcom-firmware-extract` already detects packaged `.xz` images under `/usr/lib/firmware/` and skips Windows search for them.
  - Listing ADSP, CDSP, or Iris in `provided.d` causes `qcom-firmware-extract --retire` to skip them, leaving stale Windows copies in `/usr/lib/firmware/updates/` taking load priority over the packaged `.xz` images (and risking CDSP-vs-user-PD-shell ABI mismatches).
  - When the board's DT requests UEFI-booted `soccp*` images and the package ships a `provided.d/<compatible>.list`, assert in `<board>-firmware/test.sh` that `soccp*` are listed and ADSP/CDSP/Iris are not. Boards whose DT does not request UEFI-booted images need no `provided.d` list.
- **Watch `.gitignore` in `omarchy-pkgs`:** `*.tar.xz` is ignored by default. Stage vendor firmware tarballs with `git add -f` and verify with `git ls-files --stage` before committing.

## 6. Cameras (USB UVC Webcams and MIPI/CAMSS Relay)

- **USB webcams disconnecting under runtime PM (`EBUSY`):** Under `qualcomm-glymur-power`, some internal USB webcams on `a200000.usb` (such as SunplusIT `5986:2183` on IdeaPad Slim 5 `83RL`) disconnect and re-enumerate when USB L2 autosuspend engages. Fix in the board's boot leaf with a DMI-guarded udev rule scoped to the webcam's USB IDs — matching `ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="<vid>", ATTR{idProduct}=="<pid>"` (`ATTR{power/control}="on"`) and `ENV{DEVTYPE}=="usb_interface", DRIVER=="uvcvideo", ATTRS{idVendor}=="<vid>", ATTRS{idProduct}=="<pid>"` (`TEST=="../power/control", ATTR{../power/control}="on"`) — plus `omarchy-boot-cmdline set <board>-webcam usbcore.quirks=<vid>:<pid>:b` (`RESET_RESUME`).
- **MIPI / CAMSS cameras (`qualcomm-camera-relay`):** On boards using the camera relay, confirm WirePlumber hides the raw `libcamera` ISP device (for example, `platform-acb7000.isp` on Hamoa XPS 13 9345) so apps see only the working relay camera.

## 7. Interconnects, Power, Sleep, and Migrations

See [`snapdragon-power-tuning.md`](snapdragon-power-tuning.md) for measurement protocol and sleep debugging. Key bring-up checks:

- **Verify 0 deferred devices and 100% interconnect sync:** Check `/sys/kernel/debug/devices_deferred` is empty and every Qualcomm interconnect provider's `state_synced` sysfs attribute (`/sys/devices/platform/soc@0/*.interconnect/state_synced`) reports `1`. Missing USB-C repeaters or unused PCIe nodes (such as `pcie6`, `smb2370_*`) commonly block interconnect sync and inflate idle wattage.
- **Use `qualcomm-glymur-power >= 1-3` on X2 boards:** `1-3` keeps `a400000.usb` (USB-A multiport) awake for SuperSpeed hotplug while runtime-suspending USB-C controllers and combo PHYs.
- **Check both installed and repository versions in sleep migrations:** Do not short-circuit a sleep migration with plain `omarchy-pkg-present qualcomm-glymur-power` when requiring a minimum release (such as `>= 1-3`). Compare `pacman -Q qualcomm-glymur-power` with `vercmp`, verify the configured repo offers the required release (`pacman -Si qualcomm-glymur-power`, exiting `75` if older), and upgrade an older installed version with `sudo pacman -S --noconfirm --needed qualcomm-glymur-power` (because `omarchy-pkg-add` skips already-installed packages).
- **Delete `wakeup-event-action` from `switch-lid` in the board's `.dts`** and gate both the sleep leaf and sleep migration on `linux-omarchy-dtbs >= <pkgver>-<pkgrel>` AND the live DT having `/sys/firmware/devicetree/base/gpio-keys/switch-lid` present without `wakeup-event-action`. In the migration, exit `0` on unmanaged bootloaders or pinned device trees (matching `migrations/1798672202.sh`) so custom setups never stall the migration queue; otherwise call `omarchy-state set reboot-required` and `exit 75` until rebooted onto the new DTB.
- **No RTC alarm on many X2 boards:** `pmk8850_rtc` often carries `qcom,no-alarm`, so `rtcwake` cannot wake the machine remotely. Run `pm_test=platform` first, then verify a real physical lid-close/open sleep cycle and check `qcom_stats/{apss,cxsd,aosd,ddr}`.

## 8. Soak and Stress Testing Across Machines (`omarchy debug hw`)

Before promoting a new `linux-omarchy-aarch64` kernel or signing off on a Snapdragon laptop, run the repeatable hardware audit and soak battery across test machines to catch boot warnings, missing device links, IOMMU/NVMe bottlenecks, thermal/frequency drops, and `s2idle` teardown bugs:

- **Enable pseudo-NMI backtraces on EL2 test units only** — first confirm `journalctl -k -b | grep -E 'started at EL|GICD_CTLR|gunyah'` reports `CPU: All CPU(s) started at EL2`, and keep a known-good boot snapshot before rebooting. **Do not set `irqchip.gicv3_pseudo_nmi=1` on EL1 / Gunyah Snapdragon laptops** (for example, X1E Samsung Galaxy Book4 Edge 14, which boots at EL1 under `gunyah-hyp@80000000` with `GICv3: GICD_CTLR.DS=1, SCR_EL3.FIQ=0`): it hangs early kernel boot before mounting `/` or starting `systemd-journald`. On verified EL2 units, set it, reboot, and confirm `irqchip.gicv3_pseudo_nmi=1` in `/proc/cmdline` to improve backtrace capture on IRQ-disabled CPU lockups that otherwise time out as `unresponsive to backtrace IPI`:
  ```bash
  sudo omarchy-boot-cmdline set debug-nmi irqchip.gicv3_pseudo_nmi=1
  sudo omarchy-boot-rebuild
  ```
- **Test encrypted-root probe ordering explicitly:** On LUKS-encrypted laptops, wait past `deferred_probe_timeout` (10 s by default) at the unlock passphrase prompt on at least one boot, then check `/sys/class/devlink` (via `omarchy debug hw`) to confirm expected LPASS `VA -> macro` and `macro -> SoundWire` supplier links are still present.
- **Run the read-only hardware audit first (`sudo -v && omarchy debug hw`):**
  - Check `Boot Kernel Warnings (latest 50)` for known-bad patterns (`GICv3: SPI .* out of range`, `Unknown panel`, `debugfs: .* already exists`, `simulate_fw_crash`, `reserved memory is beyond device`, `regcache_sync_region`, `clk_core_disable`, `already disabled`, `CMD timeout for`, `PCIe Bus Error`, AER errors).
  - If `Unknown panel` appears, capture the automatically printed `Unknown Panel Raw EDID` hex block as starting evidence (alongside datasheet or sibling-panel timing validation) for a `drivers/gpu/drm/panel/panel-edp.c` entry.
  - Check `Storage & PCIe Power`: verify `max_hw_sectors_kb >= 512` (not clamped at `128`) on NVMe or UFS storage, and inspect `L1SubCtl1:` (`ASPM_L1.2+`) plus `Max snoop latency: 0ns` vs `LTR1.2_Threshold`.
  - Check `CPUIDLE & Deferred Probe`: verify `DT cluster_cl5 system-state: yes` and `Deferred devices: none`.
- **Run the active stress & soak battery (`sudo -v && omarchy debug hw --stress`):**
  - Runs CPU fork churn, all-core compute with peak temperature / frequency telemetry, incompressible filesystem write+fsync plus raw NVMe or UFS `O_DIRECT` read (falls back to the largest writable >= 256 MiB UFS `sd*` device when `/dev/nvme0n1` is absent; verify `iommu.passthrough=0` in `Cmdline`), and quiet PipeWire playback (ensure internal speakers are the default sink if testing LPASS/SoundWire speakers; the command prints the active `sink=`). Fails if any stage fails or new matching kernel warnings/errors appear after the pre-stress journal cursor.
  - Add `--wifi` to stress 5× reconnect cycles via the active Wi-Fi controller (`wpa_cli reassociate` waiting for `wpa_state=COMPLETED` when `wpa_supplicant` manages the interface, falling back to `nmcli connection down`/`up` on NetworkManager installs or `iwctl` `disconnect`/`connect` on standalone `iwd` installs; catches `ath12k` / MHI / AER issues).
  - Add `--sleep` to run a safe `pm_test=platform` suspend/resume callback dry-run (targeting `freeze` when `MemorySleepMode=s2idle` is configured or only `[s2idle]` is exposed, otherwise `mem`, and restoring `pm_test` to `none` on exit without bypassing screen lock or sleep hooks). Follow with 3–5 real `systemctl suspend` or physical lid-close/open cycles (both idle and with quiet audio active), record a timestamp before starting, and check `omarchy debug hw` (`qcom_stats` counts/durations) plus `journalctl -k -b 0 --since "<start>"` to confirm zero post-resume `simulate_fw_crash`, `regcache_sync_region`, or `clk_core_disable` errors.

## 9. Packaging Hygiene, Hardware Verification, and Merge Order

- **Always work in git worktrees** on both `omacom/omarchy-pkgs` and `omacom/omarchy`.
- **In `omacom/omarchy-pkgs`:**
  - Run `bin/release-owners <new-pkgs...>` and `bin/release-owners --check`.
  - Index every new `pkgbuilds/<pkg>/README.package.md` in `.greptile/files.json` scoped to `pkgbuilds/<pkg>/**`.
  - Run `tests/{pinned-sources.sh,package-metadata.sh,package-owners.sh,pkgname-unique.sh,recipe-hygiene.py}` and each new package's `test.sh`.
- **In `omacom/omarchy`:**
  - Register every new hardware leaf in `install/hardware/all.sh` and `install/helpers/logging.sh` (`aarch64-qualcomm`), and add `<board>-audio` to `install/omarchy-other-aarch64.packages`.
  - Add the verified model to `manual/03-omarchy-on.md`, disambiguating model numbers when a product family spans multiple generations or screen sizes.
  - Run `bash -n`, the new board test, `platform-packages-test.sh`, `platform-setup-test.sh`, `privileged-heredoc-test.sh`, `hw-platform-test.sh`, `qualcomm-device-trees-test.sh`, `I18N_STRUCTURAL=1 test/shell.d/i18n-test.sh`, and `python3 scripts/i18n-sync.py extract-scan --check`.
- **Verify the actual built CI `.pkg.tar.zst` artifacts on hardware before merging:** Install the CI artifacts via `pacman -U`, inspect `/usr/lib/firmware/updates/qcom/<soc>/<vendor>/<board>/` (note that `qcom-firmware-extract --retire` removes a node's extracted copies when they match the packaged replacements and retains them when contents differ, so check `dmesg` to confirm the intended firmware actually loads), rebuild the boot image, cold-reboot, and verify `omarchy-rollcall` passes 10/10 with `qcom-firmware-extract --list-missing` empty.
- **Strict merge order:** Merge the `omacom/omarchy-pkgs` PR first (PRs touching `linux-omarchy-efi-signed/**` require UI merge by a maintainer with review access — never bypass rulesets with `--admin`), wait for `publish.yml` to publish all packages to `edge/aarch64`, and only then merge the `omacom/omarchy` PR.
