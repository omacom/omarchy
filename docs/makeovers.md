# Makeovers

A makeover turns the whole desktop into another computer: Omarchy 95, Omiga Workbench, Omac OS 9 or Omac OS X. Each is a fond send-up of the machine it takes after, not a copy of it, so it has a name, artwork and jokes of its own. Each is a folder that holds everything it needs, in `makeovers/` for the ones Omarchy ships and `~/.config/omarchy/makeovers/` for installed ones:

```
<slug>/
├── makeover.json
├── preview.png                   the desktop, as the picker shows it
├── Login.qml                     the lock screen, and the login screen of a shipped one
├── fonts/                        with their license
├── themes/<name>/                as in themes/, with shell surfaces, titlebars and wallpapers
├── icons/<name>/                 app icons, and the desktop's own (makeover-*.svg)
├── cursors/<name>/               a cursor set
└── screensavers/<name>/          a Screensaver.qml and its shaders
```

A makeover may hold several of each. While one is on, its pieces are the only ones there are: the theme, icon, cursor and screensaver commands and pickers show and set just those, and the others are back when it is left. `bin/omarchy-makeover-pieces` is where all of them learn which folders to look in. A kind a makeover holds none of stays Omarchy's.

## `makeover.json`

Only `name` is required, and its slug names the folder. Without a `preview.png` the picker shows the starting theme's, or one of its wallpapers. `theme`, `icons`, `cursors` and `screensaver` say which piece to start with, or it is the first of its kind. `description` is a line about it, and `greeting` (`title` and `body`) is the notification it opens with. `workspaces` is the default workspace layout, `floating` unless it says otherwise, since a titlebar only shows on a floating window. `bar`, `dock` and `desktop` replace those parts of the user's `shell.json` whole, and one left out stays the user's. Pinned dock apps are the exception and stay the user's own.

## Setting one, and leaving it

`omarchy makeover set <name>` first writes everything it is about to replace to `~/.local/state/omarchy/makeover/before.json`, and stops if it can't. Going from one makeover to another keeps the first snapshot, so `omarchy makeover set Omarchy` (or `off`, the same thing) always returns to the desktop from before any of them. The snapshot is all `off` needs, and it is kept until everything in it is back, so an `off` that fails halfway can be run again. A theme, icon set, cursor set or wallpaper that has been removed since is done without. `~/.local/state/omarchy/current/makeover` holds the folder of the one in use.

Picking another of the makeover's own themes, icons, cursors or screensavers doesn't leave it. Changes made to the bar, dock or desktop icons while a makeover is on go with it. Pinned apps stay.

## Installing one

`omarchy makeover install <git-repo-url>` clones a repository laid out as above, with `makeover.json` at its root, and sets it. `update` pulls the installed ones and sets the one in use again if it changed, and `remove` leaves it first if it is on. An installed makeover is code, as a plugin is: its theme may ship Lua, and its `Login.qml` draws the lock screen inside the shell, where it could read what is typed. So installing asks first, or takes `--yes`. The running shell keeps a `Login.qml` it has already loaded until it restarts.

## What the shell gained for them

None of this is on in stock Omarchy, and any theme or `shell.json` can use it.

- Bar widgets: `omarchy.start-button`, `omarchy.window-list`, `omarchy.menu-bar` and `omarchy.screen-title`. With a window list or a menu bar on the bar, windows can be minimized without the dock.
- Desktop icons: `"desktop": { "side": "left", "icons": ["computer", "trash"] }` in `shell.json`, drawn by `shell/plugins/desktop-icons/`, which lists the names it knows and what each opens. `{ "id": "trash", "label": "Regret Bin" }` calls one something else. The pictures come from the icon set, so a set without `makeover-<name>.svg` shows none.
- Beveled borders, textures and shell lettering in `shell.toml`, and `titlebars.lua`. See [theming.md](theming.md#period-surfaces).

## Login and lock screens

`makeovers/<slug>/Login.qml` only draws. It is given `user`, `length` (how many characters are typed), `shown` (the password, while the user is holding it visible), `failed`, `checking`, `message` and `labels`, and emits `submit()`. The lock screen (`LockView.qml`) and the login screen (`Splash.qml`) keep the field, the keys and the password check, and draw their own look whenever a skin doesn't load.

The login screen runs before anyone has signed in, so an installed makeover leaves it plain: it only loads the skins the package installed in `/usr/share/omarchy/makeovers/`, never one from a home directory. Which one is a name in `/var/lib/omarchy/login/makeover`, written by `omarchy-makeover-set-login`. `etc/sudoers.d/omarchy-makeover-login` lets the menu run that without a password, and spells out each name it may be given.

## Adding one

1. Make the folder above, each piece as it would be made alone. A font is linked into `~/.local/share/fonts/omarchy-makeover/` while the makeover is in use.
2. To share it, push it as a git repository. To ship it with Omarchy, put it in `makeovers/<slug>/` and add the slug to `etc/sudoers.d/omarchy-makeover-login` and to `test/shell.d/sudoers-test.sh`.

`test/shell.d/makeover-test.sh` checks that every piece a makeover names is there. Draw the artwork from scratch: the originals belong to their makers.

## The jokes

The best ones are about something the real machine did: a Cancel button that let anyone in, eleven floppies, a bomb. Put them where someone stops to look, such as a label, the greeting or a wrong password, and never in the way of the work. What the user needs to know, like that a password was wrong or how many tries are left, is always said plainly beside the joke. They are part of a makeover's artwork, so they stay in `makeover.json` and `Login.qml` in English, while the shell's own strings go through the catalogs.
