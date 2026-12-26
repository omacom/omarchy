# Skins

A skin turns the whole desktop into another computer: Omarchy 95, Omiga Workbench, Omac OS 9, Omac OS X or Omadore 64. Each is a fond send-up of the machine it takes after, not a copy of it, so it has a name, artwork and jokes of its own. Each is a folder that holds everything it needs, in `/usr/share/omarchy/skins/` for the ones Omarchy ships and `~/.config/omarchy/skins/` for installed ones:

```
<slug>/
├── skin.json
├── preview.png                   the desktop, as the picker shows it
├── Login.qml                     the lock screen, and the login screen of a shipped one
├── fonts/                        with their license
├── themes/<name>/                as in themes/, with shell surfaces, titlebars and wallpapers
├── icons/<name>/                 app icons, and the desktop's own (skin-*.svg)
├── cursors/<name>/               a cursor set
└── screensavers/<name>/          a Screensaver.qml and its shaders
```

A skin has all of that but the fonts, and may hold several of each. One that lacks a piece is refused when it is installed or set, so nothing else has to do without. Each one Omarchy ships has a repository and a package of its own, both by the same name, such as [omarchy-95-skin](https://github.com/omacom/omarchy-95-skin). A release there, tagged with the date, is picked up by omarchy-pkgs. Those repositories are laid out like any other skin's, with the intros and loops of a theme's wallpapers beside them as in [theming.md](theming.md).

While one is on, its pieces are the only ones there are: the theme, icon, cursor and screensaver commands and pickers show and set just those, and the others are back when it is left. That is one link, `~/.local/state/omarchy/current/pieces`, to the skin's folder. The commands know nothing of skins: they take the folders to look in from `bin/omarchy-pieces`, which are the user's and Omarchy's own unless that link leads somewhere.

## `skin.json`

`name` is required, and its slug names the folder. So are `theme`, `icons`, `cursors` and `screensaver`, which say which piece to start with. `description` is a line about it, and `greeting` (`title` and `body`) is the notification it opens with. `workspaces` is the default workspace layout, `floating` unless it says otherwise, since a titlebar only shows on a floating window. Windows already open take it too, and go back when the skin is left. `bar`, `dock` and `desktop` replace those parts of the user's `shell.json` whole, and one left out stays the user's. Pinned dock apps are the exception and stay the user's own.

## Setting one, and leaving it

`omarchy skin set <name>` first writes everything it is about to replace to `~/.local/state/omarchy/skin/before.json`, and stops if it can't. Going from one skin to another keeps the first snapshot, so `omarchy skin set Omarchy` always returns to the desktop from before any of them. The snapshot is all that needs, and the bar and dock come back first, as it holds the only copy of them. Workspace layouts are copied to `layouts/` beside it. A theme, icon set, cursor set or wallpaper that has been removed since is done without. `~/.local/state/omarchy/current/skin` holds the folder of the one in use.

Picking another of the skin's own themes, icons, cursors or screensavers doesn't leave it. Changes made to the bar, dock or desktop icons while a skin is on are lost when it is left. Pinned apps stay.

## Installing one

`omarchy skin install <git-repo-url>` clones a repository laid out as above, with `skin.json` at its root, and sets it. `update` pulls the installed ones and sets the one in use again if it changed, and `remove` leaves it first if it is on. An installed skin is code, as a plugin is: its theme may ship Lua, and its `Login.qml` draws the lock screen inside the shell, where it could read what is typed. So installing warns about that, asks first unless given `--yes`, offers the same review by the default agent as plugins get ([omarchy-shell.md](omarchy-shell.md)), and always takes the sudo password, though nothing in it runs as root. With passwordless sudo on there is none to take, and the warning is all there is. Updating offers the review of the new version, and takes the password too. The running shell keeps a `Login.qml` it has already loaded until it restarts.

## What the shell gained for them

None of this is on in stock Omarchy, and any theme or `shell.json` can use it.

- Bar widgets: `omarchy.start-button`, `omarchy.window-list`, `omarchy.menu-bar` and `omarchy.screen-title`. `label` renames the start button. With a window list or a menu bar on the bar, windows can be minimized without the dock. `shell/Commons/MinimizedWindows.qml` counts what can bring them back, and returns them to their workspaces when the last of it goes.
- Desktop icons: `"desktop": { "side": "left", "icons": ["computer", "trash"] }` in `shell.json`, drawn by `shell/plugins/desktop-icons/`, which lists the names it knows and what each opens. `{ "id": "trash", "label": "Regret Bin" }` calls one something else. The pictures come from the icon set, so a set without `skin-<name>.svg` shows none. With `"list": { "title": …, "footer": …, "font": … }` beside them they are lines of text instead, each line its label.
- Beveled borders, textures and shell lettering in `shell.toml`, and `titlebars.lua`. See [theming.md](theming.md#period-surfaces).

## Login and lock screens

A skin's `Login.qml` only draws. It is given `length` (how many characters are typed), `shown` (the password, while the user is holding it visible on the login screen; the lock screen never shows it), `failed` and `checking`, and emits `submit()`. The lock screen (`LockView.qml`) and the login screen (`Splash.qml`) keep the field, the keys and the password check, and draw their own look whenever a skin doesn't load. Like Omarchy's own, it has no words, so there is nothing to translate.

The login screen runs before anyone has signed in, so an installed skin leaves it plain: it only loads the skins the package installed in `/usr/share/omarchy/skins/`, never one from a home directory. Which one is a name in `/var/lib/omarchy/login/skin`, written by `omarchy-skin-set-login`. The menu runs that without a password: `etc/sudoers.d/omarchy-skin-login` allows `none`, and each skin's package allows its own name, spelled out, and nothing else.

## Adding one

1. Make a repository laid out as the folder above, each piece as it would be made alone. A font is linked into `~/.local/share/fonts/omarchy-skin/` while the skin is in use, and one that letters the shell is named by `file` under `[font]` in `shell.toml`.
2. Run `./test/skin <folder>` from a checkout of Omarchy. It checks a skin the way Omarchy ships them, which is more than installing one asks for: a greeting, icons for the desktop, bar widgets there are, and cursors that stand out.
3. Push it, and anyone can install it.

Draw the artwork from scratch: the originals belong to their makers.

## The jokes

The best ones are about something the real machine did: a Cancel button that let anyone in, eleven floppies, a bomb. Put them where someone stops to look, such as a label, the greeting or a wrong password, and never in the way of the work. What the user needs to know, like that a password was wrong or how many tries are left, is always said plainly beside the joke. They are part of a skin's artwork, so they stay in `skin.json` and `Login.qml` in English, while the shell's own strings go through the catalogs.
