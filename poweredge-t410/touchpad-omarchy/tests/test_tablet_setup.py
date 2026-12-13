"""Offline enrollment tests: no device access, privileged commands or network."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
COMMON = ROOT / 'tablet/setup-common.bash'


class TabletSetup(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.tmp = Path(tmp.name)
        self.pin = self.tmp / 'pin'
        self.pin.write_text('paired\n')
        self.env = dict(os.environ, PATH=f'{self.tmp}:/usr/bin:/bin',
                        COMMON=str(COMMON), PIN=str(self.pin), LOG=str(self.tmp / 'log'))
        self.tool('novacom', '''echo "$*" >> "$LOG"
case "$1" in
-l) echo 'port fixture usb topaz-linux';;
-d) case "$3" in
    get) printf '%s\\n' "${PEER:-paired}"; exit "${GET_RC:-0}";;
    run) [ "${ALLOW_HELPER_SHELL:-}" = yes ] || exit 42; /bin/sh; printf '%s' "${TRAILER:-}"; exit "${RUN_RC:-0}";;
    *) exit 42;; esac;;
*) exit 42;; esac''')

    def tool(self, name, body):
        path = self.tmp / name
        path.write_text('#!/bin/sh\n' + body + '\n')
        path.chmod(0o700)

    def helper(self, code, **env):
        return subprocess.run(['bash', '-c', 'set -euo pipefail; source "$COMMON"; '
                               'device=(novacom -d fixture); ' + code],
                              env=self.env | {'ALLOW_HELPER_SHELL': 'yes'} | env, capture_output=True, text=True, timeout=5)

    def test_pin(self):
        for env, expected in [({}, True), ({'PEER': 'wrong'}, False), ({'GET_RC': '9'}, False)]:
            with self.subTest(env=env):
                r = self.helper('require_receiver_pin "$PIN"', **env)
                self.assertEqual(r.returncode == 0, expected)
        self.pin.write_text('')
        self.assertNotEqual(self.helper('require_receiver_pin "$PIN"').returncode, 0)

    def test_completion_despite_unreliable_transport(self):
        for command, env, expected in [('echo payload', {}, True), ('false', {}, False),
                                       ('echo TOUCHDESK_DONE; exit 0', {}, False),
                                       ('true', {'RUN_RC': '2'}, False),
                                       ('true', {'TRAILER': 'extra'}, False)]:
            with self.subTest(command=command, env=env):
                r = self.helper(f'device_apply <<< {command!r}', **env)
                self.assertEqual(r.returncode == 0, expected, r.stderr)
                if expected:
                    self.assertEqual(r.stdout.strip(), 'payload')

    def test_job_state(self):
        self.tool('status', 'echo "$STATE"; exit "${STATUS_RC:-0}"')
        for state, rc, expected in [('job (start) running, process 5', '0', True),
                                    ('job start/running, process 5', '0', True),
                                    ('job (stop) waiting', '0', False),
                                    ('other start/running', '0', False),
                                    ('job start/running', '1', False)]:
            with self.subTest(state=state, rc=rc):
                r = self.helper('device_apply <<< "job_running job"', STATE=state, STATUS_RC=rc)
                self.assertEqual(r.returncode == 0, expected)

    def test_wrong_device_blocks_optional_setup(self):
        # Run the entry points with only their hardcoded host paths redirected.
        # Mock sudo never executes anything, and novacom must only list and get.
        (self.tmp / 'tablet').mkdir()
        (self.tmp / 'tablet/setup-common.bash').symlink_to(COMMON)
        (self.tmp / 'host.env').touch()
        (self.tmp / 'lock').touch()
        (self.tmp / 'touchpad-receiver.pem').write_text('paired\n')
        self.tool('sudo', 'case "$1" in install|touch|chmod) exit 0;; *) exit 42;; esac')
        self.tool('tailscale', 'echo 100.64.0.1')
        self.tool('curl', 'exit 42')
        for name in ('setup-control', 'setup-tailnet'):
            with self.subTest(name=name):
                script = self.tmp / name
                script.write_text((ROOT / name).read_text().replace('/etc/touchpad-omarchy', str(self.tmp))
                                  .replace('/run/touchpad-omarchy-install', str(self.tmp)))
                log = Path(self.env['LOG'])
                log.write_text('')
                r = subprocess.run(['bash', str(script)], env=self.env | {'PEER': 'wrong'},
                                   capture_output=True, text=True, timeout=5)
                self.assertNotEqual(r.returncode, 0)
                self.assertIn('Cannot verify', r.stderr)
                self.assertEqual(log.read_text().splitlines(), ['-l', '-d fixture get file:///var/local/touchdesk/touchpad-receiver.pem'])
