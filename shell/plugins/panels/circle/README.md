# Circle Omarchy Widget

Native Omarchy bar widget for managing your trusted ring of Circle machines — mutual SSH access across your personal computers — plus any installed Circle plugins.

## Features

- Shows Circle status and active plugin service state in the bar
- Left click opens a keyboard-driven panel
- Middle click refreshes machine and plugin state
- One-click Add Machine picker combining online Linux Tailscale peers (`Anywhere`) and local-network Avahi `.local` peers (`LAN only`), plus direct `user@host` SSH input
- A copy button on every machine, with a menu that copies its names and addresses or removes it. On the machine the pointer or the keyboard is on, it expands into plugin actions, its screen in Gliff, its drive in Folio and an SSH terminal
- CPU usage and the RAM that's left on every other machine that can be reached. It's read over SSH every 3 seconds, only while the panel is open
- One keyboard and mouse across the machines on your desk, with [Reach](https://github.com/omacom/reach): a switch, and the machines in the order they sit. Drag one to move it, drag it away or press its × to leave it out, and click a dashed one to add it. Machines are never added by themselves
- Two-click confirmation to remove a machine or leave the Circle
- Pure plugin host: loads Folio-style JSON manifests from `$OMARCHY_PATH/default/circle/plugins/*.json`, `/usr/share/omarchy/circle/plugins/*.json` (pacman packages), and `~/.config/omarchy/circle/plugins/*.json` (user overrides)

## Keyboard shortcuts

Inside the panel:

- `j` / `k` or arrows: move cursor
- `h` / `l` or arrows: move between a machine's buttons
- `enter` / `space`: open the selected service (e.g. the `~/Circle` folder) or activate the current control
- `a`: open Add Machine picker
- `g`: open the selected machine's screen in Gliff
- `f`: open its drive in Folio
- `o`: open an SSH terminal on it
- `c` / `n`: copy its address or name
- `d` then `d`: remove selected machine from Circle
- on the desk, `h` / `l`: pick a machine, `ctrl+h` / `ctrl+l`: move it, `x`: leave it out, `enter`: add a dashed one
- `esc`: step back or close

## Circle plugins

Circle core provides mutual SSH access and automatic ring membership sync across your Circle machines. Capabilities are installed as normal pacman packages dropping a JSON manifest in `/usr/share/omarchy/circle/plugins/<id>.json` (or user manifests in `~/.config/omarchy/circle/plugins/<id>.json`), and inspected with `omarchy circle plugins`.

A plugin manifest can declare any combination of:

- **`command`**: a machine-row action button
- **`service`**: a panel row with a live status command and an optional open command
- **`hooks`**: a `reconcile` command that makes the plugin match `~/.config/omarchy/circle.json`. It runs when anything in the Circle changes and on every refresh, so it has to be quick when there's nothing to do

```json
{
  "circle": 1,
  "id": "drop",
  "name": "Send files",
  "icon": "󰒊",
  "requires": ["omarchy-circle-drop"],
  "order": 10,
  "shortcut": "s",
  "command": ["omarchy-circle-drop", "%peer%"]
}
```

## Names

A machine has one name across the Circle. `omarchy circle add` numbers a name that's taken (`omarchy-2`), and `omarchy circle rename <machine> <new-name>` changes it on every machine. The host key says which machine is which, so names can change without setting anything up again. When two machines were given one name while they were apart, the one that had it first keeps it and the other gets a number.

Removals are kept by host key too. Only adding the machine again brings it back, not a new name or a new SSH key. A machine that hears of its own removal, or leaves, lets go of all the others and ignores their lists until it's added again. The machine you add it from has to know about the removal, so a removed machine can't come back by way of one that was off at the time.

## In the bar

`omarchy.circle` is in the default bar, to the left of the agents icon. Move it with `omarchy bar move omarchy.circle`, or add it back with `omarchy plugin enable omarchy.circle`.
