# Cellular Omarchy Widget

Native Omarchy bar widget for WWAN modems managed by ModemManager.

## Features

- Signal bars in the bar, drawn natively so they follow the bar's icon size and theme colors
- Bars dim when the modem is registered without data, or when another connection holds the default route
- An `R` marks roaming; the urgent color marks a missing SIM, a SIM waiting for its PIN/PUK, or a failed modem (ignoring non-blocking `sim-pin2` status reported by Quectel modems)
- Distinguishes `5G NSA` (`lte` + `5gnr`) from `5G SA` (`5gnr`)
- Hover shows operator, technology, connection state, and signal percentage
- Left click opens a keyboard-friendly panel; middle click refreshes
- The panel shows operator and technology, signal, registration, roaming, live 5G NR / LTE RF metrics (RSRP/RSRQ/SNR, enabled on demand while open), passwordless network mode pills (Auto / 5G+4G / 5G / 4G when supported by the modem), APN, IPv4/IPv6 addresses (click to copy), DNS, MTU, link capacity, bearer uptime, interface, network code, 3GPP cell ID (TAC/CID), modem model, and the total bytes the modem's network interface has received and sent
- Turn mobile data on or off with `nmcli device connect|disconnect` on the modem's device
- Hidden entirely when ModemManager is not installed or not running

## Keyboard shortcuts

Inside the panel:

- `h` / `l` or left/right arrows: move across header controls or network mode pills
- `j` / `k` or up/down arrows: move between header controls and network mode pills
- `enter` / `space`: activate the current control
- `t`: toggle mobile data
- `r`: refresh
- `c`: copy the IPv4 address (or IPv6 when IPv4 is absent)
- `tab` / `shift+tab`: switch to the neighboring panel
- `esc`: close

## IPC

`omarchy-shell omarchy.cellular <method>`:

- `open`, `close`, `toggle`: the panel
- `refresh`: read the modem again
- `dataOn`, `dataOff`: mobile data
- `status`: JSON with `state`, `operator`, `technology`, `signal`, `roaming`, `connected`, `iface`, and `mode`

## Requirements

- `modemmanager` (`mmcli`) for the modem; without it the widget stays hidden
- NetworkManager with a mobile broadband connection for the modem, for the data switch

## How it stays current

The plugin is a service plus a bar widget, so every monitor's widget shares one watcher, and the watcher only runs while a widget is in the bar. It listens to a single `gdbus monitor --system --dest org.freedesktop.ModemManager1`: signal quality is read straight off that stream, and any other change to the modem the widget shows (state, registration, bearers, a modem appearing, ModemManager restarting) triggers one debounced `mmcli` read. With more than one modem attached, the widget shows the one `mmcli -m any` picks and ignores the others' events. While a panel is open, the service enables ModemManager extended signal reporting (`mmcli -m <path> --signal-setup=3`), reads `--signal-get -J` when `Modem.Signal` updates arrive on the monitor stream, reads `--location-get -J` on open/refresh, and disables signal reporting (`--signal-setup=0`) as soon as the panel closes or the service tears down so the modem is never woken while closed. While the bearer is up, `ip -4 monitor route` reports default-route changes, so the widget dims as soon as Wi-Fi or Ethernet takes the route over. There is no periodic subprocess polling. While the panel is open the traffic counters are read from `/sys/class/net/<iface>/statistics/` every two seconds, in-process.

## Traffic totals

Total received and Total sent are the kernel's counters for the modem's network interface, not for one data session: they count from when the interface appeared, usually at boot or when the modem was plugged in, and keep counting across reconnects. ModemManager's per-session bearer statistics are not used for byte totals, since many modems leave them empty.

## Add to the bar

This widget ships as first-party plugin `omarchy.cellular`. Add it with `omarchy plugin enable omarchy.cellular`, then place it with `omarchy bar move omarchy.cellular` if desired.
