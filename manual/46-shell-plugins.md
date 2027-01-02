# Shell Plugins

Almost everything you see on the Omarchy desktop is a plugin: the top bar and each widget on it, the panels that drop down from it, the full-screen overlays like the emoji picker and the clipboard manager, the Omarchy menu itself, the lock screen, and the background services that watch your battery and warm your screen up at night. They all run inside one long-lived program called `omarchy-shell`, built on Quickshell.

That matters to you because it means you can turn pieces of the desktop off, swap them out, add ones other people have made, or write your own, without touching a line of Omarchy's source.

There are two kinds:

- **Built-in plugins** ship with Omarchy and live in `$OMARCHY_PATH/shell/plugins/`. Their ids all start with `omarchy.`, like `omarchy.clock`, `omarchy.network`, and `omarchy.notifications`. That prefix is reserved, so nobody else's plugin can claim it.
- **Third-party plugins** are anything you add yourself, your own experiments or something you found online. They live in `~/.config/omarchy/plugins/`, and get a more limited view of the shell than the built-ins do.

## Seeing what you have

```
omarchy plugin list
```

That prints every plugin with its id, whether it's enabled, whether it's built-in or third-party, its kinds, and its display name. Add `--json` if you're feeding it to something else.

## Turning them on and off

Use _Setup > Plugins_ in the Omarchy menu (`Super + Space`), which has Enable, Disable, Add, Clone, and Remove, each with a picker that only offers the plugins that make sense for that action. Or from the terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

The bar itself is a plugin with no off state. There's always exactly one bar, so you replace it by enabling another one. Where widgets sit on the bar is covered in [the top bar](09-the-top-bar.md).

Omarchy's desktop authorization prompts (Polkit) need the lock screen to confirm that you're unlocked. If you disable `omarchy.lock` without a working replacement, the desktop rejects requests without showing a prompt, even while you're using the desktop. Run `omarchy plugin enable omarchy.lock` and retry the action. This doesn't change how `sudo` works in a terminal.

## When a plugin breaks the shell

If a third-party plugin starts crashing `omarchy-shell`, the shell falls back to safe mode automatically after repeated crashes instead of leaving you without a desktop. Safe mode holds back every third-party plugin and leaves your configuration untouched while built-in plugins run as you had them: any built-in you switched off yourself stays off, and the spot of a bar widget you replaced with a clone stays empty.

When safe mode kicks in after crashes, a notification tells you that third-party plugins are off and offers buttons to disable or remove the faulty plugin. You can also check what was held back from a terminal:

```
omarchy plugin list
```

Any configured third-party plugin that safe mode kept from loading shows `withheld` in the status column.

To recover, disable or remove the offending plugin, then restart the shell normally:

```
omarchy plugin disable acme.weather
omarchy plugin remove acme.weather
omarchy restart shell
```

If the broken plugin is a replacement bar, switch back to the built-in bar instead of disabling it (a bar has no off state):

```
omarchy plugin enable omarchy.bar
omarchy restart shell
```

You can also enter safe mode on purpose whenever you want to test whether a problem comes from a third-party plugin:

```
omarchy restart shell --safe-mode
```

Safe mode lasts until your next normal `omarchy restart shell` or login, unless your session exports `OMARCHY_SHELL_SAFE_MODE=1` in the environment, in which case it stays in safe mode until you remove that variable.

## Adding a plugin someone else made

Start at [plugins.omarchy.org](https://plugins.omarchy.org), the marketplace for Omarchy shell plugins. A third-party plugin is just a git repo with a `manifest.json` at its root, so you add one with its URL, from _Setup > Plugins > Add_ or the terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Before it does anything, it shows you the URL and asks you to confirm. Take that seriously: a plugin is unsandboxed code running inside your desktop, with everything your user account can reach. Omarchy keeps its authentication services out of a third-party plugin's reach, but that's the only wall. Only add repos you're willing to run, and read them before you enable them.

Adding a plugin only copies files. It downloads the repo, checks that it's a valid plugin, refuses if another plugin already claims the same id, and moves it into `~/.config/omarchy/plugins/<id>/`. It never runs anything from the plugin, never executes an install hook, and never asks for sudo. Without `--enable` it asks whether you want it on now, and you can say no and go read the code first.

To say where a bar widget goes, give it a placement: `--section tray`, `--index 2`, or `--before`/`--after` another widget. That turns it on right there, without asking.

### Updating

```
omarchy plugin update acme.weather
omarchy plugin update
```

With no id it updates every plugin you added from git. It shows you the diff before applying it and refuses updates that would overwrite local edits or ignored files. It validates the update together with any retained local edits before changing the installed copy. If validation fails, the installed version and local edits stay as they were.

### Removing

```
omarchy plugin remove acme.weather
```

Removal disables the plugin first, then deletes it if it came from git (the repo is still online), or unlinks it if it's a symlink. A hand-made plugin folder with no git repo is moved to a timestamped backup inside the plugins directory instead of being deleted outright.

## Cloning a built-in to modify it

This is my favorite part. If you want to change how a built-in widget behaves, don't edit the files under `$OMARCHY_PATH`. Those belong to the package and the next update will overwrite them. Clone it instead:

```
omarchy plugin clone omarchy.clock
```

That copies the whole plugin into `~/.config/omarchy/plugins/dhh.clock` (your username, not mine), renames it to "My Clock", enables it, and switches the shell over from the built-in to your copy, keeping an existing bar widget's position and settings. Add `--edit` to open the new directory in your `$EDITOR` right away, which is what the menu's _Setup > Plugins > Clone_ does for you.

The username prefix keeps your clone's id yours, so sharing it doesn't collide with anyone else's. Anything that referred to `omarchy.clock` is routed to your clone, so nothing else needs updating. And if you make a mess of it, `omarchy plugin remove dhh.clock` puts the built-in back.

Saving a file anywhere under `~/.config/omarchy/plugins/` reloads the plugin automatically, so you can leave the editor open and watch your changes land.

## Writing your own

A plugin is a directory with a `manifest.json` and some QML, the language Quickshell interfaces are written in. The manifest declares `schemaVersion: 1`, an `id`, `name`, `version`, one or more `kinds`, and an `entryPoints` object pointing at the QML file for each kind:

| Kind | What it is |
|------|------------|
| `bar-widget` | A component the active bar can drop into a section |
| `panel` | A persistent or summoned floating window |
| `overlay` | A fullscreen overlay |
| `menu` | A summoned menu surface |
| `service` | A headless singleton with no UI |
| `bar` | A full bar that replaces the built-in one |

A plugin can declare several kinds at once: the media plugin is both a `service` and a `bar-widget`. Bar widgets get an extra `barWidget` block with a display name, a category, an optional `defaultSection`, and `allowMultiple`, which says whether it makes sense to have more than one on the bar. Most widgets set it to `false`; spacers and indicators set it to `true`.

Before you publish anything, check it:

```
omarchy plugin validate ./my-plugin
```

That runs the same checks the shell does at load time: the schema version, the required fields, an id that isn't reserved, entry points that are safe relative paths and actually exist, an entry point for every kind you claimed, and no symlinks anywhere inside the folder.

For plugin development, see the [shell reference](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) and [first-party plugin catalog](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### What third-party plugins can and can't do

- A third-party plugin gets an interface scoped to its own service and lifecycle, without direct access to authentication services. Visual plugins still share the shell's QML scene, and all plugin code runs with everything your user account can reach.
- A clone of a built-in keeps only the configuration and UI calls its original needed.
- A replacement bar can show installed widgets, but a third-party widget that depends on its own background service may have reduced functionality there, because the bar isn't allowed to request another plugin's live service. Switch back to the built-in `omarchy.bar` if such a widget needs its companion service.

### How enabled state is stored

Enabled state lives in `~/.config/omarchy/shell.json`. A third-party plugin is enabled exactly when its id appears somewhere in that file: as a bar layout entry, as an entry in `plugins[]`, or as `bar.id`. Built-in plugins that aren't bar widgets are the other way around: they're on by default and only turn off by being listed in `disabledPlugins[]`.

## Sharing yours with the world

Once you've made something you like, put it in a public git repo. That's the whole distribution mechanism: anyone can then run `omarchy plugin add` against your URL and have it running in seconds.

To help people actually find it, list it at [plugins.omarchy.org](https://plugins.omarchy.org). It's also the first place to look when you're wondering whether someone has already built the widget you're about to write. Browse it before you start!
