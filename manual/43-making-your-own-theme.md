# Making Your Own Theme

A theme is a folder in `~/.config/omarchy/themes`. Its heart is one file of colors, `colors.toml`, which Omarchy turns into matching configs for every app it themes. As long as your theme is inside that folder, it's included in the theme selection menu.

There are three ways to make one:

- **With an agent.** Choose _Vibe Studios > Theme_ in the agents panel, open Theme Studio from the app launcher, or run `omarchy studio theme`, and describe a look, a mood, or a place. Theme Studio draws the theme as a desktop while your agent works on it. Click the desktop to see the menu and panels, and again to see only the wallpaper, change any color or wallpaper yourself, and press _Apply theme_ when you like it. Tick _A full theme_ to get one with everything a theme can hold: light and dark, window corners, gaps and borders, animations, see-through terminals, menus, cursors, and logos. _In this theme_ shows what a theme has and adds what it lacks, so a simple one can grow later.
- **By hand.** Copy one of the existing themes as a base (look in `/usr/share/omarchy/themes`), then tweak to your delight.
- **With Aether.** The included Aether application lets you create a new theme using a lovely GUI to play with colors and search for backgrounds. Start it from the apps grid on `Super + Alt + Space`.

### What colors.toml themes

The main file you have to tweak is `colors.toml`. It defines the color set that's used to generate configurations for:

- The entire Omarchy shell (top bar, menu, notifications, OSD, and lock screen) and Hyprland
- The terminal (Foot/Alacritty/Ghostty/Kitty) and btop
- Chrome and other Chromium browsers
- Neovim, Helix, VSCode, and Obsidian
- Qt apps, the app icons, the input method, and the screen-share picker
- The keyboard backlight
- Several AI tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

If you're making a light mode theme, set `mode = "light"` at the top of your `colors.toml`. Then it'll automatically be paired with light mode for all the apps. (Dropping an empty file called `light.mode` in the root of your theme works too.)

### Boot and login screens

The screen that asks for the drive password at boot, and the login screen, draw the Omarchy logo in your theme's `accent` color on its `background`, with the password field in its `foreground` and `red` for a wrong password. There's nothing extra to ship for them, but a theme can: a `splash/unlock.png` takes the logo's place, and a `splash/shutdown.png` the shutdown screen's icon. Small images up to 320 by 200 pixels are treated as pixel art and enlarged in whole steps; larger images render smoothly at full resolution (up to 1920 by 1200 for unlock and 960 by 540 for shutdown). To make one move, add its next frames beside it as `unlock-2.png`, `unlock-3.png` and so on (or `shutdown-2.png`), up to 16 of the same size: the unlock picture plays while the drive unlocks, and the shutdown picture until the machine is off. An `unlock.png` or `preview-unlock.png` beside `colors.toml` isn't used. On Apple Silicon Macs, the drive password screen keeps Omarchy's default look whatever the theme.

### Backgrounds that fit every screen

Your theme's backgrounds live in its `backgrounds/` folder, and by default each one is scaled to fill the screen, cropping the overflow. Users run everything from tall portrait monitors to 32:9 super-ultrawides, so a theme worth sharing should think about what happens when the crop gets extreme. You have three tools, and they combine:

- **Aspect-ratio variants.** Ship alternate crops of the same artwork as sibling files named with an `@` label: `forest.png`, `forest@ultrawide.png`, `forest@portrait.png`. Omarchy shows whichever file best matches each monitor's shape, per monitor. The labels are just names — the images' actual proportions decide — and only the base file appears in the background picker.
- **A `backgrounds.toml`** in the same folder, declaring how images should be drawn. Set `fill = "fit"` with a `fill_color` to letterbox instead of crop, or keep cropping but steer it with `focal` so the subject stays in frame:

  ```toml
  [defaults]
  fill = "fit"
  fill_color = "background"

  ["forest"]
  fill = "crop"
  focal = "0.65 0.4"
  ```

  Sections are named after an image's filename without its extension. `fill` is one of `crop`, `fit`, `center`, or `tile`; `fill_color` is a color name from your `colors.toml` or a hex value; `focal` is the point of the image to keep in view when cropping, from `"0 0"` (top left) to `"1 1"` (bottom right).
- **Responsive SVG backgrounds.** An `.svg` in `backgrounds/` stays crisp, and `svg_layout = "responsive"` in that image's `backgrounds.toml` section gives it each screen's exact viewport so percentage-based artwork can reflow instead of being cropped. Keep `width`, `height`, and `viewBox` on the root `<svg>`; Omarchy replaces them for the target screen while nested SVG viewports can preserve a logo's proportions. Even better, name it `something.svg.tpl` and use the same `{{ background }}`-style placeholders as any other template: when your theme is applied, it's rendered into `something.svg` with your theme's colors, so one piece of artwork can follow the palette. (If you ship both the `.tpl` and a ready-made `.svg` with the same name, your `.svg` wins.)

### Startup sound

A theme can greet you with a sound when you log in. Add a `startup.mp3`, `startup.ogg` or `startup.wav` of about two seconds to the root of your theme; anything past two and a half seconds is cut off. Startup sounds are off until you turn them on under _Appearance > Sounds > Startup_, which also plays the current theme's sound so you can hear it. To hear it again, run `omarchy theme startup sound play`.

### Icons, cursors, a screensaver and fonts

A theme can go beyond colors and bring its own of each. They show while your theme is on, and what people had picked themselves comes back with the next one:

- `icons/` holds app icons, laid out like [an icon set](39-themes.md). To use a set Omarchy already has, name it in `theme.toml` instead: `name = "Cutout"` under `[icons]`. With both, your icons go over that set.
- `cursors/` holds mouse cursors, laid out like a cursor set.
- `screensaver/` holds a `screensaver.mp4` that loops, or a `screensaver.frag` shader for the graphics card to draw.
- `fonts/` holds fonts for the bar, menus and notifications. `family`, the font's name, and `file`, its file in the folder, pick one: under `[font]` in `shell.toml` for a theme with a `colors.toml`, or under `[shell.font]` for one with a `theme.toml`, which holds the whole theme and takes the place of `colors.toml`. The terminal keeps the font people picked, unless a `theme.toml` has a `font` under `[terminal]`.

### Theming apps Omarchy doesn't cover

If you use an app that isn't in the list above, you can teach Omarchy to theme it yourself with a template. Drop a file in `~/.config/omarchy/themed/` named after the config it generates plus a `.tpl` extension, and write the config with `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` through `{{ color15 }}`, and the rest of the palette as placeholders. Every time you switch themes, the file is regenerated with that theme's colors.

There's a fully commented `alacritty.toml.tpl.sample` in that folder to copy from. It lists every variable you can use, plus the `_strip` and `_rgb` modifiers for apps that want their colors without the `#` or as decimal RGB. Your templates take priority over Omarchy's own, so you can also use this to override how a built-in app gets themed.

### Distributing your theme

To share your theme, put it on a public git server, like GitHub. Then people can install it using _Appearance > Theme > Install_ in the Omarchy menu (`Super + Space`) with that URL.

Name the repo `omarchy-[themename]-theme`, and the theme shows correctly as just `[themename]` in the theme selection menu after installation. That `[themename]` becomes the theme's directory name, so there are rules for it:

- It must start with a letter, a digit, or an underscore.
- The rest may hold letters, digits, `.`, `_`, `+`, and `-`.
- Capitals are lowercased for you.
- Anything else, like a space, a quote, or a non-English character, is refused at install time.

So `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, and `omarchy-c++-theme` all install fine.

You can have your theme added to [the extra themes page](https://omarchy.org/themes/) by sending a pull request to [the omarchy-site repo](https://github.com/omacom-io/omarchy-site).

### What an installed theme can contain

Installing someone's theme should change what your desktop looks like, never what it runs. So Omarchy treats the two kinds of theme differently:

- **A theme you write yourself** in `~/.config/omarchy/themes` can contain whatever you like. It's your machine and your file, and Omarchy applies all of it.
- **A theme installed from someone else's repo** with `omarchy theme install` keeps everything that's color, and loses the handful of files that would run code on your machine.

What gets dropped from an installed theme, and why:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Unless the theme has a `theme.toml`, everything else still works exactly as the theme author wrote it: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, the backgrounds, the previews, and any icons, cursors, screensaver and fonts are all kept. Only what was dropped gets regenerated from `colors.toml` on your machine. So if you're distributing a theme, don't build it around those files. Put the same looks in a `theme.toml` instead, and they work for everyone who installs it.

Omarchy tells the two kinds apart by whether the theme has its own git repo inside it, which is what `omarchy theme install` leaves behind when it clones.

## One file for the whole theme

A `theme.toml` can hold everything: the colors, how see-through terminals are, the windows' layout, gaps, corners, shadows, animations, titlebars and picture frames, the bar, menu and panels, the mouse cursors, and the logo in About. It can also arrange the bar, the dock and the icons on the desktop, and yours are back when you switch to another theme. Then only the pictures sit beside it, and the older files are ignored. It can hold a light and a dark version of the theme too:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Switch between them with `omarchy theme mode light` and `omarchy theme mode dark`. [Every setting is listed here](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
