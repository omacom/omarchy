# Field notes: PowerEdge T410 and HP TouchPad

## 2026-12-15 | Wireless console and local telemetry

The T410 runs the console and integrates with Home Assistant. The TouchPad displays the console over Wi-Fi and draws its own battery and storage footer. These notes describe tests on a private installation, not features guaranteed by the [RC1 source prerelease](https://github.com/smilidon/omarchy-t410/releases/tag/touchpad-2026.12.13-rc1).

| Component | Verified | Not yet verified |
| --- | --- | --- |
| Wireless console | With USB disconnected, the TouchPad accepted a launch command over Wi-Fi and reported that its receiver and decoder were running. | Recovery after sleep or a cold boot. |
| Telemetry | The TouchPad sampled battery level, battery temperature and free space five minutes apart. Home Assistant recorded the tablet timestamps without triggering additional sensor reads. Samples older than six minutes become unavailable. | Battery-life improvement from the reduced sampling rate. |
| Lighting | The console displayed Home Assistant names and live state. Simulated ON/OFF requests exercised pending, confirmed and failed readback. | A physical tap that changes a real light and displays the resulting state. |
| Tricorder prototype | The Dell identified digits in synthetic images and colors in synthetic speech, including swapped pairings. A fixture passed through the USB media path. | Camera capture, human speech, audible response and return to the console in one cable-free trial. |

**Next hardware test:** Disconnect USB. Show the front camera a digit and speak a color chosen without telling the recognizer. The tablet must say both correctly and return to LCARS. Repeat with a different pair. A prerecorded fixture or USB transfer does not count as a pass.
