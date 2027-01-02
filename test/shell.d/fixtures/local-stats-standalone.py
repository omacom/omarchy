#!/usr/bin/env python3
"""Run the installed copy in isolated Python with a clean HOME and import path."""
import datetime as dt
import hashlib
import json
import os
from pathlib import Path
import shutil
import sqlite3
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[3]
with tempfile.TemporaryDirectory(prefix='ls-') as directory:
  fixture = Path(directory)
  helper = fixture/'installed/local-stats.py'
  helper.parent.mkdir()
  source = (ROOT/'default/agents/local-stats.py').read_bytes()
  helper.write_bytes(source)
  state = fixture/'state'
  state.mkdir()
  db = sqlite3.connect(state/'tokens.sqlite3')
  db.executescript('''CREATE TABLE snapshots (model TEXT PRIMARY KEY, epoch TEXT NOT NULL, input INTEGER NOT NULL, output INTEGER NOT NULL, sampled REAL NOT NULL);
CREATE TABLE daily (day TEXT NOT NULL, model TEXT NOT NULL, input INTEGER NOT NULL, output INTEGER NOT NULL, PRIMARY KEY(day,model));
CREATE TABLE coverage (day TEXT PRIMARY KEY, first REAL NOT NULL, last REAL NOT NULL);''')
  # The ledger and isolated renderer must use the same calendar week.
  now = dt.datetime(2026, 10, 7, 12, tzinfo=dt.timezone.utc).timestamp()
  day = str(dt.datetime.fromtimestamp(now, dt.timezone.utc).date())
  db.execute('INSERT INTO snapshots VALUES (?,?,?,?,?)', ('legacy', 'worker', 1000, 100, now))
  db.execute('INSERT INTO daily VALUES (?,?,?,?)', (day, 'legacy', 295, 19))
  db.execute('INSERT INTO coverage VALUES (?,?,?)', (day, now-5, now))
  db.commit()
  db.close()
  exe = shutil.which('bwrap')
  sandbox = None
  if exe:
    probe = subprocess.run([exe, '--unshare-all', '--die-with-parent', '--ro-bind', '/usr', '/usr',
                            '--symlink', 'usr/lib', '/lib', '--symlink', 'usr/lib', '/lib64',
                            '--proc', '/proc', '--dev', '/dev',
                            '/usr/bin/true'], capture_output=True, timeout=10)
    sandbox = exe if probe.returncode == 0 else None
  work = Path('/f') if sandbox else fixture
  environment = {'HOME': str(work/'home'), 'XDG_STATE_HOME': str(work/'xdg'), 'TZ': 'UTC'}
  render = (f'import runpy, time; time.time = lambda: {now!r}; '
            'runpy.run_path("installed/local-stats.py", run_name="__main__")')
  argv = ['/usr/bin/python3', '-I', '-c', render, '--render-only', '--publish', '--state-dir', str(work/'state')]
  if sandbox:
    argv = [sandbox, '--unshare-all', '--die-with-parent', '--ro-bind', '/usr', '/usr',
            '--symlink', 'usr/lib', '/lib', '--symlink', 'usr/lib', '/lib64', '--proc', '/proc',
            '--dev', '/dev', '--bind', str(fixture), '/f', '--chdir', '/f', *argv]
  run = subprocess.run(argv, cwd=fixture, env=environment, capture_output=True, text=True, timeout=10)
  print(json.dumps({'argv': argv, 'exit': run.returncode, 'helper_sha256': hashlib.sha256(source).hexdigest()}))
  assert run.returncode == 0, run.stderr
  record = json.loads((fixture/'xdg/omarchy/local-router/agents/local.json').read_text())
  assert record['calendarWeek']['totalTokens'] == 314
  assert record['calendarWeek']['legacySamplesUnknown'] is True
  assert record['calendarWeek']['samples'] == 0
  assert record['localLive'] is None
  assert 'Activation pending' in record['usageStatusText']
  assert '314 observed tokens' in record['usageStatusText']
  with sqlite3.connect(state/'tokens.sqlite3') as db:
    assert db.execute('SELECT input,output FROM daily').fetchone() == (295, 19)
    assert db.execute('SELECT input,output FROM snapshots').fetchone() == (1000, 100)
  helper_receipt = {'sha256': hashlib.sha256(helper.read_bytes()).hexdigest(), 'bytes': helper.stat().st_size, 'standalone_exit': 0, 'legacy_tokens': 314, 'no_repository_mount': bool(sandbox)}
  evidence = os.environ.get('LOCAL_STATS_EVIDENCE')
  if evidence:
    destination = Path(evidence)/'installed-helper.py'
    with destination.open('wb') as stream:
      stream.write(source); stream.flush(); os.fsync(stream.fileno())
    helper_receipt['artifact'] = str(destination)
  print('STANDALONE_PASS', json.dumps(helper_receipt))
