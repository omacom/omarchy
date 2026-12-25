#!/usr/bin/python3
"""A paired webOS remote for explicitly configured Home Assistant players."""
import hmac
import json
import os
import re
from http import HTTPStatus
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import urlsplit
from urllib.request import HTTPRedirectHandler, ProxyHandler, Request, build_opener

FEATURES = {
    "media_pause": 1, "volume_mute": 8, "media_previous_track": 16,
    "media_next_track": 32, "turn_on": 128, "turn_off": 256,
    "volume_up": 1028, "volume_down": 1028, "select_source": 2048,
    "media_stop": 4096, "media_play": 16384,
}
BUTTONS = {"UP", "DOWN", "LEFT", "RIGHT", "ENTER", "HOME", "BACK"}


class NoRedirect(HTTPRedirectHandler):
    def redirect_request(self, request, *args):
        return None


class Bridge:
    def __init__(self, config, token, device_key):
        self.url = config["ha_url"].rstrip("/")
        origin = urlsplit(self.url)
        if not origin.hostname or origin.username or origin.password or origin.query or origin.fragment:
            raise ValueError("Set ha_url to a Home Assistant origin")
        if origin.scheme != "https" and not (origin.scheme == "http" and origin.hostname == "localhost"):
            raise ValueError("Use HTTPS for Home Assistant or HTTP on localhost")
        self.http = build_opener(ProxyHandler({}), NoRedirect)
        self.players = config["players"]
        if not token or len(device_key) < 32 or not device_key.isascii():
            raise ValueError("Missing Home Assistant token or invalid device key")
        if not self.players:
            raise ValueError("Configure at least one player")
        for entity, options in self.players.items():
            if not re.fullmatch(r"media_player\.[a-z0-9_]+", entity):
                raise ValueError("Expected a media_player entity ID")
            if options.get("platform", "") not in ("", "roku", "webostv"):
                raise ValueError("Unrecognized navigation platform")
            if options.get("platform") == "roku" and not re.fullmatch(
                r"remote\.[a-z0-9_]+", options.get("remote", "")
            ):
                raise ValueError("Roku navigation requires a remote entity")
        self.token = token
        self.device_key = device_key

    def ha(self, path, payload=None):
        request = Request(
            self.url + "/api/" + path,
            headers={"Authorization": "Bearer " + self.token, "Content-Type": "application/json"},
            data=None if payload is None else json.dumps(payload).encode(),
        )
        with self.http.open(request, timeout=5) as response:
            return json.load(response)

    def state(self, entity):
        try:
            return self.ha("states/" + entity)
        except HTTPError as error:
            if error.code == 404:
                return {"state": "unavailable", "attributes": {}}
            raise

    def status(self):
        result = []
        for entity, options in self.players.items():
            state = self.state(entity)
            attrs = state["attributes"]
            result.append({
                "id": entity, "name": attrs.get("friendly_name") or entity,
                "state": state["state"], "title": attrs.get("media_title") or "",
                "volume": attrs.get("volume_level"),
                "source": attrs.get("app_name") or attrs.get("source") or "",
                "sources": attrs.get("source_list") or [],
                "features": attrs.get("supported_features", 0),
                "pad": bool(options.get("platform")),
            })
        return {"players": result}

    def control(self, data):
        action = data.get("action")
        if action == "status":
            return self.status()
        entity = data.get("player")
        if not isinstance(entity, str) or entity not in self.players:
            raise ValueError("Player is unavailable")
        if action != "button" and action not in FEATURES:
            raise ValueError("Unsupported action")
        state = self.state(entity)
        if state["state"] in ("unknown", "unavailable"):
            raise ValueError("Player is offline")
        options = self.players[entity]
        attrs = state["attributes"]
        payload = {"entity_id": entity}
        if action == "button":
            button = data.get("button")
            if button not in BUTTONS:
                raise ValueError("Unsupported button")
            if options.get("platform") == "webostv":
                self.ha("services/webostv/button", dict(payload, button=button))
            elif options.get("platform") == "roku":
                self.ha("services/remote/send_command", {
                    "entity_id": options["remote"],
                    "command": "select" if button == "ENTER" else button.lower(),
                })
            else:
                raise ValueError("No navigation pad for this player")
            return {"ok": True}
        features = attrs.get("supported_features", 0)
        if not features & FEATURES[action]:
            raise ValueError("Player does not support this action")
        if action == "select_source":
            if data.get("source") not in (attrs.get("source_list") or []):
                raise ValueError("Source is unavailable")
            payload["source"] = data["source"]
        if action == "volume_mute":
            payload["is_volume_muted"] = not attrs.get("is_volume_muted", False)
        if action in ("volume_up", "volume_down") and not features & 1024:
            level = attrs.get("volume_level")
            if not isinstance(level, (int, float)):
                raise ValueError("Player volume is unavailable")
            amount = 0.05 if action == "volume_up" else -0.05
            payload["volume_level"] = max(0, min(1, level + amount))
            action = "volume_set"
        self.ha("services/media_player/" + action, payload)
        return {"ok": True}


class Handler(BaseHTTPRequestHandler):
    def setup(self):
        super().setup()
        self.connection.settimeout(8)

    def reply(self, code, value):
        body = json.dumps(value).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Cache-Control", "no-store")
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Access-Control-Allow-Headers", "Content-Type, X-Remote-Key")
        self.send_header("Access-Control-Allow-Methods", "POST, OPTIONS")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def do_OPTIONS(self):
        self.reply(200 if self.path == "/control" else 404, {})

    def do_POST(self):
        if self.path != "/control":
            return self.reply(404, {})
        bridge = self.server.bridge
        key = self.headers.get("X-Remote-Key", "")
        if not key.isascii() or not hmac.compare_digest(key, bridge.device_key):
            return self.reply(403, {"error": "Pair this tablet to the bridge."})
        try:
            size = int(self.headers.get("Content-Length", "0"))
            if not 0 < size <= 4096:
                raise ValueError()
            data = json.loads(self.rfile.read(size))
            if not isinstance(data, dict):
                raise ValueError()
            result = bridge.control(data)
        except (ValueError, TypeError, KeyError):
            return self.reply(400, {"error": "Invalid or unavailable action. Refresh the player."})
        except (HTTPError, URLError, TimeoutError, OSError):
            return self.reply(502, {"error": "Home Assistant could not complete the request."})
        self.reply(HTTPStatus.OK, result)

    def log_message(self, fmt, *args):
        # A remote request path could contain private data. Keep it out of journald.
        return


def main():
    credentials = Path(os.environ["CREDENTIALS_DIRECTORY"])
    config = json.loads((credentials / "config.json").read_text())
    bridge = Bridge(config, (credentials / "ha-token").read_text().strip(),
                    (credentials / "device-key").read_text().strip())
    with ThreadingHTTPServer(("localhost", config.get("port", 8137)), Handler) as server:
        server.bridge = bridge
        server.serve_forever()


if __name__ == "__main__":
    main()
