"""Exercise the HTTP boundary and Home Assistant action mapping with synthetic players."""
import http.client
from http.server import ThreadingHTTPServer
import json
from threading import Thread
import unittest
from unittest.mock import Mock

from bridge import Bridge, Handler


class RemoteTest(unittest.TestCase):
    def setUp(self):
        self.key = "unit-test-key".ljust(32, "_")
        config = {"ha_url": "https://ha.example.org", "players": {
            "media_player.example": {"platform": "roku", "remote": "remote.example"},
        }}
        self.bridge = Bridge(config, "test-token", self.key)
        state = {"state": "on", "attributes": {"supported_features": 2048, "source_list": ["Plex"]}}
        self.bridge.ha = Mock(return_value=state)
        self.server = ThreadingHTTPServer(("localhost", 0), Handler)
        self.server.bridge = self.bridge
        self.thread = Thread(target=self.server.serve_forever, daemon=True)
        self.thread.start()

    def tearDown(self):
        self.server.shutdown()
        self.thread.join()
        self.server.server_close()

    def post(self, data, key=None):
        connection = http.client.HTTPConnection(*self.server.server_address, timeout=3)
        try:
            connection.request("POST", "/control", body=json.dumps(data),
                               headers={"X-Remote-Key": self.key if key is None else key})
            reply = connection.getresponse()
            return reply.status, json.loads(reply.read())
        finally:
            connection.close()

    def test_unpaired_request_and_unlisted_target(self):
        self.assertEqual(self.post({"action": "status"}, key="wrong")[0], 403)
        self.assertEqual(self.post({"action": "media_play", "player": "media_player.other"})[0], 400)
        self.bridge.ha.assert_not_called()

    def test_public_status_contains_only_allowlisted_players(self):
        code, body = self.post({"action": "status"})
        self.assertEqual(code, 200)
        self.assertEqual([p["id"] for p in body["players"]], ["media_player.example"])
        self.bridge.ha.assert_called_once_with("states/media_player.example")

    def test_supported_source_and_roku_button(self):
        self.assertEqual(self.post({"action": "select_source", "player": "media_player.example",
                               "source": "Plex"})[0], 200)
        self.bridge.ha.assert_called_with("services/media_player/select_source",
                                          {"entity_id": "media_player.example", "source": "Plex"})
        self.assertEqual(self.post({"action": "button", "player": "media_player.example",
                               "button": "ENTER"})[0], 200)
        self.bridge.ha.assert_called_with("services/remote/send_command",
                                          {"entity_id": "remote.example", "command": "select"})

    def test_unreported_source_and_unknown_service(self):
        for action in [{"action": "select_source", "source": "Unknown"}, {"action": "arbitrary"}]:
            self.assertEqual(self.post(dict(action, player="media_player.example"))[0], 400)
        self.assertFalse(any("services/" in call.args[0] for call in self.bridge.ha.call_args_list))


if __name__ == "__main__":
    unittest.main()
