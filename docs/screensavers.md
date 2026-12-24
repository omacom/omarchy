# Screensavers

Omarchy has three kinds of screensaver behind one launcher. Terminal Effects is the native one, the `omarchy-screensaver` package, which animates the branding text and is the default. Every other is a folder holding a `Screensaver.qml`, or a `screensaver.wasm` (see [WebAssembly](#webassembly)), shipped in `default/screensavers/` or kept in `~/.config/omarchy/screensavers/`, where one of the user's goes ahead of a shipped one of its name. `omarchy-screensaver-current` names the one in use, from `~/.local/state/omarchy/current/screensaver.name`, and answers Terminal Effects when that one is gone.

## Showing one

`omarchy-launch-screensaver` is what the idle service and System > Screensaver run. For Terminal Effects it execs the native binary, which decides for itself whether it may start. For a QML one it applies the same two conditions (the `screensaver-off` toggle and a locked session, unless forced), takes the lock the native binary takes, `$XDG_RUNTIME_DIR/omarchy-screensaver.lock`, so only one of either kind runs, and hands the name to `omarchy-screensaver-run`. It falls back to the native binary when that exits 1, which is a screensaver that could not be shown, and on a machine that renders on the CPU (`omarchy-hw-software-rendering`), where Qt Quick would draw every frame with llvmpipe.

For a QML one, `omarchy-screensaver-run` copies the folder to `~/.cache/omarchy/screensavers/<name>.<state>`, named for the state of the folder so a copy in use is never changed, keeping only QML, JavaScript, shaders, images, fonts, JSON and text, so no symlink, `qmldir` or library comes along, compiles each `*.frag` and `*.vert` beside itself with `qsb`. It then runs `default/screensavers.qml`, a Quickshell configuration of its own, which puts one overlay layer on each display under the namespace the native screensaver uses, `org.omarchy.screensaver`, loads the screensaver into each at the display's size once that has settled, and quits on the first key, click, scroll or pointer movement. Quickshell has no exit status to give, so the host logs `SCREENSAVER_SHOWN` once a screensaver has loaded and `SCREENSAVER_FAILED` for one that cannot, and the runner exits 1 for one that failed, did not load within five seconds or ended badly before it had, never for one that was dismissed or stopped.

Whatever stops a screensaver finds every kind by one `pkill -f` pattern: the native binary's path, or `/run/omarchy-screensaver/shell.qml`, the path the host has inside its sandbox. `omarchy-system-lock`, the idle service and `omarchy-debug-idle` each carry it. The runner carries that path on its own command line, so a stop reaches a screensaver that is still being copied and compiled as well as one that is showing.

## What holds a QML one

- **The guard.** A screensaver shares the host's QML engine, so it can take the input the host dismisses on, or hang the thread that would act on it. `default/screensavers-guard.qml` therefore runs beside it, outside the sandbox: an idle monitor of one second, which the compositor wakes on any input whoever has the focus, and on which the runner kills the scope. It starts once the screensaver has loaded, and arms only after a second with no input, so the screensaver's own appearance is never taken for the user. A guard that exits without having seen anyone takes the screensaver down with it, and Terminal Effects is shown instead.
- **The CPU limit.** The sandbox is started in a systemd user scope, and once the screensaver has loaded, which it has five seconds to do, the scope is given `CPUQuota=20%`. A screensaver that draws on the CPU every frame stutters rather than heating the machine. The GPU's work is not limited or measured: a heavy shader costs what it costs, and only the skill's advice stands against it. The scope also has `MemoryMax=1G` and `TasksMax=512`, and a megabyte of the log is kept.
- **The check.** `omarchy agent look screensaver <name>` runs the same host as a floating window (app id `org.omarchy.screensaver-look`, which has a window rule in `default/hypr/apps/system.lua`), saves an early and a late picture, and reports the frame rate and the CPU the scope used between the two, failing above 10% of one core. It is what the `omarchy-make-screensaver` skill has an agent run, and that skill carries what each way of moving things was measured to cost.
- **The sandbox.** The host runs under bubblewrap with every namespace unshared and only the Wayland socket, `/dev/dri` (and the NVIDIA device nodes), `/sys/devices`, which Mesa finds the GPU through, `/usr/lib`, `/usr/share`, the user's fonts and fontconfig settings, the `quickshell` binary and the copy of the screensaver. No network, D-Bus or sound, and nothing else of the home directory. The shader compiler runs in a sandbox of its own with a timeout.

The sandbox limits a screensaver; it does not make a stranger's safe. The screensaver holds the host's Wayland connection and the whole of Quickshell, whose types are compiled into the binary and cannot be withheld from it: it can copy the screen, list and close windows, inhibit idle, read and set the clipboard, and start any executable under `/usr/lib`. With no network there is nowhere to send what it reads, but a compositor that gives every client its virtual keyboard is one a determined author could type into. Withholding those would take a `wp_security_context_v1` connection for the screensaver's side and the host split from it, which is not done here. So a screensaver from a repository is trusted about as a plugin is, with less within its reach.

## WebAssembly

A folder with a `screensaver.wasm` and no `Screensaver.qml` is a module, listed, picked, installed and removed as any other. `omarchy-screensaver-run` hands it to the native binary (`--module`), which shows it on the layer surfaces, under the lock and with the dismissal Terminal Effects uses, so what stops one stops the other. It needs version 1.4.0 of `omarchy-screensaver`; an older one refuses the option, and the runner turns that, like any failure, into the exit status 1 that brings up Terminal Effects.

A module is refused if it imports anything, so what it can do is fill its own memory with pixels. It never sees the display, the Wayland connection or a file, which is why it runs without bubblewrap and why it asks for less trust than a QML one. That rests on wasmtime being sound: a module that broke out of it would be running as the user.

Each display has an instance of its own on a thread of its own. The thread that hears the keyboard asks for a picture and never waits for one, so a module that hangs is still dismissed at once. What a module is held to:

- **Time.** Three seconds to load, one for each picture, and five from being started to the first one shown. A module that goes over is stopped by wasmtime's epoch interruption.
- **CPU.** After each picture it rests four times as long as it took, counted over all displays, so its own work stays within a fifth of one core. Enlarging the pictures comes on top.
- **Memory.** 64 MB for each display, in a file of at most 16 MB.

It draws at a size of its own choosing, 60 to 720 pixels along the shorter side. The host repeats each pixel a whole number of times into a buffer of at most 1920x1080, and `wp_viewporter` has the compositor stretch that to the display, which softens only the edges of the pixels. A picture the same as the last is not sent.

`omarchy agent look screensaver` runs a module without a window, at its own pace for one 1080p display, and counts the CPU of drawing and enlarging, not of handing the result to the compositor. The 10% limit is the same. Unlike a QML one it is also shown on a machine without a GPU.

The functions a module exports are in the `omarchy-make-screensaver` skill.

## The contract with a QML screensaver

It is plain Qt Quick. Its `width` and `height` are set before it is made and never change; it is made again when a display's size does. If it declares `property var colors` it is given the theme's palette as `omarchy-theme-color --all` prints it, and if it declares `property string branding`, the text in `~/.config/omarchy/branding/screensaver.txt`; both arrive just after it is made. A shader is referenced by its source name with `.qsb` added.
