# PowerEdge T410 server health in Home Assistant

This setup checks six physical disks behind a PERC 6/i, chassis ambient temperature and ECC counters. A systemd timer collects a snapshot every five minutes. Home Assistant reads it locally and shows stale data as such after 15 minutes. The commands only read hardware health.

## Tested hardware

| Component | Linux support |
| --- | --- |
| Dell PERC 6/i Adapter | `megaraid_sas`, with physical-disk SMART via `smartctl -d megaraid,N` |
| Two Broadcom BCM5716 ports | `bnx2` and Broadcom Linux firmware |
| Matrox G200eW | `mgag200` for VGA console |
| ECC and chassis monitoring | `i7core_edac` and local IPMI |

Tested on a PowerEdge T410 with BIOS 1.14.0 and Omarchy kernel 7.3.6-11. Dell publishes the [T410 BIOS](https://www.dell.com/support/home/en-uk/drivers/driversdetails?driverid=5hxjr) and [PERC 6/i Adapter firmware](https://www.dell.com/support/home/en-ca/drivers/driversdetails?driverid=3p52k) separately. Check the controller model and installed firmware before planning any update.

## Setup

1. Install Python 3, smartmontools and ipmitool on the Linux host. Run `sudo smartctl --scan-open` and `sudo ipmitool sdr type Temperature` to confirm access. The example uses MegaRAID disk IDs 0–5 on `/dev/bus/0`. Adjust the collector and dashboard together if your inventory differs.
2. Copy `t410-health-data.py` and `server-health.yaml` into your Home Assistant configuration directory. The example assumes this directory is mounted at `/config` in the Home Assistant container.
3. Make a local copy of the service file. Replace `REPLACE_UID`, `REPLACE_GID`, and `/REPLACE_CONFIG_DIR` with the host UID, GID, and absolute configuration path for the account that owns your Home Assistant files. The collector runs with hardware access and passes its JSON to a writer running as that account.
4. Install the files and start an initial collection.

   ```bash
   sudo install -D -m 0755 t410-home-health /usr/local/libexec/t410-home-health
   sudo install -m 0644 t410-home-health.service t410-home-health.timer /etc/systemd/system/
   sudo systemctl daemon-reload
   sudo systemctl enable --now t410-home-health.timer
   sudo systemctl start t410-home-health.service
   ```

5. Merge the example's `command_line` sensor and `lovelace.dashboards` entry into your existing Home Assistant configuration without duplicating top-level keys. Validate the configuration, restart Home Assistant, then open **Server Health** in the sidebar.

The dashboard reports physical disk SMART status. RAID virtual-disk state, rebuild progress and cache battery health require separate controller telemetry.

To remove the setup, disable the timer with `sudo systemctl disable --now t410-home-health.timer`, stop the service and remove its installed files. Remove the added Home Assistant entries and files, then validate and restart Home Assistant.

## HP TouchPad desktop and media remote

The Wi-Fi HP TouchPad can use a separate Omarchy desktop on the T410, decode the desktop stream locally, and control configured Home Assistant media players. The companion includes USB pairing, LAN and optional Tailscale transport, and hardware verification. [TouchPad Omarchy setup](touchpad-omarchy/README.md) · [House Remote setup](touchpad-omarchy/house-remote/README.md)
