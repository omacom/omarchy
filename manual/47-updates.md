# Updates

One menu entry keeps everything current: _Update > Omarchy_ in the Omarchy menu (`Super + Space`), clicking the update icon in the top bar, or running `omarchy update` in a terminal. It updates Omarchy itself and every package on the system, and takes a [snapshot](48-system-snapshots.md) first, so a bad update is never more than a restart away from being undone.

When a new release is out, a circle arrow icon appears to the right of your clock. Click it to open the System Update panel.

![The update icon next to the clock in the top bar](images/update-available.webp)

### The System Update panel

Opening _Update > Omarchy_ or clicking the top-bar icon launches Omarchy's built-in System Update panel without needing a terminal window:

- **Pre-flight check:** See how many Omarchy and system packages are pending and their version changes (`p` toggles the package list) before starting, along with disk-space and connectivity checks.
- **Native authentication:** Press `Enter` on _Update Now_ and authorize in Omarchy's native password dialog. Pressing `Esc` cancels cleanly back to the pre-flight view before anything changes.
- **Live progress and console:** Follow the update across its five stages (`Prepare`, `Packages`, `Migrate`, `Apps & tools`, `Verify boot`), press `c` at any time to inspect the live console log (`j`/`k` to scroll, `G` to follow), or press `t` to pop out into a real terminal (`Ctrl+Q` returns to the panel).
- **Inline prompts:** Package conflicts, multi-provider choices, and migration confirmations appear inline with keyboard shortcuts (`y`/`n`, `j`/`k`, `Enter`). If neither answer is selected, choose one before pressing `Enter`. Unrecognized or sensitive prompts hand over to the terminal automatically.
- **Stay out of your way:** Press `Esc` while an update is running to hide the panel and keep working—the top bar shows live status and alerts you if a prompt needs your answer, and the run continues seamlessly across shell restarts.
- **Safe finish:** When a kernel or Hyprland update requires a restart, the panel shows why and offers _Reboot Now_ only after boot files pass verification. If verification fails or an initramfs build warns, the panel withholds reboot and offers a retry. The warning stays visible even after you log out and the session log is gone.

Updates started directly with `omarchy update` in a terminal still work the same way; while one is running, the top bar tracks its progress and opening the panel shows its live log read-only.

### What an update does

Omarchy itself is installed as regular pacman packages (pacman is Arch's package manager) from the [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). An update:

1. Takes a snapshot of the system as it is.
2. Installs [the latest Omarchy release](https://github.com/omacom/omarchy/releases) and updates all system packages from the [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Runs any pending migrations, the small scripts that bring your existing setup in line with the new release.
4. Updates packages from the [AUR](https://aur.archlinux.org/), if you've installed any.

### Don't update with pacman or yay directly

If you're already familiar with Arch, you might be tempted to just run `pacman -Syu` or `yay -Syu` yourself. But then you'd miss the snapshot, migrations, and configuration updates that Omarchy runs together with new packages. That's why Omarchy stops a direct system upgrade and points you to `omarchy update` instead. (If you really know what you're doing, the guard will tell you how to bypass it for a single transaction.)

### Rolling back bad updates

If you have a problem after an update, roll the system back to the snapshot taken just before it. Pick _System > Snapshots_ in the Omarchy menu, or hold `Space` while the machine starts, and choose the snapshot from before the update. On older installs that boot with Limine, press any key as Limine starts and pick the snapshot there. See [system snapshots](48-system-snapshots.md) for the full procedure, including what to do when the machine won't start at all.

If it's your configuration files that are broken rather than the update, see [resetting to the defaults](44-dotfiles.md#resetting-to-the-defaults).

### Firmware updates

Your packages aren't the only thing that goes stale. Many laptops and peripherals ship BIOS, SSD, and dock firmware through the Linux Vendor Firmware Service, and _Update > Firmware_ in the Omarchy menu will fetch and install whatever your hardware has waiting. It installs `fwupd` the first time you run it. Plenty of firmware can only be written during a reboot, so don't be surprised to be asked for one.

When you need to change a setting in the BIOS itself, hold `Alt` in the system menu (`Super + Escape`) and _Reboot_ turns into _Reboot to BIOS_, which restarts straight into the firmware setup without having to catch the right key at boot. From the terminal, it's `omarchy system firmware`.

### Four channels

A channel decides how fresh your updates are. Most people should stay on stable.

| Channel | What you get | Who it's for |
| --- | --- | --- |
| stable | The [official releases](https://github.com/omacom/omarchy/releases/), plus the [stable Omarchy Arch mirror](https://github.com/omacom-io/omarchy-mirror), which runs one month behind the latest Arch packages so new incompatibilities are caught before they cause you problems | Everyone. New installations start here (edge on Apple Silicon, where you can pick stable under _Update > Channel_). |
| RC | The release candidate of the next major release, for final validation | Anyone who wants to help with final polishing. Come hang out in #omarchy-release-candidates on the Discord. |
| edge | The latest Omarchy development builds, and the latest Arch packages as soon as they're available | People experienced with Linux who know how to recover a system that has problems, and want to help spot issues early. |
| dev | Omarchy linked directly to a git checkout of the source code in `~/omarchy`, combined with the edge packages | Experienced Linux users working directly on Omarchy, and willing to tolerate breakage. |

Switch between channels using _Update > Channel_ from the Omarchy menu, or `omarchy channel set <stable|rc|edge|dev>` in the terminal, with `omarchy channel current` to see where you are.

### Switching kernels

The kernel is the core of Linux, the part that talks to your hardware. Omarchy boots its own `linux-omarchy` kernel, but you can keep others installed next to it, like the stock Arch `linux` kernel or an experimental build you're testing.

When there's more than one, _Update > Kernel_ in the Omarchy menu lists them with a check next to the one that boots by default. Pick another, enter your password once, and it'll boot after the next restart. The other kernels stay in the boot menu, so you can still pick one by hand if the new default gives you trouble.

In the terminal:

- `omarchy kernel` shows the current default.
- `omarchy kernel list` shows what's installed.
- `omarchy kernel set <kernel>` switches.
