# Omarchy theming

Omarchy themes live under `themes/<name>/` in the source tree (installed at
`/usr/share/omarchy/themes/<name>/`), with optional user themes under
`~/.config/omarchy/themes/<name>/`. A theme normally starts with a
[`theme.toml`](#themetoml) or just a `colors.toml`; Omarchy generates the active
theme files from `default/themed/*.tpl` when `omarchy-theme-set <name>` runs.

Beyond `colors.toml` and hand-written config overrides, a first-party theme can ship `backgrounds/` (users overlay their own via `~/.config/omarchy/backgrounds/<name>/`; the active image is the `~/.local/state/omarchy/current/background` symlink), `preview.png` for the theme switcher, `splash/` with pictures for the unlock and shutdown screens, `keyboard.rgb`, and a `light.mode` marker file.

The boot splash, with its drive-unlock prompt, the login screen, and the shutdown icon take the theme's `background`, `foreground`, `accent` and `red` (or optional `splash_background`, `splash_foreground`, `splash_accent` and `splash_error` overrides in `colors.toml`), and draw its `splash/unlock.png` and `splash/shutdown.png`, still or moving, when it has them ([boot-splash.md](boot-splash.md#colors)). Apple Silicon keeps Plymouth, in Omarchy's default look, for its drive unlock.

The built-in themes' stills live in [omacom/omarchy-themes-backgrounds](https://github.com/omacom/omarchy-themes-backgrounds), not in this repository, and ship as the `omarchy-themes-backgrounds` package into `/usr/share/omarchy/themes/<name>/backgrounds/`. `omarchy-theme-set` copies that packaged `backgrounds/` (stills, intros and loops) into the theme it stages without overwriting what the theme ships, so a dev-linked checkout gets them too. A theme left with no backgrounds at all, its own or the user's, gets one drawn from its colors: `omarchy-theme-bg-generate` writes `backgrounds/omarchy.png`, the Omarchy mark in the theme's `accent` centered on its `background`.

A theme can pair a still background with a silent intro video using matching filenames: `backgrounds/0-winding-road.webp` and `backgrounds/intros/0-winding-road.mp4`. The video plays automatically at login, when switching to that theme with this background selected, and when this background is chosen within the current theme (`omarchy-theme-bg-set`, `omarchy-theme-bg-next`, the background picker, or reselecting the theme). No registration, checksum file or manual setting is needed. Supported video extensions are `mp4`, `m4v`, `mov`, `webm`, `mkv` and `avi`. Intro videos stay inside the nested `intros/` directory so the background picker does not list them as looping wallpapers. An image selected from another directory looks for its intro in that directory's own `intros/`, so a same-named custom image cannot inherit a theme's video. The built-in themes' intros live in [omacom/omarchy-themes-intros](https://github.com/omacom/omarchy-themes-intros), not in this repository, and ship as the `omarchy-themes-intros` package into these same `backgrounds/intros/` directories.

Aim for a video between five and seven seconds long that opens on its scene setup and ends on the matching still. The shell provides the opening crossfade, so an added fade from black is unnecessary. OWE owns decoding, mute and the handoff back to that image. The theme picker prepares the highlighted theme's remembered intro offscreen, paused at its opening frame. OWE keeps one prepared clip and an idle renderer for up to one minute, then releases them. If the staged theme contains `backgrounds/*.svg.tpl`, Omarchy renders templates before choosing the wallpaper so the generated artwork is available. Otherwise, it can start preparing the wallpaper or intro before rendering the configuration templates. OWE compares the selected video with the prepared clip before resuming it. Older OWE versions use the ordinary startup path. Hyprland and the login screen's Hyprland use a black compositor background. On a fresh login, the startup cover (`shell/startup-cover.qml`, an instance of its own that `omarchy-launch-shell` starts ahead of a session's first shell) draws the boot splash's look, the theme's background with the logo and a progress bar, above the bar and wallpaper until the bar has loaded and OWE has a moving video frame; the shell then tells it to reveal, and it fills its bar and fades out over 420 ms, showing both together. With intros disabled or unavailable, it waits for the still to be ready instead. A ten-second deadline releases the cover if a missing wallpaper or failed plugin never becomes ready. Ordinary shell restarts preload the selected still alongside the bar without mapping that login cover. Login intros use the Hyprland instance signature, so logging out and back in plays the intro again. The launcher consumes the current session before waiting up to five seconds for OWE. Shell restarts and a daemon starting after that window cannot play a delayed intro. The shell's `BackgroundSwitch` service sequences every change that involves an intro: `omarchy-theme-set` puts up its cover and hands the rest over with `omarchy-shell shell playThemeIntro`, and `omarchy-theme-bg-set` hands a whole background change over with `omarchy-shell shell switchBackground`. Each step waits on the event that allows it: the background link moves once the cover is on screen, the new still goes in under the cover before OWE starts the clip in its first-frame mode, and the cover fades once the clip is moving. An interrupted video supplies its currently playing frame as the outgoing snapshot. Rapid selections wait for the previous opening fade to finish before capturing it. Theme replacement and playback wait for the outgoing cover to decode and reach the compositor on every screen. A persistent layer holds that outgoing wallpaper until OWE hides the shell background and reports a ready video with an advancing playback position and no outgoing still transition, then crossfades it over 420 ms while applying the new bar palette. The shell retains its background service and decoded wallpaper while it is hidden, so handing the still back does not recreate them. App retints wait until the opening crossfade completes, with a three-second bound, so they do not compete with its first frames. The compositor reload waits until playback finishes because reloading Hyprland pauses video presentation. A switch superseded during its intro carries its reload over until no intro plays. Failed playback releases the pending palette, and a newer theme invalidates the older handoff. A background change uses the same cover and crossfade with the unchanged palette and no compositor reload; reselecting the background already shown plays nothing. A change to a still without an intro of its own, made while an intro plays, holds the playing frame under the cover and opens it with the ordinary slanted cut once OWE hands the desktop back. When switching directly between videos, OWE keeps the shell background hidden. The slanted cut starts once OWE reports the selected video ready with no transition in progress, even when playback is paused on the first frame. Refreshing a theme and headless setup do not trigger intros. Appearance > Animations suppresses playback along with the other animations. The `omarchy theme bg intro toggle` command can toggle intros separately.

A still can also have a loop under the same name in `backgrounds/loops/`, such as `backgrounds/loops/0-winding-road.mp4`. OWE plays it in the still's place, after the still's intro if it has one, and goes back to the still when animations are turned off or the machine runs on battery, since decoding a loop costs a laptop several watts. It resumes on AC power. The background link keeps naming the still, so the background picker, cycling, theme memory and the lock screen only ever see stills. A loop's first frame is its still and its last frame leads straight back into it, so it repeats without a jump. Keep the motion small and steady through the whole clip, since easing in or out at the ends reads as the picture starting and stopping. Keep a loop to twenty seconds or less, so its file stays small. Encode it as H.264 at no more than the still's size, with one keyframe per loop, no B-frames, and colour tags matching the matrix it was encoded with, so its first frame matches the still on screen. The built-in themes' loops live in [omacom/omarchy-themes-loops](https://github.com/omacom/omarchy-themes-loops), not in this repository, and ship as the `omarchy-themes-loops` package into these same `backgrounds/loops/` directories.

A 32:9 still such as `road@32x9.svg` can have `intros/road@32x9.mp4` and `loops/road@32x9.mp4`. Keep `intros/road.mp4` and `loops/road.mp4` as the originals. OWE selects each companion independently per output, including for a prepared login intro. The shell passes the original path, so an older engine or a missing companion keeps the original framing. Use a silent, square-pixel 32:9 MP4 at up to 5120×1440 with the same frame count, cadence and duration as the original. Finish the intro and start the loop on the wide still.

A theme can ship a sound of about two seconds as `startup.mp3`, `startup.ogg` or `startup.wav`. It plays at login once the user turns on _Appearance > Sounds > Startup_, which is off by default. `omarchy-theme-startup-sound` waits for an audio output, plays it at a quarter of full volume and cuts it off after two and a half seconds. The Tiny desktop and cloud sessions stay silent.

A built-in theme can be limited to the machines it was made for with a `hardware` file listing their top-level device-tree compatible strings, one per line (`omarchy-hw-match-device-tree`); `themes/anduril-bluechip/hardware` holds `anduril,bluechip`. `omarchy-theme-available <name>` answers for one theme; `omarchy-theme-list` and the theme picker (`omarchy-theme-switcher`) leave out a theme made for other hardware, and a theme without the file is offered everywhere. On a machine it does match, that theme is also the one a new user starts on, ahead of the region's (`omarchy-theme-default`, read by `install/user/theme.sh`). The file hides a theme and does not lock it: `omarchy theme set <name>` still applies it anywhere, and a copy in `~/.config/omarchy/themes/` is always listed.

A theme installed from a git repo is held to a much shorter list; see [What an installed theme may not ship](#what-an-installed-theme-may-not-ship).

## Backgrounds

A theme's images live in `themes/<name>/backgrounds/`, and users overlay extras in `~/.config/omarchy/backgrounds/<name>/`. The active background is always the `~/.local/state/omarchy/current/background` symlink, pointing at exactly one canonical image file; everything below happens at render time and never changes what that symlink points to.

### `backgrounds.toml`

A `backgrounds.toml` beside the images declares how they render. It is read from the same directory the canonical image lives in — the theme's `backgrounds/` or the user overlay directory — with no merging across the two:

```toml
[defaults]
fill = "crop"              # crop | fit | center | tile
backdrop = "solid"         # solid | edge | blur
fill_color = "background"  # colors.toml key OR "#rrggbb"
focal = "0.5 0.5"          # crop anchor, x y in 0..1
svg_layout = "fixed"       # fixed | responsive

["1-forest"]               # section = image stem; quotes optional for simple stems
fill = "fit"
backdrop = "blur"
focal = "0.65 0.4"
```

- `fill` picks the render mode: `crop` scales the image to cover the screen (the default, matching pre-metadata behavior), `fit` scales it to be fully visible, `center` places it unscaled, and `tile` repeats it.
- `backdrop` paints the space left by `fit`, `center`, or `tile`: `solid` uses `fill_color` and preserves the historical behavior, `edge` uses the dominant color sampled from the resolved image's perimeter with `fill_color` as its fallback, and `blur` places a quiet blurred cover copy behind the foreground. It has no visible effect with `crop` because the foreground already covers the screen.
- `fill_color` paints the area the image does not cover under `fit`, `center`, and `tile`, and backs SVG rasterization. A value starting with `#` passes through unchanged; any other value is resolved as a key from the active theme's `colors.toml`, falling back to `background`, then `#000000`.
- `focal` names the point of the image to keep in view when `crop` discards overflow: `"0.5 0.5"` crops symmetrically around the center, `"0.65 0.4"` keeps the point 65% across and 40% down.
- `svg_layout = "responsive"` gives an SVG the exact screen dimensions as its viewport, allowing percentage-based artwork to reflow instead of preserving one intrinsic canvas shape. It has no effect on raster images; the default `fixed` layout keeps the SVG's intrinsic aspect ratio.

Per-image sections override `[defaults]`. Section headers may be bare (`[1-forest]`) or quoted (`["1-forest"]`), and the stem is matched exactly against the canonical image's basename minus its last extension. Unknown keys are ignored, and invalid values fall back to the defaults (`crop`, `solid`, the theme background color, `0.5 0.5`). Without a `backgrounds.toml` at all, a raster background renders exactly as it did before the metadata existed: cropped to cover, centered.

`backgrounds.toml` is read by a small awk parser, not a full TOML implementation, so it recognizes a deliberate subset: `[section]` headers (bare or double-quoted) and `key = value` lines whose value is a bare token or a double-quoted string, with `#` comments. Arrays, inline tables, nested/dotted tables, and multi-line values are not interpreted. This keeps the resolver dependency-free — there is no TOML parser in Omarchy's base package set — at the cost of that expressiveness; author `backgrounds.toml` within the schema shown above rather than relying on general TOML features. A line that starts with `[` but is not a header Omarchy recognizes opens an inert section, so its keys never leak into the preceding one.

Backdrop selection happens after aspect-ratio variant selection and SVG rasterization. An `edge` backdrop therefore samples the actual per-screen asset rather than the canonical file. Its cache uses the raster image's content or the generated SVG raster's cache key, plus the fallback color. A theme can combine these tools deliberately: use `blur` for photography or paintings whose whole composition matters, `edge` for centered artwork on a mostly flat field, responsive SVG for layouts that genuinely reflow, and an `@variant` when the composition itself needs to change for a screen shape.

The blur and sampled-edge backdrop concepts were inspired by Thomas Feichtinger's MIT-licensed [Background Display for Omarchy](https://github.com/fchtngr/omarchy-background-display) plugin. Omarchy implements them here as per-background resolver metadata so they compose with per-screen variants, focal crops, responsive SVGs, transitions, and the lock screen rather than replacing the background service.

### Aspect-ratio variants

A regular file named `<stem>@<label>.<ext>` beside a background is an aspect-ratio variant of it: `forest@ultrawide.png` next to `forest.png`. The label is free-form and only the actual pixel dimensions matter. For each screen, the candidate — canonical file plus its variants — whose measured aspect ratio is closest to the screen's is displayed, closest meaning the smallest absolute difference between the logarithms of the two aspect ratios. The canonical file wins ties, a variant whose dimensions cannot be probed is skipped — while a canonical file that cannot be probed wins outright — and with no screen size to select against the canonical file is used.

The choosers hide every filename containing `@`, whether or not a canonical base file exists — an orphan like `mountains@2x.png` with no `mountains.png` beside it is simply invisible, so background filenames should only use `@` to mark variants. The picker and background cycle keep `current/background` pointing at the original file, and variants share its `backgrounds.toml` section. When using `omarchy theme bg set`, pass the original file too. Passing a variant directly selects that file on every display and theme memory can restore it. The per-screen choice happens purely at render time, so different monitors on the same desktop can show different variants of the same background.

### SVG backgrounds

`.svg` files are valid backgrounds. When one is selected for a screen, it is rasterized with `rsvg-convert` — to cover size for `crop`, contain size for `fit`, and intrinsic size for `center` and `tile`, with `fill_color` as the rasterization background — and the resulting PNG is cached under `~/.cache/omarchy/background-renders/`, keyed by SVG content, screen size, fill settings, SVG layout, and renderer safety limits. The key includes relative names and contents of sibling assets, including nested images, so restaging the same files reuses the render while changing a referenced asset invalidates it. Editing an unrelated image in the same directory can also invalidate its SVG renders. Raster dimensions and total pixels are capped before conversion, and image conversion has a timeout, so a malformed or hostile downloaded theme cannot request an unbounded Cairo surface or leave a renderer running indefinitely. The render cache is bounded both by age (entries older than 30 days are pruned opportunistically) and by count (the oldest entries past a fixed cap are dropped), so it cannot grow without limit; the sampled-edge color cache under `~/.cache/omarchy/background-edge-colors/` is bounded the same way.

If conversion fails or times out, the resolver supplies a one-pixel PNG in `fill_color` with the incoming metadata intact. The desktop and lock screen never retry that SVG through Qt's image loader; a later successful resolution can replace the solid fallback.

An SVG that opts into `svg_layout = "responsive"` is rendered through a temporary copy whose root `width`, `height`, and `viewBox` match the target screen. Root percentage coordinates then resolve against the actual monitor shape while nested SVG viewports can preserve the aspect ratio of logos and other fixed artwork. Relative sibling image references remain available during this render. The root is parsed as XML, so either quote style, whitespace around attribute assignments, and omitted viewport attributes are supported. Declaring all three root attributes is still recommended to make the nominal file directly viewable. Shell rasterization targets include the display scale so SVGs retain detail on HiDPI outputs.

A theme can also ship theme-colored SVG templates as `backgrounds/*.svg.tpl`. When the staged theme has a `colors.toml`, `omarchy-theme-set-templates` renders each one into the same directory under the same name minus `.tpl`, using the same placeholders as every other template (`{{ background }}`, `{{ accent }}`, and the rest), so the artwork picks up the active palette. The usual theme-file-wins rule applies — a template whose output name already exists is skipped — and the `.tpl` is removed from the staged theme after a successful render. Only theme-shipped templates are rendered; user overlay backgrounds directories are not part of the template pipeline.

### Resolution

`omarchy-theme-bg-resolve` (a hidden command) is the single implementation of metadata parsing, variant selection, and SVG rasterization. Both the CLI side and the shell's per-screen QML background layers call it; nothing else should reimplement the selection rule.

## Theme activation flow

`omarchy-theme-set <name>` builds a clean staging directory at
`~/.local/state/omarchy/current/next-theme`:

1. Copy the first-party theme from `themes/<name>/`.
2. Overlay `~/.config/omarchy/themes/<name>/`, in full when the user wrote it and filtered when it came from a git repo, naming anything it dropped on stderr.
3. With a `theme.toml`, let `omarchy-theme-unpack` write `colors.toml` and the rest from it. When only the first-party theme has one, this comes before step 2, so files of the user's own, such as a `colors.toml`, win over it. Otherwise, if needed, generate `colors.toml` from `alacritty.toml`.
4. Run `omarchy-theme-set-templates` to render templates into the staging
   theme.
5. Move the staging theme into `~/.local/state/omarchy/current/theme`, write
   `~/.local/state/omarchy/current/theme.name`, and notify the running shell.

Template rendering only happens when the staged theme has `colors.toml`.
Existing files are never overwritten by a template, so a hand-written
`themes/<name>/shell.toml` or `hyprland.lua` wins over
`default/themed/shell.toml.tpl` or `hyprland.lua.tpl`.

User templates in `~/.config/omarchy/themed/*.tpl` are processed before the
built-in templates. If a user template has the same output filename as a
built-in template, the built-in output is skipped.

After activation, `omarchy-theme-set` retints what is on screen first: the terminals and the programs inside them (`visibleThemeCommands`), plus the Hyprland reload when no background intro is playing (an intro reloads after playback). Those run in parallel and the command waits for them. The rest of the apps — GTK, the browser policy, editors, agents, the keyboard backlight (`otherThemeCommands`) — then retint in parallel, followed by the `theme-set` hook (`~/.config/omarchy/hooks/theme-set*`, theme name in `$1`). During an intro they wait for its reveal first.

A switch from the theme picker, the menu or a script does not wait for that second group: the command returns and the group finishes in the background, writing its output to `~/.local/state/omarchy/theme-set.log` and naming any retint that failed in a notification. Run in a terminal, or with `OMARCHY_THEME_WAIT=1`, it waits for everything and reports failures on stderr, so a browser policy update can ask for a sudo password there. A systemd service or timer that sets the theme should set `OMARCHY_THEME_WAIT=1` as well: when a oneshot unit finishes, systemd stops whatever is left in its cgroup, and the background group with it. A failed retint never changes the exit status. Batches from quick successive switches run one at a time, and a batch whose theme was replaced before it got its turn skips the retints (its hook still runs), so an older theme's slow write can't land after a newer one. Making a new app follow theme changes means adding its restart/retint command to one of the two lists in `cmd/omarchy-theme/set.go` (`visibleThemeCommands` or `otherThemeCommands`). Runs serialize on a `flock`, so scripted theme changes queue instead of racing.

Last, it starts `omarchy-theme-set-herdr-machines` detached. That command sets the same theme on every enabled `herdr machine list` target that runs Omarchy, over SSH inside the remote's live Hyprland session, and logs each machine's result to `~/.local/state/omarchy/theme-set-herdr-machines.log`. Sync is off by default. The `herdr-theme-sync` toggle turns it on, and a machine only sends and accepts themes while it is on. A mirrored change carries `OMARCHY_THEME_SYNC_FROM`, so the receiving machine never sends it on.

## Herdr desktop app

`herdr-app.json.tpl` generates the Herdr desktop app's terminal palette and primary-button colors, and `omarchy-theme-set-herdr-app` publishes it atomically as `themes/omarchy.json` in Herdr's home (`$HERDR_APP_HOME`, otherwise `$XDG_CONFIG_HOME/herdr-app`, otherwise `~/.config/herdr-app`) when that home exists. Herdr 0.1.11 and newer reload that file live. This is separate from the terminal Herdr client's remote-machine theme mirroring above.

A theme switch only replaces that file: it never contacts Herdr, touches its `settings.json` or reselects a theme, so a theme picked inside Herdr stays picked. Selecting Omarchy is `omarchy-theme-set-herdr-app --activate`, which runs `herdr-app do app.theme --name omarchy` against the running window. `omarchy-install-ai-herdr` does that once the freshly installed app opens. Herdr keeps one theme choice for light and one for dark and `app.theme` sets the half that matches the palette, so the other appearance keeps its own choice until Omarchy is picked there too.

The helper holds the theme-switch staging lock while it reads and publishes, so a queued run can't publish an older palette. A palette with unresolved or invalid colors keeps the last good theme and skips without failing the switch.

## `theme.toml`

A theme can be one `theme.toml`, light and dark included, with only its graphics beside it: `backgrounds/`, `preview.png` and the like. `omarchy-theme-set` has `omarchy-theme-unpack` check it and write the files described below, so nothing that reads those has to know about it. When a theme has one, every file Omarchy would otherwise generate comes from it alone, and a `colors.toml`, `shell.toml` or `hyprland.lua` beside it is ignored. A theme that should also work on an older Omarchy can ship both.

```toml
[theme]
name = "Tokyo Night"
mode = "dark"

[hyprland]
gaps_out = 12
rounding = 12
active_border = "accent magenta 45deg"

[hyprland.shadow]
range = 18
color = "darker_background"

[hyprland.animations.windows]
speed = 3.5
curve = [0.25, 0.46, 0.45, 0.94]
style = "popin 87%"

[terminal]
opacity = 0.92
blur = true
font = "JetBrainsMono Nerd Font"

[shell.menu]
selected_background = "accent"

[bar]
position = "bottom"
background = "opaque"
left = [{ id = "omarchy.menu", label = "Start" }, "omarchy.window-list"]
right = ["omarchy.tray", "omarchy.network", { id = "omarchy.clock", format = "h:mm AP" }]

[dock]
visibility = "off"

[desktop]
side = "left"
icons = ["home", { id = "trash", label = "Regret Bin" }]

[branding]
about = "logo.svg"

[cursors]
name = "Monolith"

[icons]
name = "Cutout"

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
magenta = "#bb9af7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
magenta = "#9854f1"
# and the rest of the palette

[light.terminal]
opacity = 0.98
```

| Section | What it sets |
| --- | --- |
| `[theme]` | `name`, `author` and `description`, the `mode` to start in, `light` or `dark`, and a [`group`](#groups) |
| `[colors]` | The palette, with the keys of [`colors.toml`](#colorstoml) but `mode`, which goes in `[theme]` |
| `[hyprland]` | `layout`, the default for workspaces (`tiling`, `scrolling` or `floating`), `gaps_in`, `gaps_out` (one number, or top, right, bottom and left), `border_size`, `rounding`, `rounding_power` (1 cuts the corners off, 2 rounds them, higher is squarer), `active_border` and `inactive_border` (colors and an angle), `active_opacity`, `inactive_opacity` and `fullscreen_opacity` (0.2 to 1), `dim_inactive`, `dim_strength` |
| `[hyprland.blur]` | `enabled`, `size`, `passes`, `noise`, `contrast`, `brightness`, `vibrancy`, `vibrancy_darkness`, `ignore_opacity` |
| `[hyprland.shadow]` | `enabled`, `range`, `render_power`, `scale`, `color`, `color_inactive`, `offset` (two numbers) |
| `[hyprland.groupbar]` | `enabled`, `render_titles`, `scrolling`, `font_size`, `height`, `indicator_height`, `indicator_gap`, `gaps_in`, `gaps_out`, `gradients`, `gradient_rounding`, `gradient_round_only_edges`, `text_color`, `text_color_inactive`, `active_color`, `inactive_color` |
| `[hyprland.animations]` | One entry per Hyprland animation: `false`, or a table with `speed`, `curve` (four numbers, or a curve Omarchy has) and optionally `style`. An angle's `loop` style isn't taken, since it draws every frame even when nothing moves |
| `[windows.titlebar]` | Floating windows' titlebars: `height`, `color` and `color_inactive`, `image` and `image_inactive`, `icon` and `title` (whether to show the app's icon and name), `font`, `font_size`, `font_weight`, `align`, `text_color`, `text_color_inactive`, `text_plate` (a color behind the title) and `text_plate_padding`, `padding`, `button_padding`, and [`buttons`](#titlebars-and-frames) |
| `[windows.frame]` | A [frame](#titlebars-and-frames) around every window: `image`, `image_inactive`, `size`, `slice` and `repeat` |
| `[terminal]` | `opacity` (0 to 1), `blur` and [`font`](#terminals), for all four terminals |
| `[shell.<section>]` | What [`shell.toml`](#surface-tokens) sets, over the generated values, with `_` for `-` |
| `[bar]` | `position` (`top`, `bottom`, `left` or `right`), `background` (`opaque`, `glassy` or `none`), and the [widgets](#bar-dock-and-desktop) in `left`, `center_begin`, `center`, `center_end`, `right` and `tray`, or `widgets` to style the user's own |
| `[dock]` | `position` (`top`, `bottom`, `left`, `right` or [`bar`](#bar-dock-and-desktop)), `background` (`auto`, `glassy` or `none`) and `visibility` (`always`, `first-app`, `hidden` or `off`) |
| `[desktop]` | [Icons on the desktop](#bar-dock-and-desktop): `side` (`left`, `right` or `off`), `icons`, `list` for a text listing, and [`widgets`](#desktop-widgets) |
| `[notifications]`, `[osd]` | `position`: a corner such as `top-left` for notifications, and `top`, `bottom`, `center` or a corner for the volume and brightness display |
| `[lock]` | The [lock screen](#lock-screen)'s `layout` (`field`, `clock`, `corner` or `splash`), `blur` for its wallpaper, and the field's `position` and [`widgets`](#desktop-widgets) |
| `[keyboard]`, `[browser]` | `color`, for the keyboard's lights and the browser's toolbar |
| `[branding]` | `about` and `screensaver`, each a text file, PNG or SVG in the theme |
| `[cursors]` | `name`, a cursor set to use |
| `[icons]` | `name`, an [icon set](#app-icons) to use, and the colors to draw it in: `main`, `main_end`, `mark`, `paper`, `body`, `edge`, `ink`, `shadow`, `contrast`, `red` and `orange` |
| `[neovim]` | `plugin`, `colorscheme` and `options`, for a theme of your own |
| `[vscode]` | `theme` and `extension`, for a theme of your own |

A color is `#rrggbb`, `#rrggbbaa`, `rgb(rrggbb)`, `rgba(rrggbbaa)` or a key from `[colors]`. The palette itself loses its alpha, as most apps take only `#rrggbb`.

Sections at the top hold for both modes, and `[light.*]` and `[dark.*]` go over them, whichever section it is. A theme has a mode when it has colors for it, and `mode` in `[theme]` says which to start in. One with a single palette just has `[colors]` and needs no `mode`, as its background tells. Wallpapers for one mode go in `backgrounds/light/` or `backgrounds/dark/`, and the others are used in both. `omarchy theme mode light` switches, and the choice holds for every theme that has both.

### Groups

Themes with the same `group = "Vintage Machines"` in `[theme]` share one card in the theme picker, after the other themes. `Enter` opens it and `Escape` goes back, and typing still finds every theme. A theme alone in its group is listed with the others. `omarchy-theme-switcher` keeps a group's previews in `groups/<its name>`, which is how the picker knows.

### In place of the user's own

The bar, dock, desktop icons, lock screen, layout, cursors and branding are things a user picks too. A theme's show while it is on, and theirs are back with the next theme.

- **Layout:** `omarchy-theme-set-layout` sets the default, so a workspace with windows on it keeps the layout it has. Layouts saved for single workspaces are put aside and come back too. A default the user picks while the theme is on stays theirs.
- **Cursors:** `name` is a set from `omarchy cursors list`. A theme can also bring its own in a `cursors/` folder, laid out as [a set](#drawing-a-set) is, and then needs no name. It is held to the same checks, so a theme from a git repo can ship one. A set that is missing or broken leaves the user's in use, and an account that never picked one is left alone.
- **Branding:** `omarchy-branding-file` tells About and the screensaver what to show. Branding the user has set always comes first, and the theme's only replaces Omarchy's own. Pictures are turned into text with `omarchy media ascii`, and control characters are left out, since the text is printed in a terminal.

### Bar, dock and desktop

These arrange Omarchy's own plugins. `omarchy-theme-unpack` writes them to `unpacked/shell.json`, which the shell lays over the user's `shell.json` without changing it.

- **Widgets:** each is an id, or a table with an `id` and any of `label` and `attached` (the menu button's word and whether the menu opens against it; `label` also names the window title when no window is focused), `text` (the screen title's), `format`, `format_alt`, `vertical_format` and `vertical_format_alt` (the clock's), `min_width` and `max_width` (the window title's, and the window list's `max_width`), `app = "end"` (the menu bar leaves the app's name to a window title elsewhere), `mark = "accent"` (the menu bar's system mark in the theme's accent color), `mark = "theme"` and `mark_size` (the menu button's mark, from U+E900 in the theme's [`icon_file`](#a-themes-own-icons-screensaver-and-fonts), and the pixels its longer side takes), `image`, `image_active`, `image_empty` and `image_size` (a [picture](#pictures-in-the-shell) for each workspace in place of its number, for the one in use, and for those without windows), `always_show` (the indicators) and `show_percentage` (the battery). Naming any widget in a section sets the whole bar, so a section left out is empty. `widgets` in `[bar]` takes the same tables and only styles those widgets where the user has them, so their bar keeps everything else on it. Those styles win while the theme is on, and are never saved to `shell.json`: a change the user makes to one is saved as their own, and shows once the theme is off. Settings the theme leaves alone, such as the user's cities, stay theirs.
- **Dock in the bar:** `position = "bar"` in `[dock]` puts the apps in the middle of the bar, always out. The user's widgets in the middle move to the right, with those at the very center, such as the clock, last. They are only shown there: a change made to the bar is saved to the user's own, with those widgets still in the middle unless they were moved in between others. A theme that lists its own widgets should leave the middle empty. The user can still move the dock to another edge.
- **Desktop icons:** `computer`, `disk`, `home`, `documents`, `network`, `terminal`, `browser`, `settings` and `trash`, each with a `label` if it should have another name. `[desktop.list]` shows them as lines of text, between its `title` and `footer`.
- **Only Omarchy's own:** a theme can't name another plugin, a command or a QML file, since those run code. The user's own plugins on a bar the theme replaces come back with it.
- **Changes while it is on:** a change to a key the theme sets, such as a widget added to its bar or dragged elsewhere, belongs to that theme. It is there again when the user comes back to it, and `omarchy bar defaults` or `omarchy dock defaults` drops it. A change to any other key, such as an app pinned to the dock, is to the user's own.

### Desktop widgets

`widgets` in `[desktop]` stand on the wallpaper, under every window, on every screen. They can't be clicked.

```toml
[desktop]
widgets = [
  { id = "clock", position = "bottom-left", offset = [56, 78], size = 104, font = "Italic.ttf", color = "accent" },
  { id = "picture", position = "top-right", offset = [40, 40], size = 200, image = "art/moon.svg" },
]
```

- `id` is `clock`, `date`, `playing` (the title and artist while music plays) or `picture`.
- `position` is a corner, a side or `center`, and `offset` moves it inward from there, across and then down or up.
- `size` is the text's or the picture's height in pixels, `font` a file in the theme's `fonts/` folder, and `format` the clock's or the date's.
- `color` can be a list, such as `["background", "accent"]`, for a theme whose wallpapers are both light and dark. The one that stands out most from the wallpaper behind it is used. Over a video it is the first.

### Pictures in the shell

A frame can go around the shell's cards in place of their border, and a picture over the menu:

```toml
[shell.menu]
art = "art/moth.svg"
art_height = 58
frame_image = "art/frame.svg"
frame_size = 14
frame_slice = 28
frame_repeat = 8
```

The `frame_` keys work in every [surface section](#surface-sections) with a border, such as `[shell.popups]`, `[shell.notifications]` and `[shell.lock]`, and mean what they do in [`[windows.frame]`](#titlebars-and-frames), except that `frame_size` stops at 16 in `[shell.lock]`, where the password has to fit inside. `omarchy-theme-unpack` checks each picture as it does those for windows, and draws a PNG in `unpacked/pictures/` for the shell, which never opens the theme's own file.

### Lock screen

`layout` in `[lock]` picks one of four arrangements, and `blur = false` leaves the wallpaper sharp. As with the bar, `omarchy-theme-unpack` puts them in `unpacked/shell.json`, over the `lock` that the user set with `omarchy lock screen`.

| `layout` | What it shows |
| --- | --- |
| `field` | The password field alone. The default |
| `clock` | A large clock and the date over the field |
| `corner` | A small clock and the date in the bottom left corner, or the right one in a right-to-left language |
| `splash` | The drive unlock screen: the theme's `splash/unlock.png`, or the Omarchy logo, on its splash background, with no wallpaper |

```toml
[lock]
layout = "clock"
blur = false
```

For a lock screen of the theme's own, leave `layout` out. `position` and `offset` place the password field, and `widgets` stand around it, written as [the desktop's](#desktop-widgets) are. Only `playing` stays on the desktop. The field is solid here, whatever its `background_alpha`. A user who picks one of the four layouts gets that one instead.

```toml
[lock]
position = "right"
offset = [84, 330]
widgets = [
  { id = "clock", position = "right", offset = [84, 70], size = 220, font = "Black.ttf" },
  { id = "date", position = "right", offset = [92, 212], size = 26 },
]
```

The colors are in [`[shell.lock]`](#surface-tokens). The time is 12-hour or 24-hour as the bar's clock is, or as Setup > Region > Formats says when the bar shows no time. `omarchy-shell lock preview` shows the result without locking, and a click closes it. Leave anything about the owner, such as a name or a notification, out of the lock screen, since a stranger can read it.

### Titlebars and frames

`omarchy-hyprland-titlebars` draws both, and its README says how each picture is stretched or repeated. A picture is an SVG or a PNG in the theme, up to 1 MB, and a PNG up to 1024 pixels a side.

```toml
[windows.titlebar]
height = 20
image = "titlebar/bar.svg"
buttons = [
  { action = "close", side = "left", size = 16, image = "titlebar/close.svg" },
  { action = "maximize", size = 16, image = "titlebar/zoom.svg", image_hover = "titlebar/zoom-hover.svg" },
]

[windows.frame]
image = "frame.svg"
size = 15
slice = 20
repeat = 24
```

- **Buttons:** the ones listed take the place of Omarchy's, each side filling inward. An `action` is `close`, `tile`, `maximize`, `minimize`, `front` or `back`, and the last two put a window over or under the others. `side`, `size`, `image`, `image_inactive` and `image_hover` are optional.
- **Frames:** tiled and floating windows both get one. `size` is its width on screen, `slice` the side of the picture's corners and `repeat` the length between them, both in the picture's own pixels. Hyprland's border goes, unless `border_size` is set too, and gaps turned off with `Super + Shift + Backspace` take the frame with them.

`font` is a font's own name, one on the system or in the theme's [`fonts/` folder](#a-themes-own-icons-screensaver-and-fonts).

Hyprland draws the pictures itself, so `omarchy-theme-unpack` draws each once first, and leaves out one that fails or takes over a second. The user's own `plugin.hyprbars` settings in `~/.config/hypr` come after the theme's.

### Terminals

`[terminal]` applies to Alacritty, Foot, Ghostty and Kitty alike. What it leaves out is left to the user's own terminal config and Appearance > Window Transparency. An `opacity` it sets adds to the fade Glassy puts on the whole window. `blur = true` also turns on Hyprland's blur, unless `[hyprland.blur]` sets `enabled` itself, and the rest of `[hyprland.blur]` says how it looks. Foot reads blur only at launch, so a change to it shows in new windows.

`font` is a font's own name, one on the system or in the theme's [`fonts/` folder](#a-themes-own-icons-screensaver-and-fonts). It shows in new windows, at the size the user has, and one that isn't found leaves the user's in use. Terminal configs aren't touched: `omarchy-theme-unpack` writes a fontconfig rule for the four terminals, which `50-omarchy.conf` includes, so theirs is back with the next theme. A font picked with `omarchy font set` while the theme is on takes the theme's place, and Kitty always keeps one named in its own config.

### Checks

A mistake or a setting this version doesn't know is reported and left out, and the rest still applies. `omarchy agent look theme <dir>` reports them without applying the theme, for the mode in use or the one named with `--mode`. A file that isn't TOML is refused and the current theme stays, and so is one whose `[colors]` lack a background or foreground.

All of it is data, so a theme installed from a git repo may ship it, apart from `[neovim]` and `[vscode]`: those name plugins, which run code. New Hyprland settings are added in `omarchy-theme-unpack`, with a check of their own. A key added to `shell.toml` works without a change there.

## What an installed theme may not ship

`themes/<name>/` in this repo is Omarchy's own code and is trusted. So is a theme the user wrote by hand in `~/.config/omarchy/themes/<name>/`: it is their machine and their file, and both stage in full.

`omarchy theme install <url>` is different. It clones a stranger's git repo straight into that same directory, so the contents are whatever the theme author pushed. `omarchy-theme-set` tells the two apart the way `omarchy-theme-extras` already does — a `.git` directory means it was cloned, while a plain directory or a symlink to a working copy is the user's own — and from a cloned one it drops only what can run code:

- any `*.lua` — Hyprland `require`s a theme's `hyprland.lua` at login, and Neovim loads its `neovim.lua` at startup
- `alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf` — each names the program the terminal launches
- `vscode.json` — names the extension `omarchy-theme-set-vscode` installs, and a VS Code extension is arbitrary JavaScript

Symlinks are dropped with them, at any depth; in a cloned theme they point wherever the theme author chose. Everything a cloned theme ships that is colour is kept, including files Omarchy would otherwise have generated — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, `keyboard.rgb` and the rest — so a theme can still say exactly how it wants each app to look. What is dropped gets generated from `default/themed/*.tpl` instead, and is named on stderr. With a [`theme.toml`](#themetoml), those files are generated from it too.

A denylist is only right while it is maintained. Adding a template for another terminal, or for another editor that loads Lua, means adding it to `installedThemeDenied` in `cmd/omarchy-theme/set.go`; `test/shell.d/theme-staging-test.sh` fails on any `default/themed/*.tpl` whose output is recorded as neither code nor colour, so a new template cannot be added without that decision being made.

A theme predating `colors.toml` is not left without a palette: its `alacritty.toml` is read through `omarchy-theme-colors-from-alacritty` into a scratch directory and only the resulting `colors.toml` is staged, so the colors survive and the terminal config does not.

The restriction lives in `omarchy-theme-set` rather than in `omarchy-theme-install` on purpose. Filtering at staging also covers themes installed before the rule existed and files a theme gains later through `omarchy theme update`.

### Themes from themes.omarchy.org

`omarchy theme install <name>` and the theme browser (`omarchy theme browse`, `shell/plugins/theme-browser`) take a theme from the site instead of a URL. The site checks each listed repo at one commit, and `omarchy-theme-fetch` installs exactly that commit, so nothing pushed since comes along. It downloads only the kinds of files a theme is made of, listed at the top of that script: TOML, a theme's own colors for btop, the browser and the keyboard, pictures, videos, sounds, fonts, shaders, text, and the license and readme. Scripts, programs and Lua in the repo never reach the machine, and `alacritty.toml` only does for an old theme with neither a `colors.toml` nor a `theme.toml` to take its colors from. A new kind of file themes can use has to be added there. It leaves an `omarchy-marketplace` file in the clone's `.git`, where no repo can put one of its own. `omarchy theme update` moves a theme with that file to the commit the site lists now, and pulls the others as before. A folder without the file, or with changes in it, is the user's own and is never replaced. `omarchy-theme-set` then applies the rules above to these themes as to any other repo.

What this does not cover: a theme distributed as an archive rather than a git repo, extracted into `~/.config/omarchy/themes/` by hand, is indistinguishable from one the user wrote and stages in full. `omarchy theme install` only takes a git URL or a listed name, so the supported paths are always filtered, but the check is a statement about where a theme came from and not a sandbox.

## `colors.toml`

`colors.toml` provides the palette keys used by templates. They are grouped semantic-first: accent/selection/muted, then the backgrounds, then the foregrounds, then the named colors:

```toml
mode = "dark"

accent = "#7aa2f7"
selection = "#292e42"
muted = "#414868"

background = "#1a1b26"
dark_background = "#13141c"
darker_background = "#0e0e14"
lighter_background = "#24283b"

foreground = "#a9b1d6"
dark_foreground = "#565f89"
light_foreground = "#b4bee6"
bright_foreground = "#c0caf5"

red = "#f7768e"
blue = "#7aa2f7"
```

Any key can be referenced from a template with `{{ key }}`. The foundational
shell palette is loaded from:

- `foreground` — primary readable text color
- `background` — primary background color
- `accent` — preferred when present; otherwise some places fall back to
  `color4`
- `muted` — de-emphasized elements (comments, placeholders, dividers); also
  serves as ANSI `color8`
- `red` / `color1` — populate the shell's urgent role; there is no `urgent`
  palette key (one defined in `colors.toml` is ignored)

Themes and user templates using the legacy short names remain supported.
Canonical names take precedence when both forms are defined, and resolved
canonical values are also exposed through their legacy names:

| Canonical | Legacy |
|-----------|--------|
| `background` | `bg` |
| `dark_background` | `dark_bg` |
| `darker_background` | `darker_bg` |
| `lighter_background` | `lighter_bg` |
| `foreground` | `fg` |
| `dark_foreground` | `dark_fg` |
| `light_foreground` | `light_fg` |
| `bright_foreground` | `bright_fg` |

The neutral ramp is centered on `background -> bright_foreground`. Dark themes
should read from darkest to lightest; light themes should read from lightest to
darkest. Terminal and editor cursors use `bright_foreground`; there is no
separate cursor palette key. `selection` is the text-selection background stop
in that ramp; Omarchy derives `selection_background = selection` and
`selection_foreground = bright_foreground`. Use
`omarchy dev theme-preview [theme]` to inspect that ramp, including
`dark_background`, `darker_background`, and a selected-text sample.

## Template placeholders

Templates are plain files ending in `.tpl`. `omarchy-theme-set-templates`
replaces placeholders with values from `colors.toml`.

### Color placeholders

For a color key such as `accent = "#7aa2f7"`:

| Placeholder | Output |
|-------------|--------|
| `{{ accent }}` | `#7aa2f7` |
| `{{ accent_strip }}` | `7aa2f7` |
| `{{ accent_rgb }}` | `122,162,247` |

### Color mixing

`mix`, `mix_strip`, and `mix_rgb` blend two hex colors by a fraction or
percentage:

```text
{{ mix background foreground 15% }}
{{ mix_strip background accent 0.35 }}
{{ mix_rgb color0 color7 50 }}
```

### Gradient helpers

Some theme keys can be either a solid color or a Hyprland-style gradient:

```toml
hyprland_active_border = "rgba(33ccffee) rgba(00ff99ee) 45deg"
```

Gradient helper placeholders understand those values:

| Helper | Use | Example output |
|--------|-----|----------------|
| `{{ hypr_gradient hyprland_active_border accent }}` | Hyprland Lua config | `{ colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 }` |
| `{{ shell_gradient hyprland_active_border accent }}` | shell border tokens | `rgba(33ccffee) rgba(00ff99ee) 45deg` |
| `{{ gradient_start hyprland_active_border accent }}` | flat-color-only consumers | `#33ccff` |

The second argument is a fallback. For example,
`{{ shell_gradient hyprland_active_border accent }}` means: use
`hyprland_active_border` if the theme defines it; otherwise use `accent`.
The helper does not choose the first color unless you use `gradient_start`.

## `shell.toml`

`shell.toml` contains shell surface roles, control states, spacing, typography,
and bar sizing. The default generated file comes from
`default/themed/shell.toml.tpl`.

Themes can override the entire generated file by shipping `shell.toml`, or just
one section by shipping `shell.<section>.toml`. For example,
`shell.lock.toml` replaces only the `[lock]` section after the default
`shell.toml` has been generated:

```toml
text        = "#ffffff"
placeholder = "#ffffff"
border      = "#ffffff"
```

The filename decides the target section, so the `[lock]` header is optional.

The running shell reads `shell.toml` into two QML singletons:

- `Color` for palette and surface roles like `Commons.Color.menu.border`.
- `Style` for controls, spacing, font scale, corner radius, and bar sizing.

### Surface fills

`background` in `[menu]` and `[popups]`, and `selected-background` in `[menu]`, accept either a solid color or a 2–10 stop gradient in the same space-separated syntax as shell borders:

```toml
[menu]
background = "#111827 #312e81 25deg"
background-alpha = 0.95
selected-background = "#7c3aed #2563eb 0deg"
selected-background-alpha = 0.35
```

Stops are spread evenly. `0deg` runs left to right and `90deg` runs top to bottom. The alpha companion multiplies every stop's own alpha. The menu, app grid, clipboard, emoji picker and reminders share the card fill, and all but reminders share the selected-item fill. `[popups]` covers the bar panels, popup cards, and the tray and dock menus; dropdown lists stay solid. Anything that can only take a solid color uses the first stop.

`background-texture = "stripes(#f7f7f7 #ececec 2)"` in `[bar]`, `[popups]`, `[menu]`, `[notifications]` and `[polkit]` lays lines over that fill: two hex colors in turn, each as many pixels high as the number says, or one. A bar has them only while it is solid.

`[dock]` styles the shelf behind a glassy dock: `background-texture`, which also squares its corners, `flush` (true to extend the shelf flush against the screen edge), `border`, `border-width`, and `background-alpha` for all of it. `icon-size` is 16 to 64 (36 unless set, and less while the dock holds more apps than fit), and `apps-icon` names an icon to show on the apps button. `frame` in `[bar]` carries the bar's color around the desktop, that many pixels wide up to 128. Windows go over it, so the theme leaves room with `gaps_out`.

### Surface shadows

Outer shell cards can opt into one shadow per surface section. Shadows are off by default, so existing themes keep their appearance. Set `shadow-alpha` above zero to enable a shadow; setting only its color or geometry does not enable it.

```toml
[popups]
shadow-color    = "#000000"
shadow-alpha    = 0.35
shadow-blur     = 24
shadow-spread   = 0
shadow-offset-x = 0
shadow-offset-y = 6
```

| Section | Surfaces |
| --- | --- |
| `[popups]` | Bar panels, popup cards, dock menus, dropdown lists, confirmation dialogs, OSD, and the Wi-Fi QR canvas |
| `[menu]` | Menu, app grid, clipboard, emoji picker, and reminders |
| `[notifications]` | Notification toasts only, not cards embedded in notification history |
| `[tooltip]` | Bar tooltips and panel/button tooltips |
| `[polkit]` | Authentication dialog card |
| `[lock]` | Password field card, including the lock preview |

The bar itself, ordinary controls and rows, fullscreen scrims, wallpaper, image picker, and cardless speed-test overlay do not receive shadows. `[bar]` shadow keys have no effect.

| Key | Default | Accepted range |
| --- | --- | --- |
| `shadow-color` | `"#000000"` | One solid color or color-role reference; no gradients |
| `shadow-alpha` | `0` | 0–1, multiplied by any alpha in the color |
| `shadow-blur` | `24` | 0–128 logical pixels |
| `shadow-spread` | `0` | −64–64 logical pixels; negative values contract the shadow |
| `shadow-offset-x` | `0` | −128–128 logical pixels; positive moves right |
| `shadow-offset-y` | `6` | −128–128 logical pixels; positive moves down |

Sizes are logical pixels, independent of the font and spacing scale. Finite values are clamped to these bounds, malformed ones use the defaults, and an invalid color falls back to black. Colors take the border solid-color syntax, named Qt colors, roles such as `accent`, and references such as `"menu.text"`.

A shadow never shows through a translucent card. It meets the card along the theme's corner shape, but its own corners are always round, which only shows with little or no blur. Popup cards and bar tooltips are windows of their own, so they reserve transparent, click-through room for the blur; near a screen edge the compositor may slide the window inward to fit it. Elsewhere a shadow is cut off at the edge of the window or screen it is drawn in. Notifications stay 8px apart, so a shadow can darken a translucent neighbor.

Plugin authors can set `shadowSection: "popups"` on an outer `BorderSurface`. A card that clips its content needs a sibling `Loader` with a `SurfaceShadow` instead, as in `KeyboardPanel.qml`.

### Borders

Shell border tokens accept either a solid color or a gradient in the same key:

```toml
[notifications]
border = "#7aa2f7"
```

or:

```toml
[notifications]
border = "rgba(33ccffee) rgba(00ff99ee) 45deg"
```

Do not add a separate `border-gradient` key for new themes. The parser still
accepts `border-gradient` and `*-border-gradient` for compatibility with older
configs, but the canonical form is the border key itself.

Border alphas apply to solid borders and to every gradient stop:

```toml
[notifications]
border       = "rgba(33ccffee) rgba(00ff99ee) 45deg"
border-alpha = 0.8
```

If a color stop already includes alpha, the stop alpha and `border-alpha` are
combined.

A border can also be a raised edge, lit from the top left:

```toml
[popups]
border = "bevel(#ffffff #dfdfdf #808080 #000000)"
border-width = 2
```

The four colors are the outer light, inner light, inner shade and outer shade. Two colors, `bevel(#ffffff #808080)`, make a single ring. In reverse order the edge is sunken. A bevel ignores the border alpha, and with rounded corners it turns into a plain border in the last color. `[bar]` takes `border` and `border-width` too, shown while the bar is solid. Its `item-border` and `active-item-border`, with their widths, go around the items with a label, such as the windows in the window list, and the one in use.

### Border widths

Border widths accept CSS-style lists:

```toml
border-width = 2          # all sides
border-width = "2 4"      # top/bottom, right/left
border-width = "2 4 6"    # top, right/left, bottom
border-width = "2 4 6 8"  # top, right, bottom, left
```

Per-side keys override the list:

```toml
[notifications]
border-width = 2
border-width-left = 6
```

That gives notifications a 2px border on the top, right, and bottom, and a 6px
left edge.

State-specific borders follow the same pattern. A selected menu row can use a
different width from the card border:

```toml
[menu]
selected-border = "accent"
selected-border-width = "1 1 1 4"
```

For state-specific surfaces such as lock and polkit, the token name prefixes
the width key:

```toml
[lock]
border-active = "rgba(33ccffee) rgba(00ff99ee) 45deg"
border-active-width-left = 6
```

### Control borders

`[controls]` governs shared controls such as buttons, dropdowns, text fields,
toggles, and cursor rows. Each state has a fill color, optional border value,
border width, and border alpha:

```toml
[controls]
normal-color        = "#a9b1d6"
normal-border       = "#a9b1d6"
normal-border-width = 1
normal-border-alpha = 0.4

hover-cursor-color        = "#a9b1d6"
hover-cursor-border       = "#a9b1d6"
hover-cursor-border-width = 1
hover-cursor-border-alpha = 0.25
```

The `*-border` keys can also be gradients:

```toml
[controls]
focus-border = "rgba(33ccffee) rgba(00ff99ee) 45deg"
focus-border-width = "2 2 2 4"
```

Set a border width to `0` to keep the fill but remove that state border.

A few keys are off unless set. `pressed-border` is a held button's border, `field-border` a text field's, and `field-focus-border` that of the one being typed in, which otherwise has the focus border. `field-background` fills text fields, and `normal-background`, `hover-cursor-background`, `focus-background`, `selected-background` and `pressed-background` fill buttons in each state (at rest only those with a border), with a color or a [gradient](#surface-fills):

```toml
[controls]
normal-border     = "bevel(#ffffff #808080)"
pressed-border    = "bevel(#808080 #ffffff)"
field-border      = "bevel(#808080 #ffffff)"
field-background  = "#ffffff"
normal-background = "#ffffff #dddddd 90deg"
```

### Surface sections

Common shell sections include:

- `[bar]`
- `[controls]`
- `[popups]`
- `[tooltip]`
- `[notifications]`
- `[launcher]`
- `[menu]`
- `[polkit]`
- `[lock]`
- `[image-picker]`
- `[dictation]`, the [dictation effect](#dictation-effect)
- `[omi]`, the [Omi effect](#omi-effect)
- `[spacing]`
- `[font]`

Clipboard and emojis inherit menu tokens. Popups are used by bar flyouts,
dropdowns, OSD, and popup cards.

### Dictation effect

While the user dictates with Omarchy Dictation, an effect along the bottom of the window follows their voice. `[dictation]` gives a theme its own, with no code:

```toml
[dictation]
shape  = "blocks"
colors = "#00c000 #ffe000 #ff3030"
height = 72
```

| Key | What it sets |
| --- | --- |
| `shape` | `glass`, the default, `bars`, `blocks` (bars in squares, as on an old equalizer), `wave` (three lines) or `glow` |
| `colors` | One to three colors. `bars` run from the first in the middle to the last at the sides, and `blocks` from the first at the bottom to the last at the top. Without it, the palette's accent, magenta and cyan |
| `height` | How high it can rise, 16 to 240 pixels. 88 by default |
| `size` | The width of one flute (15), bar (12) or block (10), or the length of a `wave` (220) or of one run of the `glow`'s colors (600), in pixels |
| `speed` | How fast it moves on its own, from 0 to 3. 1 by default. How it follows the voice stays the same |

In a `theme.toml` the section is `[shell.dictation]`, where `colors` can also name palette colors: `"green yellow red"`.

### Omi effect

While Omi is open, an effect in the lower-right corner listens, thinks and speaks with it. `[omi]` gives a theme its own, with no code:

```toml
[omi]
shape  = "blocks"
colors = "#00c000 #ffe000 #ff3030"
```

| Key | What it sets |
| --- | --- |
| `shape` | `halo`, the default, `ribbons`, `bars` (glossy tubes), `blocks` (squares, as on an old equalizer) or `orb` (a glass ball of colored water) |
| `colors` | One to three colors. `bars` run from the first in the middle to the last at the sides, `blocks` from the first at the bottom to the last at the top, and the water in an `orb` from the first at the bottom to the last at the top. Without it, the accent and its neighbors |
| `size` | How wide it is, 48 to 400 pixels. Every shape has its own default: 104 for `halo` and `orb`, 128 for `bars` and `blocks`, 220 for `ribbons` |
| `speed` | How fast it moves on its own, from 0 to 3. 1 by default. At 0 it moves only with the user's voice, and stands still while Omi thinks and speaks |

In a `theme.toml` the section is `[shell.omi]`, where `colors` can also name palette colors. A shape the user picked with `omarchy voice effect <name>` wins over the theme's, until they pick `auto`.

## QML border API

Plugin and shell QML should use `BorderSurface` for theme-aware borders:

```qml
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BorderSurface {
  color: Commons.Color.popups.background
  borderSpec: Border.surfaceSpec("popups", "border", Commons.Color.popups.border, 2)
  padding: Style.spacing.popupPadding

  Item {
    anchors.fill: parent
    anchors.topMargin: parent.contentTopInset
    anchors.rightMargin: parent.contentRightInset
    anchors.bottomMargin: parent.contentBottomInset
    anchors.leftMargin: parent.contentLeftInset
  }
}
```

Use `Border.surfaceSpec(section, token, fallbackColor, fallbackWidth, alphaKey)`
for shell theme tokens (the optional `alphaKey` names the alpha token, e.g.
`"border-alpha"`), `Border.controlSpec(state, foreground, accent, urgent)` for
shared controls, and `Border.flat(color, width)` for a deliberate local border
that should not be overridden by the active theme. `Commons.Color.<section>.border` is the
flat first-stop color for consumers that cannot render full border specs.

## Hyprland templates

Hyprland theme output is generated from `default/themed/hyprland.lua.tpl`.
Use `hypr_gradient` for border values because Hyprland's Lua config wants a
Lua string for solid colors and a Lua table for gradients:

```lua
local active_border_color = {{ hypr_gradient hyprland_active_border accent }}
```

For a solid fallback this renders:

```lua
local active_border_color = "#7aa2f7"
```

For a gradient it renders:

```lua
local active_border_color = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 }
```

## Fcitx candidate window

The input method's candidate window is drawn by Fcitx's classicui, from `default/themed/fcitx5-theme.conf.tpl`. `omarchy-theme-set-fcitx5` copies the rendered file to `~/.local/share/fcitx5/themes/omarchy/theme.conf`, links fcitx5's neutral grey page and menu glyphs beside it, and asks a running Fcitx to reload classicui without starting one. Setup and the migration run it with `--activate`, which also points `Theme` and `DarkTheme` in `~/.config/fcitx5/conf/classicui.conf` at `omarchy`, writing through a symlinked file. It replaces only fcitx5's stock `default` and `default-dark`, which a configtool save writes even when only the font changed, so a theme the user installed is kept. Theme switches never reselect it, so choosing fcitx5's own theme afterwards sticks.

## RetroArch menu

`omarchy-install-gaming-retroarch` sets RetroArch to RGUI, its 240-line pixel menu, with a custom preset at `~/.config/retroarch/omarchy/rgui-theme.cfg`. `omarchy-theme-set-retroarch` writes that preset on every theme switch, and does nothing on a machine without `~/.config/retroarch`: the menu's text colors, and a Sunset Grid wallpaper drawn from the palette for each menu aspect ratio the installer can pick (4:3, 16:9, 16:10, 21:9). RGUI silently drops a wallpaper that is not exactly its framebuffer size (320, 426, 384 and 560 by 240), and names each ratio's wallpaper with its own preset key. The sun sits low on the right so the box art RGUI shows top-right in a playlist stays clear of it. RetroArch reads the preset at startup and rewrites `retroarch.cfg` when it exits, so a switch shows on its next launch and nothing here edits `retroarch.cfg`.

## Qt apps

Qt apps are themed by the qtengine platform theme (`QT_QPA_PLATFORMTHEME=qtengine` in `default/hypr/envs.lua`), configured by `~/.config/qtengine/config.json`, seeded from `config/qtengine/config.json`. Its `colorScheme` points at `~/.local/state/omarchy/current/theme/qtengine.colors`, a KDE color scheme rendered from `default/themed/qtengine.colors.tpl`; a theme can ship its own `qtengine.colors` instead. qtengine layers `~/.config/kdeglobals` under that file, so the template defines colour roles for both normal and inactive groups. KColorScheme selects an existing inactive subgroup instead of the normal group; omitting one would let a KDE install supply its unfocused-window colours. Content (lists, text fields, editors) sits on `background`, the color a theme's hues are drawn against in the terminal, and the window chrome around it on `dark_background`.
Switching themes needs no retint for the palette. The first Qt process to start (normally the shell) claims `org.qtengine.ConfigWatcher` on the session bus and watches the config and the color scheme file; swapping in the new theme directory replaces the file, and that process tells every Qt app to reload. QWidget apps repaint with the new palette; Qt Quick apps only pick it up at their next launch. KDE apps that choose Breeze and their own color scheme are left to do so.

The icon theme lives in the config rather than the theme, so `omarchy-theme-set-qt` writes `Adwaita`, the icons every theme uses as GTK does, into `.theme.iconTheme` on each switch, leaving the rest of the file alone. That write also makes running apps reload their icons. Native file dialogs are delegated to the XDG desktop portal (`misc.dialogTheme`), and `config/xdg-desktop-portal/hyprland-portals.conf` sends the file chooser to Files (`folio chooser`), falling back to the GTK one where Files doesn't provide it, so Qt and GTK apps alike get Files' Open and Save dialogs.

## A theme's own icons, screensaver and fonts

A theme can hold an `icons/` folder, laid out as an icon set, as it can hold [cursors](#in-place-of-the-users-own). It is used in place of the picked set while the theme is on, and the pick is kept and comes back with the next theme. An app the theme draws no icon for shows its packaged one, or the one from the set it names under [`[icons]`](#themetoml): the folder goes over that set icon by icon. They are only pictures, so a theme from a git repo can ship them, without its symlinks.

A `screensaver/` folder is shown in place of the picked screensaver in the same way. It has no code to run either, only a shader or a movie: [screensavers.md](screensavers.md#a-themes-own) says what goes in it.

A `fonts/` folder holds the fonts the theme's `shell.toml`, or `[shell.font]` and `[shell.bar]` in its `theme.toml`, name, as a file name alone. The shell loads its own copy, kept in `~/.local/state/omarchy/theme-fonts`, so nothing is installed. Terminals keep the font their user picked, unless [`font` in `[terminal]`](#terminals) names one. In `shell.toml`:

- `[font]` `family` is the font's own name, and letters the bar, menus, panels and notifications. `file` is the font file that holds it, which does nothing without `family` and is left out for a font already on the system.
- `[bar]` `icon-file` draws the bar's icons, at the code points the bar already uses. One it lacks stays as it is. With glyphs 14 pixels across on a grid of 16, `icon-size = 14` and `icon-font = 16` show them pixel for pixel.

A theme kept in one `theme.toml`, which [takes the place of `colors.toml`](#themetoml), has the same settings there with underscores:

```toml
[shell.font]
family = "Chicago"
file = "Chicago.ttf"

[shell.bar]
icon_file = "icons.ttf"
```

## Mouse cursors

`omarchy cursors set <name>` selects a directory under `default/cursors/sets/` or `~/.config/omarchy/cursors/`. Built-in names are reserved. A new account starts on Kite: `install/user/theme.sh` writes the pick before it sets the first theme. Migration `1798081780.sh` picks it for older accounts that had no pick. Without a pick, Omarchy leaves cursor settings alone. Adwaita uses the installed `adwaita-cursors` directly. _Appearance > Cursors > Choose_ uses the image picker with previews rendered in the current colors. `omarchy cursors install <git-url>` takes a shallow snapshot, strips `omarchy-` and `-cursors` from the repository name, validates and renders it before publishing, and refuses to overwrite a set. Remove and reinstall to replace a snapshot. Removing the set in use goes back to Kite.

XCursor themes installed by packages or by hand (`~/.local/share/icons`, `~/.icons`, `/usr/local/share/icons`, `/usr/share/icons`, first match wins) are listed too, by directory name, and published under that name without recoloring. Only plain names (`[A-Za-z0-9][A-Za-z0-9._+-]`, up to 100 characters) are offered, because the name reaches `hyprctl eval`, the Lua session environment and child environments. A name that matches an Omarchy set, `default` and Omarchy's own renders are skipped. Their previews come from their own XCursor files, read with size and bounds limits. If the theme is uninstalled later, the next refresh falls back to Adwaita and keeps the pick.

### Drawing a set

Start with Kite. The original artwork for Kite, Arcade and Monolith lives in their SVG templates, released under this repository's MIT license. Each set has a flat `cursors.toml`. Keys are the standard cursor names in `default/cursors/render.py`. Coordinates are zero-based on a 24 × 24 canvas. A static shape gives its hotspot. An animation adds its frame duration in milliseconds and frame count.

```toml
default = [3, 2]
wait = [12, 12, 90, 8]
```

This example takes `default.svg.tpl` and `wait-0.svg.tpl` through `wait-7.svg.tpl`. The default shape is required. A missing shape uses the corresponding system Adwaita image or the set's default. Legacy X11 and toolkit names link to their matching shapes.

```xml
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <path d="M3 2L20 14L12 14L7 21Z" fill="{{ body }}" stroke="{{ edge }}" stroke-width="2"/>
  <path d="M3 2L12 14L7 21Z" fill="{{ accent }}"/>
</svg>
```

- Use ASCII and up to 32 direct paths per SVG. Spell out each absolute command (`M L H V Q C Z`) with space-separated numbers of at most two integer and two fractional digits. Each path gets up to 4096 characters of data.
- Give every path a fill. Paint is `none`, `{{ body }}`, `{{ edge }}`, `{{ accent }}` or a color of its own as lowercase `#rrggbb`. Strokes have round joins and caps, with width 1 through 6.5 in half steps. Optional attributes are `transform="rotate(90 12 12)"` with an integer angle and `shape-rendering="crispEdges"` for pixel art.
- The renderer rebuilds the SVG using only those elements and values before handing it to librsvg and Cairo. It rejects declarations, entities, references, scripts, empty frames, links, subdirectories and extra files. Optional documentation files are `README.md`, `LICENSE` and `LICENSE.md`. The limits are 68 files, 16 KiB each, 64 total frames, 16 per shape and 40–1000 ms per frame.
- The body and outline use foreground and background with a minimum contrast ratio of 7 to 1. A lower-contrast palette gets a near-black and white pair with the same polarity. The accent moves toward the body color until small marks against the outline have at least 4.5 to 1 contrast.

### Publication and reload

The choice in `~/.local/state/omarchy/current/cursors.name` and the rendered name in `cursors.theme` are replaced by rename under `.cursors.lock`. `omarchy-theme-set-cursors` reads the choice after taking the lock, in the deferred retint batch or during headless setup. A broken selection restores Adwaita for that run and keeps the pick for a later repair. Theme changes never select a set.

The renderer writes premultiplied XCursor images at 24, 32, 48, 64 and 96 px under `$XDG_DATA_HOME/icons` (normally `~/.local/share/icons`). A digest of the renderer, resolved colors, metadata and drawings names the finished directory, so clients that cache by theme name see a new name on recolor. Publication is a single directory rename. The last 16 renders are kept.

Hyprland reads the rendered name at login. Live application uses `hyprctl setcursor` and `hl.env`, GNOME interface cursor settings, D-Bus and systemd activation variables, and XWayland resources when `xrdb` is available. The launcher rereads the name for new processes, including Qt clients. When Flatpak is installed, a per-user override sets the cursor theme and size and supplies a search path through the existing read-only host icon mounts unless one is already configured. No additional filesystem permission is needed. Flatpak doesn't mount `~/.icons`, so an app without home access shows its fallback cursor for a theme that lives only there; move the theme to `~/.local/share/icons` to cover those apps. Already-running clients that cache images or inherited environment variables may need a relaunch.

## App icons

The launcher and dock show an **icon set**: a directory of app icons, picked on its own with `omarchy icons set <name>` or _Appearance > Icons > Choose_, which opens the picker the theme switcher uses over one large preview per set (`omarchy-icons-switcher`). A set and a theme are separate choices. The set says what each icon looks like, and the theme says which colors it is drawn in. A theme that names a set in [`[icons]`](#themetoml), or [brings its own icons](#a-themes-own-icons-screensaver-and-fonts), shows those in the picked set's place, and the pick comes back with the next theme. A named set that isn't installed leaves the pick in use.

Each file in a set is named after the `Icon=` of the desktop entry it is for, so a set may draw any app:

- `<icon name>.svg.tpl` is a template, drawn in the current theme's colors and redrawn on every theme switch.
- `<icon name>.svg` is a finished drawing, used as it is under every theme.

Print Settings asks for the `printer` device icon, so its file is `printer.svg.tpl`; it shows in the launcher and dock, while GTK apps keep reading the icon theme's printer.

A titlebar shows the icon its window's desktop entry names in `X-Omarchy-Titlebar-Icon` in place of its `Icon=`, when the entry has one and that icon is installed (`omarchy-hyprland-titlebars` reads it). It is for an icon drawn as a window of its own, which on a titlebar is a window inside a window: an agent's launcher icon is its logo in a terminal window, so `omarchy-agent-claude.desktop` names `omarchy-agent-claude-logo`, the logo alone; `foot.desktop` names `omarchy-terminal-logo`, the terminal prompt and cursor without a window; `Activity Monitor.desktop` names `btop-logo`, an activity pulse without a window; and Herdr names `herdr-app`, the ram its desktop app already has. A set draws such an icon as it does any other, in a file named after it (`omarchy-agent-claude-logo.svg.tpl`); under a set that doesn't draw it the titlebar shows the entry's `Icon=`. The launcher and dock never read the key. A new agent launcher gets a `-logo` drawing in each built-in set beside its framed one.

| Set | Where | What it draws |
|-----|-------|---------------|
| `papercraft` (the default) | `icons/papercraft/` | Omarchy's own apps (Files, Omacut, Omasnap, Hype, Omawrite, Omacalc, Gliff, Plain, Monologue, Signed, Fantasi, Flowtunes and Game Vibes), the launcher's Terminal, Browser, Agent and Activity Monitor (btop), the launchers signing in to an agent, installing a harness, or setting up a local model adds (Claude Code, Codex, Grok Build, every other harness, and every local model vendor, each with a `-logo` drawing for its floating titlebar), the desktop AI apps (Amp Desktop, Antigravity, ChatGPT, Claude Desktop, Grok Build, Grok Bot, Herdr's desktop app, Hermes, LM Studio, Muse, OpenClaw, OpenCode Desktop, Perplexity and T3 Code), the other apps a fresh install puts in the launcher (Image Viewer, Media Player, Media Viewer, Document Viewer, Disks, Print Settings, CUPS, Fcitx, Limine Snapper Restore, Foot, Neovim, the full LibreOffice suite, Aether, LocalSend, Obsidian, Herdr, cliamp, disktree and Google Services), and the apps known by their logos: Google Chrome, Chromium, Signal, Slack, 1Password, Tailscale, Vim, the default web apps (Basecamp, HEY, Discord, WhatsApp, X, YouTube, Spotify, Netflix, Zoom, Google Maps, and China's Bilibili, Weibo and Amap, with Qwen and DeepSeek drawn by their harnesses' icons), and the optional installs Omarchy offers (Firefox, Brave, Brave Origin, Microsoft Edge, Zen Browser, Ladybird, VS Code, Zed, Sublime Text, Helix, Emacs, Alacritty, Ghostty, Kitty, Dropbox, Bitwarden, Notion, Superwhisper, Docker, DingTalk, the other Google web apps, Microsoft 365 web apps, Kdenlive, Moonlight, OBS Studio, RAWmakase, the Spotify app, WeChat, Steam, RetroArch, Minecraft, Battle.net, Lutris, Heroic, GeForce NOW, Xbox Cloud Gaming and Windows). Herdr's desktop app and the other GUI AI apps are their marks on their own, as the terminal window is for the CLI harnesses and local models. A logo keeps its own shape and takes the theme's colors: the logo in the main color, and its details and what it leaves open pale, as the white in the logos themselves; the highlight is left to the rest of the set. The intent is that everything Omarchy launches with or offers to install has an icon in the set. |
| `arcade` | `icons/arcade/` | The same apps as Papercraft, as 8-bit pixel art on a 16 by 16 grid, in the theme's colors. An example of a second look to switch to. |
| `cutout` | `icons/cutout/` | The same apps as Papercraft, as hand-cut prints with a paper edge, in four of the theme's colors: `icon_paper`, `icon_contrast`, `icon_main` and `icon_mark`. Bound uses it. |
| `original` | nowhere; it is the set with nothing in it | Nothing, so every app shows the icon its package installed. |
| the user's own | `~/.config/omarchy/icons/<name>/` | Whatever it holds. Written by hand, or cloned by `omarchy icons install <git url>`, which names the set after the repo without a leading `omarchy-` and a trailing `-icons`. |

A set draws only what it holds; an app it has no file for shows its packaged icon. A user's set with the name of a built-in one is laid over it icon by icon, so `~/.config/omarchy/icons/papercraft/plain.svg.tpl` redraws just Plain in the default set, and a finished `.svg` there replaces the built-in template of that name. `omarchy icons list` lists the sets, `omarchy icons current` names the one in use (`~/.local/state/omarchy/current/icons.name`; the default until one is picked), and `omarchy icons remove` deletes one of the user's, falling back to the default when it was in use. Custom sets are handled the way custom themes are: `omarchy icons install` clones a git repo into `~/.config/omarchy/icons/` (through a staging dir, so a clone that fails leaves the set that was there; it replaces only a set it cloned before that holds no work of the user's own (uncommitted or stashed changes, or commits no remote has, on a branch or a detached `HEAD`), and refuses one the user wrote or linked in), `omarchy icons extras` lists the cloned ones, and `omarchy icons update` (_Appearance > Icons > Update_) pulls them and draws the set in use again. The default set is not a package of its own; it ships in `icons/` with the rest of Omarchy.

A set shows in the picker by its `preview.png` (or `.jpg`, `.jpeg`, `.webp`), 2560 by 1440 in full color for the built-in ones, as a theme's preview is, with the icons kept to the middle since the picker fills its frame and crops the sides; the user's goes ahead of the built-in set of its name. A set that came without one gets a sheet of its icons drawn in the current theme by `omarchy-icons-preview`, cached under `~/.cache/omarchy/icons-selector/` until an icon of the set or a color of the theme changes. The built-in previews are drawn the same way, in Tokyo Night: `omarchy-icons-preview icons/<set> icons/<set>/preview.png themes/tokyo-night`. Original's shows the apps' own icons.

Nothing in a set is run: only its `*.svg` and `*.svg.tpl` files are read, and templates only have their color tokens filled in. A set cloned from a git repo (one with a `.git` directory, as with themes) has its symlinks left out, since they point wherever its author chose.

`omarchy-theme-set-icons` draws the set in use. Drawing never holds up a theme switch: it runs alongside the terminal restarts once the shell has the new palette (and directly when a theme is set headless), so the dock's icons change with it, and `omarchy icons set` runs it straight away. Draws run one at a time under `current/.icons.lock`, and each reads the set and theme once it holds the lock, so the last to run draws what is current; `omarchy icons set` writes `icons.name` under the same lock, and `omarchy icons remove` removes a set and clears a selection of it under that lock too. It renders the templates with `omarchy-theme-set-templates --icons` into a scratch dir and renames each icon over its predecessor in `~/.local/state/omarchy/current/icons/`, so anything reading an icon mid-switch gets the old one or the new one. Each is linked once by name into `$XDG_DATA_HOME/icons/hicolor/scalable/apps/` (`~/.local/share` by default), ahead of the icon the package installs in `/usr/share`; the links never change, so no icon cache needs rebuilding. An icon the user put there themselves is never replaced. An icon the set in use no longer draws is removed with its link, which brings the packaged icon back: after a switch to a set without it, or under a theme whose colors can't be read. Last it writes `current/icons.revision`, which the shell's app library watches: it rescans its icons and adds the revision to those icons' URLs, so the menu and dock redraw them. The dock keeps each icon until its successor has loaded and fades the new one in over the same 250ms as the bar's palette.

The icons don't use palette keys directly, because a key means different things across themes: `magenta` is Tokyo Night's violet but Gruvbox's and Nord's pink, and `bright_foreground` is the lightest color of a dark theme but the darkest of a light one. `omarchy-theme-icon-palette` derives roles from the palette instead, and templates may use them like any other key:

| Role | Drawn from |
|------|------------|
| `icon_main` | `accent`, or `blue` when the accent is grey or too close to the paper |
| `icon_main_end` | `icon_main` mixed 30% toward the paper, for gradients |
| `icon_mark` | handles, cursors and keys: the theme's violet, else its amber, else its most vivid other color, else a mid grey |
| `icon_paper` | `bright_foreground`; `background` in a light theme |
| `icon_body` | `background`; `lighter_background` in a light theme |
| `icon_edge` | `muted` |
| `icon_ink` | `dark_foreground` |
| `icon_shadow` | `darker_background`; `dark_background` mixed toward `foreground` in a light theme |
| `icon_contrast` | what stands out most on the paper: `icon_shadow` in a dark theme, `foreground` in a light one |
| `icon_red`, `icon_orange` | `red` and `orange`, whatever their hue; drawn from the accent's strength when the theme has none |

A theme picks any role itself by setting it in `colors.toml` (for example `icon_mark = "#bb9af7"`), or under `[icons]` in a `theme.toml`, without the `icon_` (`mark = "#bb9af7"`); a theme can also [bring icons of its own](#a-themes-own-icons-screensaver-and-fonts). Any theme gets a best guess, a custom one that only sets its accent, background and foreground included: colors written as `rgb()`, `rgba()`, `0xAARRGGBB` or `#rrggbbaa` are read as `#rrggbb`; a neutral the palette leaves out, or sets to the same color as its neighbor, is mixed from the background and foreground; and a palette that names no hues of its own gets its accent turned 40 degrees for the highlight. Under a theme whose background, foreground or accent can't be read as a color, templates are not drawn and those apps show their packaged icons; a set's finished `.svg` icons still show.

## Adding or overriding theme files

- Add palette values to `themes/<name>/colors.toml`.
- Hand-written overrides work everywhere except a `.lua`, a terminal config or a `vscode.json` in a theme cloned from a git repo; see [What an installed theme may not ship](#what-an-installed-theme-may-not-ship).
- Prefer generated files when the theme can be expressed with templates.
- Add a hand-written file in `themes/<name>/` only when that theme needs to
  override the generated output entirely.
- Add a new built-in template under `default/themed/<file>.tpl` when every
  theme should generate that file.
- Add a user-wide template under `~/.config/omarchy/themed/<file>.tpl` when a
  local customization should apply across themes.

When changing templates or theme helpers, run focused tests such as:

```bash
./test/cli
./test/shell
```
