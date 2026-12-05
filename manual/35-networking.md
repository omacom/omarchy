# Networking

Networking in Omarchy is handled by NetworkManager, and you drive it from the network icon in the [top bar](05-the-top-bar.md) or with `Super + Ctrl + N`.

That panel scans for Wi-Fi networks, shows signal strength, and connects. Ethernet needs nothing at all — plug it in and it works. If you'd rather stay in the terminal, `nmtui` gives you the same controls, and there's an `omarchy network` command group too.

## Sharing your Wi-Fi

Rather than reading a long password out loud, run _Setup > Network > QR Code_ while you're on Wi-Fi. That puts a QR code on screen that any phone camera can scan to join. It's one of those things you'll use more than you'd expect once you know it's there.

If you actually need the password itself, `omarchy network password <interface>` prints it.

## Host a Wi-Fi hotspot

Open the network panel and select the gear beside the hotspot switch. In the terminal form, choose a network name, WPA2 passphrase, band and visibility. Pick _Automatic_ to let NetworkManager choose the band when the adapter supports both. If you hide the network name, clients need to enter it manually. Leave the passphrase blank when editing to keep the one you already set.

While the hotspot is running, the gear shows connected devices, their available IPv4 addresses and upload and download counters. The counters measure Wi-Fi traffic since each device joined. You can also edit Wi-Fi settings while it runs. Changes take effect the next time you start it.

The setup shows the hotspot adapter, IPv4 subnet and upstream adapter before asking for sudo. Approval adds persistent UFW rules for DHCP, DNS and forwarding from the hotspot subnet through that uplink. To remove those rules, turn off the hotspot and choose _Revoke hotspot firewall access_ from the gear menu.

When the Wi-Fi adapter can host and stay connected at the same time, the hotspot runs beside your Wi-Fi connection on a second interface, `omarchyap0`, and shares that connection. It then uses the channel of the network you are connected to, whatever band you picked, and it stops if that network moves to another channel. Otherwise the hotspot needs an uplink on a separate adapter, such as Ethernet or USB tethering, and starting it disconnects Wi-Fi. The gear approves the setup it finds when you save, so if you change the uplink or connect to Wi-Fi after setup, use the gear to approve again. The Wi-Fi adapter and local wireless regulations determine whether it can host on 5 GHz.

## DNS

Omarchy uses whatever DNS your network hands out over DHCP. You can override that for the whole machine under _Setup > Network > DNS_, where Cloudflare and Google are one click away. Pick _Custom_ to type in your own servers.

From the terminal, `omarchy dns` prints the current provider and `omarchy dns Cloudflare` sets one.

## Pinning the Wi-Fi band

If your router puts 2.4GHz, 5GHz, and 6GHz on the same network name, your laptop will sometimes cling to the slow one. `omarchy network band` shows which band you're on, and `omarchy network band 5` pins it. Use `auto` to let it choose again.

This pins the band rather than a specific access point, so you keep roaming between APs normally.

## How fast is it?

_Trigger > Speed Test > Network Speed Test_ measures your actual up and down speed with a pair of dials. From the terminal it's `omarchy network speedtest down` or `up`. It measures against Omarchy's own service and counts only its test transfers. Other downloads can compete for bandwidth, but they aren't added to the speed-test result. (There's a disk speed test sitting next to it in that menu, if you're benchmarking the other bottleneck.)

## The firewall

The firewall is on by default and blocks all incoming traffic, with one exception: port 53317, so [LocalSend](22-guis.md) works out of the box.

SSH is off until you turn it on with _Setup > Security > SSHD_, which starts the daemon, opens port 22 rate-limited against brute force, and authorizes a key. Docker is locked down too, so containers can't accidentally expose themselves to the world. See [security](48-security.md) for the whole story.

## Tailscale

[Tailscale](https://tailscale.com/) is a mesh VPN that makes reaching all your computers and servers over the internet simple and secure. Install it with _Install > Service > Tailscale_.

That gives you a Tailscale panel in the bar, which connects and disconnects the tailnet, switches accounts, and picks an exit node — your own machines and Mullvad regions both show up in the list. It also browses your machines, and that's where Taildrop lives: select a machine and press `s` to send it files, or `c`, `n`, and `d` to copy its IP, name, or full DNS name. The terminal equivalent is `omarchy tailscale send <machine> [file...]`, and files sent to you land in `~/Downloads` automatically. The notification announcing an arrival waits until you click it open or dismiss it, so a file that turns up while you're away from the machine is still there to answer when you get back.

Installing it also adds a web app for the Tailscale admin console.

## When it stops working

Before rebooting, try restarting the offending piece on its own. _Update > Hardware_ has Wi-Fi, Bluetooth, Audio, and Trackpad, and reloading one of those clears up most "it worked five minutes ago" situations. See [troubleshooting](45-troubleshooting.md).
