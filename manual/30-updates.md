# Updates

Omarchy and your packages are kept up to date via _Update > Omarchy_ in the Omarchy menu (`Super + Space`).

Omarchy itself is installed as regular pacman packages from the [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs), so an update installs [the latest Omarchy release](https://github.com/omacom/omarchy/releases), runs any pending migrations to get your system in sync with the latest, and updates all system packages from the [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) and [AUR](https://aur.archlinux.org/) (if you have installed any AUR packages).

When new releases are made, a circle arrow icon will appear to the right of your clock. Click it and the update process will start.

![update-available](images/update-available.webp)

### What's new

After an update into a new release, that icon turns into a sparkle. Click it to see what changed. A release that comes with a tour opens on it: one page per new feature, with its hotkey and a button to try it. Otherwise you get the release's full notes. Once you close it, the sparkle goes away.

The same overlay opens any time from _Update > What's New_ in the Omarchy menu, `omarchy update whats new`, or `omarchy changelog`. A sidebar on the left lists every Omarchy release, newest first, each with its tags (including release candidates and patch releases). Releases marked with a sparkle have a tour; every tag opens its full release notes, fetched from the [Omarchy releases](https://github.com/omacom/omarchy/releases) page.

Move through the sidebar with `Ctrl+j`/`Ctrl+k` (or `Ctrl+↓`/`Ctrl+↑`), or click a release. A release that has both a tour and full notes switches between them with `Ctrl+h`/`Ctrl+l` (or `Ctrl+←`/`Ctrl+→`). In a tour, `h`/`l` (or `←`/`→`) turn the pages, `Enter` tries the feature, and the last page leads on to the full notes. In the notes, `j`/`k` (or `↓`/`↑`) scroll, `d`/`u` or `Ctrl+d`/`Ctrl+u` by half a page, `Space`/`b` or `Ctrl+f`/`Ctrl+b` by a page, and `g`/`G` jump to the top or bottom; click a link or an image to open it in your browser. Press `q` or `Esc` to close it. The last fetched notes are kept in `~/.cache/omarchy/`, and shown with a note saying so when GitHub can't be reached.

Without the desktop, `omarchy changelog` works in the terminal: from a TTY (`Ctrl + Alt + F2`) or over SSH, or if an update left the desktop broken, it opens straight on the installed release's notes in a pager. `q` leads to every release, newest first with its date and grouped by feature release, to read another, and `Esc` leaves. `omarchy changelog --text` does the same from a terminal on the desktop.

### Four channels

Omarchy is updated along four channels: stable, RC, edge, and dev. New installations start on the stable channel, which tracks the [official releases](https://github.com/omacom/omarchy/releases/), as well as the [stable Omarchy Arch mirror](https://github.com/omacom-io/omarchy-mirror) that's running one month behind the latest, so we can catch any new incompatibilities that require config changes before they cause problems for people.

But if you'd like to help spot those potential issues, you can run on the edge channel. That'll keep your Omarchy packages tracking the latest development builds, and lets you update to the latest Arch packages as soon as they're available. You should only do this if you're experienced with Linux, and know how to recover a system that has problems.

Before any new major release, we'll be doing final validation using the RC channel. If you're interested in helping with final polishing, come hang out in #omarchy-release-candidates on the Discord.

Finally, there's the dev channel, which links Omarchy directly to a git checkout of the source code in `~/omarchy`, combined with the edge packages. You should only use this channel if you're an experienced Linux user, working directly on Omarchy, and willing to tolerate breakage.

You can switch between channels using _Update > Channel_ from the Omarchy menu (or `omarchy channel set <stable|rc|edge|dev>` in the terminal, with `omarchy channel current` to see where you are).

### Switching kernels

Omarchy boots its own `linux-omarchy` kernel, but you can keep others installed next to it, like the stock Arch `linux` kernel or an experimental build you're testing. When there's more than one, _Update > Kernel_ in the Omarchy menu lists them with a check next to the one that boots by default. Pick another, enter your password once, and it'll boot after the next restart. The other kernels stay in the boot menu, so you can still pick one by hand if the new default gives you trouble. In the terminal, it's `omarchy kernel` to see the current default, `omarchy kernel list` for what's installed, and `omarchy kernel set <kernel>` to switch.

### Firmware updates

Your packages aren't the only thing that goes stale. Many laptops and peripherals ship BIOS, SSD, and dock firmware through the Linux Vendor Firmware Service, and _Update > Firmware_ in the Omarchy menu will fetch and install whatever your hardware has waiting. It installs `fwupd` the first time you run it. Plenty of firmware can only be written during a reboot, so don't be surprised to be asked for one.

When you need to change a setting in the BIOS itself, hold `Alt` in the system menu (`Super + Escape`) and _Reboot_ turns into _Reboot to BIOS_, which restarts straight into the firmware setup without having to catch the right key at boot. From the terminal, it's `omarchy system firmware`.

### Warning about direct pacman/yay updates

If you're already familiar with Arch, you might be tempted to just run `pacman -Syu` or `yay -Syu` yourself, but if you do that, you'll miss the snapshot, migrations, and configuration updates that Omarchy runs together with new packages. That's why Omarchy will actually stop a direct system upgrade and point you to `omarchy update` instead. (If you really know what you're doing, the guard will tell you how to bypass it for a single transaction.)

### Rolling back bad updates

If you ever have a problem after doing an update, you can rollback your system to the snapshot taken before the update. Just restart and pick the snapshot in the boot loading menu from before you started the update.

![bootloader](images/bootloader.webp)

If somehow your configuration files have been corrupted, you can also perform an Omarchy reinstall using `omarchy reinstall` in the terminal. This will reinstall all the default Omarchy packages, put you on stable (edge on Apple Silicon) and downgrade any packages that are too new, and reset all the configuration files. Note that all your user config changes to the Omarchy defaults will be overwritten doing this!
