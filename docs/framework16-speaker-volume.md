# Framework 16 Ryzen AI 300 speaker volume

On the tested Framework 16 (Ryzen AI 300, Realtek ALC285 subsystem `f111000d`), desktop volume turned down both channels of `Speaker` while leaving `Bass Speaker` at 0 dB. Their relative levels changed, making the sound thin at low volume.

The labels **appear swapped**: repeated isolated-tone recordings found `Speaker` supplied most of the low and mid-frequency output, while `Bass Speaker` was comparatively weighted toward treble. At 300 Hz, `Speaker` was 34–37 dB stronger; at 1 kHz, about 23 dB stronger. These built-in-microphone measurements establish acoustic contributions, not the identity of individual physical drivers.

## Fix

Enable software volume for the affected codec and set `Master`, `Speaker`, and `Bass Speaker` to 0 dB. Desktop volume then scales the complete output without changing its tonal balance. Both speaker controls receive the same gain, so swapping their names later will not affect the fix. The hidden `omarchy-apply-framework16-speaker-levels` initializer unmutes `Master` but preserves the speaker switches. ALSA UCM owns those route switches and turns them off when headphones are selected; changing gain must not turn the speakers back on.

The installer and migration install a per-user WirePlumber rule and create a `wireplumber.service.wants` link to `/usr/lib/systemd/user/omarchy-framework16-speaker-levels.service`. The unit stays package-owned, so future package updates apply to existing users. Setup works without a live user manager. Existing mixer files and symlinks stay in place; custom or unavailable mixer configuration is preserved without enabling the service. A missing mixer rule is copied atomically so interrupted setup can finish on retry. Setup never writes a top-level user service definition or changes an existing override or mask.

The `omarchy-settings` and `omarchy-settings-dev` recipes in `omarchy-pkgs` must include the vendor-unit install entry before packages containing this setup and migration ship.

Before applying the managed configuration, setup requires the packaged vendor unit and executable `/usr/bin/omarchy-apply-framework16-speaker-levels`. If either is unavailable, it returns status 75 before creating directories, copying the mixer rule or changing enablement. The migration runner leaves the migration pending, holds back later migrations and allows the update to continue. A subsequent migration run retries after matching packages are installed. Unsupported hardware and custom mixer configuration remain untouched without waiting for these packages.

Normal user finalization runs once, and the migration is marked complete only after setup succeeds. Explicitly rerunning setup reapplies the enablement link, including after `systemctl --user disable`; a user mask continues to prevent the service from running. Reboot applies the setup without interrupting playback during installation.

After WirePlumber starts, the initializer discovers the card, verifies software volume is active and all required controls exist, then sets their levels. Discovery timeouts retry after five seconds, subject to a systemd limit of four total starts within five minutes. Successful starts and manual or WirePlumber-triggered restarts also consume this allowance; it is a start-rate limit rather than a fresh discovery retry budget for each invocation. Once exhausted, automatic retries stop. A later requested start can run after the interval expires, or the counter can be cleared explicitly. Each attempt has a 30-second startup timeout; control failures and hung attempts remain failed without retrying. Desktop volume and mute are preserved.

After correcting a persistent discovery or configuration failure, or when rapid audio-service restarts exhaust the start-rate limit, reset the failed service and start it again:

```bash
systemctl --user reset-failed omarchy-framework16-speaker-levels.service
systemctl --user start omarchy-framework16-speaker-levels.service
```

## Validation

`test/shell.d/audio-pactl-test.sh` covers the Framework setup and initializer using the real hardware detection commands against temporary DMI attributes. It checks deferral without configuration writes when the vendor unit is missing or the initializer is missing or non-executable, successful retry once both are available, offline enablement, recovery from interrupted copying and enablement, preservation of custom configuration, and initialization only with matching hardware, active software volume and a complete control layout. A stateful mixer fixture verifies the resulting gains, preservation of enabled and disabled speaker routes, and isolation from other sound cards, including delayed discovery. These checks assert behavior without depending on command order or retry counts.

Before test consolidation, native WirePlumber matching checks and an isolated user-systemd delayed-discovery retry check passed against the unchanged production files. Those were additional validation; the permanent suite no longer needs a C compiler, WirePlumber development files or a live user manager for this fix.

Earlier hardware checks, before the route-switch correction, confirmed startup initialization, stable 0 dB speaker levels across desktop volume changes, and persistence across an Off-to-HiFi profile cycle, suspend/resume, and reboot with the speakers selected. The corrected initializer still needs boot and WirePlumber-restart checks with wired headphones selected: both speaker switches must remain off and the speakers silent. Unplugging headphones must restore balanced speaker output, and desktop volume and mute must remain unchanged. Independent hardware confirmation is required at the final PR head.

The companion packaging repository provides `tests/framework16-speaker-artifacts.sh SETTINGS_PACKAGE RUNTIME_PACKAGE` for release and development package pairs built from this source. It checks the package-owned unit, its executable target, and the mixer rule together.

[Upstream volume issue](https://github.com/NixOS/nixos-hardware/issues/1743) · [Framework discussion](https://community.frame.work/t/framework-16-speaker-volume-curve-issue/78591?page=2)
