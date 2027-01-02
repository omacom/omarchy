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

## 2026-12-16 | Idle rendering on the wireless console

The private TouchPad deployment pauses the decorative ship after 15 seconds without input. The pause gates only the ship animation timer; telemetry and controls are intended to remain live. The paused windows did not establish end-to-end delivery of a fresh tablet sample to Home Assistant or a changed light state back to the console. This changes neither the server screensaver nor the tablet's sleep policy.

**Why stop the animation at its source?** [Qt Quick](https://doc.qt.io/qt-6/qml-qtquick-animation.html#running-prop) supports starting and stopping animations explicitly. [Wayland frame callbacks](https://wayland.freedesktop.org/docs/html/apa.html#protocol-spec-wl_surface-request-frame) pace drawing; an unattended but visible surface is not an invisible surface. Likewise, for a future browser client, the [Page Visibility API](https://developer.mozilla.org/en-US/docs/Web/API/Page_Visibility_API) can detect a hidden page, not a person walking away from a visible kiosk. Keep shared Home Assistant state delivery independent of decorative drawing.

**Test:** One T410, one connected wireless TouchPad, same stream settings; four idle windows of 12.50–12.55 seconds. First we sampled the original, continuously animated configuration. We installed the idle-pause version and waited 18 seconds without input (longer than the 15-second timeout) before taking two consecutive samples. We then restored the original configuration and waited 3 seconds before the final animated sample. Neither wait was included in a measurement window.

For each window, we divided the change in Linux process CPU ticks (`/proc/<pid>/stat`, including waited-for children) by ticks per second and elapsed monotonic time. Stream kb/s uses the change in TCP `bytes_acked` (`ss -tin`) on the same tablet connection, not total Wi-Fi traffic. Ranges are observations, not confidence intervals. CPU is percent of **one logical CPU**, not percent of the server.

| T410 metric | Animated | Paused |
| --- | ---: | ---: |
| Compositor CPU | 49–50% | 6–7% |
| Panel CPU | 22–23% | 4–6% |
| Encoder CPU | 9–10% | 1–2% |
| Stream payload acknowledged by the tablet | 9.9–13.5 kb/s | 2.1–4.0 kb/s |

Restoring animation restored the higher load. In an offscreen input test the first tap after inactivity both resumed animation and changed the console theme. All 11 simulated lighting controls passed; no physical light was operated. Physical first-tap response, host watt-hours, tablet battery runtime and multi-stream scaling were not measured. A useful next comparison is static idle with one viewer versus no viewers, measuring host and client energy separately and timing the first usable frame on reconnect.

## 2026-12-24 | PERC, memory and event logging

Backed up all 512 entries in the full BMC event log as raw records and text. Verified both checksums before clearing it. The BMC logged the reset. The archive can't tell us what happened while the log was full.

MegaCLI read both PERC 6/i virtual disks as optimal. VD0 uses write-back; VD1 uses write-through by configuration. The battery reported optimal at 86% and 29 °C, with no replacement requested. The 2024 battery alerts don't establish a failure today. All six physical disks returned SMART health OK.

Both memory controllers showed zero corrected and zero uncorrected errors. rasdaemon was recording memory and machine-check events; its new database had zero records. That's a baseline, not a lifetime error count.

The Xeons were running microcode 0x1f. Linux still reported MDS vulnerable and residual L1TF exposure with Hyper-Threading enabled. No CPU, BIOS or RAID settings changed, and no firmware was flashed.

For watts, read the IPMI sensor named `System Level`: it reported 182 W at the time of the check. This BMC rejected the DCMI power-reading command. An unsupported reading isn't zero watts.
