# Googlebook integration: draft review and deployment gates

This integration adds `aarch64-googlebook` for the **DX13267 / XPS Googlebook**, exact compatible `google,mica`, with Qualcomm device tree and coreboot firmware, without UEFI. A Mica tree booted through UEFI remains `aarch64-qualcomm`. Other Chromebooks are not allowlisted. Older Windows XPS 13 9345 audio source names do not identify this model. This is draft software integration, not hardware qualification or deployment approval.

## Package status and channel

The coordinated package contributions are merged: [omarchy-googlebook-boot #5252](https://github.com/omacom/omarchy-pkgs/pull/5252) and [qcom-firmware-extract #5250](https://github.com/omacom/omarchy-pkgs/pull/5250). The owning contribution's published-package audit on 2026-12-12 verified `omarchy-googlebook-boot 1-4` and `qcom-firmware-extract 1-11` in `edge/aarch64` by downloaded checksums and package metadata. Publication is no longer an outstanding source-merge prerequisite; it does not establish hardware safety or close the final dependency/payload audit.

That audit's current foundation snapshot is `linux-omarchy 7.3.8-10` and `linux-omarchy-dtbs 7.3-165`; the latter depends on `linux-omarchy>=7.3.8-10` and `systemd-stub-omarchy`. These are dated observations, not new minimum-version promises. Historical first-shipped floors were kernel `7.3.6-50` and DTBs `7.3-146`, not the recovered candidate's `37.1/116.1`. Re-check the live repository and final dependency metadata before use. Platform package lists follow repository convention with unversioned names; they are not a release lockfile.

The shared aarch64 pacman templates and default `stable` channel are unchanged. The package verification above concerns **edge only**: this draft does not assert stable availability or switch existing machines to edge. Installer/image channel selection and a complete matching package set must be explicit before separately authorized deployment.

## Hard gates before deployment

- Finish the live published dependency-closure, package-hook and payload audit, including kernel, DTBs and `systemd-stub-omarchy`, against the audio/fingerprint hold. Merged source and a passing local fixture cannot establish the safety of all distributed artifacts. Re-check final versions and hashes when the repository changes.
- Boot and extractor operations must enforce the same exact Mica allowlist. The board tool owns validated partition identity/sizes, initramfs packing and safe image writes. `omarchy-boot-rebuild` calls `omarchy-googlebook-boot rebuild` directly, not a generic mkinitcpio/UEFI path, requires a verification entrypoint and verifies afterward. Confirm this contract against the final published implementation. Prove failure/recovery and interrupted writes on separately authorized hardware. **Factory reset is unsupported and must refuse safely**; dispatch registration does not claim reset support.
- Retain Plymouth. A replacement splash needs measured final packed-image size against Mica's fixed boot partition and real encrypted-unlock/boot qualification. No image-size or hardware test is claimed by this integration.
- The Mica firmware leaf runs only the firmware-only extractor with `--install --no-rebuild`, leaving the final hardware-setup rebuild to the board tool. On image first boot, the boot package's `setup-boot image-first-boot` requests the deferred runner's final rebuild; the runner retains the request, baseline and queue on discovery, build or verification failure and clears them only after a successful verified rebuild and sync. Confirm the final package contract, not just the fixture.
- The extractor must gate its `modem_a` scan to exact `google,mica`. On Mica, standalone extraction must call `omarchy-googlebook-boot rebuild` directly when present; without it, fail nonzero with `--no-rebuild` guidance, never fall back to incidental Limine/UEFI tools. Other platforms should prefer canonical `omarchy-boot-rebuild` when installed, then retain their existing `limine-update`/mkinitcpio fallback. Extraction must not install topology/UCM, alter speaker gain or enable speakers. Do not broaden generic OEM firmware resolution onto Mica: it can resolve an entire support package from missing DSP firmware.
- Run upstream architecture CI and final fixture tests against published versions. Installer/image deployment remains a separate operational gate. This draft does not authorize laptop installation, reboot, physical partition writes, firmware flashing or hardware tests.

## Audio and fingerprint hold

No new Mica UCM, topology link, speaker gain/tuning, fingerprint manifest or fingerprint enablement/detection is included. In particular, the recovered `dell-xps-13-googlebook-support` package is rejected: it depends on the held `alsa-ucm-conf` candidate, installs the Mica topology alias and installs `fingerprint-readers`. There is no replacement empty support package or offline-mirror entry. The final published dependency closure and payloads must satisfy the same hold transitively.

Only camera, boot-driver, watchdog and power-profile leaves are shared with UEFI Snapdragon. Generic firmware extraction, OEM resolution, DSP hibernation and UKI leaves remain Qualcomm-only; Mica has its own firmware-only leaf. Package composition still includes the normal distribution audio stack; the hold concerns new Mica enablement, not removing generic ALSA/PipeWire.

Existing manually installed fingerprint support is **unchanged**. This change does not block the generic fingerprint commands or installed manifests. The lifecycle's Mica enable/disable hooks remain no-ops, not newly supplied runtime entrypoints.

## Review scope

Keep the fixture completion-command prerequisite with this integration, not a separate repair PR. Keep detection, manifests/package composition, Depthcharge lifecycle/direct board-tool rebuild, UEFI/Secure Boot exclusions, Plymouth retention and firmware-only extractor integration together in one **draft PR**. Detection alone would change live routing before its boot implementation is ready, so it is not an independently deployable slice. New Mica audio and fingerprint work remain outside this contribution and require their own explicit scope decision and qualification.

Updates without the Googlebook boot package fail closed and do not offer a reboot; legacy Apple missing-package warnings remain unchanged. Backend `none` means no generic UEFI loader, not a usable generic boot fallback.
