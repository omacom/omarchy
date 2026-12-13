#!/usr/bin/python3 -I
"""Build a read-only, display-safe inventory from the Home Assistant SQLite recorder."""
import argparse
from collections import Counter, defaultdict
from contextlib import closing
import json
import math
import os
from pathlib import Path
import re
import sqlite3
import tempfile
import time

# All raw recorder values outside these enumerations and ranges stay private.
STATES = {
    "light": ("Light", {"on", "off"}),
    "update": ("Update", {"on", "off"}),
    "switch": ("Switch", {"on", "off"}),
    "media_player": ("Playback", {"playing", "paused", "idle", "off", "on", "standby", "buffering"}),
    "weather": ("Weather", {"clear-night", "cloudy", "exceptional", "fog", "hail",
                            "lightning", "lightning-rainy", "partlycloudy", "pouring",
                            "rainy", "snowy", "snowy-rainy", "sunny", "windy", "windy-variant"}),
}
SENSORS = {
    "power": ("Power", {"W", "kW"}, -1000000, 1000000),
    "temperature": ("Temperature", {"°C", "°F"}, -150, 500),
    "humidity": ("Humidity", {"%"}, 0, 100),
    "battery": ("Battery", {"%"}, 0, 100),
    "illuminance": ("Illuminance", {"lx"}, 0, 200000),
    "atmospheric_pressure": ("Air pressure", {"hPa", "mbar", "kPa", "inHg"}, 0, 2000),
    "energy": ("Energy", {"Wh", "kWh", "MWh"}, 0, 1000000000),
    "voltage": ("Voltage", {"V", "mV"}, 0, 100000),
    "signal_strength": ("Signal", {"dBm"}, -150, 0),
}
SPECIAL = {
    ("ipp", "marker"): ("Ink", {"%"}, 0, 100),
    ("ipp", "printer"): ("Printer", {"idle", "printing", "stopped", "processing"}),
    ("backup", "last_successful_automatic_backup_size"): ("Backup size", {"MiB", "GiB", "MB"}, 0, 1000000),
    ("backup", "backup_manager_state"): ("Backup", {"idle", "creating_backup", "receiving_backup", "restoring_backup", "blocked"}),
    ("upnp", "download_speed"): ("Download", {"KiB/s", "MiB/s", "kB/s", "Mbit/s"}, 0, 10000000),
    ("upnp", "upload_speed"): ("Upload", {"KiB/s", "MiB/s", "kB/s", "Mbit/s"}, 0, 10000000),
    ("plex", "plex"): ("Audience", {"watching"}, 0, 100000),
}
CONNECTION = ("Connection", {"on", "off"})
PRIORITY = ["Playback", "Light", "Switch", "Weather", *(v[0] for v in SPECIAL.values()),
            *(v[0] for v in SENSORS.values()), "Connection", "Update"]
PRIVATE_DOMAINS = {"alarm_control_panel", "camera", "device_tracker", "lock", "person", "siren"}
PRIVATE_PLATFORMS = {"mobile_app", "ring", "homekit_controller_alarm", "alarmo"}
PRIVATE_WORDS = re.compile(r"\b(alarm|camera|cctv|security|surveillance|doorbell|deadbolt|lock|occupancy|presence|motion|location|tracker|garage|baby|body|glucose|heart|blood)\b", re.I)
LATEST_ROW = """
SELECT CASE WHEN state = 'unavailable' THEN 'unavailable'
            WHEN state IS NULL OR state IN ('', 'unknown') THEN 'unknown'
            ELSE 'reported' END,
       CASE WHEN ? THEN state END, last_updated_ts,
       CASE WHEN ? THEN json_extract(a.shared_attrs, '$.unit_of_measurement') END
FROM states s LEFT JOIN state_attributes a ON a.attributes_id=s.attributes_id WHERE metadata_id=(SELECT metadata_id FROM states_meta WHERE entity_id=?)
ORDER BY last_updated_ts DESC, state_id DESC LIMIT 1
"""


def registry(config, name, key):
    return json.loads((config / ".storage" / name).read_text())["data"][key]


def sensitive_text(*fields):
    return bool(PRIVATE_WORDS.search(" ".join(str(f or "") for f in fields).replace("_", " ")))


def protected_device(device, entities):
    if sensitive_text(device.get("name"), device.get("name_by_user"), device.get("model"), device.get("manufacturer")):
        return True
    if any(isinstance(i, list) and len(i) == 2 and i[0] in PRIVATE_PLATFORMS
           for i in device.get("identifiers", [])):
        return True
    return any(domain(e) in PRIVATE_DOMAINS or e.get("platform") in PRIVATE_PLATFORMS for e in entities)


def domain(entity):
    return entity["entity_id"].partition(".")[0]


def excluded(entity):
    return bool(entity.get("disabled_by") or entity.get("hidden_by") or entity.get("entity_category") == "config")


def private_entity(entity):
    return (domain(entity) in PRIVATE_DOMAINS or entity.get("platform") in PRIVATE_PLATFORMS
            or sensitive_text(entity["entity_id"], entity.get("name"), entity.get("original_name"),
                              entity.get("device_class"), entity.get("original_device_class")))


def descriptor(entity, private):
    entity_domain = domain(entity)
    device_class = entity.get("device_class") or entity.get("original_device_class")
    if excluded(entity):
        return None
    # A doorbell can safely show battery health. Its recording state stays in HA.
    if entity_domain == "sensor" and device_class in {"battery", "signal_strength"}:
        return SENSORS[device_class]
    if entity_domain == "binary_sensor" and device_class == "connectivity":
        return CONNECTION
    if private or private_entity(entity):
        return None
    if entity_domain in STATES:
        return STATES[entity_domain]
    if entity_domain == "sensor":
        return SPECIAL.get((entity.get("platform"), entity.get("translation_key"))) or SENSORS.get(device_class)
    return None


def reading(spec, raw, timestamp, unit):
    if not spec or raw is None or not isinstance(timestamp, (int, float)) or not math.isfinite(timestamp) or timestamp <= 0:
        return None
    kind, allowed, *limits = spec
    if limits:
        if unit not in allowed:
            return None
        try:
            number = float(raw)
        except (ValueError, OverflowError):
            return None
        if not limits[0] <= number <= limits[1]:
            return None
        value = f"{number:.2f}".rstrip("0").rstrip(".")
    else:
        if raw not in allowed:
            return None
        if kind == "Connection":
            raw = "connected" if raw == "on" else "disconnected"
        elif kind == "Update":
            raw = "available" if raw == "on" else "current"
        value, unit = raw, ""
    return {"kind": kind, "value": value, "unit": unit, "updated_at": int(timestamp)}


def family(device, entities):
    domains = {domain(e) for e in entities}
    platforms = {e.get("platform") for e in entities}
    platforms.update(i[0] for i in device.get("identifiers", []) if isinstance(i, list) and len(i) == 2)
    model = str(device.get("model") or "").lower()
    if "cast" in platforms:
        if "hub" in model:
            return "Cast display"
        if any(word in model for word in ("speaker", "home", "mini", "audio")):
            return "Cast speaker"
        return "Cast device"
    if "plex" in platforms:
        return "Plex player" if "media_player" in domains else "Plex server"
    if "ring" in platforms and "doorbell" in model:
        return "Doorbell"
    if "camera" in domains:
        return "Camera"
    integration_names = {
        "mobile_app": "Mobile device", "ipp": "Printer", "upnp": "Router", "backup": "Backup",
        "generac_pwrcell": "Power system", "webostv": "LG TV", "roku": "Roku",
        "sun": "Sun", "google_translate": "Speech service", "met": "Weather",
    }
    for integration, label in integration_names.items():
        if integration in platforms:
            return label
    for d, label in (("media_player", "Media player"), ("light", "Light"), ("switch", "Switch"),
                     ("weather", "Weather"), ("sensor", "Sensor")):
        if d in domains:
            return label
    return "Device"


def aliases_from(path):
    if not path:
        return {}
    aliases = json.loads(path.read_text())
    if not isinstance(aliases, dict) or not all(isinstance(v, str) and re.fullmatch(r"[A-Za-z0-9][ A-Za-z0-9-]{0,28}", v) for v in aliases.values()):
        raise ValueError("Invalid display alias (use 1–29 letters, numbers, spaces or hyphens)")
    if len({v.casefold() for v in aliases.values()}) != len(aliases):
        raise ValueError("Duplicate display aliases")
    return aliases


# Generac PWRcell's entity unique IDs end in its sensor description key. This
# also works when an owner renames the entity, device, or friendly name.
SOLAR_KEYS = {"solar_power": "production", "home_power": "load", "net_power": "grid",
              "grid_import_power": "import", "grid_export_power": "export",
              "battery_power": "battery", "battery_state_of_charge": "soc"}
FLOW_MAX_AGE = 180


def solar_snapshot(db, entities, now):
    sources = defaultdict(lambda: defaultdict(list))
    for entity in entities:
        if entity.get("platform") != "generac_pwrcell" or excluded(entity) or private_entity(entity) or domain(entity) != "sensor":
            continue
        key = next((v for k, v in SOLAR_KEYS.items() if str(entity.get("unique_id") or "").endswith("_" + k)), None)
        if key and entity.get("device_id"):
            sources[entity["device_id"]][key].append(entity["entity_id"])
    # House totals and a battery from different installations cannot be combined.
    if len(sources) != 1:
        return {}
    frame = {}
    for key, ids in next(iter(sources.values())).items():
        if len(ids) != 1:
            continue
        # HA can override native W/kW per sensor. Read only the numeric state,
        # its own timestamp, and the unit recorded alongside that exact row.
        row = db.execute("""
            SELECT s.state, s.last_updated_ts, json_extract(a.shared_attrs, '$.unit_of_measurement')
            FROM states s LEFT JOIN state_attributes a ON a.attributes_id=s.attributes_id
            WHERE s.metadata_id=(SELECT metadata_id FROM states_meta WHERE entity_id=?)
            ORDER BY s.last_updated_ts DESC, s.state_id DESC LIMIT 1
        """, (ids[0],)).fetchone()
        if not row or row[2] not in ({"%"} if key == "soc" else {"W", "kW"}):
            continue
        try:
            value = float(row[0]) * (1000 if row[2] == "kW" else 1)
            updated = int(row[1])
        except (TypeError, ValueError, OverflowError):
            continue
        if not math.isfinite(value) or not 0 < updated <= now or abs(value) > 1000000:
            continue
        if key == "soc":
            if not 0 <= value <= 100:
                continue
        elif now - updated > FLOW_MAX_AGE or (key not in {"battery", "grid"} and value < 0):
            continue
        frame[key] = {"value": round(value, 2), "updated_at": updated}

    for signed, positive, negative in (("grid", "import", "export"), ("battery", "discharge", "charge")):
        sample = frame.pop(signed, None)
        if sample:
            frame[positive] = {**sample, "value": max(0, sample["value"])}
            frame[negative] = {**sample, "value": max(0, -sample["value"])}
    if frame.get("import", {}).get("value", 0) > 0 and frame.get("export", {}).get("value", 0) > 0:
        # Conflicting independent rows cannot establish a direction.
        del frame["import"], frame["export"]
    return frame


def lighting_snapshot(db, entities, circuits, blocked_devices):
    native = {e["entity_id"]: e for e in entities if domain(e) == "light"}
    disabled = {e["entity_id"] for e in entities if excluded(e) or private_entity(e) or e.get("device_id") in blocked_devices}
    recorded = {r[0] for r in db.execute("SELECT entity_id FROM states_meta WHERE entity_id GLOB 'light.*'")}
    candidates = sorted((native.keys() | recorded | circuits.keys()) - disabled)
    rows = []
    for entity_id in candidates:
        if sensitive_text(entity_id):
            continue
        state = db.execute(LATEST_ROW, (True, False, entity_id)).fetchone()
        if entity_id not in native and entity_id not in circuits and (not state or state[1] is None):
            continue  # An orphaned recorder metadata row does not establish a present light.
        valid = state and state[1] in {"on", "off", "unavailable", "unknown"}
        timestamp = int(state[2]) if valid and isinstance(state[2], (float, int)) and math.isfinite(state[2]) and state[2] > 0 else None
        rows.append({"label": circuits.get(entity_id, f"Light {len(rows) + 1:02d}"),
                     "state": state[1] if timestamp else "unknown", "updated_at": timestamp})
    return rows


def collect(config, aliases, circuits=None):
    circuits = circuits or {}
    if any(not re.fullmatch(r"(?:light|switch)\.[a-z0-9_]+", key) for key in circuits):
        raise ValueError("A lighting circuit must reference an HA light or switch entity")
    devices = registry(config, "core.device_registry", "devices")
    linked = defaultdict(list)
    all_entities = registry(config, "core.entity_registry", "entities")
    for entity in all_entities:
        linked[entity.get("device_id")].append(entity)

    counters = Counter()
    rows = []
    database = (config / "home-assistant_v2.db").resolve().as_uri() + "?mode=ro"
    with closing(sqlite3.connect(database, uri=True, timeout=2)) as db:
        db.execute("PRAGMA query_only=ON")
        db.execute("BEGIN")
        now = int(time.time())
        disabled_devices = {d["id"] for d in devices if d.get("disabled_by")}
        private_devices = {d["id"] for d in devices if protected_device(d, linked[d["id"]])}
        blocked_devices = disabled_devices | private_devices
        solar = solar_snapshot(db, [e for e in all_entities if e.get("device_id") not in blocked_devices], now)
        lights = lighting_snapshot(db, all_entities, circuits, blocked_devices)
        for device in sorted(devices, key=lambda d: (d.get("created_at") or "", d["id"])):
            entities = linked[device["id"]]
            private = device["id"] in private_devices
            category = family(device, entities)
            counters[category] += 1
            label = aliases.get(device["id"], f"{category} {counters[category]:02d}")
            statuses = set()
            latest = {}
            if not device.get("disabled_by"):
                for entity in entities:
                    if excluded(entity):
                        continue
                    spec = descriptor(entity, private)
                    state = db.execute(LATEST_ROW, (spec is not None, bool(spec and len(spec) == 4), entity["entity_id"])).fetchone()
                    if not state:
                        statuses.add("unknown")
                        continue
                    status, value, timestamp, unit = state
                    statuses.add(status)
                    item = reading(spec, value, timestamp, unit)
                    if item and (item["kind"] not in latest or item["updated_at"] > latest[item["kind"]]["updated_at"]):
                        latest[item["kind"]] = item
            availability = ("disabled" if device.get("disabled_by") else
                            "reported" if "reported" in statuses else
                            "unavailable" if statuses == {"unavailable"} else "unknown")
            rows.append({"label": label, "availability": availability,
                         "readings": [latest[k] for k in PRIORITY if k in latest][:3]})

    return {"version": 1, "collected_at": now, "device_count": len(rows), "devices": rows,
            "solar": solar, "lights": lights}


def write_snapshot(path, frame):
    with tempfile.NamedTemporaryFile(dir=path.parent, prefix=".ha-devices-", delete=False) as f:
        temporary = Path(f.name)
        try:
            f.write(json.dumps(frame, allow_nan=False).encode())
            f.flush()
            os.fchmod(f.fileno(), 0o640)
            os.fsync(f.fileno())
            os.replace(temporary, path)
        finally:
            temporary.unlink(missing_ok=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--config", required=True, type=Path)
    parser.add_argument("--aliases", type=Path, help="Local JSON map from HA device registry IDs to approved display names")
    parser.add_argument("--circuits", type=Path, help="Local map of confirmed lighting entities to approved display labels")
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    write_snapshot(args.output, collect(args.config, aliases_from(args.aliases), aliases_from(args.circuits)))


if __name__ == "__main__":
    main()
