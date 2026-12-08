# Circle Omarchy Widget

Native Omarchy bar widget for managing your trusted ring of Circle machines, `~/Circle` continuous folder sync, and extensible machine actions.

## Features

- Shows Circle status and `~/Circle` sync activity in the bar
- Left click opens a keyboard-driven panel
- Right click toggles `~/Circle` file sharing on/off
- Middle click refreshes machine and sync state
- One-click Add Machine picker combining online Linux Tailscale peers (`Anywhere`) and local-network Avahi `.local` peers (`LAN only`), plus direct `user@host` SSH input
- Toggle per-machine `~/Circle` sync participation, copy machine addresses, or remove machines with two-click confirmation
- Extensible machine row actions loaded from Folio-style JSON manifests in `$OMARCHY_PATH/default/circle/plugins/*.json` and `~/.config/omarchy/circle/plugins/*.json` (ships with `drop.json` for Circle Drop into `~/Downloads`)

## Keyboard shortcuts

Inside the panel:

- `j` / `k` or arrows: move cursor
- `enter` / `space`: activate current control
- `a`: open Add Machine picker
- `f`: send files to selected machine (`drop` plugin shortcut)
- `s`: include/exclude selected machine from `~/Circle` sync
- `c` / `C`: copy selected machine address or name
- `d` then `d`: remove selected machine from Circle
- `esc`: step back or close

## Machine action plugins

Drop a JSON manifest in `~/.config/omarchy/circle/plugins/<id>.json` to add an action button and optional shortcut to matching Circle machine rows:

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
  "command": ["omarchy-circle-drop", "%peer%"]
}
```

## Add to the bar

This widget ships as first-party plugin `omarchy.circle`. Add it with `omarchy plugin enable omarchy.circle`, then place it with `omarchy bar move omarchy.circle` if desired.
