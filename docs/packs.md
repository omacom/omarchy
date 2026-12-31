# Community Packs (Draft Experiment)

This is a test prototype to explore how community packs can work in Omarchy. Nothing here is decided.

A community pack is a folder or git repository under `~/.config/omarchy/packs/<id>/` with a `pack.toml` manifest. One pack bundles visual assets from the `theme.toml` system together with shell plugins, screensavers, hooks, and external app packs such as Kaiju terminal plugins under `~/.config/kaiju/plugins/<id>/`.

## How a pack fans out

```mermaid
flowchart LR
  Pack["~/.config/omarchy/packs/<id>/\npack.toml"]

  Pack -->|"theme/"| Theme["~/.config/omarchy/themes/<id>"]
  Pack -->|"icons/"| Icons["~/.config/omarchy/icons/<id>"]
  Pack -->|"cursors/"| Cursors["~/.config/omarchy/cursors/<id>"]
  Pack -->|"plugins/<pid>/"| Plugins["~/.config/omarchy/plugins/<pid>"]
  Pack -->|"screensavers/<name>/"| Screensavers["~/.config/omarchy/screensavers/<id>-<name>"]
  Pack -->|"templates/*.tpl"| Templates["~/.config/omarchy/themed/<file>.tpl"]
  Pack -->|"hooks/<event>.d/ (opt-in)"| Hooks["~/.config/omarchy/hooks/<event>.d/50-pack-<id>-<script>"]
  Pack -->|"apps/kaiju/"| Kaiju["~/.config/kaiju/plugins/<id>"]

  State["~/.local/state/omarchy/packs.json\nactivePack, previousTheme, links, enabledPlugins"] -.->|"tracks ownership"| Pack
```

## Pack switching and teardown

Switching from one active pack to another deactivates everything the first pack added before enabling the next pack. Deactivating all packs with `omarchy pack use --none` restores the user theme recorded before the first pack switch.

```mermaid
sequenceDiagram
  participant User
  participant CLI as omarchy pack use
  participant State as packs.json
  participant FS as Managed symlinks
  participant Shell as omarchy-shell & theme

  User->>CLI: omarchy pack use pack-a --yes
  CLI->>CLI: Validate pack-a before any change
  CLI->>State: Record previousTheme (tokyo-night)
  CLI->>FS: Link theme, plugins, icons, kaiju
  CLI->>Shell: rescanPlugins + enable preset plugins + omarchy-theme-set pack-a
  CLI->>State: activePack = pack-a

  User->>CLI: omarchy pack use pack-b --yes
  CLI->>CLI: Validate pack-b before teardown
  CLI->>Shell: setPluginEnabled false for pack-a plugins
  CLI->>FS: Remove only symlinks pointing into packs/pack-a/
  CLI->>FS: Link pack-b components
  CLI->>Shell: rescanPlugins + enable pack-b plugins + omarchy-theme-set pack-b
  CLI->>State: activePack = pack-b (previousTheme stays tokyo-night)

  User->>CLI: omarchy pack use --none
  CLI->>Shell: setPluginEnabled false for pack-b plugins
  CLI->>FS: Remove pack-b symlinks
  CLI->>Shell: Restore tokyo-night via omarchy-theme-set
  CLI->>State: activePack = null
```

## Manifest (`pack.toml`)

```toml
schema_version = 1
id = "acme.retro-desk"
name = "Retro Desk"
version = "1.0.0"
author = "Acme"
description = "Bundled theme, bar widget, and Kaiju terminal pack"

[provides]
theme = "theme"
icons = "icons"
cursors = "cursors"
plugins = ["plugins/acme.ticker"]
screensavers = ["screensavers/grid"]
templates = "templates"
hooks = "hooks"

[provides.apps]
kaiju = "apps/kaiju"

[preset]
activate_theme = true
enable_plugins = ["acme.ticker"]
```

## Trust tiers

`omarchy-pack-validate` classifies every pack into one of two tiers:

- `data`: contains only `theme`, `icons`, `cursors`, `templates`, and shader or video `screensavers`. No executable code runs inside `omarchy-shell` or external apps.
- `code`: contains any shell `plugins`, QML `screensavers`, `hooks`, or `apps.kaiju` extensions. Commands list every executable component and require explicit confirmation or `--yes`. Hooks remain unlinked unless `--allow-hooks` is passed.

## Commands

```bash
omarchy pack validate ./my-pack [--json]
omarchy pack add <git-url> [--use | --enable] [--allow-hooks] [--yes]
omarchy pack list [--json]
omarchy pack use <pack-id> [--allow-hooks] [--yes]
omarchy pack use --none
omarchy pack enable <pack-id> [--apply] [--allow-hooks] [--yes]
omarchy pack disable <pack-id>
omarchy pack remove <pack-id> [--yes]
```

## What is unsafe in this draft

This prototype proves the CLI flow and teardown model, not a security sandbox. Review these risks before deciding whether to pursue this design:

1. **Unsandboxed shell plugins and QML screensavers.** Any QML plugin under `plugins/` runs inside the long-lived `omarchy-shell` process with the user's file and process access. Any `Screensaver.qml` runs arbitrary QML inside Quickshell.
2. **Arbitrary bash hooks.** Scripts under `hooks/*.d/` execute as the user on Omarchy lifecycle events. `--allow-hooks` keeps them opt-in, but once linked they have full shell privileges.
3. **Unvalidated third-party app packs such as Kaiju.** `omarchy-pack-validate` checks only that `apps/kaiju/` is a non-empty directory without symlinks. Omarchy does not parse or audit Kaiju extension code.
4. **Symlink provenance gap in `omarchy-theme-set`.** Today `omarchy-theme-set` treats a directory symlink under `~/.config/omarchy/themes/` as user-owned rather than cloned from git, which bypasses `installedThemeDenied`. This prototype compensates by refusing `*.lua`, terminal configs, and `vscode.json` inside `theme/` during `omarchy-pack-validate` when `.git` is present at the pack root. A real implementation must move discovery into `omarchy-theme-core` and `PluginRegistry.qml` so pack provenance travels directly from `~/.config/omarchy/packs/` without symlinks.
5. **Post-install modification and mutable git updates.** If a user pulls new commits directly inside `~/.config/omarchy/packs/<id>/` without re-running `omarchy-pack-validate`, new files in linked directories become visible immediately. Production needs a dedicated `omarchy pack update` command that clones to staging, diffs, and re-validates before replacing the pack.
6. **External app state left behind on disable.** Removing `~/.config/kaiju/plugins/<id>` detaches the plugin folder, but any settings or cache that Kaiju wrote to its own state directory remain owned by Kaiju.
