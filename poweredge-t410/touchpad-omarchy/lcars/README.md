# LCARS house status

The server monitor and Wi-Fi TouchPad show Home Assistant readings in fixed positions. The desktop console uses the broad elbows, segmented rails and compact readout columns of the original local engineering screen. The Enterprise-D operations station and the Okudas’ *Operational Status* production artwork informed the shape and color of the rails. [Enterprise-D operations station image](https://www.masterreplicas.co.uk/products/star-trek-desk-mat-u-s-s-enterprise-ncc-1701-d-ops-station) · [TNG production paste-ups](https://propstoreauction.com/lot-details/index/catalog/397/lot/139465/1515-Michael-and-Denise-Okuda-Collection-Set-of-Four-Annotated-Computer-Paste-Ups-STAR-TREK-THE-NEXT-GENERATION-1987-1994)

![Fixed LCARS console with illustrative device and server readings](../evidence/lcars-fixed.png)

## Read the console

The upper readouts summarize the house. Device labels and their latest readings sit together in the inventory. The server supplies the Linux CPU trace, IPMI chassis watts and hardware readings. The tablet decodes the desktop video over its paired connection.

After 150 seconds of inactivity on the tested server, Omarchy opens the local saver. At 300 seconds the native Wayland session lock takes over and continues displaying the wall. Type or click to show the usual password prompt. After ten seconds of inactivity the prompt gives way to the readout. The lock keeps the display powered while the server is awake.

Every 15 seconds the center instrument advances through **Devices → Operations → Lights → Solar → Power → Engineering**. The frame stays put and each screen has its own heading. On the TouchPad, selecting a station or browsing with **Prev** and **Next** holds it. **Resume** continues the cycle; **Hold** pauses it while readings keep updating.

### Solar and lights

The Solar station draws an original schematic inspired by the Enterprise-D engineering display. Pulses travel from the solar array to the central power bus, from the bus to the house, and in the measured direction on the battery and grid connections. The diagram uses the Generac PWRcell Home Assistant integration. It reads PV production, house load, grid import/export, battery charge/discharge and state of charge. Watts from separate channels may have different observation times. Zero or missing power produces a stationary branch. A flow reading expires after three minutes. [Enterprise-D engineering panel](https://www.tng-picard.com/collection/enterprise-d-graphic-lcars-panel) · [Animated solar preview with demo readings](../evidence/lcars-solar.mp4)

![LCARS solar power distribution with illustrative readings](../evidence/lcars-solar.png)

Lights shows each lighting circuit's last recorded on/off state and age. Enabled Home Assistant light entities appear automatically. To include a wall switch that operates a fixture, add its entity ID and display label to the owner-only local file `/etc/touchpad-omarchy/ha-circuits.json`, for example `{"switch.example_wall_switch": "Reading Light"}`. The collector reads on the next scheduled run. The lighting station is read-only.

The desktop samples what the server has collected every two seconds. The Home Assistant collector refreshes every 30 seconds. Home Assistant entity timestamps show when the recorder last stored a state. A switch can keep its state for hours. Devices with missing history, disabled entries and recorded unavailability have distinct meanings. Entities with no attached registry device can contribute to an entity count without producing a device row.

## Connect Home Assistant

On the server that runs the display, point the installer at the Home Assistant configuration directory and its local Linux account. This setup supports the local SQLite recorder. The TouchPad host setup provides the `touchdesk` group used for read access.

```bash
sudo ./lcars/install-ha-devices /path/to/home-assistant HA_ACCOUNT DESKTOP_ACCOUNT
systemctl status "touchpad-ha-devices@HA_ACCOUNT.timer"
```

The collector opens the recorder read-only and exports device statuses, selected readings and their timestamps to `/var/lib/touchpad-telemetry/ha-devices.json`. The systemd unit has no network access. Display aliases can be set locally in `/etc/touchpad-omarchy/ha-aliases.json`, mapping registry device IDs to short household names. The device row shows that alias or a category such as printer, Cast speaker or router. Each device can show up to three distinct readings. Examples include playback state, printer ink, upload and download rates, battery level and temperature. Device IDs, media titles and live camera content stay off the wall. Data missing or more than 15 minutes old is labeled. A fresh export can still contain an older observation.

### Snapshot ownership and upgrades

Use distinct HA and display accounts if the display must not read the recorder. The collector runs with the HA UID and primary group, no supplementary groups, and no network. Only its completed output (up to 8 MiB) passes through a pipe to the root publisher. The publisher replaces `ha-devices.json` atomically in the root-controlled telemetry directory. Each new file has read access for `touchdesk` and the configured desktop UID, no access for others, and no non-root write access. No default ACL or reader grant is installed on the HA source or state directory. The previous published snapshot survives a failed refresh.

On upgrade the installer removes only the known root-owned link to `/var/lib/touchpad-ha/ha-devices.json`, without following it. Until the first successful refresh there may be no inventory. The old HA-owned state directory and its historical ACLs are left untouched and are no longer used; an administrator can review and retire it separately. Other links, hard-linked or overly permissive snapshots, and non-root-controlled publication directories stop installation. Inspect and move unexpected entries aside before retrying; do not recursively change ownership or permissions. After deployment, `getfacl -p /var/lib/touchpad-telemetry{,/ha-devices.json}` shows the directory and snapshot grants.

For IPMI and disk temperatures on a second T410, follow the [optional hardware collector setup](t410/README.md).

## Install the display

From the project directory on the Omarchy host, run these commands as the desktop user. The saver installer uses sudo for the shared reader and images.

```bash
./lcars/install-saver
./lcars/install-secure-lock
omarchy-shell idle status
omarchy-shell lock status
systemctl --user status lcars-screensaver
```

The second command builds the managed native lock plugin with the same QML components as the idle saver and keeps its PAM flow. On subsequent installs, `install-saver` also refreshes the active managed lock provider while the session is unlocked. Rerun it after Omarchy upgrades. To restore the stock lock provider use the command below. To stop the pre-lock overlay, disable its user service separately.

```bash
omarchy plugin disable "$(id -un).lcars-lock"
systemctl --user disable --now lcars-screensaver
```

The main TouchPad installer supplies the GTK status pages and the shared images as part of the dedicated desktop setup. USB pairing and a tablet are unnecessary for a local-monitor-only installation. The installed Python sampler can also produce one frame for checking data access as the desktop user.

```bash
python3 -u /usr/local/lib/touchpad-omarchy/lcars_status.py | head -n 1
```

The original artwork can be regenerated with Python and Pycairo by running `python3 lcars/art/render.py`. The checked-in sprite strips run directly on both interfaces.

## Visual verification

The original engineering screen, the intervening rotating layout and the fixed house console were captured with illustrative data in an isolated compositor. The short recording shows the readings updating in place. [Original engineering screen](../evidence/lcars-before.png) · [Former rotating layout](../evidence/lcars-after.png) · [Fixed console recording](../evidence/lcars-fixed.mp4)
