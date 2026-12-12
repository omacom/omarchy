# Hardware Authentication

You don't have to type your password every time. Omarchy can authenticate you with your laptop's fingerprint sensor or a FIDO2 security key. Both are set up from the Omarchy menu (`Super + Space`).

| | Fingerprint | FIDO2 key |
| --- | --- | --- |
| Unlock from the lock screen | Yes | No |
| `sudo` in the terminal | Yes | Yes |
| System authorization prompts | Yes | Yes |

### Fingerprint authentication

Run _Setup > Security > Fingerprint_ in the Omarchy menu. That opens a full-screen fingerprint that fills in as you touch the sensor. Behind it, Omarchy installs the fingerprint package, collects your print, and verifies it.

From then on, you can use your fingerprint to unlock from the lock screen (which you can trigger with `Super + Ctrl + L`), enter sudo mode, and authorize system prompts.

A few things to know:

- Once the lock screen has turned the display off, the sensor rests to save power, so wake the screen with any key or the touchpad before touching it.
- With the lid closed, `sudo` and system prompts go straight to the password. New installations also pause fingerprint unlock on the lock screen. To use a docked or USB reader with the lid closed, set `lock.fingerprintLidClosed` to `"try"` in `~/.config/omarchy/shell.json`. If your file has no such setting, fingerprint unlock stays available. Set it to `"skip"` to pause it.
- If you otherwise need to work on an external keyboard that doesn't have a sensor, hit `Ctrl + C` when `sudo` prompts for your fingerprint.

Remove fingerprint authentication with _Remove > Security > Fingerprint_.

### FIDO2 authentication

If you're using a FIDO2 device, set it up with _Setup > Security > Security Key_. It covers `sudo` and system authorization prompts, but not unlocking your computer.

Remove it with _Remove > Security > Security Key_.
