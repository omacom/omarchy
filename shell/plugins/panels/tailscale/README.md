# Tailscale Omarchy Widget

Native Omarchy bar widget for Tailscale.

## Features

- Shows Tailscale connection state in the bar
- Left click opens a keyboard-friendly panel
- Right click toggles Tailscale on/off
- Add, rename, and switch between Tailscale connections
- Browse machines from `tailscale status --json`, plus the machines of bridged tailnets
- Copy a machine's Tailscale IP, host name, or DNS name
- Send files to a machine with Taildrop, when the tailnet allows file sharing
- Bridge another tailnet directly from the panel (or from an inactive connection), to reach its machines over ssh as `<machine>.<tailnet>.local` without disconnecting the current tailnet

## TailRemote

Set `tailRemoteHosts` to the full MagicDNS names of machines running TailRemote, separated by commas:

```bash
omarchy bar set omarchy.tailscale tailRemoteHosts "desktop.example.ts.net,laptop.example.ts.net"
```

Click the monitor beside an online machine or select the monitor with the arrow keys and press Enter. The viewer opens in a web app over HTTPS on port 7443. The widget does not check whether the host service is running. Leave the setting empty to hide the action.

## Keyboard shortcuts

Inside the panel:

- `j` / `k` or arrows: move cursor
- `enter` / `space`: activate current row
- `c`: copy selected peer IP
- `n`: copy selected peer name
- `d`: copy selected peer DNS name
- `s`: send files to selected peer
- `/`: search machines (the header's search button toggles the field too)
- `a`: add a Tailscale account
- `b`: bridge another tailnet, or toggle bridging on the focused connection
- `t`: toggle Tailscale
- `r`: refresh status
- `esc`: close

## Requirements

- `tailscale` CLI on `PATH`
- `wl-copy` for clipboard copy actions
- Taildrop enabled for the tailnet, to send files

## Receiving files

Incoming Taildrop files are saved to `~/Downloads` by the `omarchy-tailscale-receive` service, which announces each one with a notification: an image preview when the file is an image, the send glyph otherwise. Click the notification to open the file. The Tailscale service install enables it; `omarchy tailscale receive` runs the same loop by hand. Each bridge gets its own receiver, `omarchy-tailscale-bridge-receive@<tailnet>.service` running `omarchy-tailscale-receive --bridge <tailnet>`, and files sent to a bridged machine go out through its bridge.

## Bridges

Tailscale puts a computer on one tailnet at a time. A bridge keeps a second one reachable: `omarchy-tailscale-bridge` runs another `tailscaled` as the user (`omarchy-tailscale-bridge@<tailnet>.service`), in userspace-networking mode so it leaves the system's routes and DNS alone. `~/.ssh/config` includes `~/.config/omarchy/ssh/tailscale-bridges.conf`, which sends `*.<tailnet>.local` through `omarchy-tailscale-bridge connect`, a `tailscale nc` over the bridge's socket in the user's runtime directory. For websites, browsers go through the bridge's SOCKS5 port on localhost: it adds proxy rules (`omarchy-tailscale-bridge proxy-rules`, inline as a data URL, since Chromium ignores a `file://` one) to the Chromium, Chrome, and Brave flags files, sending the tailnet's MagicDNS suffix, and its name when that's a domain, through the bridge, or directly while it's down. When those rules change, the hidden browser restarts by itself, and an open one gets a notification offering a restart. The panel reads `omarchy-tailscale-bridge list --json` while it's open, and the command pushes a refresh whenever it changes a bridge.

## Icon

Renders the Tailscale mark natively as a theme-colored 3×3 dot grid, matching the official SVG silhouette while avoiding tiny-SVG rendering quirks in the bar.

## Add to the bar

This widget ships as first-party plugin `omarchy.tailscale`. Add it with `omarchy plugin enable omarchy.tailscale`, then place it with `omarchy bar move omarchy.tailscale` if desired.
