# Omarchy Shell: Bar, Widgets, and Idle

Read this before changing the status bar layout, notifications, built-in
widgets, or idle/lock behavior. Writing a new plugin or widget, or the QML of
a cloned one, follows the omarchy-make-plugin skill.

The bar, dock, notification daemon, settings panel, and assorted overlays all
run inside a single long-running Quickshell process (logged in the journal as
`omarchy-shell`). The `omarchy-shell` command is its IPC client.

```
~/.config/omarchy/shell.json             # User overrides: bar, plugins, idle
~/.config/omarchy/plugins/<plugin-id>/   # User-owned shell plugins
$OMARCHY_PATH/config/omarchy/shell.json  # Canonical defaults
```

The shell hot-reloads `shell.json` on save — no restart needed for layout
changes. `idle.screensaver` and `idle.lock` are seconds since user idle began.

**Commands:** `omarchy restart shell`, `omarchy refresh shell`

## Bar Layout

Use the `omarchy bar` group to move and manage widgets:

```bash
omarchy bar position [top|bottom|left|right]
omarchy bar background [opaque|glassy|none|cycle]
omarchy bar move omarchy.clock --section right
omarchy bar put omarchy.keyboard-layout --after omarchy.clock   # Add a widget
omarchy bar set omarchy.clock format "dddd h:mm AP"             # A widget's own option (here a 12-hour clock)
omarchy bar get omarchy.clock format
omarchy bar reset                                               # Back to the built-in bar
omarchy toggle bar [on|off]                                     # Hide or show it (on hides)
```

For layout edits beyond what the commands cover, edit the bar configuration
in `~/.config/omarchy/shell.json`; it hot-reloads on save.

`bar.layout` has five sections, in the order they run along the bar: `left`,
`centerBegin`, `center`, `centerEnd`, and `right`, plus `tray`, drawn inside
the tray's drawer. `center` is a box in the middle of the bar whose widgets
are centered as one group; `centerBegin` and `centerEnd` hang off its two
edges. Put a widget beside the clock in `centerBegin` or `centerEnd`, not in
`center`, or the clock moves off center.

Built in but off: `omarchy.window-list` (a taskbar), `omarchy.menu-bar` and
`omarchy.screen-title`, turned on with `omarchy plugin enable <id>`. The menu's
`label` puts a word beside its logo (`omarchy bar set omarchy.menu label Start`), and
`attached true --json` opens the menu against its button instead of mid-screen.

## Floating Bar

`"floating": true` in the `bar` block of `~/.config/omarchy/shell.json` lifts
the bar off the screen edge and rounds it like the windows. It is opt-in:
unset, the bar is flush. It applies on save.

- With no theme margin the bar floats inside the gap between the screen edge
  and the windows: half of Hyprland's `gaps_out` from the screen edge, so the
  gap is the same on both sides of the bar, and the full `gaps_out` at its
  ends, so they line up with the windows. Windows do not move when floating
  is toggled; the gap follows Hyprland's `gaps_out`, so change that rather
  than adding a bar setting.
- Theme keys in the `[bar]` section of `~/.config/omarchy/shell.toml` (or a
  theme's `shell.toml`): `margin` (`N`, `"Y X"`, `"T X B"`, `"T R B L"`) and
  `radius`. A `margin` on an edge the bar touches floats it on its own;
  `"floating": false` keeps it flush anyway.
- Combine with `omarchy bar background glassy` or `none` to make the bar
  background see-through or drop it.

## Dock

The dock shows on every workspace. As it comes (`first-app`), it is out while the workspace is empty and hidden until the pointer reaches its edge once the workspace has a window; `always` keeps it out and `hidden` keeps it hidden. `off` turns it off, except while a window is minimized with no window list or menu bar on the bar to bring it back. Its pinned apps are desktop ids (`dock.pinned` in `shell.json`):

```bash
omarchy dock position [top|bottom|left|right]
omarchy dock visibility [always|first-app|hidden|off]
omarchy dock pin folio
omarchy dock unpin folio
omarchy refresh dock                 # back to the default settings and pinned apps
```

## Desktop Icons

Off as it comes. `omarchy desktop icons left home documents trash` shows those down the left side, `right` the right, and `off` hides them; with no names it keeps the ones chosen before, or all: `computer`, `home`, `documents`, `disk`, `network`, `browser`, `terminal`, `settings`, `trash`. In `shell.json` they are `desktop.side` and `desktop.icons`, where `{ "id": "home", "label": "My Stuff" }` renames one.

## Lock Screen

```bash
omarchy lock screen layout [field|clock|corner|splash|theme]   # the password alone, a large clock, a small one in the corner, the drive unlock screen, or back as the theme has it
omarchy lock screen blur [on|off]
omarchy lock screen defaults
omarchy-shell lock preview                               # shows it without locking; a click closes it
```

They are `lock.layout` and `lock.blur` in `shell.json`. A theme can set its own while it is on; a change made then is kept for that theme alone.

## Customizing Built-In Plugins and Widgets

To customize a built-in bar widget, never edit `$OMARCHY_PATH/shell/plugins/`.
Clone it into the user plugin directory instead:

```bash
omarchy plugin clone omarchy.workspaces
# Edit ~/.config/omarchy/plugins/<username>.workspaces/; saved changes reload automatically.
```

Cloning switches the bar to the cloned copy (e.g. `<username>.workspaces`),
which is yours to edit and survives updates. Follow the omarchy-make-plugin
skill for the QML you write in it.

Saving a file anywhere under `~/.config/omarchy/plugins/` reloads plugin code
automatically. If a change somehow fails to apply, force a reload with
`omarchy-shell shell reloadPlugins`.

## Idle and Lock

Set `idle.screensaver` and `idle.lock` in `~/.config/omarchy/shell.json`,
in seconds since user idle began. Example: "lock after ten minutes" means
setting `idle.lock` to `600`.
