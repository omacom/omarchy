# Hardware Authentication

You don't have to type your password every time. Omarchy can authenticate you with your laptop's fingerprint sensor or a FIDO2 security key. Both are set up from the Omarchy menu (`Super + Space`).

| | Fingerprint | FIDO2 key |
| --- | --- | --- |
| Unlock from the lock screen | Yes | No |
| `sudo` in the terminal | Yes | Yes |
| System authorization prompts | Yes | Yes |

### Fingerprint authentication

Run _Setup > Security > Fingerprint_ in the Omarchy menu. That opens a full-screen fingerprint that fills in as you touch the sensor. Behind it, Omarchy installs the fingerprint package, collects your print, and verifies it.

By default, you can then use your fingerprint to unlock the screen (`Super + Ctrl + L`), enter sudo mode, and authorize system prompts. If fingerprint sudo was turned off, enrolling a print leaves it off for everyone.

Open _Setup > Security > Fingerprint_ again to manage your saved fingerprints. Select a print to name it, verify it, or remove just that print. You can add another finger and choose separately whether to use fingerprints for screen unlock and for sudo. The unlock choice applies to your account. The sudo setting applies to every user with enrolled fingerprints. These switches leave authorization for system prompts alone. If setup stopped after saving your print, choose _Try again_ to verify it and finish setup. If you closed the panel, reopen it to enable fingerprints for system prompts, screen unlock, or sudo individually.

A few things to know:

- Once the lock screen has turned the display off, the sensor rests to save power, so wake the screen with any key or the touchpad before touching it.
- When your laptop lid is closed, the fingerprint prompt is skipped automatically, so you go straight to the password prompt instead of waiting on a sensor you can't reach.
- If you otherwise need to work on an external keyboard that doesn't have a sensor, hit `Ctrl + C` when `sudo` prompts for your fingerprint.

Remove fingerprint authentication with _Remove > Security > Fingerprint_.

### FIDO2 authentication

If you're using a FIDO2 device, set it up with _Setup > Security > Security Key_. It covers `sudo` and system authorization prompts, but not unlocking your computer.

Remove it with _Remove > Security > Security Key_.
