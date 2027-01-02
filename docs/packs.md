# Community Packs (Draft Experiment)

This is a test prototype to explore how community packs can work in Omarchy. Nothing here is decided.

A community pack is a folder or git repository under `~/.config/omarchy/packs/<id>/` with a `pack.toml` manifest. One pack bundles visual assets from the `theme.toml` system together with shell plugins, QML screensavers, hooks, templates, and external app packs such as Kaiju terminal plugins under `~/.config/kaiju/plugins/<id>/`.

## How a pack fans out

```mermaid
flowchart LR
  Pack["~/.config/omarchy/packs/<id>/\npack.toml"]

  Pack -->|"theme/ (symlink, untrusted when .git exists)"| Theme["~/.config/omarchy/themes/<id>"]
  Pack -->|"icons/ (symlink, untrusted when .git exists)"| Icons["~/.config/omarchy/icons/<id>"]
  Pack -->|"cursors/ (verified snapshot copy)"| Cursors["~/.config/omarchy/cursors/<id>"]
  Pack -->|"plugins/<pid>/ (symlink)"| Plugins["~/.config/omarchy/plugins/<pid>"]
  Pack -->|"screensavers/<name>/ (slugified symlink)"| Screensavers["~/.config/omarchy/screensavers/<slug>"]
  Pack -->|"templates/*.tpl (symlink)"| Templates["~/.config/omarchy/themed/<file>.tpl"]
  Pack -->|"hooks/<event>.d/ (opt-in symlink)"| Hooks["~/.config/omarchy/hooks/<event>.d/50-pack-<id>-<script>"]
  Pack -->|"apps/kaiju/ (symlink)"| Kaiju["~/.config/kaiju/plugins/<id>"]

  State["~/.local/state/omarchy/packs.json\nactivePack, previousTheme, links, enabledPlugins"] -.->|"locked ownership + digest tracking"| Pack
```

## Pack switching and teardown

Switching from one active pack to another validates and pre-flight checks the incoming pack first, deactivates everything the outgoing pack added, and rolls back if activation fails. Deactivating all packs with `omarchy pack use --none` restores the user theme folder recorded before the first pack switch.

```mermaid
sequenceDiagram
  participant User
  participant CLI as omarchy pack use
  participant State as packs.json (flock)
  participant FS as Managed links and copies
  participant Shell as omarchy-shell and theme

  User->>CLI: omarchy pack use pack-a --yes
  CLI->>CLI: Validate and pre-flight check pack-a
  CLI->>State: Save raw theme.name as previousTheme
  CLI->>FS: Create symlinks and verified cursor copy
  CLI->>Shell: rescanPlugins, wait until discovered, enable preset plugins, set theme
  CLI->>State: activePack = pack-a

  User->>CLI: omarchy pack use pack-b --yes
  CLI->>CLI: Validate and pre-flight check pack-b before teardown
  CLI->>Shell: Disable plugins enabled by pack-a
  CLI->>FS: Remove pack-a symlinks and matching cursor copy
  CLI->>FS: Install pack-b entries
  CLI->>Shell: rescanPlugins, wait until discovered, enable pack-b plugins, set theme
  CLI->>State: activePack = pack-b (previousTheme preserved)

  User->>CLI: omarchy pack use --none
  CLI->>Shell: Disable plugins enabled by pack-b
  CLI->>FS: Remove pack-b entries and reset active icons or cursors
  CLI->>Shell: Restore previousTheme
  CLI->>State: activePack = null, previousTheme = null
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

Standalone screensavers under `provides.screensavers` require `Screensaver.qml` and link under a dash-only slug such as `acme-retro-desk-grid` so `omarchy-screensaver-list` and `omarchy-screensaver-run` discover them. Shader and video data-only screensavers belong inside `theme/screensaver/`, where Omarchy runs them natively without QML.

## Trust tiers

`omarchy-pack-validate` classifies every pack into one of two tiers:

- `data`: contains only `theme`, `icons`, `cursors`, and non-overlapping `templates`. Cloned packs reject `*.lua`, terminal configs, `vscode.json`, and `[neovim]` or `[vscode]` in `theme.toml`. `cmd/omarchy-theme` also treats symlinks into cloned `~/.config/omarchy/packs/<id>/` folders as repo-installed so `omarchy-theme-set` enforces `--untrusted` and icon symlink checks at runtime.
- `code`: contains any shell `plugins`, QML `screensavers`, `hooks`, `apps.kaiju` extensions, built-in template overrides, or local non-git executable theme files. Commands list every flagged component and require confirmation or `--yes`. Hooks remain unlinked unless `--allow-hooks` is passed.

## Commands

```bash
omarchy pack validate ./my-pack [--json]
omarchy pack add <git-url> [--use | --enable] [--allow-hooks] [--yes]
omarchy pack list [--json]
omarchy pack use <pack-id> [--allow-hooks] [--yes]
omarchy pack use --none
omarchy pack enable <pack-id> [--apply] [--allow-hooks] [--check] [--yes]
omarchy pack disable <pack-id>
omarchy pack remove <pack-id> [--yes]
```

## What is unsafe in this draft

This prototype proves the CLI flow and teardown model, not a security sandbox. Review these risks before deciding whether to pursue this design:

1. **Unsandboxed shell plugins and QML screensavers.** Any QML plugin under `plugins/` runs inside the long-lived `omarchy-shell` process with the user's file and process access. Any `Screensaver.qml` runs arbitrary QML inside Quickshell.
2. **Arbitrary bash hooks.** Scripts under `hooks/*.d/` execute as the user on Omarchy lifecycle events. `--allow-hooks` keeps them opt-in, and once linked they hold full user privileges.
3. **Unvalidated third-party app packs such as Kaiju.** `omarchy-pack-validate` checks only that `apps/kaiju/` is a non-empty directory without symlinks. Omarchy does not parse or audit Kaiju extension code.
4. **Symlink architecture vs native multi-root discovery.** Even with `packCameFromARepo` in `cmd/omarchy-theme`, symlinking into `~/.config/omarchy/*` still exposes live checkout edits to `omarchy-shell`, hooks, templates, and Kaiju if someone runs `git pull` directly inside `~/.config/omarchy/packs/<id>/` without re-validating. A production design needs an `omarchy pack update` command that stages, diffs, and re-validates before replacing files, plus native multi-root discovery in `PluginRegistry.qml` and `omarchy-theme-core`.
5. **Global template scope.** Templates linked into `~/.config/omarchy/themed/` render for every active theme while the pack is enabled, not only for the pack's own theme.
6. **External app state left behind on disable.** Removing `~/.config/kaiju/plugins/<id>` detaches the plugin folder, while any settings or cache that Kaiju wrote to its own state directory stay under Kaiju control.
