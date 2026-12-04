# Troubleshooting

### The installer USB boots to a black screen (NVIDIA and some other GPUs)

If the Omarchy USB starts but the screen goes black before the installer appears — especially with a discrete NVIDIA card still connected — the live kernel is usually running and the display stack has failed modesetting. A useful check: if Caps Lock still toggles the keyboard LED on that black screen, the machine is alive and this is almost certainly a graphics handoff problem, not a dead stick.

Stock live images currently hide the boot menu (`timeout=0`), so there is often no chance to press `e` and add kernel parameters by hand. Do not put those parameters in another OS's bootloader (for example Ubuntu's GRUB on disk); that only affects that OS, not the USB.

Workarounds until a labelled fallback ships in the ISO:

1. In firmware, turn off Secure Boot (required anyway) and disable Fast Boot if the board has it, then boot the USB from the one-shot boot menu (often F11 / F12).
2. Remaster or edit the stick's `/boot/grub/grub.cfg` (and the matching loopback / syslinux entries if present) so the live `linux` line includes `nomodeset`. On many NVIDIA setups that is enough to keep the firmware framebuffer and reach the configurator.
3. If you briefly get a GRUB menu, highlight the Omarchy entry, press `e`, append `nomodeset` to the `linux` line, then boot with Ctrl+X (or F10).

A proper discoverable **safe graphics** boot entry for the ISO is tracked in [omacom-io/omarchy-iso#110](https://github.com/omacom-io/omarchy-iso/pull/110), with reports in [basecamp/omarchy#7045](https://github.com/basecamp/omarchy/issues/7045) and [basecamp/omarchy#7061](https://github.com/basecamp/omarchy/issues/7061).

### I broke my system with an update!

First try to [rollback your system](47-system-snapshots.md) the version before your recent update. If that doesn't work, use `omarchy-debug` to share with your problem on #omarchy-help in the Discord. And if all that fails, you can reinstall the defaults configs and packages using `omarchy-reinstall`.

### Why are some apps so large on my display?

Omarchy assumes a 2x high-resolution display for GTK and X11 apps, so it sets `GDK_SCALE` to 2 until you choose a scale in the display panel (`Super + Ctrl + D`). If you're on a 1x display and GTK or X11 apps come out oversized, pick 1x for it in the display panel, or add `hl.env("GDK_SCALE", "1")` to `~/.config/hypr/monitors.lua` (and then restart any app that's oversized). See [the manual on monitors](33-monitors.md).

For Spotify, you can use `Ctrl + Minus` to shrink the UI (and `Ctrl + Plus` to make it bigger).

### Why did all my Super key binds stop working?

On some ASUS ROG and TUF laptops, `Fn + Super` is an easy-to-miss chord that toggles a firmware Windows-key lock (meant for gaming so you don't leave a game by accident). Nothing on screen tells you it happened. While the lock is on, Super emits nothing at all — so every Omarchy bind that uses Super just stops, and it looks like Hyprland broke.

Press `Fn + Super` once before you dig into `~/.config/hypr/`, and if that doesn't bring Super back, press it again so you don't leave the lock on. This is not Fn-lock, which only changes what the F-key row does.

### My Wi-Fi, Bluetooth, audio, or trackpad just stopped working

Before you reboot, try restarting the offending subsystem on its own. _Update > Hardware_ in the Omarchy menu has Wi-Fi, Bluetooth, Audio, and Trackpad, and reloading one of those clears up the majority of "it worked five minutes ago" situations — a Bluetooth headset that won't reconnect, a trackpad that went dead after a suspend, sound that vanished when you unplugged a monitor.

### Why are my external speakers not playing?

Probably because they're not set as the primary output. Click on the speaker icon on the right side of the bar, and it'll open the volume popup where you can pick the output device (and mix per-app volumes too).

### My laptop speakers sound off

On some laptops, Omarchy automatically applies a speaker tuning that corrects the built-in speakers' frequency response. `omarchy audio tuning status` tells you whether one is active on your machine, and `omarchy audio tuning off` turns it off if you'd rather hear the speakers raw.

### Why can't I login or sudo with my password?

You probably typed it wrong ten times and got locked out. The lockout clears on its own after two minutes. If you can't wait, and this is happening on the lock screen, you can hit `CTRL + ALT + F2` to start a new TTY where you can login as root, then run `faillock --reset --user [your-username]`. That'll reset the lockout, and you're good to go.

### My password is accepted, but I return to the login screen

A broken session environment file can prevent the desktop from starting even when your password is correct. This is especially worth checking after editing `~/.config/uwsm/env.d/`.

Press `Ctrl + Alt + F2`, log in with your normal username and password, and inspect the current boot's user journal:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Look for an error naming one of your environment files, such as `bad substitution`, just before a message that the env output mark was not found. Move that file out of `env.d` before trying to log in again. For example, if the error names `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM skips a file with a syntax error, but a fatal error that only shows up while the file runs, like `bad substitution`, can still prevent the desktop from starting. A system snapshot rollback does not repair these files, because `/home` is not rolled back.

Once you can log in, fix the saved copy before moving it back. `sh -n` catches syntax errors without running the file, but cannot catch every error that occurs when it is sourced. Keep a working terminal open while testing changes.

### Why isn't my 1Password authorization prompts for 1Password SSH Agent / CLI appearing?

This can happen for 2 reasons:

In order for the rich approval prompt to appear, Settings > Advanced > Use Hardware Acceleration must be turned on. _Note: This requires a reboot to begin working._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Or if you haven't launched 1Password since booting up, the prompt will not appear.
