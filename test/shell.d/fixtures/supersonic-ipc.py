#!/usr/bin/env python3
"""Supersonic fixtures: only a private UNIX socket, no desktop/server credentials."""
import importlib.util
import json
import os
from pathlib import Path
import shutil
import socketserver
import subprocess
import tempfile
import threading
import time
import unittest
from http.server import BaseHTTPRequestHandler
from urllib.parse import urlsplit, parse_qs

BASE = Path(__file__).resolve().parents[3] / 'shell/plugins/supersonic'

class IPC(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.root = Path(self.tmp.name)
        self.calls = []
        self.status = {'Type': 0, 'ID': 'a&? /日本', 'Name': '<b>Song</b>', 'Artists': ['Artist'], 'Album': 'Album', 'AlbumID': 'album'}
        self.response = None
        self.responses = {}
        self.delay = 0
        self.dribble = False
        owner = self
        class Handler(BaseHTTPRequestHandler):
            def log_message(self, format, *args): pass
            def do_GET(self):
                parsed = urlsplit(self.path)
                owner.calls.append((parsed.path, parse_qs(parsed.query)))
                data = owner.status if parsed.path == '/current_track' else None
                payload = owner.responses.get(parsed.path, owner.response) or (200, {'data': data, 'error': ''})
                time.sleep(owner.delay)
                try:
                    self.send_response(payload[0]); self.end_headers()
                except BrokenPipeError: return
                raw = payload[1]
                try:
                    raw = raw if isinstance(raw, bytes) else json.dumps(raw).encode()
                    if owner.dribble:
                        for byte in raw:
                            self.wfile.write(bytes([byte])); self.wfile.flush(); time.sleep(0.1)
                    else: self.wfile.write(raw)
                except BrokenPipeError: pass
        class Server(socketserver.ThreadingUnixStreamServer):
            daemon_threads = True
        self.server = Server(str(self.root/'supersonic.sock'), Handler)
        self.thread = threading.Thread(target=self.server.serve_forever, daemon=True)
        self.thread.start()
        self.env = os.environ.copy() | {'HOME': str(self.root), 'XDG_RUNTIME_DIR': str(self.root)}
    def tearDown(self):
        self.server.shutdown(); self.server.server_close(); self.thread.join(); self.tmp.cleanup()
    def run_cli(self, payload):
        run = subprocess.run(['python3', str(BASE/'ipc.py')], input=json.dumps(payload), text=True, capture_output=True, env=self.env, timeout=5)
        self.assertEqual(run.stderr, '')
        return run.returncode, json.loads(run.stdout)
    def test_current_metadata_is_real_and_year_unknown(self):
        rc, out = self.run_cli({'op': 'status'})
        self.assertEqual(rc, 0)
        self.assertEqual(out['state'], 'ready')
        self.assertEqual(out['track']['title'], '<b>Song</b>')
        self.assertEqual(out['track']['artist'], 'Artist')
        self.assertEqual(out['track']['album'], 'Album')
        self.assertIsNone(out['track']['year'])
        self.assertIsNone(out['playing'])
        self.assertEqual(self.calls, [('/current_track', {})])

    def test_album_position_metadata_is_typed_and_not_queue_length(self):
        self.status['TrackNumber'] = 3
        _, out = self.run_cli({'op': 'status'})
        self.assertEqual(out['track']['trackNumber'], 3)
        self.assertEqual(out['track']['albumId'], 'album')
        for invalid in (True, 0, -1, 1.5, '3', 1000001):
            self.status['TrackNumber'] = invalid
            _, out = self.run_cli({'op': 'status'})
            self.assertIsNone(out['track']['trackNumber'])

    def test_album_count_uses_unique_exact_album_id(self):
        self.response = (200, {'data': [
            {'ID': 'other', 'TrackCount': 99},
            {'ID': 'album', 'TrackCount': 12}], 'error': ''})
        rc, out = self.run_cli({'op': 'album', 'id': 'album', 'query': 'Album & 日本'})
        self.assertEqual((rc, out), (0, {'state': 'ready', 'id': 'album', 'albumTracks': 12}))
        self.assertEqual(self.calls, [('/transport/search-album', {'s': ['Album & 日本']})])
        for rows in ([{'ID': 'other', 'TrackCount': 99}],
                     [{'ID': 'album', 'TrackCount': 12}] * 2,
                     [{'ID': 'other', 'TrackCount': 1}] * 40 + [{'ID': 'album', 'TrackCount': 12}]):
            self.response = (200, {'data': rows, 'error': ''})
            _, out = self.run_cli({'op': 'album', 'id': 'album', 'query': 'Album'})
            self.assertIsNone(out['albumTracks'])
        for invalid in (True, 0, -1, 1.5, '12', 1000001, None):
            self.response = (200, {'data': [{'ID': 'album', 'TrackCount': invalid}], 'error': ''})
            _, out = self.run_cli({'op': 'album', 'id': 'album', 'query': 'Album'})
            self.assertIsNone(out['albumTracks'])

    def test_mpris_track_id_matches_supersonic_base32_contract(self):
        self.status['ID'] = '423JbWQ4D5JUbrlremKtiV'
        rc, out = self.run_cli({'op': 'status'})
        self.assertEqual(rc, 0)
        self.assertEqual(out['track']['mprisTrackId'], '/Supersonic/Track/GQZDGSTCK5ITIRBVJJKWE4TMOJSW2S3UNFLA0000')

    def test_timing_never_auto_starts_the_destination(self):
        binary = self.root/'bin'
        binary.mkdir()
        busctl = binary/'busctl'
        capture = self.root/'busctl-args.json'
        busctl.write_text('#!/usr/bin/env python3\nimport json,sys\nfrom pathlib import Path\nPath(' + repr(str(capture)) + ').write_text(json.dumps(sys.argv[1:]))\nraise SystemExit(1)\n')
        busctl.chmod(0o755)
        self.env['PATH'] = str(binary) + ':' + self.env['PATH']
        rc, result = self.run_cli({'op':'timing','id':'fixture-track'})
        self.assertEqual((rc, result), (0, {'state':'timing-unknown','id':'fixture-track'}))
        arguments = json.loads(capture.read_text())
        self.assertIn('--auto-start=no', arguments)
        self.assertEqual(self.calls, [])

    def test_mpris_timing_uses_exact_track_and_microseconds(self):
        item_id = '423JbWQ4D5JUbrlremKtiV'
        snapshot = {'type':'a{sv}', 'data':[{
            'Metadata': {'type':'a{sv}', 'data':{
                'mpris:trackid': {'type':'o','data':'/Supersonic/Track/GQZDGSTCK5ITIRBVJJKWE4TMOJSW2S3UNFLA0000'},
                'mpris:length': {'type':'x','data':217000000}}},
            'Position': {'type':'x','data':61800000},
            'PlaybackStatus': {'type':'s','data':'Paused'}}]}
        binary = self.root/'bin'
        binary.mkdir()
        busctl = binary/'busctl'
        busctl.write_text('#!/usr/bin/env python3\nimport json\nprint(' + repr(json.dumps(snapshot)) + ')\n')
        busctl.chmod(0o755)
        self.env['PATH'] = str(binary) + ':' + self.env['PATH']
        rc, out = self.run_cli({'op':'timing','id':item_id})
        self.assertEqual((rc, out), (0, {'state':'ready','id':item_id,'elapsed':61.8,'duration':217.0,'playing':False}))
        rc, out = self.run_cli({'op':'timing','id':'different-song'})
        self.assertEqual(out['state'], 'timing-unknown')
        self.assertEqual(self.calls, [])
        # Typed signed counters, unknown lengths, clamping, malformed replies,
        # output cap and whole-call timeout all fail closed without IPC writes.
        props = snapshot['data'][0]
        props['Position']['data'] = 500000000
        busctl.write_text('#!/usr/bin/env python3\nprint(' + repr(json.dumps(snapshot)) + ')\n')
        _, out = self.run_cli({'op':'timing','id':item_id})
        self.assertEqual(out['elapsed'], 217.0)
        props['Position']['data'] = -1
        props['Metadata']['data']['mpris:length']['data'] = 0
        busctl.write_text('#!/usr/bin/env python3\nprint(' + repr(json.dumps(snapshot)) + ')\n')
        _, out = self.run_cli({'op':'timing','id':item_id})
        self.assertIsNone(out['elapsed'])
        self.assertIsNone(out['duration'])
        # A valid reply after the two-second deadline would be accepted
        # without the timeout. Don't measure interpreter startup or teardown.
        late = f"import time; time.sleep(3); print({json.dumps(snapshot)!r})"
        for script in ["print('not-json')", "print('x' * (512 * 1024 + 1))", late, "print('{}'); raise SystemExit(1)"]:
            with self.subTest(script=script):
                busctl.write_text('#!/usr/bin/env python3\n' + script + '\n')
                rc, out = self.run_cli({'op':'timing','id':item_id})
                self.assertEqual((rc, out), (0, {'state':'timing-unknown','id':item_id}))






    def test_timing_call_cannot_activate_an_absent_dbus_service(self):
        binary = self.root/'no-activate-bin'
        binary.mkdir()
        calls = self.root/'timing-argv.json'
        busctl = binary/'busctl'
        busctl.write_text('#!/usr/bin/env python3\nimport json,sys\nfrom pathlib import Path\n'
                          + 'Path(' + repr(str(calls)) + ').write_text(json.dumps(sys.argv[1:]))\n'
                          + 'print("{}")\nraise SystemExit(1)\n')
        busctl.chmod(0o755)
        self.env['PATH'] = str(binary) + ':' + self.env['PATH']
        rc, out = self.run_cli({'op': 'timing', 'id': '423JbWQ4D5JUbrlremKtiV'})
        self.assertEqual((rc, out), (0, {'state': 'timing-unknown', 'id': '423JbWQ4D5JUbrlremKtiV'}))
        self.assertTrue(calls.is_file(), 'exercise the actual subprocess boundary, not early input refusal')
        command = json.loads(calls.read_text())
        self.assertIn('--auto-start=no', command)
        self.assertNotIn('--auto-start=yes', command)
        self.assertIn('org.mpris.MediaPlayer2.Supersonic', command)
        self.assertIn('GetAll', command)
        self.assertEqual(self.calls, [], 'timing must not send app IPC transport controls')

    def test_removed_library_operations_refused_before_socket(self):
        self.response = (200, {'data': [], 'error': ''})
        for payload in [
                {'op': 'search', 'query': 'Music'},
                {'op': 'search', 'kind': 'song', 'query': 'Music'},
                {'op': 'search', 'kind': 'album', 'query': 'Music'},
                {'op': 'play', 'kind': 'song', 'id': 'valid-song'},
                {'op': 'play', 'kind': 'album', 'id': 'valid-album'}]:
            with self.subTest(payload=payload):
                rc, out = self.run_cli(payload)
                self.assertEqual((rc, out), (1, {'state': 'invalid-request'}))
        self.assertEqual(self.calls, [], 'Removed library operations must not reach the app')

    def test_transport_controls_use_only_fixed_endpoints(self):
        self.response = (200, {'data': None, 'error': ''})
        for op in ('playpause', 'next', 'previous'):
            rc, out = self.run_cli({'op': op})
            self.assertEqual((rc, out), (0, {'state': 'requested'}))
            self.assertEqual(self.calls[-1], ('/transport/' + op, {}))
        self.assertEqual(len(self.calls), 3)

    def test_year_query_encoding_and_bounded_exact_match(self):
        self.response = (200, {'data': [{'ID': str(i), 'Year': 1990} for i in range(40)] +
                                     [{'ID': self.status['ID'], 'Year': 2008}], 'error': ''})
        rc, out = self.run_cli({'op': 'year', 'id': self.status['ID'], 'query': 'Song &? 日本'})
        self.assertEqual((rc, out), (0, {'state': 'ready', 'id': self.status['ID'], 'year': None}))
        self.assertEqual(self.calls, [('/transport/search-track', {'s': ['Song &? 日本']})])

    def test_year_exact_id_not_first_title_match(self):
        self.response = (200, {'data': [{'ID': 'other', 'Year': 1999}, {'ID': self.status['ID'], 'Year': 2008}], 'error': ''})
        rc, out = self.run_cli({'op': 'year', 'id': self.status['ID'], 'query': 'Song'})
        self.assertEqual((rc, out), (0, {'state': 'ready', 'id': self.status['ID'], 'year': 2008}))
        self.response = (200, {'data': [{'ID': 'other', 'Year': 1999}], 'error': ''})
        rc, out = self.run_cli({'op': 'year', 'id': self.status['ID'], 'query': 'Song'})
        self.assertEqual(rc, 0)
        self.assertIsNone(out['year'])

    def test_search_errors_follow_the_socket_status(self):
        for op in ('album', 'year'):
            for code, error, state in [
                    (401, 'library access denied', 'access-denied'),
                    (403, 'library access denied', 'access-denied'),
                    (500, 'library access denied', 'ipc-error'),
                    (500, 'not connected to a server', 'ipc-error'),
                    (503, 'library unavailable', 'ipc-error')]:
                with self.subTest(op=op, code=code, error=error):
                    self.response = code, {'data': None, 'error': error}
                    self.assertEqual(self.run_cli({'op': op, 'id': 'a', 'query': 'Song'}), (1, {'state': state}))

    def test_error_absent_and_payload_limits(self):
        for code, body, expected in [(500, {'data': None, 'error': 'nothing is playing right now'}, 'idle'), (500, {'data': None, 'error': 'secret-server /private/song'}, 'ipc-error'), (200, b'not json', 'invalid-response'), (200, b'x' * (512*1024+1), 'too-large')]:
            self.response = code, body
            rc, out = self.run_cli({'op': 'status'})
            self.assertEqual(out, {'state': expected})
            self.assertEqual(rc, 0 if expected == 'idle' else 1)
        self.env['XDG_RUNTIME_DIR'] = str(self.root/'missing')
        rc, out = self.run_cli({'op': 'status'})
        self.assertEqual(out['state'], 'absent')
    def test_invalid_input_never_reaches_socket(self):
        for payload in [{'op': 'year', 'id': 'valid', 'query': ''}, {'op': 'year', 'id': 'valid', 'query': 'x'}, {'op': 'year', 'id': 'valid', 'query': 'x'*257}, {'op': 'year', 'id': 'a\nb', 'query': 'Music'}, {'op': 'timing', 'id': ''}, {'op': 'album', 'id': '', 'query': 'Album'}, {'op': 'album', 'id': 'valid', 'query': 'x'}, {'op': 'album', 'id': 'valid', 'query': 'x'*257}, {'op': 'album', 'id': 'bad\nID', 'query': 'Album'}, {'op': 'quit'}]:
            rc, out = self.run_cli(payload)
            self.assertEqual(rc, 1)
        self.assertEqual(self.calls, [])
    def test_timeout_and_dribble_have_total_deadline(self):
        # Both responses are valid. The second keeps sending bytes well
        # inside the idle timeout, so only a total deadline can stop it.
        for delay, dribble in [(3, False), (0, True)]:
            with self.subTest(delay=delay, dribble=dribble):
                self.delay, self.dribble = delay, dribble
                self.calls.clear()
                rc, out = self.run_cli({'op':'status'})
                self.assertEqual(self.calls, [('/current_track', {})])
                self.assertEqual((rc, out), (1, {'state':'timeout'}))
    def test_runtime_permissions_refused(self):
        self.root.chmod(0o777)
        self.assertEqual(self.run_cli({'op':'status'})[1]['state'], 'unsafe-socket')
        self.assertEqual(self.calls, [])
        self.root.chmod(0o700)
    def test_socket_type_and_symlink_refused(self):
        fake = self.root/'unsafe'
        fake.mkdir(mode=0o700)
        sock = fake/'supersonic.sock'
        sock.write_text('not socket')
        self.env['XDG_RUNTIME_DIR'] = str(fake)
        self.assertEqual(self.run_cli({'op':'status'})[1]['state'], 'unsafe-socket')
        sock.unlink(); sock.symlink_to(self.root/'supersonic.sock')
        self.assertEqual(self.run_cli({'op':'status'})[1]['state'], 'unsafe-socket')
        self.assertEqual(self.calls, [])

if __name__ == '__main__': unittest.main()
