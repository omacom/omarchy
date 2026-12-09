# Googlebook integration: local draft only

This checkout prepares `aarch64-googlebook` for the **DX13267 / XPS Googlebook**, exact compatible `google,mica`, with Qualcomm device tree and coreboot firmware, without UEFI. It recovers the newer integration through `c29180073be1c9d9289bc492599c2eb00b1ab953` onto current `quattro`. A Mica tree booted through UEFI remains `aarch64-qualcomm`. Other Chromebooks are not qualified. Older Windows XPS 13 9345 audio source names do not identify this model.

**Keep this integration local while the safety gates below remain unresolved.** No partition writes, laptop access, push, PR or maintainer contact are authorized by this preparation.

## Hard gates before deployment

- Verify publication and audit the separately prepared Mica-only `omarchy-googlebook-boot` and `qcom-firmware-extract` packages in the intended channel. Both are in the authorized scope of this wave; integrating the audited published extractor does not need a new scope approval. A local candidate or passing fixture is not publication evidence.
- Kernel/device-tree first-shipped floors are `linux-omarchy` release **50** and `linux-omarchy-dtbs` release **146**. The owning thread reports live **51/147** verified. Do not regress to the recovered candidate's `37.1/116.1` floors. Confirm full published version strings and the boot package's dependency metadata before deployment; this draft follows repository convention of unversioned platform package names, not a validated release lockfile.
- Audit kernel and DTB payloads as well as the complete package dependency closure against the audio/fingerprint hold. The old candidate's kernel/DTB changes cannot be assumed audio-safe merely because this Omarchy diff adds no audio tuning. Re-check package hooks and installed files against the final artifacts.
- Boot and extractor operations must enforce the same exact Mica allowlist. The board tool owns validated partition identity/sizes, initramfs packing and safe image writes. `omarchy-boot-rebuild` calls `omarchy-googlebook-boot rebuild` directly, not a generic mkinitcpio/UEFI path, and verifies afterward. Confirm this contract against the final published implementation. Prove failure/recovery and interrupted writes on separately authorized hardware. Factory reset must refuse safely until implemented and qualified; dispatch registration here does not claim reset support.
- Retain Plymouth. A replacement splash needs measured final packed-image size against Mica's fixed boot partition and real unlock/boot qualification. No image-size or hardware test was performed here.
- The Mica firmware leaf runs only the firmware-only extractor with `--install --no-rebuild`, leaving the deferred hardware runner's final rebuild to the board tool. The extractor must gate its `modem_a` scan to exact `google,mica`. On Mica, standalone extraction must call `omarchy-googlebook-boot rebuild` directly when present; without it, fail nonzero with `--no-rebuild` guidance, never fall back to incidental Limine/UEFI tools. Other platforms should prefer canonical `omarchy-boot-rebuild` when installed, then retain their existing `limine-update`/mkinitcpio fallback. Extraction must not install topology/UCM, alter speaker gain or enable speakers. Do not broaden generic OEM firmware resolution onto Mica: it can resolve an entire support package from missing DSP firmware.
- Run upstream architecture CI and final fixture tests against published versions. Installer/image deployment remains a separate operational gate; no machine modifications are authorized here.

## Audio and fingerprint hold

No Mica UCM, topology link, speaker gain/tuning, fingerprint manifest or fingerprint enablement is included. In particular, the recovered `dell-xps-13-googlebook-support` package is rejected: it depends on the held `alsa-ucm-conf` candidate, installs the Mica topology alias and installs `fingerprint-readers`. There is no replacement empty support package or offline-mirror entry.

Only explicitly audited camera, boot-driver, watchdog and power-profile leaves are shared with UEFI Snapdragon. Generic firmware extraction, OEM resolution, DSP hibernation and UKI leaves remain Qualcomm-only; Mica has its own firmware-only leaf. Package composition still includes the normal distribution audio stack; the hold concerns new Mica enablement, not removing generic ALSA/PipeWire.

Existing manually installed fingerprint support is **unchanged**. This change does not add new detection or enablement, and does not block the generic fingerprint commands or installed manifests. The lifecycle's Mica enable/disable hooks remain no-ops, not newly supplied runtime entrypoints. An earlier local experiment with blanket Mica fingerprint refusal was removed before the final preparation.

## Recommended submission split (not permission to publish)

1. Keep the fixture completion-command repair with the integration's test prerequisites, not a separate opportunistic PR. It repairs a reproducible current-`quattro` test failure but is not a reason to start another shipping wave.
2. Keep detection, manifests/package composition, Depthcharge lifecycle/direct board-tool rebuild, UEFI/Secure Boot exclusions, Plymouth retention and firmware-only extractor integration together as a **local draft**, dependent on audited published boot/extractor/kernel/DTB packages. Detection alone would change live routing before its boot implementation is ready, so it is not a complete independently deployable slice.
3. Keep all new Mica audio and fingerprint work out of this wave. Releasing either hold requires an explicit scope decision and its own qualification.

Updates without the Googlebook boot package fail closed and do not offer a reboot; legacy Apple missing-package warnings remain unchanged. Backend `none` means no generic UEFI loader, not a usable generic boot fallback.
