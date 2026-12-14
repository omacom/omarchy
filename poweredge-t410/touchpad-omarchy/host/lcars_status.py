#!/usr/bin/python3
"""LCARS status cards shared by the tablet desktop and the local idle display."""
from collections import Counter
import json
import math
import os
from pathlib import Path
import shutil
import time


SUMMARY = Path("/var/lib/touchpad-telemetry/summary.json")
STATIONS = ("DEVICES", "OPERATIONS", "LIGHTS", "SOLAR", "POWER", "ENGINEERING")
PAGE_NAMES = STATIONS
STATION_SECONDS = 15
SOLAR_CHANNELS = ("production", "load", "import", "export", "charge", "discharge", "soc")
GROUP_SIZE = 3
INTERVAL = 2
MAX_AGE = 900
FLOW_MAX_AGE = 180
EMPTY = "—"


def clock(value):
    try:
        return time.strftime("%H:%M:%S", time.localtime(value)) if value else EMPTY
    except (OverflowError, OSError, ValueError):
        return EMPTY


def number(value):
    return type(value) is int or type(value) is float and math.isfinite(value)


def counts(summary, group, fields):
    items = summary.get(group)
    if not isinstance(items, dict):
        return None
    if any(type(value) is not int or value < 0 for value in items.values()):
        return None
    return {key: items.get(key, 0) for key in fields}


class Snapshot:
    def __init__(self, path, timestamp, validate):
        self.path = path
        self.timestamp = timestamp
        self.validate = validate
        self.last_good = {}

    def read(self, now):
        try:
            data = json.loads(self.path.read_text())
            timestamp = data.get(self.timestamp) if isinstance(data, dict) else None
            if not number(timestamp) or not 0 < timestamp <= now + INTERVAL or not self.validate(data):
                raise ValueError("Invalid telemetry snapshot")
        except (OSError, ValueError):
            return self.last_good, "STALE" if self.last_good else "NO SAMPLE"
        self.last_good = data
        return data, "STALE" if now - timestamp > MAX_AGE else "SAMPLED"


def valid_inventory(data):
    devices = data.get("devices")
    if data.get("version") != 1 or not isinstance(devices, list) or data.get("device_count") != len(devices):
        return False
    for device in devices:
        if not isinstance(device, dict) or not isinstance(device.get("label"), str):
            return False
        if device.get("availability") not in ("reported", "unavailable", "unknown", "disabled"):
            return False
        if not isinstance(device.get("readings"), list):
            return False
        for reading in device["readings"]:
            if not isinstance(reading, dict) or not isinstance(reading.get("kind"), str):
                return False
            if not isinstance(reading.get("value"), str) and not number(reading.get("value")):
                return False
            if not isinstance(reading.get("unit", ""), str):
                return False
    return True


def reading_age(timestamp, now):
    if not number(timestamp) or not 0 < timestamp <= now:
        return "age unknown"
    seconds = int(now - timestamp)
    for unit, duration in (("d", 86400), ("h", 3600), ("m", 60)):
        if seconds >= duration:
            return f"{seconds // duration}{unit}"
    return "<1m"


def format_reading(reading, now):
    age = reading_age(reading.get("updated_at"), now)
    unit = reading.get("unit", "")
    gap = " " if unit and unit != "%" else ""
    return f"{reading['kind']} {reading['value']}{gap}{unit} ({age})"


def device_cards(inventory, now):
    devices = inventory.get("devices", [])
    if not devices:
        line = "No devices in the HA registry export." if inventory else "Home Assistant device export unavailable."
        return [[line]]
    rows = []
    for device in devices:
        readings = [format_reading(reading, now) for reading in device["readings"]]
        values = "  ·  ".join(readings) if readings else "No shared reading"
        rows.append(f"{device['label']}    {device['availability']}    {values}")
    cards = []
    for start in range(0, len(rows), GROUP_SIZE):
        group = rows[start:start + GROUP_SIZE]
        cards.append([
            f"Home Assistant   ·   devices {start + 1}–{start + len(group)} of {len(rows)}",
            *group,
            "Last recorded states   ·   ages show time since the entity updated.",
        ])
    return cards


def solar_channels(inventory, fresh, now):
    source = inventory.get("solar")
    channels = {}
    if not isinstance(source, dict):
        return channels
    for key in SOLAR_CHANNELS:
        item = source.get(key)
        if not isinstance(item, dict):
            continue
        value, ts = item.get("value"), item.get("updated_at")
        if not number(value) or not 0 <= value <= (100 if key == "soc" else 1000000):
            continue
        if not number(ts) or not 0 < ts <= now + INTERVAL:
            continue
        channels[key] = {"value": value, "updated_at": ts,
                         "live": fresh and now - ts <= (MAX_AGE if key == "soc" else FLOW_MAX_AGE)}
    return channels


def light_rows(inventory):
    rows = inventory.get("lights")
    if not isinstance(rows, list):
        return None
    return [row for row in rows if isinstance(row, dict) and isinstance(row.get("label"), str)
            and row.get("state") in ("on", "off", "unknown", "unavailable")]


def stamp(source, status, sample, now):
    return f"{source}   {status}   {clock(sample)}   /   VIEW   {clock(now)}   /   2 SEC REFRESH"


class StatusReader:
    def __init__(self, path=SUMMARY, inventory_path=None):
        self.summary = Snapshot(path, "sample", lambda _data: True)
        self.inventory = Snapshot(inventory_path or path.with_name("ha-devices.json"), "collected_at", valid_inventory)
        self.last_cpu = None

    def cpu(self):
        ticks = [int(v) for v in Path("/proc/stat").read_text().splitlines()[0].split()[1:9]]
        total, idle = sum(ticks), sum(ticks[3:5])
        previous = self.last_cpu
        self.last_cpu = total, idle
        if previous is None or total <= previous[0] or idle < previous[1]:
            return "sampling…"
        load = 100 * (1 - (idle - previous[1]) / (total - previous[0]))
        return f"{min(100, max(0, load)):.1f}%"

    def read(self):
        now = time.time()
        data, status = self.summary.read(now)
        inventory, ha_status = self.inventory.read(now)
        h = data.get("health")
        h = {key: value for key, value in h.items() if number(value)} if isinstance(h, dict) else {}
        entities = counts(data, "entities", ("reported", "unavailable", "unknown", "disabled", "unrecorded"))
        cpu = self.cpu()
        mem = {row.split(":")[0]: int(row.split()[1]) for row in Path("/proc/meminfo").read_text().splitlines()}
        memory_used_gib = (mem["MemTotal"] - mem["MemAvailable"]) / 1048576
        memory_total_gib = mem["MemTotal"] / 1048576
        disk_path = Path("/var/lib/touchdesk")
        disk = shutil.disk_usage(disk_path if disk_path.is_dir() else "/")
        used = 100 * disk.used / disk.total
        load = "  /  ".join(f"{v:.2f}" for v in os.getloadavg())
        watts = data.get("watts")
        metered = number(watts) and watts >= 0
        value = f"{watts:g} W" if metered else "No meter reading"

        power = [
            f"Chassis input     {value}     /     IPMI · System Level",
            f"CPU utilization     {cpu}     /     Linux · /proc/stat",
            "Chassis power comes from the IPMI meter.",
        ]
        healthy = h.get("healthy_disks")
        total_disks = h.get("total_disks")
        disk_health = EMPTY if healthy is None else str(healthy)
        if total_disks is not None:
            disk_health += f" / {total_disks}"
        engineering = [
            f"Memory in use     {memory_used_gib:.1f} / {memory_total_gib:.1f} GiB     ·     filesystem {used:.0f}% used",
            f"Load average     {load}     (1 / 5 / 15 min)",
            f"Chassis     {h.get('ambient_c', EMPTY)} °C     ·     hottest disk {h.get('max_disk_c', EMPTY)} °C     ·     SMART OK {disk_health}",
            f"Linux /proc + statvfs   ·   T410 hardware health at {clock(h.get('sample_time'))}",
        ]
        cards = device_cards(inventory, now)
        ha_ops = []
        devices = inventory.get("devices", [])
        availability = Counter(device["availability"] for device in devices)
        if inventory:
            ha_ops.extend([
                f"HA registry   ·   {inventory['device_count']} devices   ·   {availability['reported']} last reported",
                f"{availability['unavailable']} last unavailable   ·   {availability['unknown']} unknown   ·   {availability['disabled']} disabled",
            ])
        else:
            ha_ops.append("Home Assistant device export unavailable.")
        if entities is not None:
            ha_ops.append(f"HA entities   ·   {sum(entities.values())} registered   ·   {entities['reported']} last reported")
        if ha_status == "STALE":
            ha_ops.append("Home Assistant export stale.")
        alerts = []
        if status != "SAMPLED":
            alerts.append(f"Telemetry: {status}")
        if not 0 <= now - h.get("sample_time", 0) <= MAX_AGE:
            alerts.append("Hardware health sample missing or stale.")
        else:
            if healthy is None or total_disks is None:
                alerts.append("Disk health coverage unavailable.")
            elif healthy != total_disks:
                alerts.append("Check SMART disk health.")
            if h.get("ce_count") or h.get("ue_count"):
                alerts.append("Check ECC counters.")
            if h.get("ce_count") is None or h.get("ue_count") is None:
                alerts.append("ECC counter coverage unavailable.")
        if used >= 90:
            alerts.append("Filesystem usage ≥ 90%.")
        if not metered:
            alerts.append("Chassis power reading unavailable.")
        if not alerts:
            alerts.append("Server hardware, filesystem and power checks clear.")
        hardware_stamp = stamp("SERVER", status, data.get("sample"), now)
        ha_stamp = stamp("HOME ASSISTANT", ha_status, inventory.get("collected_at"), now)
        solar = solar_channels(inventory, ha_status == "SAMPLED", now)
        lights = light_rows(inventory)
        if lights is None:
            light_page = ["Lighting data unavailable."]
        else:
            light_page = [f"{lamp['label']}   ·   {lamp['state']}   ·   {reading_age(lamp.get('updated_at'), now)}"
                          for lamp in lights] or ["No lights reported."]
        solar_page = [f"{name.title()}   {item['value']:g} {'%' if name == 'soc' else 'W'}" +
                      ("" if item['live'] else "   ·   last reading")
                      for name, item in solar.items()] or ["Solar telemetry unavailable."]
        return {
            "stations": STATIONS,
            "station_seconds": STATION_SECONDS,
            "console": {
                "solar": solar,
                "lights": lights,
                "devices": devices,
                "counts": {key: availability[key] for key in ("reported", "unknown", "unavailable", "disabled")} if inventory else {},
                "ha_status": ha_status,
                "ha_sample": inventory.get("collected_at"),
                "server_status": status,
                "server_sample": data.get("sample"),
                "health_sample": h.get("sample_time"),
                "watts": watts if metered else None,
                "cpu": cpu,
                "memory_used_gib": round(memory_used_gib, 1),
                "memory_total_gib": round(memory_total_gib, 1),
                "disk_used_pct": round(used),
                "healthy_disks": healthy,
                "total_disks": total_disks,
                "ambient_c": h.get("ambient_c"),
                "max_disk_c": h.get("max_disk_c"),
                "now": now,
                "clock": clock(now),
            },
            "pages": {"DEVICES": cards[0], "OPERATIONS": ha_ops + alerts, "LIGHTS": light_page,
                      "SOLAR": solar_page, "POWER": power, "ENGINEERING": engineering},
            "device_pages": cards,
            "device_page": 0,
            "device_count": inventory.get("device_count"),
            "device_page_count": len(cards),
            "page_stamps": {name: hardware_stamp if name in ("POWER", "ENGINEERING") else ha_stamp for name in STATIONS},
            "fresh": status == "SAMPLED",
            "page_fresh": {
                "LIGHTS": ha_status == "SAMPLED" and lights is not None,
                "SOLAR": any(item["live"] for key, item in solar.items() if key != "soc"),
                "POWER": status == "SAMPLED" and metered,
                "ENGINEERING": status == "SAMPLED" and 0 <= now - h.get("sample_time", 0) <= MAX_AGE,
                "DEVICES": ha_status == "SAMPLED" and bool(inventory.get("devices")),
                "OPERATIONS": ha_status == "SAMPLED",
            },
            "stamp": hardware_stamp,
        }


if __name__ == "__main__":
    reader = StatusReader()
    try:
        while True:
            print(json.dumps(reader.read(), ensure_ascii=False, allow_nan=False), flush=True)
            time.sleep(INTERVAL)
    except BrokenPipeError:
        pass
