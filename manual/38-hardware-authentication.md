# Hardware Authentication

You don't have to type your password every time. Omarchy can authenticate you with your laptop's fingerprint sensor or a FIDO2 security key. Both are set up from the Omarchy menu (`Super + Space`).

| | Fingerprint | FIDO2 key |
| --- | --- | --- |
| Unlock from the lock screen | Yes | No |
| `sudo` in the terminal | Yes | Yes |
| System authorization prompts | Yes | Yes |

### Fingerprint authentication

Run _Setup > Security > Fingerprint_ in the Omarchy menu. That opens a full-screen fingerprint that fills in as you touch the sensor. Behind it, Omarchy installs the fingerprint package, collects your print, and verifies it.

If a custom package provides your installed libfprint library, Omarchy keeps it during setup as long as the package is named something other than `libfprint` or `libfprint-git`. If `fprintd-list` is available, run `fprintd-list "$USER"` before opening setup to check whether fprintd sees the reader. If the command is missing, run the check after setup installs `fprintd`. If it reports `No devices available`, check that your driver supports your exact reader and that any required device data is installed. For a USB reader, use its USB ID to check compatibility.

From then on, you can use your fingerprint to unlock from the lock screen (which you can trigger with `Super + Ctrl + L`), enter sudo mode, and authorize system prompts.

A few things to know:

- Once the lock screen has turned the display off, the sensor rests to save power, so wake the screen with any key or the touchpad before touching it.
- When your laptop lid is closed, the fingerprint prompt is skipped automatically, so you go straight to the password prompt instead of waiting on a sensor you can't reach.
- If you otherwise need to work on an external keyboard that doesn't have a sensor, hit `Ctrl + C` when `sudo` prompts for your fingerprint.

Remove fingerprint authentication with _Remove > Security > Fingerprint_.

### FIDO2 authentication

If you're using a FIDO2 device, set it up with _Setup > Security > Security Key_. It covers `sudo` and system authorization prompts, but not unlocking your computer.

Remove it with _Remove > Security > Security Key_.
