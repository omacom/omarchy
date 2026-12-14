# Hardware Authentication

You don't have to type your password every time. Omarchy can authenticate you with your laptop's fingerprint sensor, a FIDO2 security key, or your face. All are set up from the Omarchy menu (`Super + Space`).

| | Fingerprint | FIDO2 key | Face |
| --- | --- | --- | --- |
| Unlock from the lock screen | Yes | No | Yes |
| `sudo` in the terminal | Yes | Yes | Yes |
| System authorization prompts | Yes | Yes | Yes |

### Fingerprint authentication

Run _Setup > Security > Fingerprint_ in the Omarchy menu. That opens a full-screen fingerprint that fills in as you touch the sensor. Behind it, Omarchy installs the fingerprint package, collects your print, and verifies it.

From then on, you can use your fingerprint to unlock from the lock screen (which you can trigger with `Super + Ctrl + L`), enter sudo mode, and authorize system prompts.

A few things to know:

- Once the lock screen has turned the display off, the sensor rests to save power, so wake the screen with any key or the touchpad before touching it.
- When your laptop lid is closed, the fingerprint prompt is skipped automatically, so you go straight to the password prompt instead of waiting on a sensor you can't reach.
- If you otherwise need to work on an external keyboard that doesn't have a sensor, hit `Ctrl + C` when `sudo` prompts for your fingerprint.

Remove fingerprint authentication with _Remove > Security > Fingerprint_.

### FIDO2 authentication

If you're using a FIDO2 device, set it up with _Setup > Security > Fido2_. It covers `sudo` and system authorization prompts, but not unlocking your computer.

Remove it with _Remove > Security > Fido2_.

### Face authentication

On a laptop with an IR camera and a Copilot key, run _Setup > Security > Face_. Omarchy installs [Facelock](https://github.com/tyvsmith/facelock), enrolls your face, and offers it on the lock screen, for `sudo`, and in system authorization prompts.

The camera only looks once you press the Copilot key. A camera sees a face whether or not you meant to approve anything, so the press is what says yes. Root reads it from the keyboard itself, so no program can fake it. When nothing is waiting for your face, the key still opens the Omarchy menu.

A few things to know:

- Without a press, type your password as usual.
- A `sudo` with no terminal, like one a coding agent runs, opens a dialog that shows the command and takes the Copilot key or your password. Press `Esc` to refuse it.
- The lock screen offers your face three times per lock, within an hour of locking. After that it asks for your password until you unlock. Set `LOCK_ATTEMPTS` and `LOCK_WINDOW_MINUTES` in `/etc/omarchy/face.conf` to change that.
- A missed face doesn't count against your password lockout, and a locked-out account stays locked.
- A `sudo` over SSH from another computer can use your face only while you're signed in here, as the same user, with the screen unlocked. This screen then shows the same dialog, naming the computer it comes from. Press the Copilot key, or type your password in either place. Otherwise it asks for the password over SSH.

Remove face authentication, your face models, and Facelock with _Remove > Security > Face_.
