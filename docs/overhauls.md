# Overhauls

An overhaul turns the whole desktop into another computer: Omarchy 95, Omiga Workbench, Omac OS 9 or Omac OS X. Each is a fond send-up of the machine it takes after, not a copy of it, so it has a name, artwork and jokes of its own. It is mostly a list of pieces Omarchy already has, applied together and put back together. The pieces live where every other one of their kind does, so each can also be picked alone:

| Piece | Where |
|-------|-------|
| Theme, with its shell surfaces, titlebars and wallpapers | `themes/<slug>/` |
| App icons, and the desktop's own (`overhaul-*.svg`) | `icons/<slug>/` |
| Mouse cursors | `default/cursors/sets/<slug>/` |
| Screensaver | `default/screensavers/<name>/` |
| The list, the login screen and any fonts | `overhauls/<slug>/` |

## `overhaul.json`

`name` and `description` are what the picker shows, and `greeting` is the notification it opens with. `theme`, `icons`, `cursors` and `screensaver` name pieces, and `workspaces` is the default workspace layout, `floating` for all four since a titlebar only shows on a floating window. `bar`, `dock` and `desktop` replace those parts of the user's `shell.json` whole. Pinned dock apps are the exception and stay the user's own.

## Setting one, and leaving it

`omarchy overhaul set <name>` first writes everything it is about to replace to `~/.local/state/omarchy/overhaul/before.json`, and stops if it can't. Going from one overhaul to another keeps the first snapshot, so `omarchy overhaul off` always returns to the desktop from before any of them. The snapshot is all `off` needs, and it is kept until everything in it is back, so an `off` that fails halfway can be run again. A theme, icon set, cursor set or wallpaper that has been removed since is done without. `~/.local/state/omarchy/current/overhaul` names the one in use.

An overhaul is its theme and all that goes with it, so `omarchy-theme-set` to any other theme leaves it (`omarchy-overhaul off --keep-theme`): the bar, icons and the rest come back around the newly picked theme. Changing only the icons, cursors, background or screensaver doesn't. Changes made to the bar, dock or desktop icons while an overhaul is on go with it. Pinned apps stay.

## What the shell gained for them

None of this is on in stock Omarchy, and any theme or `shell.json` can use it.

- Bar widgets: `omarchy.start-button`, `omarchy.window-list`, `omarchy.menu-bar` and `omarchy.screen-title`. With a window list or a menu bar on the bar, windows can be minimized without the dock.
- Desktop icons: `"desktop": { "side": "left", "icons": ["computer", "trash"] }` in `shell.json`, drawn by `shell/plugins/desktop-icons/`, which lists the names it knows and what each opens. `{ "id": "trash", "label": "Regret Bin" }` calls one something else. The pictures come from the icon set, so a set without `overhaul-<name>.svg` shows none.
- Beveled borders, textures and shell lettering in `shell.toml`, and `titlebars.lua`. See [theming.md](theming.md#period-surfaces).

## Login and lock screens

`overhauls/<slug>/Login.qml` only draws. It is given `user`, `length` (how many characters are typed), `shown` (the password, while the user is holding it visible), `failed`, `checking`, `message` and `labels`, and emits `submit()`. The lock screen (`LockView.qml`) and the login screen (`Splash.qml`) keep the field, the keys and the password check, and draw their own look whenever a skin doesn't load.

The login screen runs before anyone has signed in, so it only loads the skins the package installed in `/usr/share/omarchy/overhauls/`, never one from a home directory. Which one is a name in `/var/lib/omarchy/login/overhaul`, written by `omarchy-overhaul-set-login`. `etc/sudoers.d/omarchy-overhaul-login` lets the menu run that without a password, and spells out each name it may be given.

## Adding one

1. Make the theme, icon set, cursor set and screensaver, each as it would be made alone.
2. Add `overhauls/<slug>/overhaul.json` and `Login.qml`. A font goes in `fonts/` with its license. It is linked into `~/.local/share/fonts/omarchy-overhaul/` while the overhaul is in use.
3. Add the slug to `etc/sudoers.d/omarchy-overhaul-login` and to `test/shell.d/sudoers-test.sh`.

`test/shell.d/overhaul-test.sh` checks that every piece an overhaul names is there. Draw the artwork from scratch: the originals belong to their makers.

## The jokes

The best ones are about something the real machine did: a Cancel button that let anyone in, eleven floppies, a bomb. Put them where someone stops to look, such as a label, the greeting or a wrong password, and never in the way of the work. What the user needs to know, like that a password was wrong or how many tries are left, is always said plainly beside the joke. They are part of an overhaul's artwork, so they stay in `overhaul.json` and `Login.qml` in English, while the shell's own strings go through the catalogs.
