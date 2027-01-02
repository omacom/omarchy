# Themes

A theme sets the colors and background of the whole system at once. Omarchy comes with thirty beautiful themes. You can select between them via _Appearance > Theme > Choose_ in the Omarchy menu (`Super + Space`) or hop directly to the theme selector using `Super + Ctrl + T`.

Each theme styles the desktop, terminal, Neovim, Activity Monitor (btop), your browser (Chrome, Chromium, Edge or Brave), and the entire Omarchy shell: top bar, menu, notifications, volume and brightness popups, and the lock screen. For Obsidian, you must manually select the Omarchy theme via _Appearance > Themes_ inside the app.

Themes have a set of background images that you can pick between using `Super + Ctrl + W`. See [backgrounds](40-backgrounds.md) for adding your own.

_Vintage Machines_ is a card of its own near the end. Press `Enter` to open it and pick from _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ and _Omarchy XP_, which turn the whole desktop into another computer, with their own icons, pointers, titlebars, bar, screensaver and lock screen. `Escape` goes back.

The last card, _More themes_, opens the themes made by the community on [themes.omarchy.org](https://themes.omarchy.org). Type to search, and press `Enter` to install the one you've picked and switch to it. _Appearance > Theme > Update_ gets their newest versions. You can also [make your own theme](43-making-your-own-theme.md).

### Desktop widgets

By default, each theme decides which widgets appear on your desktop. Open _Appearance > Widgets > Choose_ to preview a clock, the date, both together, what's playing, or a picture over your wallpaper. Use the arrow keys to browse, `Enter` to choose, or `Escape` to leave things as they are.

Your choice replaces all of the theme's desktop widgets and stays with you when you switch themes. If you choose _Now Playing_, you'll see the title and artist during playback and no widgets while paused. _Choose Picture_ asks for a file, so keep it where you picked it.

_Appearance > Widgets > Position_ sets where your choice appears on every screen. Pick a corner, an edge, or the center, even before choosing a widget. _Hide_ keeps all desktop widgets hidden across themes. _Theme Default_ clears your choice and brings back the current theme's widgets in their original positions.

You can also use the terminal.

```bash
omarchy widgets set clock-date
omarchy widgets position bottom-left
omarchy widgets set picture ~/Pictures/badge.png
omarchy widgets set theme
```

### Mouse cursors

Open _Appearance > Cursors > Choose_ to preview the sets in your current colors. **Kite**, the default, has a folded pointer and a spinning ring. **Arcade** pairs stepped edges and a pixel hourglass with the Arcade icons. **Monolith** is the sober one: a tailless wedge, straight edges and hard corners throughout, and a ring of blocks for waiting. All three follow your colors when you change themes. Pick **Adwaita** to return to the standard cursor.

Cursor themes you install yourself, from a package or into `~/.local/share/icons`, show up in the same picker with their own preview. They keep their own colors.

You can also run `omarchy cursors list`, `omarchy cursors current` and `omarchy cursors set Kite`. Install a set from a Git repository under _Appearance > Cursors > Install_ or with `omarchy cursors install <git-url>`. To remove one, use _Appearance > Cursors > Remove_ or `omarchy cursors remove <name>`. Removing the active set brings back Kite.

The desktop pointer changes immediately. If a window still shows the previous pointer, quit and reopen the app from the launcher. Qt, Electron, XWayland and Flatpak apps can keep the cursor they loaded at startup. A terminal you already had open can pass the previous choice on to its children.

### App icons

The icons in the app launcher and dock are drawn in the colors of your theme, so they change along with it. They come from an icon set, which you pick separately from the theme under _Appearance > Icons > Choose_, from previews of each set, the same way you pick a theme:

- _Papercraft_ is the default: everything that comes installed, drawn in one style. Apps known by their logo, like Chrome, HEY, or YouTube, keep its shape and take on the theme's colors.
- _Arcade_ draws the same apps as 8-bit pixel art, like an old game console would.
- _Cutout_ draws them as bold hand-cut prints with a paper edge. It is the set _Bound_ comes with.
- _Original_ shows every app with the icon its maker gave it.

#### Installing and making icon sets

You can install an icon set someone else has made with _Appearance > Icons > Install_ (or `omarchy icons install <git url>`), and remove it again under _Appearance > Icons > Remove_. _Appearance > Icons > Update_ fetches the latest version of the sets you have installed.

To make your own, put your icons in `~/.config/omarchy/icons/<name>/`, one file per app, named after the `Icon=` line of the app's `.desktop` file (its launcher entry):

- A file ending in `.svg` is shown as it is.
- A file ending in `.svg.tpl` is drawn in the theme's colors: write `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` or `{{ icon_orange }}` where a color goes.
- Add a `preview.png` to show your set in the picker. Without one, Omarchy draws a preview from your icons.

The default set in `/usr/share/omarchy/icons/papercraft/` is a good place to start from. To change a single icon of the default set, put your version in `~/.config/omarchy/icons/papercraft/`.

### Boot and login

The screen that asks for your drive password when the computer starts, and the login screen, follow the theme too. Every time you switch themes, they pick up its background, text, accent, and red colors, and its own picture in place of the Omarchy logo if it has one, so there's no separate unlock design to pick. A theme can also have a picture for the shutdown screen. On Apple Silicon Macs, the drive password screen keeps Omarchy's default look whatever the theme.

![The drive password screen in three themes, each with the Omarchy logo and password field in that theme's colors](images/themes-login.webp)

### The themes

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
