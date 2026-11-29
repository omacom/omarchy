# Screensavers

Omarchy has two kinds of screensaver behind one launcher. Terminal Effects is the native one, the `omarchy-screensaver` package, which animates the branding text and is the default. Every other is a folder holding a `Screensaver.qml`, shipped in `default/screensavers/` or kept in `~/.config/omarchy/screensavers/`, where one of the user's goes ahead of a shipped one of its name. `omarchy-screensaver-current` names the one in use, from `~/.local/state/omarchy/current/screensaver.name`, and answers Terminal Effects when that one is gone.

## Showing one

`omarchy-launch-screensaver` is what the idle service and System > Screensaver run. For Terminal Effects it execs the native binary, which decides for itself whether it may start. For any other it applies the same two conditions (the `screensaver-off` toggle and a locked session, unless forced), takes the lock the native binary takes, `$XDG_RUNTIME_DIR/omarchy-screensaver.lock`, so only one of either kind runs, and hands the name to `omarchy-screensaver-run`. It falls back to the native binary when that exits 1, which is a screensaver that could not be shown, and on a machine that renders on the CPU (`omarchy-hw-software-rendering`), where Qt Quick would draw every frame with llvmpipe.

`omarchy-screensaver-run` copies the folder to `~/.cache/omarchy/screensavers/<name>`, without its `.git` or any symlink, compiles each `*.frag` and `*.vert` beside itself with `qsb`, and keeps the copy until a file in the folder changes. It then runs `default/screensavers.qml`, a Quickshell configuration of its own, which puts one overlay layer on each display under the namespace the native screensaver uses, `org.omarchy.screensaver`, loads the screensaver into each at the display's size once that has settled, and quits on the first key, click, scroll or pointer movement. Quickshell has no exit status to give, so a screensaver that fails to load is reported as `SCREENSAVER_ERROR` in the log, which the runner turns into exit 1.

Whatever stops a screensaver finds both kinds by one `pkill -f` pattern: the native binary's path, or `/run/omarchy-screensaver/shell.qml`, the path the host has inside its sandbox. `omarchy-system-lock`, the idle service and `omarchy-debug-idle` each carry it.

## What holds it

- **The sandbox.** The host runs under bubblewrap with every namespace unshared and only the Wayland socket, `/dev/dri` (and the NVIDIA device nodes), the parts of `/sys` Mesa finds the GPU through, `/usr/lib`, `/usr/share`, fonts, the `quickshell` binary and the copy of the screensaver. No network, home directory, D-Bus, sound or other program. The screensaver's item is disabled, so it gets no input. What it still holds is the Wayland connection, through which a client can read the screen and the clipboard and set the clipboard.
- **The CPU limit.** The sandbox is started in a systemd user scope, and two seconds in, once the screensaver has loaded, the scope is given `CPUQuota=20%`. A screensaver that draws on the CPU every frame stutters rather than heating the machine.
- **The check.** `omarchy agent look screensaver <name>` runs the same host as a floating window (app id `org.omarchy.screensaver-look`, which has a window rule in `default/hypr/apps/system.lua`), saves an early and a late picture, and reports the frame rate and the CPU the scope used between the two, failing above 10% of one core. It is what the `omarchy-make-screensaver` skill has an agent run, and that skill carries what each way of moving things was measured to cost.

## The contract with a screensaver

A screensaver is plain Qt Quick. Its `width` and `height` are set before it is made and never change; it is made again when a display's size does. If it declares `property var colors` it is given the theme's palette as `omarchy-theme-color --all` prints it, and if it declares `property string branding`, the text in `~/.config/omarchy/branding/screensaver.txt`; both arrive just after it is made. A shader is referenced by its source name with `.qsb` added.
