# The Omarchy menu

The menu is the `omarchy.menu` plugin of the Quickshell desktop, with its
content defined as data in `default/omarchy/omarchy-menu.jsonc` (read at
runtime from `$OMARCHY_PATH`) and overlaid by the user's
`~/.config/omarchy/extensions/omarchy-menu.jsonc`. The shell parses both files
at startup and watches them for changes, so the keybind → IPC → visible path
never shells out to parse anything, and edits to either file take effect
without restarting the shell. Rendering and behavior live in
`shell/plugins/menu/Menu.qml`; the pure logic lives in
`shell/plugins/menu/MenuModel.js`, which is plain JavaScript that Node can
also load — the shell tests in `test/shell.d/menu-test.sh` and
`menu-guards-test.sh` exercise it directly.

JSONC here means JSON plus comments and trailing commas, stripped by the
parser rather than a real JSONC grammar: only whole-line `//` comments are
removed, so an inline trailing comment breaks the parse. A file that fails to
parse contributes no entries — a broken user extension silently drops every
user entry while the shipped menu keeps working.

## Entry schema

Entries are object keys. The dotted id is the tree: `trigger.share.file` is a
child of `trigger.share`, and an id with no dot sits on the root menu. There
is no separate parent field to keep in sync — where an entry appears follows
from what it is called (an explicit `parent` is accepted but nothing shipped
uses one).

Kind is inferred rather than declared: an entry with `action` is an action,
one with `target` is a link to another submenu, and anything else is a
submenu. The fields:

| Field | Meaning |
|---|---|
| `icon` | Glyph in the icon column (usually Nerd Font) |
| `iconFont` | Font family for the glyph when it differs from the menu font — how the private `omarchy` font's brand glyphs render |
| `label` | Visible row title; defaults to the id |
| `title` | Header text when the submenu is open; defaults to `label`. Lets a row read "Browser" under Defaults while the open menu says "Default Browser" |
| `action` | Shell command to run, detached, when selected |
| `target` | Existing submenu id to open; makes the row a link |
| `provider` | Runtime row source for this submenu (see Providers) |
| `aliases` | Alternate `omarchy menu summon <name>` routes; also searchable |
| `searchTerms` | Extra words that find the entry in search without becoming routes, so `claude desktop` still finds the row labeled "Claude" under Desktop. Use it for the everyday word a person would type instead of the label: `ocr` for Capture > Text |
| `description` | Subtitle shown while searching, and extra search text matched by whole word |
| `important` | `true` ranks the entry above others that match a search equally well, so `omar` finds Update > Omarchy before Learn > Omarchy. A better match still wins |
| `localSearch` | `true` keeps the entry out of search results unless you are searching inside its own parent submenu — for generic labels like On, Off, and Auto. Naming its path (`loops off`) finds it from anywhere |
| `belowList` | `true` puts the entry after the rows its submenu's provider lists, so Screensaver opens on your screensavers with Install below them. Without it the entry comes first, as Restore This Snapshot does |
| `when` / `checked` / `disabled` | Shell conditions (see Guards) |
| `alt` | Id of another action entry that stands in for this row while Alt is held |
| `ctrl` | Id of another action entry that stands in for this row while Ctrl is held |

Do not add `aliases` to new entries. They are reserved for established
alternate names users already type (`power-menu`, `settings`), kept for
compatibility — see `AGENTS.md`. Search does not need them: labels, the last
id segment, and descriptions are all searchable.

## Search by path

Search terms can come in any order. Each must match the row itself or start a word in the name or title of a submenu above it. At least one must match the row's label, title, last id segment, alias, search terms or a whole word in its description. A title match that also starts a word in a parent label counts only toward the path.

For example, `dock` finds Dock without listing Position just because its title is Dock Position. In Danish, `dockplacering` finds Position by its title. A path can also reach an action directly, as in `install steam` or `loops off`. A plural finds the singular, so `fonts` finds Font.

An app named exactly what was typed comes first, then a submenu of that name in the top two levels, then an app with the word in its name, then everything else: `browser` is the Browser app, `theme` is Appearance > Theme before Theme Studio.

Rows in Remove's submenus stay out of a search until it names Remove or is made inside the Remove menu, while the rows right under Remove (its categories, Factory Reset) are found as usual: `steam` offers the app, or Install > Gaming > Steam before it is installed, while `remove steam` or `uninstall steam` offers the removal.

Labels can therefore stay short: name what the parent doesn't already say. Theme > Choose and Theme > Install, not Theme > Choose Theme.

## Alt variants

An action row can name another entry with `alt:` to stand in for it while Alt is held, and with `ctrl:` while Ctrl is held: System > Reboot carries `"alt":"system.firmware"` and `"ctrl":"system.tiny"`, so holding Alt turns it into Reboot to BIOS and holding Ctrl into Reboot into Tiny, and Enter or a click with the modifier runs that instead. Alt wins when both are held. The stand-in is an ordinary entry with its own label, icon, guards, and translation, so it stays searchable and routable (`omarchy menu summon system.firmware`); it is only left out of its submenu's list, where it would duplicate the row it replaces. When its `when:` fails or its `disabled:` succeeds, the row stays as it is, and a reference to a submenu or a missing id is ignored rather than hiding anything. `altVariant` and `altVariantIds` in `MenuModel.js` hold the logic; `Menu.qml` tracks Alt and Ctrl from the key events it already receives, so a modifier held down before the menu opened only counts once another key or a click reports it.

## Load and merge

`mergeMenuSources` overlays user entries on the defaults per key: reusing a
shipped id replaces only the fields you declare, so an extension can retitle
or re-icon a row without re-declaring its action, and an overridden entry
keeps its original position in the list. New ids append. A `root` entry is
injected if neither file declares one.

The sample extension at `config/omarchy/extensions/omarchy-menu.jsonc`
(refreshed into `~/.config/`) documents the format in its header and ships
only comments, so the default state adds nothing.

## Guards

`when`, `checked`, and `disabled` are bash conditions. The shell never
evaluates them on the open path: all guards in the menu are batched into a
single bash process per (re)load and per open, reporting `<id>:<w|c|d>:<0|1>`
lines. The menu opens immediately on the previous evaluation's answers, so
the batch's runtime is exactly how long a row can contradict the state it
describes — which is why the batch works hard to be fast:

- Package and command presence (`omarchy-pkg-present` and friends) are
  answered in-process from one `pacman -Q` snapshot instead of a fork per
  row. The snapshot resolves provides too, so gvim answers for vim. It is
  stored in `$XDG_RUNTIME_DIR/omarchy-menu-packages`, stamped with the
  pacman local database directory (under `pacman-conf DBPath`), and rebuilt by the first batch after any
  install, removal, or upgrade moves that stamp; a build that overlapped a
  transaction (`db.lck`) or whose queries failed is used once and never
  stored.
- Commands that several rows read a value from — every Defaults > Browser row
  compares against `$(omarchy-default-browser)` — run once, with the captured
  answer substituted into each expression. The reader list is
  `GUARD_READERS` in `MenuModel.js`; a new `$(omarchy-...)` reader used by
  more than one row must be added there, and `menu-guards-test.sh` fails the
  build if it is not. The readers all start at once, before the package
  snapshot is built.
- The guards themselves are dealt into eight background subshells that run
  side by side, so the batch takes about as long as its slowest probe rather
  than the sum of them. Result lines therefore arrive in any order, and a
  guard must not depend on anything another guard set.

The three guards differ in what failure means:

- `when` hides the row when it fails. A submenu whose visible descendants
  are all hidden disappears with them (provider-backed submenus stay, since
  their rows load on demand).
- `checked` appends ✓ when it succeeds — the "this is the current choice"
  marker on defaults, DNS, channel rows.
- `disabled` keeps the row listed but dims it, marks it ✓, and makes it
  unselectable: cursor, pointer, and Enter all step over it, and search omits
  it. The Install submenus use it so software already on the machine reads as
  installed rather than vanishing from the list it was installed from — the
  list stays a catalog of what Omarchy can install. Since a dimmed row means
  "you already have this", it earns the same ✓ as `checked` does elsewhere.

Install rows should therefore carry `disabled:` with the presence check, not
`when:`; Remove rows are the opposite, hiding via `when:` what is not there
to remove. `menu-test.sh` enforces the Install side of this convention.

## Providers

A submenu with `provider: "name"` gets its rows at runtime instead of from
JSONC. The names are defined by the shell, not the menu file — an extension
can point a submenu at an existing provider but cannot declare a new one:

- `apps` is QML-native: rows come from the shared AppLibrary (desktop
  entries), carrying image icons, launch feedback, and uninstall support like
  the launcher. App rows are searchable by their desktop Keywords but never
  routable, so an installed app cannot capture a menu route (htop ships
  `Keywords=system;...`, and SUPER+ESCAPE must still open the system menu).
- `fonts`, `power-profiles`, `kernels`, `languages`, `screensavers`, and `users` are bash one-liners in the `providers` map in
  `Menu.qml`. The contract is one tab-delimited line per row:
  `label\tvalue\tcurrent`, with an optional fourth field that becomes a search-only
  term for the row (the languages provider passes each language's English name, so
  searching "danish" finds the row labeled "Dansk", without making "danish" a routable command). The row whose value equals `current` gets the ✓
  icon, and selection runs the spec's `actionFor(value)`. Row ids are
  `<menuId>.<slugify(value)>`, with a `-` appended on collision so two values
  that slugify alike cannot silently drop a row.

A provider marked `volatile` re-runs every time its submenu is entered — a
font installed since the shell started shows up without a restart — but not
on search keystrokes, which would restart the same enumeration per key.

`swapProviderRows` in `MenuModel.js` merges the results: rows carry the id of
the submenu that produced them, so a provider that runs again drops its
previous batch without disturbing static children declared in JSONC. Those come
before the provider's rows, or after them with `belowList`. Both it
and the app merge return fresh item maps for the caller to assign in one go —
writing into a map held by a QML `var` property occasionally loses the write,
which used to duplicate launcher rows. Never mutate `root.items` in place.

Adding a provider means adding an entry to the `providers` map in `Menu.qml`
(script, icon, `actionFor`, optionally `volatile`) and pointing a submenu at
it with `provider:`.

## Instant answers

Typing a calculation into the menu's search line ("8 + 3", "8 plus 3 * 2", "15% of 80", "sqrt(2)") shows the answer in a small card just above the menu. The rows below filter exactly as before. Tab or Ctrl+Enter copies the answer and closes the menu (or runs a provider's action, below); Enter still opens the selected row, and uses the answer only when no row matched. Arithmetic is the only answer the menu ships, in `shell/plugins/menu/Answers.js`, plain JavaScript that Node can test; everything else (unit conversion, dates, time zones, a homelab's status) comes from answer providers. The card stays hidden for anything that isn't a whole question, so ordinary searches ("firefox", "8", "4k themes") never show it.

### Answer providers

Not to be confused with the row providers above: an answer provider fills the answer card, not a submenu. Any plugin can add answers. Declare an `answers` entry point:

```json
{
  "schemaVersion": 1,
  "id": "example.dice-answers",
  "name": "Dice answers",
  "version": "1.0.0",
  "kinds": ["answers"],
  "entryPoints": { "answers": "Answers.qml" }
}
```

The entry point is a QML object with an `answer(query)` function and, optionally, `pending(query)`:

```qml
import QtQuick

QtObject {
  // Return null when the query isn't yours, or
  // { text, detail (optional), copy (optional, defaults to text), ... }.
  // The optional fields are listed below the example.
  function answer(query) {
    var m = /^roll (\d{0,2})d(\d{1,3})$/i.exec(query)
    if (!m) return null
    var count = Math.max(1, Number(m[1] || 1)), sides = Number(m[2]), rolls = []
    for (var i = 0; i < count; i++) rolls.push(1 + Math.floor(Math.random() * sides))
    return { text: String(rolls.reduce(function(a, b) { return a + b }, 0)), detail: rolls.join(" + ") }
  }

  // Optional: true, or a short placeholder string, while a question is still
  // being typed, so the card doesn't pop in only at the last keystroke. The
  // query arrives as typed, trailing space included: "roll" is a word being
  // searched, "roll " a question starting.
  function pending(query) {
    return /^roll \d{0,2}d?$/i.test(query) ? "Dice, like 2d6" : null
  }
}
```

Optional fields of an answer:

| Field | Meaning |
|---|---|
| `detail` | The smaller line above the answer |
| `copy` | What Tab copies, when it differs from `text` (unformatted, untranslated) |
| `swatch` | A `#rgb` or `#rrggbb` color drawn beside the answer |
| `live` | `true` re-asks the provider at the top of each minute while the answer is shown, for a clock or a countdown |
| `action` | An argv array, run without a shell instead of copying: `["omarchy-launch-browser", url]`. The hint reads "Tab to run". Anything but an array of strings is dropped, and the answer is copied instead |
| `fallback` | `true` shows the answer only when no menu row matched, no provider has a regular answer, and nothing is still being typed toward one (a pending calculation or a provider's `pending()`) |

A provider can also define `menuOpened()` and `menuClosed()`, called as the menu shows and hides, including when a summon switches it to or from a picker (`omarchy-menu-select`, the keybindings list), which doesn't count as the menu, to start and stop its own work: fetching something it answers from, or a timer.

A web search for anything the menu doesn't know, as a fallback with an action:

```qml
import QtQuick

QtObject {
  function answer(query) {
    return {
      text: "Search the web for \u201c" + query + "\u201d",
      action: ["omarchy-launch-browser", "https://duckduckgo.com/?q=" + encodeURIComponent(query)],
      fallback: true
    }
  }
}
```

Rules:

- Built-in answers come first; then enabled providers in plugin-id order. The first non-null answer wins, except that a `fallback` answer waits until every provider has been asked.
- Both functions run on every keystroke, so they must be synchronous and quick. Anything slow or networked belongs in a service the provider reads from, not in `answer()`.
- Providers are created without a parent and receive only the query string, no shell objects.
- A provider that throws is skipped (and logged once); a result without a non-empty string `text` is ignored. Text is limited to 200 characters, and a `swatch` that isn't a hex color is dropped.
- An answer is re-asked when the query changes, or each minute while a `live: true` answer is shown. A provider that reads its own QML properties in `answer()` (offsets it fetched, a cache it refreshed) is re-asked when they change too, since the card is a binding.
- The menu checks for providers each time it opens, so a plugin enabled or disabled since shows up (or goes) on the next open. Cloned menus get the same providers through `shell.answerProviderEntries()`.

## Driving the menu from the CLI

`bin/omarchy-menu` is a thin wrapper over the standard plugin IPC surface:

```bash
omarchy menu                    # toggle the root menu
omarchy menu toggle system      # open at a route, or close if already open
omarchy menu summon appearance.theme # always open (no close-if-visible)
omarchy menu close
omarchy menu refresh            # re-parse the JSONC files
omarchy menu ping
```

A route is an item id or a declared alias, case-insensitive, with
underscores normalized to dashes. An exact id beats any alias; empty input,
`go`, and `menu` mean root; an unknown string falls through as a literal id
so a misspelling still attempts to open that id. Summoning a route that
resolves to an action — an alias for a leaf, like `screenrecord-stop` — runs
the action directly instead of opening an action with no children, and a
link is followed to its target. The default Hyprland bindings in
`default/hypr/bindings/utilities.lua` all go through this surface
(SUPER+SPACE toggles root, SUPER+ESCAPE the system menu, and so on).

## Select and input modes

The same plugin doubles as the system's dmenu. `omarchy-menu-select` and
`omarchy-menu-input` summon it with a `mode: select` or `mode: input`
payload, then block on a tempfile handshake: the shell writes the selection
to `selectionFile` and touches `doneFile`, and cancellation (empty
selection) exits 1. A select option is `label`, `glyph\tlabel`, or
`glyph\tlabel\tsubtext` — the glyph shows but never returns, the subtext
renders under the label, filters with it, and comes back as
`label\tsubtext` so callers with same-named rows get a stable key. This is
how the pickers behind menu actions (`omarchy-menu-plugin`,
`omarchy-menu-timezone`, ...) present lists without owning any UI.


Pass `-- --multiple` to `omarchy-menu-select` for a multi-select request. Repeat `--selected <value>` to preselect returned values (labels plus any subtext, without icons). Clicking or pressing Enter toggles an option without closing the menu; Apply returns a JSON array in option order, including `[]` when all choices are deselected. Cancellation still exits 1. Selections survive filtering.

With `--on-change <JSON command array>`, each toggle runs that command with the proposed selection JSON appended as its final argument, and no Apply row is shown. The checkbox changes only after the command succeeds; a failed command retains the previous selection. Changes persist when the menu closes. The typing selectors use this mode.

For immediate multi-select requests, `--change-key <key>` identifies the setting being changed across picker openings. The menu keeps queued selections for that key when reopened, so a new toggle cannot discard a change still being saved. Without a key, the command array identifies the setting.
