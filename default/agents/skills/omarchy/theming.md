# Themes, Backgrounds, and Fonts

Read this before changing themes, backgrounds, fonts, theme colors, app icons, or the boot screen.
Making a new theme follows the omarchy-make-theme skill.

## Theme Commands

```bash
omarchy theme list              # Show available themes
omarchy theme current           # Show current theme
omarchy theme set <name>        # Apply theme ("Tokyo Night" and "tokyo-night" both work)
omarchy theme bg next           # Cycle background
omarchy theme bg set <path>     # Use any image or video as the background
omarchy theme bg intro <enable|disable>  # Background intros
omarchy theme install <url>     # Install from git repo
```

Additional user backgrounds for any theme (stock or custom) go in
`~/.config/omarchy/backgrounds/<theme-slug>/`.

A theme installed from a git repo keeps everything but what runs code: its
`*.lua`, terminal configs, and `vscode.json` are regenerated from its
`colors.toml` instead, and named on stderr.

To change how Omarchy themes an app for every theme, write the template rather
than the theme: `~/.config/omarchy/themed/<config-name>.tpl` overrides the
built-in one. See `docs/theming.md` in the Omarchy repo.

## Customizing a Stock Theme

Never edit stock themes under `/usr/share/omarchy/themes/` — changes are lost
on update. Two safe options:

**Overlay (preferred for small tweaks):** create a user theme directory with
the SAME slug containing only the files you want to change. When the theme is
applied, the stock theme is copied first and your files win on top:

```bash
mkdir -p ~/.config/omarchy/themes/catppuccin
cp /usr/share/omarchy/themes/catppuccin/colors.toml ~/.config/omarchy/themes/catppuccin/
# Edit the copied colors.toml, then re-apply:
omarchy theme set catppuccin
```

**Fork:** copy the whole stock theme under a new name for a fully independent
variant:

```bash
cp -r /usr/share/omarchy/themes/catppuccin ~/.config/omarchy/themes/catppuccin-custom
# Edit ~/.config/omarchy/themes/catppuccin-custom/, then:
omarchy theme set catppuccin-custom
```

## Making Backgrounds Fit Different Screens

Theme backgrounds live in the theme's `backgrounds/` directory (user extras in
`~/.config/omarchy/backgrounds/<theme-slug>/`). By default an image is cropped to
cover the screen. Three tools adjust that, per directory:

- **Aspect-ratio variants:** a sibling file named `<stem>@<label>.<ext>`
  (`forest@ultrawide.png` next to `forest.png`) is shown automatically on
  whichever monitor its pixel aspect ratio matches best. Variants never appear
  in choosers and are never set directly — always set the base file.
- **`backgrounds.toml`** in the same directory as the images: a `[defaults]`
  section plus optional per-image sections named by the image's filename minus
  its extension. Keys: `fill = "crop" | "fit" | "center" | "tile"` (default
  `crop`), `fill_color = "<colors.toml key>"` or `"#rrggbb"` (default
  `background`; pads `fit`/`center`/`tile`), and `focal = "x y"` in 0..1 — the
  point kept in view when cropping (default `"0.5 0.5"`).
- **SVG backgrounds:** `.svg` files work as backgrounds and are rasterized
  crisply per screen. A theme can also ship `backgrounds/*.svg.tpl` templates
  using the standard `{{ key }}` placeholders; they render to `.svg` with the
  theme's palette when the theme is applied, and a same-named `.svg` shipped by
  the theme wins over the template.

## Fonts

```bash
omarchy font list               # Available fonts
omarchy font current            # Current font
omarchy font set <name>         # Change the monospace font used everywhere
omarchy font cjk [jp|kr|sc|tc|hk|default]  # Glyph forms for Chinese, Japanese, and Korean text
```

`omarchy font list` shows the monospace fonts, installed or ready to download, and `omarchy font set` downloads one that isn't installed yet; any other font package installs with `omarchy install font <display-name> <package> <family>`.

## Mouse cursors

Open Appearance > Cursors > Choose to preview the sets. Kite is the default. Kite, Arcade and Monolith follow the current colors and stay selected across theme switches. Cursor themes installed from packages or into `~/.local/share/icons` are listed too and keep their own colors.

```bash
omarchy cursors list
omarchy cursors current
omarchy cursors set Kite
omarchy cursors install <git-repo-url>
omarchy cursors remove <name>
omarchy cursors set Adwaita
```

For a personal set, copy a directory from `$OMARCHY_PATH/default/cursors/sets/` into `~/.config/omarchy/cursors/` under a new lowercase name. Edit the SVG templates and hotspots in `cursors.toml`, then select it again. Leave generated XCursor files alone. Relaunch a client that still shows the old pointer from the app launcher.

## App Icons

Icon sets are chosen apart from themes:

```bash
omarchy icons list
omarchy icons set <name>
omarchy icons install <git-repo-url>
```

A theme can bring its own in an `icons/` and a `cursors/` folder, laid out as a set is (or name a set under `[icons]` or `[cursors]` in its `theme.toml`), a screensaver in `screensaver/`, and fonts for the shell in `fonts/`. They replace what is picked while that theme is on, so a pick made then only shows under other themes.

## Branding

The boot splash, its disk-unlock prompt and the login screen follow the theme's colors on their own. A theme can bring a picture for them in `splash/unlock.png`, and one for the shutdown screen in `splash/shutdown.png`, with further frames in `unlock-2.png` or `shutdown-2.png` and so on to make it move. On Apple Silicon the disk-unlock prompt keeps Omarchy's default look, and nothing themes it.

```bash
omarchy branding about <image|text|reset> # The logo shown by About (omarchy launch about)
omarchy branding screensaver <image|text|reset>
```

## Screensaver

Terminal Effects, which animates the branding text, is the screensaver until another is picked. Omarchy ships one more, `medusa`, and others install from git repositories into `~/.config/omarchy/screensavers/`. Making a new one follows the `omarchy-make-screensaver` skill. Turning the idle screensaver off is `omarchy toggle screensaver`, and its timing is `idle.screensaver` in `shell.md`.

```bash
omarchy screensaver list
omarchy screensaver current
omarchy screensaver set <name>                # Pick it and show it; terminal-effects is the default
omarchy screensaver install <git-repo-url>
omarchy screensaver remove <name>
omarchy screensaver update
```
