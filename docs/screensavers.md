# Screensavers

Omarchy has two kinds of screensaver behind one launcher, a theme can bring one of a [third](#a-themes-own), and a package can bring [a program](#a-packages-program). Terminal Effects is the native one, the `omarchy-screensaver` package, which animates the branding text and is the default. Every other is a folder holding a `Screensaver.qml`, shipped in `default/screensavers/` or kept in `~/.config/omarchy/screensavers/`, where one of the user's goes ahead of a shipped one of its name. `omarchy-screensaver-current` names the one in use, from `~/.local/state/omarchy/current/screensaver.name`, and answers Terminal Effects when that one is gone.

## Showing one

`omarchy-launch-screensaver` is what the idle service and System > Screensaver run. For Terminal Effects it execs the native binary, which decides for itself whether it may start. Options after an optional `force` are the native binary's, so any of them goes there whatever is picked, and so does the preview `omarchy branding screensaver` shows, since Terminal Effects is what draws the branding. For any other it applies the same two conditions (the `screensaver-off` toggle and a locked session, unless forced), takes the lock the native binary takes, `$XDG_RUNTIME_DIR/omarchy-screensaver.lock`, so only one of either kind runs, and hands the name to `omarchy-screensaver-run`. It falls back to the native binary when that exits 1, which is a screensaver that could not be shown, and on a machine that renders on the CPU (`omarchy-hw-software-rendering`), where Qt Quick would draw every frame with llvmpipe.

`omarchy-screensaver-run` copies the folder to `$XDG_RUNTIME_DIR` for as long as the screensaver is up and compiles each `*.frag` and `*.vert` beside itself with `qsb`. It then runs `default/screensavers.qml`, a Quickshell configuration of its own, which puts one overlay layer on each display under the namespace the native screensaver uses, `org.omarchy.screensaver`, loads the screensaver into each at the display's size once that has settled, and quits on the first key, click, scroll or pointer movement. Quickshell has no exit status to give, so the host logs `SCREENSAVER_FAILED` for a screensaver that cannot be loaded, and the runner exits 1.

Whatever stops a screensaver finds both kinds by one `pkill -f` pattern: the native binary's path, or a command line that starts as the runner's or its host's does, so an editor with `omarchy-screensaver-run` open is not taken for one. `omarchy-system-lock`, the idle service and `omarchy-debug-idle` each carry it.

A screensaver is code that runs as the user, as a plugin is, but in a process of its own, so one that crashes leaves the shell alone.

## A theme's own

A theme with a `screensaver/` folder shows that one while it is on, and the pick is kept for the next theme. It may come from a git repo, so it has no code that runs as the user: `omarchy-screensaver-run theme` copies `default/screensaver.qml` beside the host, which draws what the folder holds and loads no QML from it.

- `screensaver.frag`, a fragment shader, or `screensaver.mp4` or `.webm`, a movie that loops without sound. A movie goes ahead of a shader.
- `image1` to `image4`, each a `.png`, `.jpg` or `.webp`, for the shader to sample.
- `screensaver.toml`, with any of `fps = 30` (up to 60), `rows = 256` (draws in big pixels, about that many along the short side), `smooth = true` (blends those and the images rather than keeping them square) and `feedback = true` (gives the shader its last frame).

The shader declares whichever of these it uses, after `mat4 qt_Matrix; float qt_Opacity;` in a `std140` uniform block at binding 0: `float time` in seconds, `float seed`, a random number for each showing, `vec2 size` in the shader's own pixels, and as `vec4` the theme's `background`, `foreground`, `accent`, `red`, `orange`, `yellow`, `green`, `cyan`, `blue` and `magenta`. The images are `sampler2D image1` to `image4`, and the last frame is `sampler2D last`, transparent at first. What a screensaver must remember goes in the last frame's pixels.

A shader can't read files or reach the network, and one that so much as uses the word `include` is refused. It can still keep the GPU too busy for the desktop, which nothing here prevents.

## A package's program

A pacman package can bring a screensaver that isn't Qt Quick, such as the live scenes and Amiga demos of `omarchy-ambient`, by installing `/usr/share/omarchy/default/screensavers/<name>/run`, an executable file. It is listed, picked and shown by that name like any other, and once the package is gone `omarchy-screensaver-current` answers Terminal Effects. Nothing changes on a machine with no such package.

- **Where it counts.** Only the packaged folder, which root owns, is searched for a `run`. One in `~/.config/omarchy/screensavers`, whether made there or cloned from a URL, or in a theme's `screensaver/` is neither listed nor run. The packaged folder is searched by its own path rather than through `$OMARCHY_PATH`, so a linked checkout finds the same programs, and `OMARCHY_PACKAGED_SCREENSAVERS_PATH` points at another one, as `OMARCHY_PACKAGED_THEMES_PATH` does for themes. A `Screensaver.qml` of the same name, the user's or a shipped one, goes ahead of a `run`.
- **How it runs.** `omarchy-screensaver-run <name>` starts it as a child, with no arguments, and stays until it ends, since the runner's name is what a stop looks for. The program covers every display and quits on the first input by itself. A stop reaches it as SIGTERM, which it has to end on, along with whatever it started: a shell script should `exec` its renderer, or trap the signal and pass it on.
- **How it ends.** Exiting 0, or by SIGTERM (143) or SIGKILL (137), is a screensaver that was dismissed or stopped. Any other status is one that could not be shown, so the runner exits 1 and `omarchy-launch-screensaver` falls back to Terminal Effects.
- **No preview.** The runner refuses `--look`, and so `omarchy agent look screensaver` fails, as there is no host to put a program in a window or measure it.

_Install > Media > Ambient_ (`omarchy-install-media-ambient`) installs the `omarchy-ambient` package and runs its own setup, and _Remove > Media > Ambient_ undoes that setup before dropping the package. _Appearance > Screensaver > Browse Scenes_ is there while the package is.

## Checking one

`omarchy agent look screensaver <name>` (`theme` for the current theme's own) runs the same host as a floating window (app id `org.omarchy.screensaver-look`, which has a window rule in `default/hypr/apps/system.lua`), saves an early and a late picture, and reports the frame rate and the CPU used between the two, failing above 10% of one core. It is what the `omarchy-make-screensaver` skill has an agent run, and that skill says which ways of moving things are cheap and which are not. The GPU's work is not measured.

## The contract with a screensaver

A screensaver is plain Qt Quick. Its `width` and `height` are set before it is made and never change; it is made again when a display's size does. If it declares `property var colors` it is given the theme's palette as `omarchy-theme-color --all` prints it, and if it declares `property string branding`, the text in `~/.config/omarchy/branding/screensaver.txt`, or the [theme's](theming.md#in-place-of-the-users-own) while that is still Omarchy's own; both arrive just after it is made. If it declares `property real time`, the host sets that to the seconds since it was shown, thirty times a second or as often as its `property int fps` says, up to 60. A window is drawn again only when something in it changes, so that is also the rate the GPU draws at, whatever the display refreshes at. A shader is referenced by its source name with `.qsb` added.
