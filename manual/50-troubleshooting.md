# Troubleshooting

This chapter is for when something is broken. Find your symptom below. For "how do I..." questions, see [the FAQ](51-faq.md).

If your problem isn't here, run `omarchy debug` in a terminal. Choose _Upload log_ and share the link in #omarchy-help on [Discord](https://omarchy.org/discord). If you're offline, choose _Save in current directory_ and share the log when you're back online.

## Installing and starting up

### The USB stick won't boot

Turn off **Secure Boot** in your UEFI settings (the firmware setup screen, also called the BIOS) before booting the stick, but leave **TPM 2.0** on. The installer can't start with Secure Boot on. You [set Secure Boot up](49-security.md#secure-boot) again once Omarchy is installed. See [Installing Omarchy](02-getting-started.md).

### I can't type the disk password at startup

You're probably on a Bluetooth keyboard. The disk password can't be entered from one at startup, just like you can't use a Bluetooth keyboard to enter the BIOS on a PC. Use a keyboard with a cable or a 2.4GHz dongle. See [Installing Omarchy](02-getting-started.md).

### Windows is gone from the boot menu

Run `omarchy boot backend` to see which bootloader you have. With `systemd-boot`, hold `Space` while the computer starts to show the menu, and if Windows isn't listed, pick Windows Boot Manager from your computer's own boot menu instead. With `limine`, run `limine-scan` to add Windows. See [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows asks for a BitLocker recovery key

That happens when Windows with BitLocker is started from Omarchy's boot menu. Start it from your computer's own boot menu instead. See [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot setup fails or reports an error

See the [Secure Boot troubleshooting table](49-security.md#troubleshooting).

## Updates

### An update broke my system

Roll back to the snapshot taken just before the update: see [system snapshots](48-system-snapshots.md). If that doesn't fix it, run `omarchy debug`, choose _Upload log_, and share the link in #omarchy-help on [Discord](https://omarchy.org/discord). As a last resort, `omarchy reinstall` puts back every default package and config, and overwrites your own config changes. See [resetting to the defaults](44-dotfiles.md#resetting-to-the-defaults).

## Logging in

### My password is rejected at login or sudo

You probably typed it wrong ten times and got locked out. The lockout clears on its own after two minutes.

If you have another administrator account, press `Ctrl + Alt + F2` to sign in to it at a text console and run `sudo faillock --reset --user <your-username>`. Otherwise, wait for the lockout to clear before trying again.

### My password is accepted, but I return to the login screen

A broken session environment file can prevent the desktop from starting even when your password is correct. This is especially worth checking after editing `~/.config/uwsm/env.d/`.

Press `Ctrl + Alt + F2`, log in with your normal username and password, and inspect the current boot's user journal:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Look for an error naming one of your environment files and move that file out of `env.d` before trying to log in again. For example, if the error names `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

A fatal error while an override runs can prevent the desktop from starting. A system snapshot rollback leaves these files in `/home` as they are.

Once you can log in, fix the saved copy before moving it back. `bash -n` catches syntax errors without running the file. Keep a working terminal open while testing changes.

### I get a new keyring prompt and my browser signs me out

When GNOME Keyring 51.1 saves an entry containing line breaks to a passwordless keyring, it can fail to read that keyring the next time you sign in. Browsers such as Chrome, Brave and Chromium can then lose access to the keys they use to open saved website sessions. To check for this failure, run:

```bash
journalctl -b --no-pager -g 'keyring was in an invalid or unrecognized format'
```

If the search finds nothing, this boot's journal doesn't confirm this problem. If it names a keyring such as `Default_keyring.keyring`, quit your browser and make a private copy of `~/.local/share/keyrings/` before changing anything. Keep the whole directory, including the `default` file and any replacement keyrings. The original may still hold your browser storage keys, and a replacement may hold newer credentials. Keep the backup out of shared or synced folders because passwordless keyrings can contain readable secrets.

If the keyring is still unreadable, stop here and see [the recovery discussion](https://github.com/omacom/omarchy/issues/12563). The steps below check automatic unlock on greetd **after** you've recovered your entries into an encrypted **Login** keyring (`~/.local/share/keyrings/login.keyring`).

1. Open _Passwords and Keys_ (install it with `omarchy pkg add seahorse` if needed). Check that **Login** contains your browser's original **Safe Storage** entry. If it's still in another keyring, keep both and finish recovery before continuing.
2. Right-click **Login** and choose _Change Password_ if you need to match your Linux account password. Then choose _Set as Default_.
3. If the desktop signs you in automatically, turn off autologin with `sudo omarchy-system-login --no-autologin`. Leave it off so the login screen can pass your password to the keyring.
4. Reboot and type your Linux account password at the desktop login screen.
5. Run `journalctl -b -u greetd --no-pager` and look for `gkr-pam: unlocked login keyring`. In _Passwords and Keys_, check that **Login** is already unlocked before opening your browser. If it's still locked, check that the passwords match and that you signed in with a password, then repeat step 4.

You may need to sign back into sites whose cookies were lost. If you change your account password later, update the **Login** keyring password in _Passwords and Keys_ too.

### The desktop won't start, or the machine has too little memory for it

Tiny is Omarchy with everything but the window manager taken away. You get Hyprland with your hotkeys and real windows, a small status bar with the workspaces, clock, and battery, and a small launcher on `Super + Space` that opens apps and reboots or shuts down. The top bar, panels, notifications, and animations stay off.

You'd want it in two cases: as a way back in when the full desktop won't come up, or to run a machine with very little memory (a 2 GB laptop, a Raspberry Pi) or one that should give all its memory to one job, like a local model.

To get in for one boot, when the desktop is broken:

1. Bring up the boot menu as the computer starts. On systemd-boot, hold `Space`. On Limine, press any key as soon as it appears. (`omarchy boot backend` told you which one you have, back when things worked; if you don't know, try both.)
2. On systemd-boot, pick _Tiny Omarchy_. On Limine, press `e` on the Omarchy entry and add `omarchy.tiny` to the end of the kernel command line.
3. Log in, open a terminal, and fix what's broken. The next boot is the full desktop again.

To stay in Tiny until you say otherwise:

1. Open the System menu (`Super + Escape`), hold `Ctrl`, and _Reboot_ turns into _Reboot into Tiny_. Or run `omarchy system tiny on`.
2. To come back, run `omarchy system tiny off`, which reboots into the full desktop.

`omarchy system tiny status` tells you which one you're in and which one the next boot will be.

A few things work differently in Tiny, because the parts that normally do them aren't running:

- Locking with `Super + Ctrl + L`, closing the lid, or suspending signs you out to the login screen. Nothing locks when the machine sits idle, but on a laptop the screen turns off after ten minutes without typing or moving the pointer (scrolling, clicking or touching alone doesn't count), and any key turns it back on. Videos and games keep it on.
- There are no notifications.
- Wi-Fi and Bluetooth are set up from the terminal: `nmtui` for Wi-Fi, and `omarchy bluetooth start` to turn Bluetooth on before you use `omarchy bluetooth`.
- Anything that would pop up a password prompt needs `sudo` in a terminal instead.
- Themes are changed with `omarchy theme set`.

## Keyboard and display

### All my Super hotkeys stopped working

On some ASUS ROG and TUF laptops, `Fn + Super` is an easy-to-miss chord that toggles a firmware Windows-key lock (meant for gaming so you don't leave a game by accident). Nothing on screen tells you it happened. While the lock is on, Super emits nothing at all, so every Omarchy hotkey that uses Super just stops, and it looks like Hyprland broke.

Press `Fn + Super` once before you dig into `~/.config/hypr/`, and if that doesn't bring Super back, press it again so you don't leave the lock on. This is not Fn-lock, which only changes what the F-key row does.

### Some apps are too large or too small on my display

GTK and X11 apps share one scale across all displays. With several screens connected, apps can look small on the denser one. If apps are oversized, check for a `GDK_SCALE` override in `~/.config/hypr/monitors.lua`. Pick a scale for your display in the display panel (`Super + Ctrl + D`) and restart the affected apps. See [monitors](34-monitors.md#when-some-apps-come-out-oversized).

For Spotify, you can use `Ctrl + Minus` to shrink the UI (and `Ctrl + Plus` to make it bigger).

## Hardware

### Is all my hardware working?

Run `omarchy rollcall` in a terminal. It checks the things that tend to go missing on new or unusual hardware, and says pass, fail, or skip for each, with the reason:

| Check | Passes when |
| --- | --- |
| `wifi` | The Wi-Fi adapter has a driver and NetworkManager can use it |
| `bluetooth` | The Bluetooth controller has a driver and is powered |
| `audio-output` | Speakers or headphones reach the sound system |
| `audio-input` | The built-in microphone does too (laptops) |
| `panel` | The built-in screen is connected (laptops) |
| `backlight` | The built-in screen's brightness can be set (laptops) |
| `touchpad` | The built-in touchpad is detected (laptops) |
| `graphics` | The desktop is drawn by the GPU, not the CPU |
| `battery` | Battery charge and health can be read |
| `services` | No system service has failed |

Hardware your machine doesn't have is skipped, and so is a radio you turned off yourself. Hardware that's there without a working driver is a failure.

Name the checks to run only some, like `omarchy rollcall wifi bluetooth`. It changes nothing and needs no password.

The report leaves out anything personal, like network names, serial numbers, and your username, so you can paste it straight into a [GitHub issue](https://github.com/omacom/omarchy/issues) or #omarchy-help on Discord.

### Wi-Fi, Bluetooth, audio, or the trackpad just stopped working

Before you reboot, try restarting the offending piece on its own. _Update > Hardware_ in the Omarchy menu (`Super + Space`) has Wi-Fi, Bluetooth, Audio, and Trackpad, and reloading one of those clears up the majority of "it worked five minutes ago" situations: a Bluetooth headset that won't reconnect, a trackpad that went dead after a suspend, sound that vanished when you unplugged a monitor.

### My external speakers aren't playing

Probably because they're not set as the primary output. Click the speaker icon on the right side of the top bar, and it opens the volume panel where you can pick the output device (and mix per-app volumes too).

### My laptop speakers sound off

On some laptops, Omarchy automatically applies a speaker tuning that corrects the built-in speakers' frequency response. `omarchy audio tuning status` tells you whether one is active on your machine, and `omarchy audio tuning off` turns it off if you'd rather hear the speakers raw.

### Suspend or hibernation doesn't work reliably

Not all hardware sleeps well. You can hide suspend with `omarchy toggle suspend` and remove hibernation with `omarchy hibernation remove`. See [power, sleep and hibernation](37-system-sleep.md).

### The camera on my Intel Mac doesn't show up

Its firmware is downloaded once the Mac has been online. See [the FaceTime HD camera](05-mac-support.md#the-facetime-hd-camera).

## Apps

### 1Password's authorization prompts for the SSH agent or CLI don't appear

There are two possible reasons:

1. Hardware acceleration is off. For the rich approval prompt to appear, _Settings > Advanced > Use Hardware Acceleration_ must be turned on in 1Password. This requires a reboot to begin working.
2. You haven't launched 1Password since booting up. Start it, and the prompts appear.

![1Password's Advanced settings with Use Hardware Acceleration ticked](images/troubleshooting-1password.webp)
