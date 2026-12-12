# Hardware Authentication

You don't have to type your password every time. Omarchy supports fingerprint authentication, face unlock, and FIDO2 security keys. You can set them up from the Omarchy menu (`Super + Space`).

| | Fingerprint | FIDO2 key | Face unlock |
| --- | --- | --- | --- |
| Unlock from the lock screen | Yes | No | Yes |
| `sudo` in the terminal | Yes | Yes | No |
| System authorization prompts | Yes | Yes | No |

### Fingerprint authentication

Run _Setup > Security > Fingerprint_ in the Omarchy menu. That opens a full-screen fingerprint that fills in as you touch the sensor. Behind it, Omarchy installs the fingerprint package, collects your print, and verifies it.

From then on, you can use your fingerprint to unlock from the lock screen (which you can trigger with `Super + Ctrl + L`), enter sudo mode, and authorize system prompts.

A few things to know:

- Once the lock screen has turned the display off, the sensor rests to save power, so wake the screen with any key or the touchpad before touching it.
- When your laptop lid is closed, the fingerprint prompt is skipped automatically, so you go straight to the password prompt instead of waiting on a sensor you can't reach.
- If you otherwise need to work on an external keyboard that doesn't have a sensor, hit `Ctrl + C` when `sudo` prompts for your fingerprint.

Remove fingerprint authentication with _Remove > Security > Fingerprint_.

### Face authentication

Laptops with a compatible infrared camera can unlock the desktop with your face. Open _Setup > Security > Face Unlock_ in the Omarchy menu (`Super + Space`) to install Facelock and enroll your face for the lock screen.

The lock screen tries one scan when you wake the display or resume from suspend. Press Enter with the password field empty to scan on demand. Typing your password or pressing Escape cancels the scan. Fingerprint unlock also remains available if you have enrolled a fingerprint.

Some hybrid cameras advertise their RGB and infrared interfaces under the same name. The ThinkPad X1 Carbon Gen 10 with Luxvisions camera `30c9:0052` is one example. Use `sudo facelock devices` to identify the IR device, then match it to its interface-specific link with `ls -l /dev/v4l/by-path/`. Pass that link to `omarchy setup security face --camera=/dev/v4l/by-path/<ir-device>` to keep the same camera if Linux renumbers the video devices after a reboot.

At boot, Facelock waits up to 15 seconds for the camera saved by setup. If you already enabled face unlock before this change, run setup again to install the startup configuration.

If Enter reports a failure before the camera turns on, check the current boot’s PAM messages with `journalctl -b -t pam_facelock`. Facelock checks ownership of its configuration before starting a scan. If the log reports that the configuration must be owned by root but the file already is root-owned, check for a custom launcher using a private user namespace. Start the Omarchy shell with the standard launcher so PAM can see the file’s real owner.

You can remove it under _Remove > Security > Face Unlock_.

### FIDO2 authentication

If you're using a FIDO2 device, set it up with _Setup > Security > Security Key_. It covers `sudo` and system authorization prompts, but not unlocking your computer.

Remove it with _Remove > Security > Security Key_.
