# Networking

To get on Wi-Fi, click the network icon in the [top bar](09-the-top-bar.md) or press `Super + Ctrl + N`. That panel scans for Wi-Fi networks, shows signal strength, and connects. Ethernet needs nothing at all: plug it in and it works.

If you'd rather stay in the terminal, `nmtui` gives you the same controls, and there's an `omarchy network` command group too, covered [below](#networking-from-the-terminal). Behind it all is NetworkManager, the standard Linux networking service.

## Signing in to hotel and airport Wi-Fi

Hotels, airports, and coffee shops often let you join their Wi-Fi but block the internet until you've signed in or accepted their terms on a web page. Omarchy notices when a network does this.

1. Connect to the network as usual from the network panel (`Super + Ctrl + N`).
2. The network is marked _Sign-in required_, and the panel shows a _Sign into network_ button. Click it.
3. The network's sign-in page opens in a small floating window. Sign in or accept the terms.
4. The window closes by itself once you're online.

If you use a [Tailscale](#tailscale) exit node, Omarchy pauses it while you sign in, since the sign-in page can't be reached through the tunnel, and turns the same exit node back on once you're online. A notification tells you when it does both.

If the panel says _Limited internet access_ instead, the network has no sign-in page to offer. It's connected, but the internet behind it isn't answering.

## Sharing your Wi-Fi

Rather than reading a long password out loud, run _Setup > Network > QR Code_ in the Omarchy menu (`Super + Space`) while you're on Wi-Fi. That puts a QR code on screen that any phone camera can scan to join. It's one of those things you'll use more than you'd expect once you know it's there.

If you actually need the password itself, `omarchy network password <interface>` prints it.

## Work and university Wi-Fi

For eduroam or work Wi-Fi, follow your institution's Linux setup instructions. Use the connection profile it provides, or configure the authentication method, trusted certificate, and server name it specifies in NetworkManager.

The Omarchy network panel and its Wi-Fi command can create a PEAP/MSCHAPv2 profile from a username and passphrase. Both leave the server certificate settings blank, so your computer cannot verify the network belongs to your institution.

## Hidden networks

A network that doesn't broadcast its name won't be in the list, so you join it by name from the terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

If prompted, enter the Wi-Fi password. NetworkManager saves the connection for next time.

## A static IP on Ethernet

Ethernet gets its address automatically. If you need a fixed one, say for a server or a network without DHCP, set it from the terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restores automatic addressing, and `omarchy network ethernet status` shows the link speed and current address. If you set DNS with `--dns`, the wired profile keeps that setting. To restore automatic DNS across the system, choose _Setup > Network > DNS > DHCP_.

## Networking from the terminal

Everything the network panel does has a command, which is also what your agent uses:

| Command | What it does |
| --- | --- |
| `omarchy network wifi status` | Radio, connection, signal, band, and IP |
| `omarchy network wifi list --rescan` | Nearby networks (`--known` for saved ones) |
| `omarchy network wifi connect <ssid>` | Join a network |
| `omarchy network wifi disconnect` | Leave the current network |
| `omarchy network wifi forget <ssid>` | Delete a saved network |
| `omarchy network wifi on`, `off`, `toggle` | The Wi-Fi radio |
| `omarchy network ethernet status` | Wired interfaces, link speed, and IP |
| `omarchy network ethernet static`, `dhcp` | Fixed or automatic address |

Add `--json` to most of them for output a script can read.

## DNS

Omarchy uses whatever DNS your network hands out over DHCP. You can override that for the whole machine under _Setup > Network > DNS_, where Cloudflare and Google are one click away. Pick _Custom_ to type in your own servers.

From the terminal, `omarchy dns` prints the current provider and `omarchy dns Cloudflare` sets one.

## Pinning the Wi-Fi band

If your router puts 2.4GHz, 5GHz, and 6GHz on the same network name, your laptop will sometimes cling to the slow one. `omarchy network band` shows which band you're on, and `omarchy network band 5` pins it. Use `auto` to let it choose again.

This pins the band rather than a specific access point, so you keep roaming between APs normally.

## How fast is it?

_Trigger > Speed Test > Network Speed Test_ measures your actual up and down speed with a pair of dials. From the terminal it's `omarchy network speedtest down` or `up`. It measures against Omarchy's own service and counts only its own test transfers, so other downloads running at the same time can slow the result down but aren't added to it. (There's a disk speed test sitting next to it in that menu, if you're benchmarking the other bottleneck.)

## Renaming your computer

Your computer's name is what other machines see on the network and in Tailscale. You picked it during setup, and you change it with _Setup > Network > Hostname_ in the Omarchy menu, or `omarchy setup hostname workshop` in a terminal.

A name can use letters, numbers, and hyphens, up to 63 characters, and can't start or end with a hyphen.

## The firewall

The firewall is on by default and blocks all incoming traffic, with one exception: port 53317, so LocalSend file sharing (see [GUIs](20-guis.md)) works out of the box.

SSH, for logging in to this machine remotely, is off until you turn it on with _Setup > Security > SSH > Allow SSH Logins_, which starts the service, opens port 22 rate-limited against brute force, and authorizes a key. Docker is locked down too, so containers can't accidentally expose themselves to the world. See [security](49-security.md#the-firewall) for the whole story.

## Tailscale

[Tailscale](https://tailscale.com/) is a mesh VPN that makes reaching all your computers and servers over the internet simple and secure. Install it with _Install > Service > Tailscale_.

That gives you a Tailscale panel in the top bar, which connects and disconnects your tailnet (Tailscale's name for your private network of machines), switches accounts, and picks an exit node. Your own machines and Mullvad regions both show up in that list.

The panel also browses your machines, and that's where Taildrop, Tailscale's file sending, lives:

| Key | On the selected machine |
| --- | --- |
| `s` | Send it files |
| `c` | Copy its IP |
| `n` | Copy its name |
| `d` | Copy its full DNS name |

The terminal equivalent is `omarchy tailscale send <machine> [file...]`. Files sent to you land in `~/Downloads` automatically, and the notification announcing an arrival waits until you click it open or dismiss it, so a file that turns up while you're away is still there when you get back.

Installing it also adds a web app for the Tailscale admin console.

### Reaching another tailnet

Tailscale is on one tailnet at a time, so reaching work machines from your home tailnet means switching back and forth. A bridge saves you that. Pick the other connection in the Tailscale panel and press `b` (or its bridge button), sign in to it in the browser, and its machines answer over ssh at `<machine>.<tailnet>.local` while Tailscale stays where it is:

```
ssh server.example.com.local
```

That covers everything that goes through ssh, like git, rsync, scp, and remote terminals. Git remotes like `https://server.example.com/app.git` work too, on the standard port. Its websites open in Chromium, Chrome, and Brave by their own names, like `https://server.example.com` or the machine's `ts.net` name, once the browser restarts after bridging, which Omarchy offers to do for you. While the bridge is down, those sites connect directly, so they still open when Tailscale itself is on that tailnet. The bridge shows up in the other tailnet as a machine of its own, named after this one with `-bridge` on the end, and it starts again at every login until you press `b` once more. That signs it out, which leaves it in the other tailnet's machine list as offline until someone removes it in the admin console. Its machines also show up under Machines in the panel, by the name ssh reaches them at, and Taildrop works with your own devices there both ways: send them files from the panel, and what they send the bridge lands in `~/Downloads` like any other. The terminal equivalent is `omarchy tailscale bridge add|remove|list`.

## Using another machine's screen

Gliff, Omarchy's remote desktop, puts another Omarchy machine's desktop in a window on this one. Pick _Trigger > Share > Screen > Control_ in the Omarchy menu, or run `omarchy screen control`, and choose the machine. Your keyboard, pointer, and clipboard work on it, and `Shift + Escape` hands the keyboard back. Picking a machine that already has a window goes to that window instead of opening a second one.

The list shows the Linux machines online on your [tailnet](#tailscale) and the hosts in `~/.ssh/config`, with the one you used last on top. The other machine needs _Setup > Security > SSH > Allow SSH Logins_ with this machine's key authorized, since everything goes over SSH. When something is in the way, a notification says what: the key was refused, the host key isn't trusted yet, the machine doesn't answer, or Gliff isn't on it. If Tailscale SSH asks you to confirm the login, its page opens in your browser and the connection continues once you do.

`omarchy screen control <machine> --private` gives you a screen of its own on that machine rather than the one in use. Add `--fullscreen` and this whole display becomes one more monitor of that machine.

The other two rows go the other way, with this machine's screen shown on the other one:

- _Extend_ (`omarchy screen extend`) makes the other machine's display one more monitor of this desktop. Move windows onto it as you would onto any monitor.
- _Present_ (`omarchy screen present`) shows this screen fullscreen on the other machine, and its keyboard and mouse reach this one while it does.

Pick the same row again, or run the command again, to stop. The row is checked while it runs. Both connect out from this machine only, so the other machine never has to reach back, which works across a tailnet relay too. A dropped connection is tried again a few times before you're told it's gone. A locked machine refuses until it is unlocked, and the other machine is kept awake while it shows the screen.

## Other VPNs

Tailscale and NordVPN have installers under _Install > Service_ (see [commercial apps and services](22-commercial-apps-services.md)). For a VPN your employer or provider hands you as a config file, you use NetworkManager directly from the terminal. The network panel doesn't list VPN connections, so turning them on and off happens there too.

**WireGuard** needs nothing installed. With the `.conf` file you were given:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

The connection is named after the file. NetworkManager enables automatic connection for the imported tunnel. For a connection you want to start by hand, run `nmcli connection modify work connection.autoconnect no`. Keep the original configuration file private because it contains your private key.

**OpenVPN** needs NetworkManager's plugin first, which isn't preinstalled:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` prompts for the username and password if the VPN wants them. `nmtui` can turn either kind on and off too, under _Activate a connection_.

## When it stops working

Before rebooting, try restarting the offending piece on its own: _Update > Hardware > Wi-Fi_ in the Omarchy menu. See [troubleshooting](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

To check whether the Wi-Fi and Bluetooth hardware is working at all, run `omarchy rollcall`. See [is all my hardware working?](50-troubleshooting.md#is-all-my-hardware-working).
