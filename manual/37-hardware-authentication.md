# Hardware authentication

### Fingerprint authentication

A lot of laptops come with a fingerprint sensor to do authentication. You can use this with Omarchy by running _Setup > Security > Fingerprint_ in the Omarchy menu (`Super + Space`).

That opens a full-screen fingerprint that fills in as you touch the sensor. Behind it, Omarchy will install the fingerprint package, collect your print, verify it, and you'll be set to go using your fingerprint to unlock from the lock screen (which you can trigger with `Super + Ctrl + L`), enter sudo mode, and authorize system prompts.

Once the lock screen has turned the display off, the sensor rests to save power, so wake the screen with any key or the touchpad before touching it.

When your laptop lid is closed, the fingerprint prompt is automatically skipped, so you go straight to the password prompt instead of waiting on a sensor you can't reach. If you otherwise need to work on an external keyboard that doesn't have a sensor, just hit `CTRL + C`, when you're prompted for your fingerprint during `sudo`.

You can remove the fingerprint authentication under _Remove > Security > Fingerprint_ in the Omarchy menu.

### Fido2 authentication

If you're using a Fido2 device, you can set it up for `sudo` authentication using _Setup > Security > Fido2_ in the Omarchy menu (`Super + Space`). It covers `sudo` and system authorization prompts, though, not unlocking your computer.

You can remove the fido2 authentication under _Remove > Security > Fido2_ in the Omarchy menu.

### Face

On a laptop with an IR camera and a Copilot key, you can set up face authentication using _Setup > Security > Face_ in the Omarchy menu (`Super + Space`). It installs [Facelock](https://github.com/tyvsmith/facelock), enrolls your face, and offers it on the lock screen, for `sudo`, and in system authorization prompts.

The camera only looks once you press the Copilot key. A camera sees a face whether or not you meant to approve anything, so the press is what says yes; root reads it from the keyboard itself, so no program can fake it. Without a press, type your password as usual. A missed face doesn't count against your password lockout, and a locked-out account stays locked. Remote `sudo` over SSH always asks for the password.

The lock screen offers the face three times per lock, within an hour of locking. Set `LOCK_ATTEMPTS` and `LOCK_WINDOW_MINUTES` in `/etc/omarchy/face.conf` to change that.

You can remove face authentication, your face models and Facelock under _Remove > Security > Face_ in the Omarchy menu.
