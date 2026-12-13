# LCARS house status

The server monitor and Wi-Fi TouchPad share a read-only view of Home Assistant. The devices page cycles through the registry, including devices with no usable reading. The operations page summarizes availability. Two secondary pages show the Linux server's power and engineering readings.

![Four animated LCARS instruments for power, engineering, devices and operations](art/preview.gif)

| Display | What it shows | Where the readings originate |
| --- | --- | --- |
| Devices · scanner | Groups of registered devices, with available measurements or playback and switch states | Home Assistant device and entity registries and the most recent recorded state |
| Operations · command insignia | Device availability and alerts | Home Assistant inventory, supplemented by server health checks |
| Engineering · ship schematic | Load, memory, filesystem, chassis and disk temperatures, SMART status | Linux and the T410 hardware health report |
| Power · warp core | Chassis input watts and CPU utilization | The IPMI System Level meter and Linux CPU counters |

The server collects, formats and renders the data. The tablet decodes the desktop video over the existing paired connection. Each instrument has twelve original animation frames played at four frames per second. Motion identifies the active instrument. Numeric measurements come from the corresponding source. A stale or missing source freezes its instrument and the card reports the available timestamps.

## Read the wall

After 150 seconds of inactivity on the tested server, Omarchy opens the local saver. At 300 seconds the native Wayland session lock takes over and continues displaying the wall. Type or click to show the usual password prompt. After ten seconds of inactivity the prompt gives way to the readout. The lock keeps the display powered while the server is awake.

Every 20 seconds the screen changes its composition and position. Each two-minute circuit visits Devices three times, interleaved with Operations, Engineering and Power. The device list advances every ten seconds it is on screen, continuing where it left off at the next visit. This moves static text and graphics to reduce prolonged exposure in one spot.

On the tablet, Devices opens first. Tap **Next** or **Prev** to move immediately, or wait ten seconds for the next three devices. **Back** returns to the status page selector.

The desktop samples what the server has collected every two seconds. The Home Assistant collector refreshes every 30 seconds. Home Assistant entity timestamps show when the recorder last stored a state. A switch can keep its state for hours. Devices with missing history, disabled entries and recorded unavailability have distinct meanings. Entities with no attached registry device can contribute to an entity count without producing a device row.

## Connect Home Assistant

On the server that runs the display, point the installer at the Home Assistant configuration directory and its local Linux account. This setup supports the local SQLite recorder. The TouchPad host setup provides the `touchdesk` group used for read access.

```bash
sudo ./lcars/install-ha-devices /path/to/home-assistant HA_ACCOUNT DESKTOP_ACCOUNT
systemctl status "touchpad-ha-devices@HA_ACCOUNT.timer"
```

The collector opens the recorder read-only and exports device statuses, selected readings and their timestamps to `/var/lib/touchpad-telemetry/ha-devices.json`. The systemd unit has no network access. Display aliases can be set locally in `/etc/touchpad-omarchy/ha-aliases.json`, mapping registry device IDs to short household names. The device row shows that alias or a category such as printer, Cast speaker or router. Each device can show up to three distinct readings. Examples include playback state, printer ink, upload and download rates, battery level and temperature. Device IDs, media titles and live camera content stay off the wall. Data missing or more than 15 minutes old is labeled. A fresh export can still contain an older observation.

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

The second command builds a clone of the installed Omarchy lock plugin, keeps its PAM flow and substitutes the status wall for the blank display. Rerun it after Omarchy upgrades. To restore the stock lock provider use the command below. To stop the pre-lock overlay, disable its user service separately.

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

The two screenshots show the retired engineering-only layout and the rotating devices layout at the same output size. Both use illustrative data in an isolated compositor. The animated preview above uses the actual sprite sheets. Live acceptance checks used the private server's telemetry on the separate tablet desktop and in an isolated native session lock. On the real T410, the session subsequently reported locked and secure with PAM ready, its status reader running, and VGA display power on. [Earlier screen](../evidence/lcars-before.png) · [Devices screen](../evidence/lcars-after.png)
