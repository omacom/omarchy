# Screensavers

Omarchy has two kinds of screensaver behind one launcher. Terminal Effects is the native one, the `omarchy-screensaver` package, which animates the branding text and is the default. Every other is a folder holding a `Screensaver.qml`, shipped in `default/screensavers/` or kept in `~/.config/omarchy/screensavers/`, where one of the user's goes ahead of a shipped one of its name. `omarchy-screensaver-current` names the one in use, from `~/.local/state/omarchy/current/screensaver.name`, and answers Terminal Effects when that one is gone.

## Showing one

`omarchy-launch-screensaver` is what the idle service and System > Screensaver run. For Terminal Effects it execs the native binary, which decides for itself whether it may start. Options after an optional `force` are the native binary's, so any of them goes there whatever is picked, and so does the preview `omarchy branding screensaver` shows, since Terminal Effects is what draws the branding. For any other it applies the same two conditions (the `screensaver-off` toggle and a locked session, unless forced), takes the lock the native binary takes, `$XDG_RUNTIME_DIR/omarchy-screensaver.lock`, so only one of either kind runs, and hands the name to `omarchy-screensaver-run`. It falls back to the native binary when that exits 1, which is a screensaver that could not be shown, and on a machine that renders on the CPU (`omarchy-hw-software-rendering`), where Qt Quick would draw every frame with llvmpipe.

`omarchy-screensaver-run` copies the folder to `$XDG_RUNTIME_DIR` for as long as the screensaver is up and compiles each `*.frag` and `*.vert` beside itself with `qsb`. It then runs `default/screensavers.qml`, a Quickshell configuration of its own, which puts one overlay layer on each display under the namespace the native screensaver uses, `org.omarchy.screensaver`, loads the screensaver into each at the display's size once that has settled, and quits on the first key, click, scroll or pointer movement. Quickshell has no exit status to give, so the host logs `SCREENSAVER_FAILED` for a screensaver that cannot be loaded, and the runner exits 1.

Whatever stops a screensaver matches both the native binary's path (or a command line that starts as the runner's or its host's does, so an editor with `omarchy-screensaver-run` open is not taken for one) and `org.omarchy.screensaver` (for `foot` screensavers that do not carry the library path). `omarchy-system-lock` and the idle service each run both `pkill -f` patterns. `omarchy-debug-idle` stops nothing; it reports whether one is running from the `org.omarchy.screensaver` layer namespace or the native binary/runner/host pattern.

A screensaver is code that runs as the user, as a plugin is, but in a process of its own, so one that crashes leaves the shell alone.

## Checking one

`omarchy agent look screensaver <name>` runs the same host as a floating window (app id `org.omarchy.screensaver-look`, which has a window rule in `default/hypr/apps/system.lua`), saves an early and a late picture, and reports the frame rate and the CPU used between the two, failing above 10% of one core. It is what the `omarchy-make-screensaver` skill has an agent run, and that skill says which ways of moving things are cheap and which are not. The GPU's work is not measured.

## The contract with a screensaver

A screensaver is plain Qt Quick. Its `width` and `height` are set before it is made and never change; it is made again when a display's size does. If it declares `property var colors` it is given the theme's palette as `omarchy-theme-color --all` prints it, and if it declares `property string branding`, the text in `~/.config/omarchy/branding/screensaver.txt`; both arrive just after it is made. If it declares `property real time`, the host sets that to the seconds since it was shown, thirty times a second or as often as its `property int fps` says, up to 60. A window is drawn again only when something in it changes, so that is also the rate the GPU draws at, whatever the display refreshes at. A shader is referenced by its source name with `.qsb` added.
