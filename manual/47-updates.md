# Updates

One menu entry keeps everything current: _Update > Omarchy_ in the Omarchy menu (`Super + Space`), or `omarchy update` in the terminal. It updates Omarchy itself and every package on the system, and takes a [snapshot](48-system-snapshots.md) first, so a bad update is never more than a restart away from being undone.

When a new release is out, a circle arrow icon appears to the right of your clock. Click it and the update process will start.

![The update icon next to the clock in the top bar](images/update-available.webp)

### What's new

After an update into a new release, that icon turns into a sparkle. Click it to see what changed. A release that comes with a tour opens on it: one page per new feature, with its hotkey and a button to try it. Otherwise you get the release's full notes. Once you close it, the sparkle goes away.

The same overlay opens any time from _Update > What's New_ in the Omarchy menu, `omarchy update whats new`, or `omarchy changelog`. A sidebar on the left lists every Omarchy release, newest first, each with its tags (including release candidates and patch releases). Releases marked with a sparkle have a tour; every tag opens its full release notes, fetched from the [Omarchy releases](https://github.com/omacom/omarchy/releases) page.

Move through the sidebar with `Ctrl+j`/`Ctrl+k` (or `Ctrl+↓`/`Ctrl+↑`), or click a release. A release that has both a tour and full notes switches between them with `Ctrl+h`/`Ctrl+l` (or `Ctrl+←`/`Ctrl+→`). In a tour, `h`/`l` (or `←`/`→`), the arrows either side of the page, or a scroll of the mouse wheel or touchpad turn the pages one at a time, `Enter` tries the feature, and the last page leads on to the full notes. In the notes, `j`/`k` (or `↓`/`↑`) scroll, `d`/`u` or `Ctrl+d`/`Ctrl+u` by half a page, `Space`/`b` or `Ctrl+f`/`Ctrl+b` by a page, and `g`/`G` jump to the top or bottom; click a link or an image to open it in your browser. Press `q` or `Esc` to close it. The last fetched notes are kept in `~/.cache/omarchy/`, and shown with a note saying so when GitHub can't be reached.

Without the desktop, `omarchy changelog` works in the terminal: from a TTY (`Ctrl + Alt + F2`) or over SSH, or if an update left the desktop broken, it opens straight on the installed release's notes in a pager. `q` leads to every release, newest first with its date and grouped by feature release, to read another, and `Esc` leaves. `omarchy changelog --text` does the same from a terminal on the desktop.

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
