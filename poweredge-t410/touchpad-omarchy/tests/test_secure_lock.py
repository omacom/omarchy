"""Exercise the installer against a temporary HOME and fake compositor/provider IPC only."""
import json
from pathlib import Path
import subprocess
import tempfile
import unittest

COMPONENT = Path(__file__).resolve().parents[1]
IDLE = dict(idle=False, inIdleCycle=False, screensaverStarted=False,
            timers=dict(lock=False, screensaver=False), processes=dict(lock=False, screensaver=False))
LOCK = dict(passwordPam=True, locked=False, requested=False, pending=False, secure=False, sessionLocked=False)


class SecureLockTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.home = Path(tmp.name)
        self.bin = self.home / 'bin'
        self.bin.mkdir()
        self.log = self.home / 'log'
        self.env = dict(PATH=str(self.bin) + ':/usr/bin:/bin', HOME=tmp.name, LOG=str(self.log),
                        OMARCHY_PATH=str(COMPONENT.parents[1]), IDLE=json.dumps(IDLE), LOCK=json.dumps(LOCK))
        self.mock('omarchy-hyprland-session-locked', 'exit "${COMPOSITOR:-1}"')
        self.mock('omarchy', '''echo "$*" >> "$LOG"
case "$*" in 'plugin list --json') printf '[{"id":"omarchy.lock","enabled":true},{"id":"%s.lcars-lock","enabled":false}]\\n' "$(id -un)";; esac''')
        self.mock('omarchy-shell', '''case "$*" in
'idle status') echo "$IDLE";;
'lock status') if grep -q 'plugin enable' "$LOG"; then exit 1; else echo "$LOCK"; fi;;
'shell rescanPlugins') :;;
*) exit 2;; esac''')
        self.mock('sleep', ':')

    def mock(self, name, body):
        command = self.bin / name
        command.write_text('#!/bin/sh\n' + body + '\n')
        command.chmod(0o700)

    def invoke(self, **env):
        result = subprocess.run([COMPONENT / 'lcars/install-secure-lock'], env=self.env | env,
                                capture_output=True, text=True, timeout=20)
        self.assertNotEqual(result.returncode, 0, result.stdout)
        return self.log.read_text() if self.log.exists() else ''

    def test_build_failure_before_any_plugin_command(self):
        self.mock('patch', 'exit 13')
        self.assertEqual(self.invoke(), '')

    def test_uncertain_or_active_before_switch(self):
        for env in [dict(IDLE='{}'), dict(IDLE=json.dumps(IDLE | {'inIdleCycle': True})),
                    dict(COMPOSITOR='2'), dict(LOCK=''), dict(LOCK=json.dumps(LOCK | {'pending': True}))]:
            with self.subTest(env=env):
                log = self.invoke(**env)
                self.assertIn('plugin list', log)
                self.assertNotIn('plugin enable', log)
                self.assertNotIn('plugin disable', log)

    def test_failed_readiness_and_unknown_lock_no_rollback(self):
        log = self.invoke()
        self.assertIn('plugin enable', log)
        self.assertNotIn('plugin disable', log)
