# TouchPad Omarchy

Use a Wi-Fi HP TouchPad as a thin client for its own Omarchy desktop. Open **OpenDisplay webOS** on the tablet. Hyprland and Linux applications run under a dedicated account on the host. The TouchPad decodes the H.264 desktop stream using its Palm video decoder and sends single-touch pointer input back to the host. Files and open windows stay on the host when the tablet disconnects.

![The dedicated desktop with its touch keyboard open, captured on the server](evidence/desktop.webp)

Cityscape visible in the desktop screenshot and recording: Tokyo Night wallpaper distributed with [Omarchy Themes Backgrounds](https://github.com/omacom/omarchy-themes-backgrounds); [package notice](notices/cityscape/LICENSE).

[Build log and verification](BUILD-LOG.md) · [Home server and House Remote](HOME-SERVER.md) · [Seven-second desktop recording](evidence/keyboard-demo.mp4)

## What runs where

| Component | Job |
| --- | --- |
| Omarchy host | A second Hyprland compositor runs on a 1024×768 Linux VKMS virtual display. It loads Omarchy’s tiling bindings and appearance. The physical monitor, keyboard and owner’s home directory are outside the session. |
| OpenDisplay | The existing Linux sender captures the virtual output and encodes it using x264. The existing community webOS receiver decodes it on the TouchPad. Its local pointer follows touch. |
| Wi-Fi pairing | Desktop and tablet exchange public certificates over USB. The tablet authenticates the host with stunnel and forwards the authenticated stream to the receiver on loopback. USB is needed for setup. |
| Touch controls | A persistent bar opens Files, Web and Terminal. **Keyboard** toggles a server-side on-screen keyboard. **Close window** closes the focused application. Everyone using this tablet shares the dedicated account’s files and browser profile. |
| Optional Tailscale | The tablet can have its own IPv4 tailnet identity. The host tries home Wi-Fi first, then the paired tablet over Tailscale. Both paths use the same certificate checks. |

[Third-party components, artwork and redistribution notes](THIRD-PARTY.md).

The integration here is the separate desktop, Wi-Fi pairing, optional tailnet transport and touch controls. The streaming protocol, Linux sender and webOS decoder come from OpenDisplay. [OpenDisplay Linux sender](https://github.com/peetzweg/opendisplay/tree/main/linux) · [Community TouchPad receiver and device tests](https://github.com/peetzweg/opendisplay/issues/490) · [wvkbd on-screen keyboard](https://github.com/jjsullivan5196/wvkbd)

## Install on a home network

This setup was developed on a Dell PowerEdge T410 running x86-64 Omarchy, Hyprland 0.57.2 and a kernel with a VKMS module, paired with a Wi-Fi HP TouchPad running webOS Community Edition 3.2.0. The scripts target this configuration and one paired tablet per host. Use a dedicated VKMS device for this project. Reserve the host and tablet Wi-Fi/LAN addresses in DHCP so the sender address and tablet firewall rule survive a lease renewal.

1. Connect the running TouchPad to its home Wi-Fi and enable webOS Developer Mode. Connect the USB cable and keep webOS running. On the host, `novacom -l` should list exactly one USB `topaz-linux`.
2. Install the webOS SDK Redux on the host so `novacom`, `palm-install` and `palm-launch` work. The host also needs Omarchy, seatd, Python with PyGObject, GTK4 and gtk4-layer-shell, foot, Folio, Chrome or Chromium, OpenSSL, curl, unzip, a C build toolchain, Wayland development files, xkbcommon and Pango/Cairo. The installer checks the compositor and keyboard dependencies. [webOS SDK Redux](https://github.com/webOSArchive/webOS-SDK-Redux)
3. From this directory, run the installer as your usual Linux user. It uses sudo for the host account, udev and systemd setup. Release hashes and the keyboard revision are pinned in `fetch-components`. An existing download cache can be supplied with `TOUCHPAD_CACHE`.

```bash
./install
# For an SDK outside PATH:
NOVACOM=/path/to/novacom PALM_BIN=/path/to/sdk/Current/bin ./install
```

4. Open **OpenDisplay webOS** on the tablet. The host retries when the app opens or the Wi-Fi connection returns. Tap **Terminal**, then **Keyboard**, to type. Close the webOS card to leave the desktop running on the host.

On first setup the installer creates the locked `touchdesk` Linux account, installs the host program under `/usr/local/lib/touchpad-omarchy`, enables `touchpad-omarchy.service`, and pairs the tablet. Server-account data lives under `/var/lib/touchdesk`. A dedicated seat broker has access to the virtual display. Pairing material lives outside the source checkout. The account is designed for a trusted household on a trusted host.

## Add Tailscale

First set up and test the home Wi-Fi connection. The host needs to be signed into the intended tailnet. Connect the tablet by USB again, then run the optional enrollment command.

```bash
./setup-tailnet
```

Open the Tailscale authorization link printed by the tablet on a modern phone or computer. Approve **hp-touchpad** in the same tailnet as the host. The setup uses the combined ARM executable from webOS Archive’s pinned **1.78.1** build, a dedicated webOS startup job, and private on-device identity storage. Budget 27 MiB of free space on the tablet’s `/var` volume. This is a community build for the original Palm/HP operating system. Treat its update cycle separately from the T410’s Tailscale client. Avoid starting a second VPN-manager instance of the same daemon. [webOS Archive’s native Tailscale work](https://github.com/webOSArchive/webos-vpn-profiles/blob/main/TAILSCALE-GUIDE.md) · [Tailscale device approval](https://tailscale.com/kb/1099/device-approval)

Linux apps opened in this desktop use the server’s tailnet identity and grants. Native webOS traffic uses the tablet’s identity. People who share the desktop account therefore share its network reach.

The optional setup records the tablet’s tailnet IPv4 address in the host configuration. The tablet accepts new tailnet desktop connections on TCP 49754 from the paired host’s tailnet address. On a tailnet with restricted grants, permit that host to reach the tablet on this port. The setup uses split tunneling, preserves the tablet’s Wi-Fi DNS, and leaves subnet advertisement, exit-node service and Tailscale SSH disabled. The household media controls retain their existing LAN configuration.

## Manage the actual tablet over Wi-Fi

Run `./setup-control` once from the host with the paired tablet on USB. It creates a separate operator certificate and installs a management service on the tablet. After setup, the server can check the tablet and launch either app over Wi-Fi. The **House Remote** action opens the existing household app or the separately provisioned [portable companion](house-remote/README.md). The TouchPad must have power and a working network connection.

```bash
sudo touchpad-omarchy-ctl status
sudo touchpad-omarchy-ctl launch-desktop --via tailnet
sudo touchpad-omarchy-ctl launch-house --via lan
```

The management listener uses mutual TLS on TCP 49756 and accepts the separate operator credential. Its worker runs as `nobody` and submits two fixed app IDs through the stock public PalmBus application manager. Status reports uptime and whether the receiver and decoder processes are running. The operator key stays root-readable on the server, outside the shared desktop account. On the tablet, `stop touchpad-control` stops management and removing `/var/palm/event.d/touchpad-control` disables its startup.

## House status on the server and TouchPad

The server monitor and TouchPad cycle through Devices, Operations, Lights, Solar, Power and Engineering every 15 seconds. The LCARS frame stays in place. Solar shows measured household power flowing between the array, battery, utility grid and house. On the TouchPad, tap a station to hold it and **Resume** to continue the cycle. [Console layout and setup](lcars/README.md)

## Playback and limits

- A Linux application playing a video renders it on the server. OpenDisplay encodes the resulting desktop image, and the tablet decodes that stream. The initial settings cap the stream at 20 fps and 3 Mbit/s with two encoder threads. The sender sends fewer frames when the desktop is still.
- For a movie or song stored on the tablet, use the native webOS player for local playback and sound. Desktop audio forwarding is unavailable in this Linux sender. Protected streaming services and TV or speaker playback should use their supported playback devices.
- The upstream TouchPad receiver supports basic single-touch pointer input and landscape display. Multitouch, modern DRM playback on the tablet, and a modern browser running locally are outside the tested setup. webOS screenshots can capture the hardware video plane as black.

## Diagnostics and removal

```bash
systemctl status touchpad-omarchy
journalctl -u touchpad-omarchy -b
sudo -u touchdesk env XDG_RUNTIME_DIR=/run/touchpad-omarchy/wl hyprctl -i 0 monitors
sudo -u touchdesk env XDG_RUNTIME_DIR=/run/touchpad-omarchy/wl hyprctl -i 0 configerrors
```

The remote monitor should be named `Virtual-1`. Check the receiver and decoder logs on the tablet (`/tmp/.codex-od-app-receiver.log` and `/tmp/.codex-od-decoder.log`) for negotiated resolution and increasing frame counts. The receiver's log calls the sender “Mac” even when the Linux sender connects. A visual check on the physical panel is the final display test.

To stop the host desktop and disable startup, run `sudo systemctl disable --now touchpad-omarchy`. On the tablet, use `stop touchpad-omarchy` and, if enabled, `stop touchpad-tailnet` from a developer shell. Removing their files from `/var/palm/event.d` disables future startup. To revoke the tablet’s tailnet membership, remove **hp-touchpad** in the Tailscale admin console. The dedicated Linux account’s home contains the household desktop’s saved files.

## Contributing

This companion lives under `poweredge-t410/touchpad-omarchy/` in the existing PowerEdge fork. It uses the packaged Omarchy desktop defaults and upstream OpenDisplay binaries. The project’s [agent workflow](AGENTS.md) includes Graft for local code-context queries, Archify for the desktop transport diagram, and separate coder and reviewer roles. From this directory, run `.agents/setup-context` once, then `.agents/context check`.
