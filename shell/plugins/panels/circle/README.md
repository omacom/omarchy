# Circle Omarchy Widget

Native Omarchy bar widget for managing your trusted ring of Circle machines — the pure connections, permissions, and SSH layer — plus any enabled Circle plugins (ships with `sync` for `~/Circle` and `drop` for file handoff by default).

## Features

- Shows Circle status and active plugin service state in the bar
- Left click opens a keyboard-driven panel
- Middle click refreshes machine and plugin state
- One-click Add Machine picker combining online Linux Tailscale peers (`Anywhere`) and local-network Avahi `.local` peers (`LAN only`), plus direct `user@host` SSH input
- Copy machine addresses, remove machines with two-click confirmation, and run per-machine plugin actions or scope toggles
- Pure plugin host: loaded from Folio-style JSON manifests in `$OMARCHY_PATH/default/circle/plugins/*.json` (shipped defaults) and `~/.config/omarchy/circle/plugins/*.json` (user / third-party), managed with `omarchy circle plugins`

## Keyboard shortcuts

Inside the panel:

- `j` / `k` or arrows: move cursor
- `enter` / `space`: toggle selected service or activate current control
- `o`: open selected enabled service (e.g. `~/Circle` folder)
- `a`: open Add Machine picker
- `f`: send files to selected machine (`drop` plugin shortcut)
- `s`: include/exclude selected machine from `~/Circle` sync
- `c` / `C`: copy selected machine address or name
- `d` then `d`: remove selected machine from Circle
- `esc`: step back or close

## Circle plugins

Circle core provides only the connections, permissions, and SSH layer. Features such as `~/Circle` sync (`sync.json`), Circle Drop (`drop.json`), and future plugins (Reach, Models, etc.) are loaded as plugins from `$OMARCHY_PATH/default/circle/plugins/*.json` and `~/.config/omarchy/circle/plugins/*.json`, and can be added, removed, enabled, or disabled with `omarchy circle plugins`.

A plugin manifest can declare any combination of:

- **`command`**: a machine-row action button (e.g. `drop.json`)
- **`service`**: a panel service row with a toggle switch, live status command, and optional open command (e.g. `sync.json`)
- **`peerToggle`**: a per-machine scope toggle button on each row (e.g. `+sync` / `-sync`)
- **`inbound`**: an inbound SSH verb dispatched by `omarchy-circle-serve` when granted in `omarchy circle trust <peer> --inbound +<verb>`
- **`hooks`**: lifecycle hooks (such as `reconcile`) triggered automatically when peers or trust grants change

```json
{
  "circle": 1,
  "id": "drop",
  "name": "Send files",
  "icon": "󰒊",
  "scope": "drop",
  "requires": ["omarchy-circle-drop"],
  "onlineOnly": true,
  "order": 10,
  "shortcut": "f",
  "command": ["omarchy-circle-drop", "%peer%"],
  "inbound": {
    "verb": "drop",
    "command": ["omarchy-circle-receive", "drop", "--from", "%peer%"]
  }
}
```

## Add to the bar

This widget ships as first-party plugin `omarchy.circle`. Add it with `omarchy plugin enable omarchy.circle`, then place it with `omarchy bar move omarchy.circle` if desired.
