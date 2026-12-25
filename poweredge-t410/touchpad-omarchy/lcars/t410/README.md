# Optional PowerEdge T410 hardware readings

The POWER and ENGINEERING cards can display chassis input watts, ambient and disk temperatures, monitored SMART disk counts, and ECC counters. Linux utilization and the separate Home Assistant device cards work independently of this collector.

The service hook runs after each successful `t410-home-health.service` sample, normally every five minutes. It reads local IPMI's `System Level` meter and the existing health JSON. A child running as your desktop account reads the source file. The published JSON contains only numeric hardware fields. Each `disk_N` entry counts as one monitored slot, and only an explicit SMART `OK` counts as healthy. Unavailable monitored slots remain in the denominator. The original hardware timestamp is retained even if a more recent power reading arrives.

## Install

1. Install the [T410 health service and timer](https://github.com/smilidon/omarchy-t410/tree/quattro/poweredge-t410) and confirm that the service is writing `t410-health.json`. Install the TouchPad host to create its `touchdesk` group. The collector uses Python 3, systemd and POSIX ACL tools (`acl` on Arch). Install `ipmitool` and configure local IPMI for chassis watts.
2. From this directory, run the installer as the account that owns the local Omarchy session. Pass the actual path to its health snapshot. The restricted reader uses only the desktop account’s UID and primary group; access through a supplementary group alone is not sufficient.

   ```sh
   ./install /path/to/t410-health.json
   ```

3. Check the initial snapshot and confirm that the timer is active.

   ```sh
   python3 -m json.tool /var/lib/touchpad-telemetry/summary.json
   systemctl status t410-home-health.timer
   ```

The installer writes the local source path to root-only `/etc/lcars-t410.json`. It publishes an initial summary, then lets the existing health timer drive updates. Each replacement of `/var/lib/touchpad-telemetry/summary.json` is atomic. The desktop account and the `touchdesk` group can read that file. The collector grants traversal on the telemetry directory and sets the file ACL each time. If the system already has a different collector writing `summary.json`, keep that collector. A missing meter or unreadable health file leaves its fields absent so the cards can show their unavailable state.

## Remove the optional collector

Remove `/etc/systemd/system/t410-home-health.service.d/lcars-t410.conf`, `/usr/local/libexec/lcars-t410-report` and `/etc/lcars-t410.json`, then run `sudo systemctl daemon-reload`. When this collector owns it, you can also remove `/var/lib/touchpad-telemetry/summary.json`. The adjacent device export belongs to the separate Home Assistant collector.
