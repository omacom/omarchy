# First-party plugins

These plugins ship with Omarchy and are discovered by the shell at startup.
They use the same `manifest.json` contract as third-party plugins; the
only difference is that the shell flags them with `__isFirstParty: true`.
First-party non-bar plugins are enabled unless listed in `disabledPlugins[]`;
`omarchy.bar` is the default bar option and becomes inactive only while another
`kind: "bar"` plugin is selected. Services and keep-loaded panels are mounted
at startup; other panels, overlays, and menus are loaded on demand.

User-installed plugins live alongside these conceptually but on disk under
`~/.config/omarchy/plugins/<plugin-id>/` rather than in this directory.

| Plugin        | id                        | kinds                   | entry point                           |
|---------------|---------------------------|-------------------------|---------------------------------------|
| Bar           | `omarchy.bar`             | `bar`                   | `bar/Bar.qml`                         |
| Image picker  | `omarchy.image-picker`    | `overlay`               | `image-picker/ImagePicker.qml`        |
| Emojis        | `omarchy.emojis`          | `overlay`               | `emojis/Emojis.qml`                   |
| Clipboard mgr | `omarchy.clipboard`       | `overlay`               | `clipboard/Clipboard.qml`             |
| Reminders     | `omarchy.reminders`       | `overlay`               | `reminders/ReminderFlow.qml`          |
| Omarchy menu  | `omarchy.menu`            | `menu`, `bar-widget`    | `menu/Menu.qml`, `menu/BarWidget.qml` |
| Notifications | `omarchy.notifications`   | `service`               | `notifications/Service.qml`           |
| Audio         | `omarchy.audio`           | `bar-widget`            | `panels/audio/Panel.qml`              |
| Shure MV7+    | `omarchy.mv7plus`         | `bar-widget`            | `panels/mv7plus/Panel.qml`            |
| Bluetooth     | `omarchy.bluetooth`       | `bar-widget`            | `panels/bluetooth/Panel.qml`          |
| Clock         | `omarchy.clock`           | `bar-widget`            | `panels/clock/BarWidget.qml`          |
| Elsewhen      | `omarchy.elsewhen`        | `bar-widget`            | `panels/elsewhen/Panel.qml`           |
| Monitor       | `omarchy.monitor`         | `bar-widget`            | `panels/monitor/Panel.qml`            |
| Network       | `omarchy.network`         | `bar-widget`            | `panels/network/Panel.qml`            |
| Power         | `omarchy.power`           | `bar-widget`            | `panels/power/Panel.qml`              |
| Tailscale     | `omarchy.tailscale`       | `bar-widget`            | `panels/tailscale/Panel.qml`          |
| Virtual Omarchy | `omarchy.vm`            | `bar-widget`            | `panels/vm/Panel.qml`                 |
| Agents   | `omarchy.agents`     | `bar-widget`            | `agents/Panel.qml`               |
| Local models | `omarchy.local-models` | `service`           | `local-models/Models.qml`             |
| Weather       | `omarchy.weather`         | `bar-widget`            | `panels/weather/BarWidget.qml`        |
| Media         | `omarchy.media`           | `service`, `bar-widget` | `services/media/Service.qml`, `services/media/BarWidget.qml` |
| Battery       | `omarchy.battery`         | `service`               | `services/battery/Service.qml`        |
| Idle          | `omarchy.idle`            | `service`               | `services/idle/Service.qml`           |
| Night light   | `omarchy.nightlight`      | `service`               | `services/nightlight/Service.qml`     |
| System update | `omarchy.system-update`   | `service`, `bar-widget`, `panel` | `services/system-update/Service.qml`, `services/system-update/BarWidget.qml`, `services/system-update/UpdatePanel.qml` |
| Remote session | `omarchy.remote-session` | `service`               | `services/remote-session/Service.qml` |
| Lock screen   | `omarchy.lock`            | `service`               | `lock/Service.qml`                    |
| Fingerprint   | `omarchy.fingerprint`     | `panel`                 | `panels/fingerprint/Panel.qml`        |
| OSD           | `omarchy.osd`             | `panel`                 | `osd/Osd.qml`                         |
| Polkit agent  | `omarchy.polkit`          | `service`               | `polkit/PolkitAgent.qml`              |
| Dock          | `omarchy.dock`            | `service`               | `dock/Dock.qml`                       |

First-party bar-only widgets also carry manifests next to their QML files,
e.g. `bar/widgets/Workspaces.manifest.json`. Rich popup widgets live in their
own plugin directories, each with its own `manifest.json`.

## Bar

The built-in status bar and default full-bar option. Layout lives in the
top-level `bar:` subtree of `~/.config/omarchy/shell.json` (with the shell
providing [`config/omarchy/shell.json`](../../config/omarchy/shell.json) when
the user has no file). See [`bar/README.md`](bar/README.md) for the widget catalogue
and customization schema.

## Image picker

Fullscreen image-grid selector overlay. Used by `omarchy-menu-images`
(wallpaper picker) and `omarchy-theme-switcher` (theme picker) and any
other caller that wants to present a directory of images with previews.

Two ways to drive it:

- Shell-level summon: `omarchy-shell shell summon omarchy.image-picker '<jsonPayload>'`.
  The payload can carry `imageDirs`, `imageRows`, `selectedImage`,
  `selectionFile`, `doneFile`, `showLabels`, `filterable`. Best for
  in-shell callers that already speak JSON.
- Direct IPC target: `omarchy-shell image-selector open <imageDirs> <imageRowsB64> <selectedImage> <selectionFile> <doneFile> <showLabels> <filterable>`.
  Positional args; `imageRowsB64` is base64-encoded so embedded newlines /
  tabs survive the bash argv handoff. This is what `omarchy-menu-images`
  uses. The theme switcher sends the same arguments to `openForThemeDeletion`
  to enable Delete for user-installed themes. Colors come from the central shell theme singleton; there is no
  per-call override surface.

The selection round-trip remains file-based: callers create a private
temp directory (`mktemp -d`) for `selection_file` and `done_file`, pass
the paths, and poll `done_file` for existence. The plugin writes the chosen path into
`selection_file` and touches `done_file` when it's done. `cancel` IPC
clears it without writing a selection.

The plugin has `keepLoaded: true` so the layer-shell window survives
between summons within a single shell session.

The carousel renders only the slices that fit on the screen plus one prefetch slice per side, capped at 33 cards. It preserves overlapping delegates during navigation, decodes images asynchronously at card size, and loads the selected preview before its neighbors. Lazy thumbnail preparation runs below normal CPU and I/O priority in one shared worker pool per image list: one worker on single/dual-core machines and at most two on larger machines. Opening and navigating the picker does not wait for that queue to finish.

## Lock screen

Session-lock surface using Quickshell's native `WlSessionLock` and two
separate PAM services: `omarchy-lock-password` for password auth and,
only when fingerprints are enrolled, `omarchy-lock-fingerprint` for
fingerprint auth. It mirrors the previous lock screen field dimensions,
colors, blurred wallpaper, placeholder, and Hyprland-driven corners.
The plugin sets `keepLoaded: true` so a plugin hot-reload (for example
an installed bar widget changing on disk) does not destroy the lock
client while Hyprland still holds the session lock.

## Fingerprint

Full-screen fingerprint setup, summoned by `omarchy-security-fingerprint`: a fingerprint on a darkened scrim whose ridges light up as the touches come in, over one status line. It opens and signs off on a scratchy transmission. The panel registers the next free finger by running `omarchy-setup-security-fingerprint-enroll` through `pkexec`, which installs the packages, enrolls, asks for a verifying touch and sets up PAM for sudo, polkit and the lock screen, printing one event per line; `EnrollmentModel.js` validates those lines. A failure one line can't explain closes the panel and opens the run's log (`~/.local/state/omarchy/fingerprint.log`) in a floating terminal, and a reader its platform keeps off hands over to `omarchy-security-fingerprint --terminal`. Summon it with `{"demo": true}` or `{"demo": "fail"}` to look at it without touching root or the reader.

## Disk lock

Full-screen setup for locking the encrypted disk to this computer's TPM, opened by `omarchy-security-tpm --interactive`: what it means, a field for the disk password, and one button. It runs `omarchy-security-tpm panel` through `pkexec`, which says whether the lock can be turned on or off, reads passwords on stdin and prints one event per line. A new recovery key goes on to the recovery key overlay. It is an authentication service, which keeps the password field out of reach of other plugins.

## Polkit agent

Theme-aware authentication dialog for privileged actions. It uses
Quickshell's native `Quickshell.Services.Polkit.PolkitAgent` backend and
runs inside the long-lived `omarchy-shell` process, replacing the old
`polkit-gnome-authentication-agent-1` autostart. It also exposes `askpass`
and `askpassDone` IPC entry points used by `omarchy-update-askpass` to
authorize `omarchy update` runs natively over a per-request mode-`0600`
`SO_PEERCRED`-verified Unix socket without opening a terminal.

## System update

First-party service, bar indicator, and keyboard-driven overlay panel (`omarchy.system-update`) for `omarchy update`. `Service.qml` runs periodic `omarchy-update-available` checks, watches `${XDG_RUNTIME_DIR}/omarchy-update.lock` for CLI-started updates, and tracks active session state published by `omarchy-update-session`. `BarWidget.qml` renders the top-bar status indicator (available, running spinner, attention, reboot, warning, or failed). `UpdatePanel.qml` provides pre-flight package inspection, live stage progress and console log views (`ConsoleView.qml`), inline prompt cards (`PromptCard.qml`) for pacman conflicts, provider choices, and `gum confirm` migrations, terminal pop-out/re-attach (`t` / `Ctrl+Q`), and safe reboot/warning/retry actions. Summon demo states without touching the system via `omarchy-shell shell summon omarchy.system-update '{"demo":"<scenario>"}'` where `<scenario>` is one of `ready`, `uptodate`, `lowdisk`, `offline`, `running`, `console`, `conflict`, `provider`, `migration-prompt`, `external`, `reboot`, `warnings`, `migrations-deferred`, `failed`, or `boot-unverified`.

## Dock

App dock shown on floating workspaces, and hidden on tiled ones and behind a fullscreen window. Floating is not a Hyprland layout, so the dock reads each workspace's mode through `omarchy-hyprland-workspace-layout-current`, caches it, and is told to read again over `omarchy-shell omarchy.dock refresh` by the layout commands. `omarchy-shell omarchy.dock apps` toggles its grid of every app, and `omarchy-shell omarchy.dock searchApps <query>` opens it with a search typed in.

Its settings live in the `dock:` subtree of `shell.json`: `position` (`top`, `bottom`, `left` or `right`) and `pinned` (desktop ids). A `shell.json` without pins uses the defaults. `omarchy dock` sets both.

## Omarchy menu

Quickshell-powered Omarchy command menu.
The menu UI lives in `menu/Menu.qml` as a first-party `menu` plugin and is
summoned through the shell (`omarchy-shell shell summon omarchy.menu ...`),
so it shares the long-running `omarchy-shell` process instead of starting a
second Quickshell instance.

The menu definition lives outside the shell host code:

- defaults: `default/omarchy/omarchy-menu.jsonc`
- user extensions: `~/.config/omarchy/extensions/omarchy-menu.jsonc`

The shell parses both JSONC files at startup (with `watchChanges: true`
so edits take effect without a restart), evaluates `when:` / `checked:`
bash expressions in a single batched subprocess, and executes the
selected `action:` string directly via `Quickshell.execDetached`. The
long-running shell process keeps the parsed menu in memory, so the
keybind → IPC → visible path costs ~30ms cold.

## Coming soon

- `omarchy.theme-switcher` — folds theme switching into the shell.
