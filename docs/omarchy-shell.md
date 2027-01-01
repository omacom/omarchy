# omarchy-shell

A single long-running [Quickshell](https://quickshell.org/) instance
that hosts the Omarchy desktop. The bar, panels, overlays, menus, and
services all run inside as plugins. Hyprland autostart launches the
shell via `omarchy-launch-shell`; restart it with `omarchy-restart-shell`.
On a new login the launcher also starts the startup cover, a short-lived
instance of its own (`shell/startup-cover.qml`).

A restart has a cover too (`shell/restart-cover.qml`): a still of each screen that `omarchy-restart-shell` holds over the desktop while the shell is swapped underneath, and fades out once the fresh shell reports `desktopReady`, so the bar and wallpaper never visibly leave and windows do not resize around a missing bar. The cover takes no input and lets go after four seconds whatever the restart is doing.

IPC is the canonical way for CLIs to talk to a running shell —
`omarchy-shell` forwards a call and fails when the shell is not running
(`-q` makes it quiet best-effort; `OMARCHY_SHELL_IPC_TIMEOUT` bounds the
wait).

## Plugin manifest

```json
{
  "schemaVersion": 1,
  "id": "my.org.cool-clock",
  "name": "Cool clock",
  "version": "1.0.0",
  "author": "You",
  "description": "A clock that does cool things",
  "kinds": ["bar-widget"],
  "entryPoints": { "barWidget": "Widget.qml" },
  "barWidget": {
    "displayName": "Cool clock",
    "category": "Time",
    "allowMultiple": false,
    "defaultSection": "left",
    "defaults": { "format": "HH:mm" },
    "schema": [
      { "key": "format", "type": "string", "label": "Format" }
    ]
  }
}
```

`kinds` (a manifest may declare more than one):

| Kind         | What it is                                  |
|--------------|---------------------------------------------|
| `bar-widget` | Component the active bar drops into a section |
| `bar`        | Full bar option that can replace `omarchy.bar` |
| `panel`      | Floating window (e.g. OSD)                     |
| `overlay`    | Fullscreen overlay (e.g. background picker)    |
| `menu`       | Summoned menu surface                          |
| `service`    | Headless singleton, no UI                      |

Only one full bar option is active at a time. The built-in `omarchy.bar` is
used when `bar.id` is omitted or when a selected third-party bar cannot load.
Panels, overlays, and menus are loaded when summoned. Plugins can set the top-level manifest key `keepLoaded: true` to survive between summons, and to keep a service mounted across plugin hot-reload (so `omarchy.lock` is not destroyed while Hyprland still holds the session lock). The kept service instance is not replaced, so changes to its code take effect on a shell restart. First-party services are loaded at startup.

Entry points are QML `Item`s. Panel, overlay, and menu entry points expose `open(payloadJson)` and `close()` for summon/hide; on load the host injects `omarchyPath`, `shell`, `manifest`, and the registries (`pluginRegistry` / `barWidgetRegistry`) as properties. Built-in plugins receive the trusted host objects. Third-party plugins receive capability-scoped facades instead: ordinary plugins may look up and control only their own service and lifecycle, built-in clones retain narrow source-specific configuration and UI compatibility, menu plugins receive an application-library facade, and plugins can read detached scalar bar state. A full-bar plugin additionally receives detached bar configuration and widget-catalog snapshots, narrow proxies for the non-authentication services used by built-in bar widgets, and lifecycle control over configured non-authentication UI plugins. Authentication capabilities are stamped from trusted first-party manifests, authentication services are kept out of the host's public service map and QML object tree, and third-party registry/configuration snapshots can be changed only locally without mutating host state. The facades are API boundaries, not same-process QML sandboxes: a visual widget shares the host bar's scene and can walk its parent hierarchy to ordinary host objects. Sensitive state must not rely on the facade alone for isolation.

A third-party replacement bar can render registered widget components, but widgets it hosts receive a service-less entry facade. Allowing the bar to manufacture an own-service facade for an arbitrary widget would also let it retrieve that plugin's live service object. Service-backed third-party widgets therefore retain their full integration only under the trusted built-in bar; a replacement bar may still provide their target-scoped lifecycle and settings operations.

A bar widget with a panel exposes `open()`, `close()`, and `opened`. One whose hardware can be missing also sets `panelAvailable`, as Bluetooth and Power do, so the menu does not offer a panel with nothing in it.

Full schema: [`shell/services/PluginRegistry.qml`](../shell/services/PluginRegistry.qml).

## Installing a third-party plugin

A plugin is a **git repo** with a `manifest.json` at its root. Adding one
clones it straight into `~/.config/omarchy/plugins/<id>/`; updating is a
fast-forward pull:

```bash
omarchy plugin add https://github.com/acme/omarchy-weather.git
omarchy plugin update                # fetches, shows a diff, fast-forwards
omarchy plugin remove acme.weather
```

**Setup › Plugins** offers Enable, Disable, Add, Clone, and Remove. Enable and
Disable include built-ins as well as installed plugins. Clone is limited to
built-ins, while Remove is limited to installed plugins since a built-in has
no checkout to delete. Add, Clone, and Remove open a terminal so their warning,
editor, confirmation, and output stay visible.

Cloning `omarchy.clock`, for example, creates and switches to
`~/.config/omarchy/plugins/<username>.clock/` (e.g. `dhh.clock`), names it
`My Clock`, and preserves the built-in IPC identity so existing shortcuts keep
working. The username prefix keeps a shared clone from colliding with anyone
else's. Saving files in any installed plugin reloads its code automatically,
and removing an active clone switches back to its built-in source.

For a bar widget, on and off means its place in the bar. Everything else is
loaded by default when it is built in, so `shell.json` records only the
deviation: a third-party plugin you added under `plugins[]`, a built-in you
switched off under `disabledPlugins[]`. A full bar has no off state: enabling
one replaces the active bar, and it is therefore never offered under Disable.
Bar widgets may set `barWidget.defaultSection` to `left`, `centerBegin`, `centerEnd`, `tray`, or `right`; widgets that omit it default to `centerEnd`, beside the center box rather than in it. A manifest's `center` means beside the clock and lands in `centerEnd` too, so a new widget never pushes the clock off center.

Plugins run as **unsandboxed code** inside `omarchy-shell`. Adding warns you before cloning, plugins land disabled so you can review the code before `omarchy plugin enable`, and updates show a diff before touching anything. Commands confirm in a terminal even when given arguments; without one they refuse rather than guess. Add `--yes` to skip every prompt (the path for scripts and agents). `omarchy plugin add` also takes `omarchy plugin enable`'s placement flags (`--section`, `--index`, `--before`, `--after`): one implies `--enable` and is checked before cloning, so a script installs a widget straight into, say, the tray in one call. The scoped interfaces remove direct access to authentication services and avoid handing generic cross-plugin service factories to replacement bars, but visual plugins can still traverse ordinary objects in their shared QML scene. Plugin code also has the same user-level file and process access as the shell.

You can still install by hand: drop a plugin into `~/.config/omarchy/plugins/<id>/`, run `omarchy-shell shell rescanPlugins`, then `omarchy plugin enable <id>`. A bar widget starts in its declared default section; enabling a full bar replaces the one in use. `omarchy bar` drives the bar from the CLI — `use | reset | defaults | position | background | pills | floating | put | move | set | get`, with placement flags such as `--section` and `--index`. The lower-level IPC methods remain available through `omarchy-shell shell ...`.

## Keeping the clock current

The clock's `WallClock` moves only on its next whole-minute tick (whole-second with a seconds format), and its Qt timer counts on `CLOCK_MONOTONIC`. So after a resume, a stepped clock or a new timezone the label keeps the old time until that tick, up to a minute later. `omarchy-clock-resync.timer` closes that gap without a process or a poll. `omarchy-settings` ships it and `omarchy-clock-resync.service` in `/usr/lib/systemd/user`; first-run enables the timer on new installs and a migration enables it on existing ones.

`OnClockChange=yes` makes the user manager wait on a `timerfd` created with `TFD_TIMER_CANCEL_ON_SET`. The kernel cancels that timerfd when `CLOCK_REALTIME` jumps against `CLOCK_MONOTONIC`, which a resume from suspend, an NTP step, `settimeofday` and `timedatectl set-time` all do. `OnTimezoneChange=yes` fires when `/etc/localtime` is replaced or relinked, which `timedatectl set-timezone` and `ln -sf` both do. The timer starts the service, which runs `omarchy-shell -q omarchy.clock resync`, and the same for `lock`, whose clock a theme can turn on.

`resync` (and session unlock in `shell.qml`) calls `ClockSync.resync()`, which notifies every live `WallClock` — the bar clock, the calendar, the lock screen clock, the desktop widgets clock, and any plugin that uses `WallClock` — to re-read the time and arm its next tick from now. `omarchy.clock refresh` also broadcasts `ClockSync.resync()` before refreshing the bar widget and resetting the calendar to today; `resync` alone leaves a month the user is browsing in the calendar where it is. A plugin that uses `WallClock` gets these resyncs automatically without wiring its own IPC or user unit.

## Elsewhen

Elsewhen (`omarchy.elsewhen`), the world clock, is a first-party plugin in `shell/plugins/panels/elsewhen/`; [`elsewhen.md`](elsewhen.md) covers how it works. It shipped as the separate `elsewhen` package under the id `omacom.elsewhen` until it moved in. New installs place it immediately after the clock, before Weather; the placement migration uses `omarchy bar put omarchy.elsewhen --after omarchy.clock`, which preserves an existing placement and uses Elsewhen's normal right-side placement if the clock is absent. With no shell to ask, as in an update from a TTY, it skips the placement rather than failing the update. A later migration renames existing `omacom.elsewhen` entries in `shell.json`, keeping their settings, and removes the retired package and any dev-checkout link to its `/usr/share/omarchy` path, leaving links and checkouts the user made alone.

## IPC

The shell exposes a `shell` target (the host also registers
`image-selector`) plus targets registered by individual plugins, named
for the plugin rather than for where it appears: `background`, `osd`,
`media`, `notifications`, and per-widget targets such as `omarchy.clock`
or `omarchy.power`. There is no `bar` target.

| Method                                | Effect                          |
|---------------------------------------|---------------------------------|
| `ping`                                | health check                    |
| `desktopReady`                       | whether the bar and wallpaper are up |
| `summon <id> <payloadJson>`           | load + open a plugin            |
| `hide <id>`                           | close a previously-summoned     |
| `toggle <id> <payloadJson>`           | summon if closed, hide if open  |
| `togglePanelAt <section> <index>`     | toggle the panel at a bar position; any center section counts `centerBegin`, `center` and `centerEnd` as one |
| `call <id> <method> <arg>`            | call an already-loaded plugin   |
| `rescanPlugins`                       | re-walk plugin dirs and hot-reload plugin code |
| `reloadConfig`                        | reload shell.json and the theme's layout |
| `applyTheme <colorsB64> <shellB64>`   | push theme colors + shell.toml  |
| `toggleBarTransparency`               | cycle the bar background from clear to glassy to opaque |
| `toggleBarPills`                      | turn bar pills off, or back on in the last mode used since the shell started |
| `toggleBarFloating`                   | switch the bar between floating and flush |
| `barPills` / `barFloating`            | the running bar's pills mode or floating state, theme defaults included; `no-bar` without a bar |
| `cycleInput <next\|back>`             | switch to the next or previous input method or layout (Super+I, Super+Shift+I); `not running` without the input reader |
| `setPluginEnabled <id> <"true"\|…>`   | flip enabled bit (`ok` / `unknown`) |
| `enablePlugin <id> <placementJson>`   | enable and place in one mutation |
| `putBarWidget <id> <placementJson>`   | place a widget only where absent (`omarchy bar put`) |
| `moveBarWidget <id> <placementJson>`  | move a configured widget        |
| `setBarWidget <id> <key> <valueJson> <selectorJson>` | set an inline widget option |
| `listPlugins`                         | JSON of every discovered plugin |
| `listOpenablePanels`                  | ids of the bar panels `summon` would open now, space separated |
| `listShellConfig`                     | shell.json as shown, with the theme's layout, as JSON |
| `setShellConfig <from> <config>`      | save a changed `listShellConfig`, or answer `changed` when it is no longer `from` |
| `setThemeAside <true\|false>`         | leave the theme's layout out, so a migration changes the user's own |
| `debugBarGeometry`                    | bar geometry dump for debugging |
| `debugBarWidgetSpans`                 | stretches of the bar that hold widgets |

`setPluginEnabled` takes a string; only literal `"true"` enables. Methods
answer on stdout with exit 0 — `ok` on success, `unknown` or an error
string on a miss.

## shell.json

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  },
  "bar": {
    "id": "omarchy.bar",
    "position": "top",
    "background": "none",
    "layout": {
      "left":        [ { "id": "omarchy.menu" } ],
      "centerBegin": [ { "id": "omarchy.indicators" } ],
      "center":      [ { "id": "omarchy.clock", "format": "HH:mm" } ],
      "centerEnd":   [ { "id": "omarchy.weather" } ],
      "right":       [ { "id": "omarchy.audio" } ]
    }
  },
  "plugins": [
    { "id": "community.weather-extra" }
  ]
}
```

Rules:

1. The active bar option is `bar.id`. Omit it or set it to `omarchy.bar` for
   the built-in bar; set it to a plugin whose manifest declares `kind: "bar"`
   to replace the full bar.
2. Every plugin instance is one entry — `bar.layout.<section>` for
   bar widgets, `plugins[]` for everything else.
   The sections are `left`, `centerBegin`, `center`, `centerEnd`, `tray`
   and `right`. `tray` is
   drawn inside the tray's drawer, after the app icons, and shows only while
   `omarchy.tray` is on the bar; it cannot hold the tray itself.
3. Settings are inline on the entry. No `config:` sub-object, no
   merge layers.
4. Built-in bar widget ids are namespaced (`omarchy.clock`, `omarchy.audio`, …).
5. Third-party enabled ⇔ present; for full bar options that means `bar.id`.
   First-party non-bar plugins are enabled unless listed in `disabledPlugins[]`.
6. `barWidget.allowMultiple: true` in the manifest permits multiple instances.
7. `idle.screensaver` and `idle.lock` are seconds since user idle began.
8. `version: 1` is required.

The bar's sections run along it in the order `left`, `centerBegin`, `center`, `centerEnd`, `right`. `center` is a box in the middle of the bar whose widgets are centered as one group; `centerBegin` and `centerEnd` hang off its two edges and move out as it grows. An empty box takes no room, so the two meet in the middle of the bar. While a widget is dragged, the other widgets make room for it where it would land, and it gives up its own room unless it would land back there; the box shows as an outline, or a line across the bar when empty, that it can be dropped into or beside, and grows to take in a widget that would land in it. A drop within the bar's thickness of an empty box's middle lands in it. The tray's drawer, which opens while a widget is dragged, holds the tray section the same way: it shows as an outline, or a line when empty, and a drop over it, or within half the bar's thickness of it, lands in it. A layout written from elsewhere during a drag (`omarchy bar move`, a hand edit) that moves widgets about makes the drag let go, and the layout stays as written.

`config/omarchy/shell.json` describes the fresh-install state. When no
user `shell.json` exists, defaults are used verbatim. Once the user
customizes, `shell.json` is canonical — there is no deep-merge.

A theme can set keys of `bar`, `dock`, `desktop`, `notifications`, `osd` and `lock`, which the shell lays over
the user's without writing them to `shell.json`. Changes to those keys are kept
per theme in `~/.local/state/omarchy/theme-layout-edits.json`. See
[theming](theming.md#bar-dock-and-desktop).

`shell.json` is shell configuration; theme tokens live in `shell.toml`
(next section). Both are current — they answer different questions. A
machine-level `~/.config/omarchy/shell.toml` is watched live by the
shell and its keys win over the active theme's `shell.toml`, so
overrides like `omarchy display text size` survive theme switches.

## Theme tokens

Shell and plugin QML must qualify the palette singleton because Qt 6.12 introduces its own `Color` type. Import `qs.Commons` with an alias and use `Commons.Color` for palette properties and signal connections:

```qml
import QtQuick
import qs.Commons
import qs.Commons as Commons

Rectangle {
  color: Commons.Color.background
}
```

The unqualified import can remain for `Style`, `Util`, and `Border`. Existing third-party plugins that use bare `Color` must make the same change; fixing the host shell does not change a plugin's import scope.

See [`theming.md`](theming.md) for the full theme/template workflow,
including generated `*.tpl` files, gradient helpers, and shell border syntax.

Themes ship colors in `themes/<name>/colors.toml` and surface roles +
sizing in `themes/<name>/shell.toml`. Defaults are generated from
`default/themed/shell.toml.tpl`; a theme may also drop a hand-written
`shell.toml` next to its `colors.toml` to replace the generated file,
or override a single section with `shell.<section>.toml`, merged in by
`omarchy-theme-set-templates` (see [`theming.md`](theming.md)).

`colors.toml` uses `foreground` and `background` for the foundational
text/background palette, exposed to QML as `Commons.Color.foreground` and
`Commons.Color.background`.

The shell exposes these tokens to QML via three singletons in
`qs.Commons`:

- `Color` — palette (`foreground`, `background`, `accent`, `urgent`)
  and per-surface roles (`Commons.Color.bar.*`, `Commons.Color.popups.*`,
  `Commons.Color.tooltip.*`, `Commons.Color.notifications.*`, `Commons.Color.menu.*`,
  `Commons.Color.polkit.*`, `Commons.Color.lock.*`, `Commons.Color.imagePicker.*`). Clipboard
  and emojis share `Commons.Color.menu.*`; the `[launcher]` section is consumed
  by the launcher outside shell QML.
- `Style` — structural tokens (`cornerRadius`, `cornerRoundingPower`), shared interactive
  state tokens/helpers, spacing (`Style.spacing.*` / `Style.space(px)`),
  the type scale (`Style.font.*`), bar dimensions
  (`Style.bar.sizeHorizontal` / `Style.bar.sizeVertical`), and motion:
  `Style.duration(ms)`, which every animation length goes through and which returns 0 when `omarchy toggle animations` has turned Hyprland's animations off (`Style.reduceMotion`), and `Style.easeOut`, the strong ease-out curve (`cubic-bezier(0.23, 1, 0.32, 1)`) for movement and entrances, used as `easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut`. [`agents/skills/motion.md`](../agents/skills/motion.md) has the rules for using them.
- `Border` — border-spec helpers for QML surfaces. Use with
  `BorderSurface` from `qs.Ui` when a border should honor shell theme
  gradients or per-side widths. `Commons.Color.<section>.border` is only the
  flat-color fallback for code that cannot render a real border. `fillGradient` on `BorderSurface` and `CornerRectangle` draws a gradient fill such as `Commons.Color.menu.backgroundGradient` in place of `color`; it is null when the theme sets a solid color.

### Corner geometry

`Style.cornerRadius` and `Style.cornerRoundingPower` mirror Hyprland's `decoration:rounding` and `decoration:rounding_power` through the existing style refresh lifecycle. Power 1 gives chamfered corners, power 2 gives circular corners, and higher powers give progressively squarer superellipse corners. Like Hyprland, the effective corner radius is `rounding * rounding_power / 2`, and finite powers outside 1–10 are clamped. Missing or invalid power readings preserve the previous value, initially 2.

Use `CornerRectangle` from `qs.Ui` for theme-shaped fills and simple uniform borders, or `BorderSurface` for shell border specs (including gradients and per-side widths). Both expose `color`, `radius`, and `roundingPower`; `CornerRectangle` also supports `border.color` and `border.width`. Set `radius: Style.cornerRadius` to follow the theme. Circular corners and zero-radius surfaces use native Qt rectangles internally; other powers share path geometry between fills and borders. These components do not add rounded clipping or change input regions.

Both components are `Item`s, not `Rectangle`s. Plugins using Rectangle-only properties such as `gradient`, `topLeftRadius`, `border.pixelAligned`, or `antialiasing` must keep a native `Rectangle` or adapt to the new surface API. Explicitly set `border.width` when using `border.color` on `CornerRectangle` (its default width is 0). A circular or pill-shaped `BorderSurface` must set `roundingPower: 2` to remain circular when the theme changes power.

Intentional circles and pills, such as avatars, slider knobs, and switch tracks, should remain native `Rectangle`s or explicitly set `roundingPower: 2` on a `BorderSurface`.

### Interactive states

`[controls]` standardizes reusable control chrome (buttons, dropdowns,
tab strips, etc.) around four states: `normal`, `hover-cursor`, `focus`,
and `selected`. State colors and border tokens accept palette roles
(`foreground`, `accent`, `urgent`, `background`) or hex strings; border
values may also be gradients. Fill alpha applies to the state color;
border alpha applies to the state's border token.

Surfaces like `[menu]`, `[launcher]`, and `[image-picker]` define
their own `selected-*` tokens and do **not** inherit from `[controls]`.
`[controls]` only governs the shared button/dropdown chrome.

| State | Color token | Fill alpha | Border token | Border width | Border alpha |
|-------|-------------|------------|--------------|--------------|--------------|
| Normal idle chrome | `normal-color` | `normal-fill-alpha` | `normal-border` | `normal-border-width` | `normal-border-alpha` |
| Hover / keyboard cursor | `hover-cursor-color` | `hover-cursor-fill-alpha` | `hover-cursor-border` | `hover-cursor-border-width` | `hover-cursor-border-alpha` |
| Qt activeFocus | `focus-color` | `focus-fill-alpha` | `focus-border` | `focus-border-width` | `focus-border-alpha` |
| Persistent selected/current | `selected-color` | `selected-fill-alpha` | `selected-border` | `selected-border-width` | `selected-border-alpha` |

The template ships `focus-*` adjacent to `hover-cursor-*` with the same
values so mouse hover, keyboard cursor, and tab focus read identically.
Themes that want focus to stand out override the `focus-*` keys.

Border widths are the theme-level on/off switches for state borders; set
a width to `0` to keep the fill while removing that state border. The
default keeps selected borders off globally (`selected-border-width =
0`); explicitly bordered controls keep their normal border when selected.

```toml
[controls]
# Accent-tinted cursor/focus, foreground-tinted selected state.
hover-cursor-color = "accent"
focus-color        = "accent"
selected-color     = "foreground"
focus-border       = "rgba(33ccffee) rgba(00ff99ee) 45deg"

# Keep selected fills but remove selected-state borders.
selected-border-width = 0
```

Momentary fills use `pressed-fill-alpha` for button press feedback and
`selection-fill-alpha` for text selection. Themes may also provide
`pressed-color` or `selection-color`; they fall back to hover-cursor and
foreground respectively.

The section was previously named `[style]`. Hand-written theme
`shell.toml` files using the old name still apply — the parser accepts
both `[controls]` and `[style]`.

### Spacing

`[spacing] scale` multiplies the shell's shared margins, gaps, padding,
control sizes, and panel dimensions. The default is `1.0`; values above
`1.0` create more breathing room while values below `1.0` make controls
dense. By default `scale-with-font = true`, so increasing `[font]
base-size` also scales buttons, popup widths, row heights, and panel
padding proportionally.

```toml
[spacing]
scale = 1.15
scale-with-font = true  # grow controls and panels with [font] base-size
```

QML components should prefer semantic tokens where possible:

| Token | Default use |
|-------|-------------|
| `Style.spacing.controlPaddingX` / `controlPaddingY` | Button and tooltip padding |
| `Style.spacing.inputPaddingY` | Text-field vertical padding |
| `Style.spacing.controlHeight` / `popupRowHeight` | Dropdown and number-field row heights |
| `Style.spacing.dropdownWidth` / `searchableDropdownWidth` / `numberFieldWidth` | Default field widths |
| `Style.spacing.searchablePopupMinHeight` | Minimum searchable dropdown popup height |
| `Style.spacing.controlGap` | Gap between icon and label inside controls |
| `Style.spacing.labelGap` | Label-to-control and compact list gaps |
| `Style.spacing.rowGap` / `rowPaddingX` | Form rows and list row content |
| `Style.spacing.panelGap` / `panelPadding` | Panel section spacing and interior padding |
| `Style.spacing.popupPadding` | Popout interior padding |

Popout placement deliberately follows Hyprland's `general:gaps_out`
(`Style.gapsOut`) so panels align with tiled windows. Use a theme's
`hyprland.lua` to change that outer alignment; `[spacing]` controls the
interior breathing room.

For one-off proportional constants, use `Style.space(px)` to preserve the
old default at scale `1.0` and `base-size = 12` while still responding to
the theme scale and font scale. Use `Style.spaceReal(px)` only for
fractional geometry that should not be rounded, such as bar widget text
margins. Themes can override any semantic token directly in `[spacing]`,
e.g.:

```toml
[spacing]
scale = 1.0
panel-padding = 22
row-gap = 10
```

### Typography

`[font] base-size` is the rem root for the scale. Every
`Style.font.<token>` derives from it via a fixed multiplier, so
bumping `base-size` rescales the whole shell proportionally:

| Token                 | Multiplier | Default |
|-----------------------|------------|---------|
| `Style.font.caption`      | 0.833 | 10 |
| `Style.font.bodySmall`    | 0.917 | 11 |
| `Style.font.body`         | 1.0   | 12 |
| `Style.font.subtitle`     | 1.083 | 13 |
| `Style.font.title`        | 1.167 | 14 |
| `Style.font.heading`      | 1.333 | 16 |
| `Style.font.display`      | 2.0   | 24 |
| `Style.font.displayLarge` | 2.333 | 28 |
| `Style.font.iconSmall`    | bodySmall | 11 |
| `Style.font.icon`         | title     | 14 |
| `Style.font.iconLarge`    | 1.5       | 18 |

A theme can either scale everything by tweaking `base-size`:

```toml
[font]
base-size = 13   # roomier
```

…or pin individual tokens for stylistic emphasis without affecting
the rest of the scale:

```toml
[font]
base-size = 12
heading       = 20
display-large = 36
```

Recognized override keys: `family`, `file`, `base-size`, `caption`, `body-small`,
`body`, `subtitle`, `title`, `heading`, `display`, `display-large`,
`icon-small`, `icon`, `icon-large`.

`base-size` has no upper clamp; the shell only floors it at **1px** to
avoid nonsensical zero/negative sizes. Per-token overrides aren't clamped
either. The shell font family is the fontconfig `monospace` alias, which the
user sets with `omarchy font set <name>`, unless the theme names another
with `family`, and `file` for one [in its `fonts/`
folder](theming.md#a-themes-own-icons-screensaver-and-fonts).

### Bar size

`[bar] size-horizontal` / `size-vertical` set the cross-axis dimension
of top/bottom and left/right bars respectively, measured at the default
12px font base. By default `scale-with-font = true`, so increasing
`[font] base-size` also increases the bar's cross-axis size:

```toml
[bar]
scale-with-font = true
size-horizontal = 26   # top/bottom bar height at base-size 12
size-vertical   = 28   # left/right bar width at base-size 12
icon-slot       = 27   # length of one icon slot along the bar
icon-canvas     = 16   # the square an icon is drawn in
icon-size       = 12   # the icon itself, at most icon-canvas
icon-font       = 13   # font size of an icon button's glyph and label; the glyph still fits icon-size
status-slot     = 21   # length of a status indicator slot along the bar
```

Set `scale-with-font = false` to keep those bar sizes as fixed pixels.

A panel with a camera cutout (a notch) at its top keeps a top bar out of it: the bar is never shorter than the cutout, and its center sections split around it: `centerBegin` ends at the notch's left edge, and the center box and `centerEnd` start at its right edge. Moving a widget between those sections moves it across the notch, so the default layout puts the indicators left of it and the clock right of it. If space runs out, the bar hides only the center sections that no longer fit, keeping the clock box ahead of `centerEnd`. They return automatically when space opens up. Where the cutout's width isn't known, the three center sections sit beside the right one instead. Omarchy knows no panel's cutout itself; the platform's own package describes them in `/usr/share/omarchy-platform/display-cutouts.json`, a fixed path no environment variable moves (see [file-layout.md](file-layout.md#platform-root)):

```json
{ "panels": [ { "connector": "eDP", "width": 3024, "height": 1964, "top": 64, "cutoutWidth": 370 } ] }
```

A panel matches a screen whose connector name starts with `connector` and whose mode, as `hyprctl monitors` reports it, is `width` x `height` physical pixels, at any scale; `top` is the physical rows the cutout covers, and the optional `cutoutWidth` the physical columns, centered on the panel. On such a panel, `[bar] notch-height` and `[bar] notch-width` (logical pixels, not scaled with the font) set the floor and the width by hand. The bar reads the file when the shell starts and whenever it changes; a file installed where its directory didn't exist yet (the platform root itself, on a first install) is read at the next shell start.

Until Hyprland reports a screen's mode, a top bar there waits to appear if a description names the screen's connector, unless the logical size times Qt's whole-number scale already matches a panel. It then appears at its floor rather than growing once windows are laid out, and never guesses a floor for a panel nothing describes. After two seconds without a mode it appears without a floor. Notifications clear the bar as thick as it is on their screen. A plugin's `shell.bar` gives the same through `barSizeFor(screenName)` and the `barSizes` map (screen name to thickness); its `barSize` stays the configured size, which the widgets are drawn at.

### Floating bar

A floating bar sits off the screen edge instead of flush against it. It is off unless you turn it on, so a stock bar is unchanged.

Turn it on with `"floating": true` under `bar` in `shell.json` (`omarchy bar floating true`, or right-click empty bar space), or let a theme do it with a `[bar] margin` on an edge the bar touches. `bar.floating: false` keeps the bar flush whatever the theme says.

```toml
[bar]
margin = 10   # gap between the bar and the screen edges it touches
radius = 12   # corner rounding of the bar background
```

`margin` accepts the same CSS-style list as the border widths, `N`, `"Y X"`, `"T X B"` or `"T R B L"`, so the gap can differ per edge. It applies to the edge the bar is anchored to and the two it spans:

```toml
[bar]
margin = "4 8"   # 4 above and below, 8 left and right
```

Without a theme margin a floating bar floats inside the space a flush bar already reserves. It sits half of Hyprland's `general:gaps_out` from the screen edge, so the gap between the bar and the screen edge matches the gap between the bar and the windows. Its ends sit the full `gaps_out` in from the screen sides, in line with the windows. The windows stay where they are when floating is switched on or off. `radius` applies only while the bar floats; a flush bar stays square. Unset, it follows Hyprland's `decoration:rounding`, and it never rounds past half the bar's thickness.

Theme values follow `scale-with-font` like the sizes above; the Hyprland-derived defaults do not. A theme margin is reserved along with the bar, so tiled and maximized windows stop clear of it and keep `gaps_out` between them and the bar. Auto-hide parks the bar fully off screen, margin included. On a panel with a camera cutout, a theme top margin counts toward clearing it: the bar's floor shrinks by the margin, and a margin that clears the cutout leaves the center sections in the middle. A bar floating in the gap keeps a flush bar's floor, so the windows still stay put.

### Bar pills

Pills give bar widgets their own background, so the bar background can be dropped (`"background": "none"`) and the widgets still sit on something. They are off unless you turn them on, so a stock bar is unchanged.

Turn them on with `"pills": "section"` under `bar` in `shell.json` (`omarchy bar pills section`, or right-click empty bar space), or let a theme set a default with `[bar] pills`. `shell.json` wins.

| Mode | Effect |
|---|---|
| `off` | no pills |
| `section` | one pill per run of neighboring widgets. A spacer ends the run, even at `"size": 0`, and so does a change of `"group"` value between neighbors |
| `widget` | one pill per widget |

These `[bar]` keys shape the pills. All are optional.

| Key | Default | Effect |
|---|---|---|
| `pill` | see below | fill color |
| `pill-alpha` | `background-alpha` | fill opacity, 0 to 1, used with `pill` or on a clear bar; a glassy bar caps it at 0.35 |
| `pill-text` | picked | widget text while pills are on, `"pill": false` widgets included. Unset, the shell picks `text` or the theme background, whichever contrasts more with the pill, composited over the wallpaper when the pill is translucent on a clear bar. On a glassy bar it is `text`, as on the glassy bar itself |
| `pill-border`, `pill-border-alpha` | none | a 1 px outline; shown when its alpha is above 0, also on a transparent fill |
| `pill-radius` | Hyprland `decoration:rounding` | corner radius; 0 is square; capped at half the pill's thickness |
| `pill-inset` | 2 | gap between a pill and the bar's edges and ends |
| `pill-padding` | 4 | space inside a pill at its ends |
| `pill-gap` | 6 | space between neighboring pills |

Unset, `pill` depends on the bar background. On a clear bar (`"background": "none"`) the pill is the bar `background` at `background-alpha`, so the bar color stays behind the widgets. On an opaque bar that color would not show, so the pill is `text` at 10% over the bar, a raised tone that works for dark and light themes. On a glassy bar the strip is not drawn and the pills take its glass: the pill color at no more than 35% opacity, and Omarchy's blur behind the bar falls on the pills alone. A theme that sets `pill` gets that color in every state. The sizes scale with the font like the bar sizes above; a `pill-radius`, `pill-inset`, `pill-padding` or `pill-gap` of 0 stays 0.

## Custom bar modules

If a full plugin is overkill, declare a one-off module inline in
`bar.layout.<section>`:

```json
{ "id": "vpn", "type": "command", "exec": "~/.config/omarchy/bar/scripts/vpn-status",
  "interval": 5, "tooltip": "VPN", "onClick": "nm-connection-editor" }
```

Output is plain text or Waybar-style JSON (`{ "text": ..., "tooltip": ..., "class": ... }`).

For a custom QML widget:

```json
{ "id": "gpu", "type": "qml" }
```

Then `~/.config/omarchy/bar/modules/gpu.qml` (or set `source` to point elsewhere). The module is an `Item` and receives `bar`, `moduleName`, `settings` properties. `bar` exposes `foreground` / `background` / `barForeground` (the text color to draw on the bar; it follows the clear-bar sampler and pills) / `pillsOn` / `urgent` / `fontFamily` / `position` / `vertical` / `barSize` / `barMargins` (the gap between a floating bar and the screen edges; only the edge it is anchored to and the two it spans apply), plus `run(cmd)`, `showTooltip(t, s)` / `hideTooltip(t)`, `requestPopout(o)` / `releasePopout(o)`. To shell-quote arguments for `run`, use `Util.shellQuote(v)` from `qs.Commons`.

A module that declares `property string fixedEdge` also receives the edge of itself that stays put when it grows, set by how its section is anchored. Widgets that extend `BarWidget` from `qs.Ui` declare it already.

- `"start"` (left, or top on a vertical bar): the left section and `centerEnd`, and the last widget in the center box when it holds more than one, which grows away from the middle as `centerEnd`'s do, and the whole center box where it starts at a display notch's right edge
- `"end"`: the right section and `centerBegin`, the first widget in the center box when it holds more than one, and all three center sections where a display notch of unknown width has moved them beside the right one
- `"center"`: the rest of the center box, and a widget alone in it, which grow both ways

Widgets in the tray section grow from the edge the tray keeps its pinned icons against, beside which its drawer opens the section: `"start"` where the tray's own edge is `"start"`, and `"end"` otherwise.

Put content that grows, such as a drawer or a peek, on the side away from that edge so whatever is already showing keeps its place under the pointer.

A widget keeps running when it moves to another section, whether dragged or moved by a config write: each bar surface keeps one instance per layout entry and hands it to the section that shows it. A drag moves the very instance dragged; a config written elsewhere says nothing of which of two identical entries moved, so those two may trade instances. Its `fixedEdge` and `settings` change in place, so bind to them rather than reading them once. A widget is built again only when it is added to the layout, when its component changes (its plugin is reloaded or swapped), when the bar turns between horizontal and vertical, and, for a custom module, when its entry changes.
