# Reach Omarchy Widget

Bar widget for [Reach](https://github.com/omacom/reach): one keyboard and mouse across your Omarchy machines on Circle.

## Features

- Hidden until Circle is up and another of your machines is close by (or a row is set), like Continuity offering Universal Control
- Left click opens the panel; right click turns Reach on or off on this machine
- The row of machines drawn like the Display panel's layout, this machine in the accent
- Drag a machine to move it in the row, or take it out with its ×
- Add your other Circle machines at either end of the row
- The row is written with `reach arrange`, and Reach hands it to every other machine

## Keyboard shortcuts

Inside the panel:

- `j` / `k` or arrows: move between the switch, the row and the machines to add
- `h` / `l` on the row: pick a machine; `ctrl+h` / `ctrl+l`: move it
- `x` or `delete` on the row: take the picked machine out
- `h` / `l` on a machine to add: add it on that side; `enter` adds it on the right
- `t`: turn Reach on or off
- `r`: refresh
- `esc`: close

Scripts can use `omarchy-shell omarchy.reach place <machine> left|right` and `omarchy-shell omarchy.reach unplace <machine>`. A `queued` reply means the panel will check the service and read the latest saved row before applying the edit. A `busy` or `try again` reply means the panel did not queue the edit.

## Requirements

- `reach` on `PATH`, with its `reach.service` user unit
- Your machines in one Circle (`omarchy circle add`), for Reach to find them

## State

Reach records the row, connections and nearby Circle machines on local networks in `$XDG_RUNTIME_DIR/reach.json`. The panel watches that file without polling. It asks systemd whether Reach is installed and running when a row loads while Reach appears off, when you open the panel and when you right-click its icon. The file stays behind when Reach stops and disappears on reboot.

## In the bar

`omarchy.reach` is in the default bar, before the network icon, and hides itself until it's useful. Add it to a bar by hand with `omarchy plugin enable omarchy.reach`.
