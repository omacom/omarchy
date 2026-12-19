# Power, Sleep & Hibernation

This chapter covers how your machine saves power: the power profile it runs in, suspend (sleep, with your session kept in memory), and hibernation (your session saved to disk and the machine powered off). Suspend is on by default. Hibernation takes one command to set up. If either misbehaves on your hardware, you can turn it off.

### Power profiles

A power profile trades performance against battery life. On a laptop, Omarchy remembers your profile separately for plugged in and running on battery, and switches between the two as you plug and unplug. Out of the box that means performance on AC and balanced on battery.

The quickest way to change it is the power panel in the top bar (`Super + Ctrl + P`), which lists the profiles your machine offers. On supported laptops it also sets a charge limit, with a top-up to 100% for when you travel.

![The power panel showing battery charge, health, a day of battery history, and the three power profiles](images/power-panel.webp)

From the terminal:

| Command | What it does |
| --- | --- |
| `omarchy powerprofiles list` | Shows the profiles your machine offers |
| `omarchy powerprofiles set autodetect power-saver` | Sets the profile for the state you're currently in |
| `omarchy powerprofiles set battery power-saver` | Sets the profile for a state by name, without unplugging anything |

Whatever you pick is what you'll get back the next time you're in that state.

On a machine with very little memory, or one that should give everything it has to a single job, you can run Omarchy without the top bar, panels, and animations at all. See [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Toggle suspend

Suspend is in the system menu, under _System_ in the Omarchy menu or on `Super + Esc`. Closing a laptop's lid on battery suspends too (see [monitors](34-monitors.md#extending-and-mirroring-laptop-displays) for what the lid does when you're plugged in).

If suspend doesn't work consistently on your machine, run `omarchy toggle suspend` in the terminal to hide the option from the system menu. The same command brings it back.

### Toggle hibernation

Hibernation isn't set up until you ask for it:

1. Make sure you have the disk space. Hibernation creates a `/swap` volume on your boot drive the size of your RAM, so on a 32GB machine, you'll always need 32GB+ free for it.
2. Run `omarchy hibernation setup` in the terminal.
3. Look for the hibernate option in the system menu (_System_ or `Super + Esc`), and see if it works consistently on your system.

If it doesn't, remove it again with `omarchy hibernation remove`.

When an update replaces the running kernel, hibernation pauses until you reboot, because the saved image can only be restored by the kernel that wrote it. On Limine, hibernation stays available after the update when a snapshot entry still boots the running kernel: the next boot goes through that entry to resume, and any other boot is unaffected. Without such an entry, or while the firmware can't store the one-time boot choice (its settings memory is full) or another boot entry is queued, such as during a boot-loader switch trial, hibernation stays paused until you reboot. If the machine hangs or loses power before the image is complete, the next boot goes once into that snapshot entry, which boots read-only; a normal reboot returns to the default. You can still use ordinary suspend.

Hibernation works with either bootloader (systemd-boot or Limine), but not while [Secure Boot](49-security.md#secure-boot) is on, and it isn't available on Apple Silicon Macs.

### NVIDIA DGX Spark and other GB10 machines

On NVIDIA GB10 machines, such as the DGX Spark and the ASUS Ascent GX10, suspend and hibernation are turned off, as they are in NVIDIA's DGX OS, because sleep hasn't been shown to work on that hardware yet. The suspend toggle and hibernation setup don't apply there.

To turn sleep back on anyway, remove `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` with `sudo rm`. Suspend then returns to the menu, and hibernation can be set up as on other machines. Running `sudo omarchy apply hardware --install-user "$USER"` puts the file back.
