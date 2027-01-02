---
name: omarchy-make-theme
description: >
  Make a new Omarchy theme from a look, mood, or inspiration: a colors.toml palette that every app's colors are generated from, and two to four wallpapers downloaded (never drawn), in ~/.config/omarchy/themes/<slug>/, checked with omarchy agent look theme and then applied. Or a full theme in one theme.toml: light and dark, windows, animations, terminals, menu, cursors, and logos. Also covers what a theme shared as a git repo may ship. Use when asked to make, create, or design a theme or color scheme. Switching to, tweaking, or forking an existing theme, backgrounds for one, and fonts belong to the omarchy skill. Triggers: make a theme, new theme, custom theme, color scheme, palette, theme inspired by, publish a theme.
---

# Making an Omarchy Theme

A theme is a directory in `~/.config/omarchy/themes/<slug>/` (the slug becomes the name: `tea-house` shows as "Tea House") with two things in it:

- `colors.toml`, the palette. Omarchy generates every app's colors from it when the theme is applied: terminals, btop, Hyprland borders, Neovim, VS Code, the shell, the keyboard backlight, and the rest (from `$OMARCHY_PATH/default/themed/*.tpl`). Don't write those files; a file the theme ships replaces the generated one, so write one only to override it. (Stock themes ship `neovim.lua` and `vscode.json` because each names a published Neovim or VS Code color scheme of the same name, and `preview.png`, a screenshot taken when a theme is published. A new theme has none of them, so it leaves them all out. The boot splash and the login screen take their colors from `colors.toml`. When asked for, `splash/unlock.png` and `splash/shutdown.png` are pictures for the unlock and shutdown screens: either pixel art up to 320 by 200 pixels (enlarged in whole steps) or high-res PNGs up to 1920 by 1200 for unlock and 960 by 540 for shutdown. `unlock-2.png`, `unlock-3.png` and so on, or `shutdown-2.png`, are further frames of the same size, up to 16, and make the picture move.)
- `backgrounds/`, two to four wallpapers named `1-<name>.jpg`, `2-<name>.jpg`, and so on, each at least 1920x1080.

1. Copy the `colors.toml` of a stock theme with the same `mode` (dark or light) from `/usr/share/omarchy/themes/` and change its values. It must keep every key: `mode`, `accent`, `selection`, `muted`, `background`, `dark_background`, `darker_background`, `lighter_background`, `foreground`, `dark_foreground`, `light_foreground`, `bright_foreground`, `red`, `yellow`, `green`, `cyan`, `blue`, `magenta`, `orange`, `brown`, and `bright_` versions of red through magenta. Keep body text readable: `foreground` on `background` at 7:1 contrast or more, `accent` and the colors at 3:1 or more.
2. Download photographs or artwork for the backgrounds. Never draw them with ImageMagick or code: generated scenes come out as blurry blobs. Wallhaven's API searches wallpapers by short tag and needs no key; `categories=100` keeps to general images (no anime), and `+` joins words:

   ```bash
   mkdir -p /tmp/candidates && cd /tmp/candidates
   for q in lantern+night misty+temple paper+lantern; do
     curl -s "https://wallhaven.cc/api/v1/search?q=$q&categories=100&purity=100&atleast=1920x1080&ratios=landscape&sorting=relevance" \
       | jq -r '.data[:4][].path'
   done | while read -r url; do curl -sLO "$url"; done
   ```

   Use one or two words per query, and change the queries until the results fit. Then look at all the candidates at once, with each file's name under it, and pick by eye. Numbers like brightness can't tell a lantern from a cartoon:

   ```bash
   magick montage -font "$(fc-match -f '%{file}' sans)" -label '%f' /tmp/candidates/* -resize 480x270^ -gravity center -extent 480x270 -geometry +4+4 -tile 4x -depth 8 -quality 85 /tmp/candidates.jpg
   ```

   Open `/tmp/candidates.jpg` and look at it (a JPEG, so a sheet of thirty stays small enough to view). Copy the two to four that fit the theme's mood and colors into `backgrounds/` as `1-<name>.jpg`, `2-<name>.jpg`, and so on.
3. Look at the result before calling it done. `omarchy agent look theme ~/.config/omarchy/themes/<slug>` draws the theme as a desktop (the first background, the bar, a terminal and a window in its colors) without applying it, checks the palette's keys and contrast and the backgrounds' size, and prints the image's path. Open the image, fix every problem it lists and any color that clashes with the background, and run it again until it's clean.
4. Apply the theme with `omarchy theme set "Name of new theme"`. Run it again after changing the theme's `backgrounds/` folder so the picker and `omarchy theme bg next` use the updated list.

## A Full Theme

Colors and wallpapers are enough for most themes. When asked for a full theme, or for anything more than those two, put everything in one `theme.toml`, which takes the place of `colors.toml` and of every other config file. "One `theme.toml`" in `$OMARCHY_PATH/docs/theming.md` lists each section and what it takes; read it first. To grow an existing theme, move its palette into `[colors]`, or `[dark.colors]` and `[light.colors]`, carry over what its other files set, and delete the ones that are fully carried over. Omarchy stops using a theme's own `kitty.conf`, `hyprland.lua`, and the like once it has a `theme.toml`, so when one sets something `theme.toml` can't hold, such as fonts or key bindings, say what would be lost and ask before converting.

A full theme has all of these, and asked for one of them, add only that one:

- `[theme]` with a `name`, a `description` and the `mode` to start in. A `group` only when asked: themes that share one are one card in the theme picker.
- `[dark.colors]` and `[light.colors]`, each a whole palette, with at least one wallpaper each in `backgrounds/dark/` and `backgrounds/light/`. The light one is the same idea by day, not the dark one inverted. Everything else refers to colors by name (`"accent magenta 45deg"`), so it follows the mode, and `[light.*]` changes only what has to differ, such as softer shadows.
- `[hyprland]` with gaps, borders and corners, `[hyprland.blur]`, `[hyprland.shadow]`, and `[hyprland.animations]` for at least `windows`, `workspaces`, `layers` and `fade`. Leave `layout` out unless asked: it changes how the desktop works, not how it looks.
- `[windows.titlebar]` and `[windows.frame]` only when asked: they put pictures you draw on the windows' titlebars and around the windows.
- `[terminal]` with an `opacity` text stays readable at, 0.85 or more, and `blur`. A monospace `font` only when asked.
- `[shell.menu]`, `[shell.popups]`, `[shell.notifications]`, `[shell.tooltip]`, `[shell.lock]` and `[shell.polkit]`, with the same border, fill and shadow so they read as one family. `selected_text` has to stand out on `selected_background`.
- `[shell.dictation]` for the effect that follows the voice while the user dictates: a `shape` (`glass`, `bars`, `blocks`, `wave` or `glow`), up to three `colors`, and `height`, `size` and `speed` if it needs them.
- `[shell.omi]` for the effect that shows Omi listening, thinking and speaking: a `shape` (`halo`, `ribbons`, `bars`, `blocks`, `orb`, `clippy` or `omi`), up to three `colors`, and `size` and `speed` if it needs them.
- `[bar]`, `[dock]`, `[desktop]`, `[notifications]`, `[osd]` and `[lock]` only when asked: they arrange the bar's widgets, the dock, icons, clocks and pictures on the desktop, where notifications and the volume display show, and the lock screen in place of the user's own. To restyle a widget, such as the workspaces, and leave the rest of the user's bar alone, list it in `widgets` in `[bar]`. `[lock]` takes a `layout`, `field`, `clock`, `corner` or `splash` (which shows the theme's `splash/unlock.png`), and `blur`.
- `[cursors]` with a `name` from `omarchy cursors list` that suits it.
- `[branding]` with a `logo.svg` you write for the theme: one bold shape on a transparent background, as it is redrawn in text. `about` and `screensaver` can share it.
- `[keyboard]` and `[browser]` with a `color` each.

Pick two or three ideas and carry them through, such as cut corners with a thin copper border: a theme with every effect turned up is hard to live with. Then look at both modes, with `--mode dark` and `--mode light`. That also reports any setting that doesn't work. The picture shows only colors and the wallpaper.

## What a Theme Installed From a Repo May Not Contain

A theme the user wrote by hand in `~/.config/omarchy/themes` is unrestricted, as
are Omarchy's own themes. From a theme cloned by `omarchy theme install`, Omarchy
drops only what runs code: any `*.lua` (Hyprland requires a theme's
`hyprland.lua` at login, Neovim loads `neovim.lua` at startup),
the terminal configs `alacritty.toml`, `foot.ini`, `ghostty.conf` and
`kitty.conf` (each names the program the terminal launches), and `vscode.json`
(names a VS Code extension to install). Those are regenerated from `colors.toml`
through `$OMARCHY_PATH/default/themed/*.tpl`, and named on stderr.

Everything else a cloned theme ships is kept, including `btop.theme`,
`chromium.theme`, `helix.toml`, `keyboard.rgb` and `shell.toml`.
A theme meant for sharing sets its other looks (gaps, corners, shadows,
animations, terminal translucency, the shell) in a `theme.toml`, which can also
hold a light and a dark palette and then replaces `colors.toml` and all of these.
`$OMARCHY_PATH/docs/theming.md` lists every key.

Any theme may also bring its own `icons/`, `cursors/`, `screensaver/` and `fonts/`, when
asked for: `$OMARCHY_PATH/docs/theming.md` and `docs/screensavers.md` say what
goes in each. None of them holds code, so a cloned theme keeps them.

Omarchy tells a cloned theme from the user's own by the `.git` directory a clone
leaves behind.
