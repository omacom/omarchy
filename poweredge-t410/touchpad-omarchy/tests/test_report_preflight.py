"""The installer preflights access without the desktop login's extra groups."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest


class ReportPreflightTest(unittest.TestCase):
    def test_restricted_reader_denied_stops_before_installation(self):
        if os.geteuid() == 0:
            self.skipTest('installer requires ordinary desktop account')
        install = Path(__file__).resolve().parents[1] / 'lcars/t410/install'
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            health = work / 'health.json'
            health.write_text('{}')
            sudo = work / 'sudo'
            sudo.write_text('#!/bin/sh\nprintf "%s\\n" "$@" >> "$LOG"\nexit 1\n')
            sudo.chmod(0o700)
            log = work / 'calls'
            result = subprocess.run([install, health], env=dict(PATH=tmp + ':/usr/bin:/bin', LOG=str(log)),
                                    capture_output=True, text=True)
            self.assertNotEqual(result.returncode, 0)
            self.assertEqual(log.read_text().splitlines(), ['/usr/bin/setpriv', f'--reuid={os.getuid()}',
                             f'--regid={os.getgid()}', '--clear-groups', '--', '/usr/bin/test', '-r', str(health)])
