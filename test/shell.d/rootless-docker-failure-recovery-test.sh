#!/bin/bash
set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
python3 - <<'PY'
import copy
import importlib.util
import json
import os
from pathlib import Path
import sys
import tempfile
from unittest.mock import patch

root = Path(os.environ['ROOT'])
spec = importlib.util.spec_from_file_location('migration', root / 'default/docker/rootless/migrate.py')
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
source = {'Id': 'a' * 64, 'Name': '/fixture', 'Mounts': [],
          'Config': {'StopTimeout': 12}, 'HostConfig': {'RestartPolicy': {'Name': 'no'}},
          'State': {'Running': False, 'StartedAt': 'start', 'FinishedAt': 'finish', 'ExitCode': 0}}
for fault in ['events', 'runtime', 'receipt', 'foreign', 'name-reuse', 'durable-receipt']:
    target = {'Id': 'b' * 64, 'Config': {'Labels': {m.LABEL: source['Id'], m.OWNERSHIP_LABEL: 'c' * 64}},
              'HostConfig': {'RestartPolicy': {'Name': 'unless-stopped'}}, 'State': {'Running': False}}
    intent = {'source': source['Id'], 'target_running': True, 'start_attempted': False, 'target_ownership': 'c' * 64,
              'source_nofile': {'soft': 1024, 'hard': 1024}, 'volume_event': {'name': 'event'},
              'destination': {'id': target['Id'], 'snapshot': m.snapshot_digest(target)}}
    calls = []
    with tempfile.TemporaryDirectory() as directory:
        receipt = Path(directory) / 'receipt'
        def inspect(engine, kind, identity):
            return copy.deepcopy(source if engine == m.SOURCE else target)
        def run(*args):
            calls.append(args)
            assert args[0] == m.TARGET, args
            if args[1] == 'start':
                assert args[2:] == (target['Id'],)
                target['State']['Running'] = True
            elif args[1] == 'update':
                assert args[2:] == ('--restart=no', target['Id'])
                target['HostConfig']['RestartPolicy'] = {'Name': 'no'}
            elif args[1] == 'stop':
                assert args[-1] == target['Id']
                target['State']['Running'] = False
            else:
                raise AssertionError(args)
        def event(*args):
            if fault == 'events':
                raise RuntimeError('events')
        def runtime(*args):
            if fault == 'foreign':
                target['Config']['Labels'][m.OWNERSHIP_LABEL] = 'd' * 64
            if fault in ['runtime', 'foreign']:
                raise RuntimeError(fault)
            if fault == 'name-reuse':
                return {**target, 'Id': 'e' * 64}
            return copy.deepcopy(target)
        def publish(*args):
            assert fault != 'name-reuse', 'a replacement received the original destination receipt'
            if fault == 'durable-receipt':
                receipt.touch()
            raise RuntimeError(fault)
        with patch.object(m, 'verify_resumable_migration', return_value=(copy.deepcopy(source), copy.deepcopy(source['State']))), \
             patch.object(m, 'inspect', inspect), patch.object(m, 'run', run), \
             patch.object(m, 'snapshot_digest', return_value='same'), patch.object(m, 'persist_migration_intent'), \
             patch.object(m, 'verify_volume_event_window', event), patch.object(m, 'verify_runtime', runtime), \
             patch.object(m, 'record_completion', publish), patch.object(m, 'completion_path', return_value=receipt):
            try:
                m.resume_verified_migration(source, target, intent)
            except RuntimeError:
                pass
            else:
                raise AssertionError('fault was reported as success')
        assert intent['start_attempted'] and not source['State']['Running']
        if fault in ['foreign', 'durable-receipt']:
            assert calls == [(m.TARGET, 'start', target['Id'])], calls
        else:
            assert not target['State']['Running']
            assert target['HostConfig']['RestartPolicy']['Name'] == 'no'
            assert len(calls) == 3, calls
print('ok - resumed event/runtime/receipt faults fence the owned destination, retain both stores and never restore the source; foreign ownership and durable completion remain untouched')

with tempfile.TemporaryDirectory() as directory:
    os.environ['XDG_STATE_HOME'] = directory
    original = copy.deepcopy(source)
    original['State']['Running'] = True
    original['HostConfig']['RestartPolicy']['Name'] = 'always'
    intent = m.record_migration_intent(original, source_nofile={'soft': 1024, 'hard': 1024})
    intent = m.record_migration_intent(source, source['State'], intent, restart_disabled=True)
    target = {
        'Id': 'b' * 64, 'Name': source['Name'],
        'Config': {'StopTimeout': 300, 'Labels': {
            m.LABEL: source['Id'], m.OWNERSHIP_LABEL: intent['target_ownership'],
        }},
        'HostConfig': {'RestartPolicy': {'Name': 'always'}},
        'State': {'Status': 'created', 'Running': False, 'StartedAt': '0001-01-01T00:00:00Z',
                  'FinishedAt': '0001-01-01T00:00:00Z'},
    }
    intent['destination'] = {'id': target['Id'], 'snapshot': m.snapshot_digest(target)}
    m.persist_migration_intent(source, intent)
    engine = Path(directory) / 'started'
    # Exit the fixture process without unwinding the migration's exception
    # handlers, exactly between starting Docker and publishing the receipt.
    child = os.fork()
    if child == 0:
        def start(*args):
            assert args == (m.TARGET, 'start', target['Id'])
            target['State'].update(Status='running', Running=True)
            engine.write_text(json.dumps(target))
            os._exit(42)
        with patch.object(m, 'inspect', return_value=source), patch.object(m, 'run', start), \
             patch.object(m, 'verify_runtime', return_value=target):
            m.resume_verified_migration(source, target, intent)
        os._exit(1)
    assert os.waitstatus_to_exitcode(os.waitpid(child, 0)[1]) == 42
    saved = m.migration_intent(source)
    assert saved['start_attempted'] and not m.completion_path(source['Id']).exists()

    # The old name has been reused. Neither an unrelated bad journal nor a
    # source preflight error may prevent fencing the renamed, owned container.
    replacement = {**target, 'Id': 'f' * 64}
    m.write_private_json(m.intent_path('0' * 64), {'source': '1' * 64, 'start_attempted': True})
    for args in (['--check-target-policy'], ['--cleanup-probes'], ['--quiesce-all', '-', 'fixture'],
                 ['--preflight', 'fixture'], ['--check', 'fixture'], ['fixture'], ['--check-completed', 'fixture']):
        target = json.loads(engine.read_text())
        target['Name'] = '/renamed'
        def inspect(engine_name, kind, identity):
            assert engine_name == m.TARGET and kind == 'container'
            return copy.deepcopy(target if identity == target['Id'] else replacement)
        def fence(*command):
            if command == (m.TARGET, 'update', '--restart=no', target['Id']):
                target['HostConfig']['RestartPolicy'] = {'Name': 'no'}
            elif command == (m.TARGET, 'stop', '-t', '300', target['Id']):
                target['State']['Running'] = False
            else:
                raise AssertionError(command)
        with patch.object(sys, 'argv', ['migrate.py', *args]), patch.object(m, 'validate_target_policy'), \
             patch.object(m, 'daemon_security', side_effect=AssertionError('source preflight ran first')), \
             patch.object(m, 'inspect', inspect), patch.object(m, 'run', fence):
            try:
                m.main()
            except RuntimeError as error:
                assert 'invalid migration journal' in str(error) and 'start was attempted' in str(error)
            else:
                raise AssertionError(f'{args} allowed an unverified destination to resume')
            assert not target['State']['Running'] and target['HostConfig']['RestartPolicy']['Name'] == 'no'
            assert m.migration_intent(source) == saved and not m.completion_path(source['Id']).exists()
            assert not source['State']['Running']
    m.clear_migration_intent('0' * 64)
    with patch.object(sys, 'argv', ['migrate.py', '--check-target-policy']), \
         patch.object(m, 'validate_target_policy', side_effect=ValueError('untrusted daemon')), \
         patch.object(m, 'run', side_effect=AssertionError('contacted an untrusted daemon')):
        try:
            m.main()
        except RuntimeError as error:
            assert 'start was attempted' in str(error)
        else:
            raise AssertionError('an interrupted start was allowed to defer')
    for change in ('id', 'owner', 'source'):
        target = json.loads(engine.read_text())
        if change == 'id':
            target['Id'] = replacement['Id']
        elif change == 'owner':
            target['Config']['Labels'][m.OWNERSHIP_LABEL] = '9' * 64
        else:
            target['Config']['Labels'][m.LABEL] = '9' * 64
        with patch.object(m, 'inspect', return_value=target), \
             patch.object(m, 'run', side_effect=AssertionError('mutated an unrelated destination')):
            try:
                m.fence_unverified_destinations()
            except RuntimeError as error:
                assert 'ownership changed' in str(error)
            else:
                raise AssertionError(f'accepted changed {change}')
    assert m.migration_intent(source) == saved
    target = json.loads(engine.read_text())
    with patch.object(m, 'inspect', side_effect=lambda engine, *args: source if engine == m.SOURCE else target), \
         patch.object(m, 'run', side_effect=AssertionError('mutated a published destination')):
        m.record_completion(source, source['State'], True, target)
        receipt = m.completion_path(source['Id'])
        valid = json.loads(receipt.read_text())
        m.fence_unverified_destinations()
        for changed in ({}, {**valid, 'target': replacement['Id']}, {**valid, 'target_snapshot': '0' * 64}):
            m.write_private_json(receipt, changed)
            try:
                m.fence_unverified_destinations()
            except RuntimeError as error:
                assert 'inspect both engines' in str(error)
            else:
                raise AssertionError('a contradictory completion claim was accepted')
            assert m.migration_intent(source) == saved and target['State']['Running']
print('ok - after process death, every entry point fences only the journal-owned ID before source checks and keeps the interrupted transfer blocked')
print('ok - published destinations remain untouched; conflicting receipts stop recovery for inspection')
PY
