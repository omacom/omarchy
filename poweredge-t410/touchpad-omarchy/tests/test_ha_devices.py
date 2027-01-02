import json
from pathlib import Path
import sqlite3
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "host"))
import ha_devices


class HomeAssistantInventoryTest(unittest.TestCase):
    def test_private_states_and_missing_recorder_rows(self):
        with tempfile.TemporaryDirectory() as tmp:
            config = Path(tmp)
            storage = config / ".storage"
            storage.mkdir()
            devices = [{"id": str(i)} for i in range(1, 8)]
            devices[-1]["disabled_by"] = "user"
            entities = []
            db = sqlite3.connect(config / "home-assistant_v2.db")
            db.executescript("""
                CREATE TABLE states_meta(metadata_id INTEGER PRIMARY KEY, entity_id TEXT UNIQUE);
                CREATE TABLE states(state_id INTEGER PRIMARY KEY, metadata_id INTEGER, state TEXT, last_updated_ts REAL, attributes_id INTEGER);
                CREATE TABLE state_attributes(attributes_id INTEGER PRIMARY KEY, shared_attrs TEXT);
                CREATE INDEX state_search ON states(metadata_id, last_updated_ts);
            """)

            def add(device, entity, *states, **metadata):
                key = len(entities) + 1
                entities.append({"device_id": str(device), "entity_id": entity, **metadata})
                db.execute("INSERT INTO states_meta VALUES (?,?)", (key, entity))
                db.execute("INSERT INTO state_attributes VALUES (?,?)", (key, json.dumps({"unit_of_measurement": metadata.get("unit_of_measurement")})))
                db.executemany("INSERT INTO states(metadata_id,state,last_updated_ts,attributes_id) VALUES (?,?,?,?)",
                               ((key, value, ts, key) for value, ts in states))

            add(1, "media_player.example", ("off", 100), ("playing", 150))
            add(1, "sensor.show_title", ("PRIVATE TITLE", 151))
            add(2, "switch.example", ("unavailable", 130))
            add(2, "sensor.example")
            add(3, "light.example", ("unavailable", 130))
            add(4, "camera.example", ("recording", 150))
            add(4, "switch.relay", ("on", 140))
            add(4, "sensor.battery", ("71", 145), original_device_class="battery", unit_of_measurement="%")
            add(5, "sensor.air", ("23.5", 60), original_device_class="temperature", unit_of_measurement="°C")
            add(5, "sensor.unit", ("42", 180), original_device_class="humidity", unit_of_measurement="PRIVATE UNIT")
            add(5, "sensor.number", ("NaN", 200), original_device_class="battery", unit_of_measurement="%")
            add(6, "sensor.empty")
            add(7, "switch.disabled", ("on", 123))
            next(e for e in entities if e["entity_id"] == "sensor.air")["unit_of_measurement"] = "°F"  # Registry drift; recorder row is °C.
            add(4, "light.relay", ("on", 180))  # Protected device, including lighting panel.
            add(1, "switch.hidden", ("on", 180), hidden_by="user")
            add(1, "light.ordinary", ("on", 180), name="Garage light")
            db.commit()
            db.close()
            for file, key, items in (("core.device_registry", "devices", devices), ("core.entity_registry", "entities", entities)):
                (storage / file).write_text(json.dumps({"data": {key: items}}))
            result = ha_devices.collect(config, {"1": "Family TV"}, {"switch.hidden": "Hidden circuit"})
            self.assertEqual(result["lights"], [{"label": "Light 01", "state": "unavailable", "updated_at": 130}])
            rows = result["devices"]
            self.assertEqual(result["device_count"], len(devices))
            self.assertEqual([r["availability"] for r in rows],
                             ["reported", "unknown", "unavailable", "reported", "reported", "unknown", "disabled"])
            self.assertEqual(rows[0], {"label": "Family TV", "availability": "reported",
                                       "readings": [{"kind": "Playback", "value": "playing", "unit": "", "updated_at": 150}]})
            self.assertEqual(rows[4]["readings"], [{"kind": "Temperature", "value": "23.5", "unit": "°C", "updated_at": 60}])
            self.assertEqual(rows[3]["readings"], [{"kind": "Battery", "value": "71", "unit": "%", "updated_at": 145}])
            self.assertFalse(rows[6]["readings"])
            text = json.dumps(result)
            for private in ("PRIVATE", "camera", "sensor.", "recording", "switch.", "example"):
                self.assertNotIn(private, text)
            output = config / "snapshot"
            ha_devices.write_snapshot(output, result)
            self.assertEqual(json.loads(output.read_text()), result)
            self.assertEqual(output.stat().st_mode & 0o777, 0o640)


class PowerAndLightingTest(unittest.TestCase):
    def setUp(self):
        self.db = sqlite3.connect(":memory:")
        self.addCleanup(self.db.close)
        self.db.executescript("""
            CREATE TABLE states_meta(metadata_id INTEGER PRIMARY KEY, entity_id TEXT UNIQUE);
            CREATE TABLE states(state_id INTEGER PRIMARY KEY, metadata_id INTEGER, state TEXT, last_updated_ts REAL, attributes_id INTEGER);
            CREATE INDEX state_search ON states(metadata_id, last_updated_ts);
            CREATE TABLE state_attributes(attributes_id INTEGER PRIMARY KEY,shared_attrs TEXT);
        """)
        self.entities = []
        self.now = 1700000000

    def source(self, key, value, unit, age=0):
        entity = {"entity_id": f"sensor.renamed_{len(self.entities)}", "device_id": "source",
                  "platform": "generac_pwrcell", "unique_id": f"private-home_{key}"}
        self.entities.append(entity)
        metadata = self.db.execute("INSERT INTO states_meta(entity_id) VALUES (?)", (entity["entity_id"],)).lastrowid
        attrs = self.db.execute("INSERT INTO state_attributes(shared_attrs) VALUES (?)",
                                (json.dumps({"unit_of_measurement": unit, "private": "never display"}),)).lastrowid
        self.db.execute("INSERT INTO states(metadata_id,state,last_updated_ts,attributes_id) VALUES (?,?,?,?)",
                        (metadata, value, self.now - age, attrs))
        return entity

    def test_signed_flow_and_recorded_units(self):
        self.source("solar_power", "1.5", "kW")
        self.source("home_power", "800", "W")
        self.source("net_power", "-400", "W")
        self.source("battery_power", "-300", "W")
        self.source("battery_state_of_charge", "57.1", "%")
        frame = ha_devices.solar_snapshot(self.db, self.entities, self.now)
        self.assertEqual({k: v["value"] for k, v in frame.items()},
                         {"production": 1500, "load": 800, "export": 400, "import": 0,
                          "charge": 300, "discharge": 0, "soc": 57.1})
        self.assertTrue(all(r["updated_at"] == self.now for r in frame.values()))
        self.db.execute("UPDATE states SET state=200 WHERE state='-300'")
        frame = ha_devices.solar_snapshot(self.db, self.entities, self.now)
        self.assertEqual((frame["charge"]["value"], frame["discharge"]["value"]), (0, 200))
        self.assertEqual(set(ha_devices.solar_snapshot(self.db, self.entities, self.now + 181)), {"soc"})

    def test_excluded_solar_sources(self):
        self.source("solar_power", "100", "W")["hidden_by"] = "user"
        self.source("net_power", "120", "W")["entity_category"] = "config"
        self.source("home_power", "220", "W")["name"] = "Garage load"
        self.assertEqual(ha_devices.solar_snapshot(self.db, self.entities, self.now), {})

    def test_unknown_ambiguous_and_conflicting_sources(self):
        self.source("solar_power", "unavailable", "W")
        self.source("home_power", "0.1", "kWh")
        self.source("battery_state_of_charge", "110", "%")
        self.source("grid_import_power", "12", "W")
        self.source("grid_export_power", "3", "W")
        self.assertEqual(ha_devices.solar_snapshot(self.db, self.entities, self.now), {})
        self.db.execute("UPDATE states SET state='0' WHERE state='3'")
        frame = ha_devices.solar_snapshot(self.db, self.entities, self.now)
        self.assertEqual((frame["import"]["value"], frame["export"]["value"]), (12, 0))
        self.source("net_power", 10, "W")["device_id"] = "another-home"
        self.assertEqual(ha_devices.solar_snapshot(self.db, self.entities, self.now), {})

    def test_lights_require_registration_or_local_mapping(self):
        # A hidden light attached to a camera may outlive its registry record.
        # Its neutral ID gives no hint of that former association.
        observations = [("light.port_1", "on", self.now - 77),
                        ("light.registered", "off", self.now),
                        ("light.mapped", "off", self.now - 3),
                        ("switch.confirmed", "off", self.now - 4)]
        for name, state, timestamp in observations:
            key = self.db.execute("INSERT INTO states_meta(entity_id) VALUES (?)", (name,)).lastrowid
            self.db.execute("INSERT INTO states(metadata_id,state,last_updated_ts) VALUES (?,?,?)",
                            (key, state, timestamp))
        hidden = {"entity_id": "light.port_1", "hidden_by": "user", "device_id": "camera-device"}
        registered = {"entity_id": "light.registered"}
        approved = {"light.mapped": "Mapped lamp", "switch.confirmed": "Reading light"}
        expected = [{"label": "Mapped lamp", "state": "off", "updated_at": self.now - 3},
                    {"label": "Light 02", "state": "off", "updated_at": self.now},
                    {"label": "Reading light", "state": "off", "updated_at": self.now - 4}]
        for entities, mappings in [([registered, hidden], approved | {"light.port_1": "Not eligible"}),
                                   ([registered], approved)]:
            with self.subTest(entities=entities):
                rows = ha_devices.lighting_snapshot(self.db, entities, mappings, {"camera-device"})
                self.assertEqual(rows, expected)  # Neither the private state nor its timestamp appears.


if __name__ == "__main__":
    unittest.main()
