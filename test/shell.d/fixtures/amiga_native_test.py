"""Native selection and control regressions; namespace runner required."""
import os
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

for namespace in ('pid', 'user', 'mnt', 'net'):
  assert os.environ.get('OMARCHY_TEST_HOST_' + namespace) != os.readlink('/proc/self/ns/' + namespace)
  assert os.environ.get('OMARCHY_TEST_HOST_' + namespace)
ROOT = Path(os.environ['ROOT'])
sys.path.insert(0, str(ROOT / 'shell/plugins/services/idle'))
import amiga


class NativeTest(unittest.TestCase):
  def test_explicit_default_never_loads_amiga_dependencies(self):
    with tempfile.TemporaryDirectory() as tmp:
      env = dict(os.environ, HOME=tmp, PATH='/usr/bin:/bin')
      command = ['bash', str(ROOT / 'bin/omarchy-setup-screensaver')]
      result = subprocess.run(command + ['default'], env=env, capture_output=True)
      self.assertEqual(result.returncode, 0, result.stderr)
      self.assertEqual((Path(tmp) / '.config/omarchy/screensaver').read_text(), 'default\n')
      self.assertEqual(subprocess.run(command + ['--is-default'], env=env).returncode, 0)

  def test_state_only_native_dispatch(self):
    command = (ROOT / 'bin/omarchy-screensaver-amiga').read_text()
    self.assertIn('/state.py', command)
    self.assertNotIn('/cold.py', command)

  def test_catalog_title_is_not_guessed(self):
    import pack
    self.assertTrue(hasattr(pack, 'production_title'), 'Explicit title validation missing')
    self.assertEqual(pack.production_title({'title': '<b>Demo & title</b>'}), '<b>Demo & title</b>')
    for demo in ({'id': 'folder-name'}, {'title': ''}, {'title': None}, {'title': 'bad\u0000title'}):
      with self.assertRaises(ValueError): pack.production_title(demo)

  def test_navigation_history_retraces_and_wraps(self):
    import importlib.util
    self.assertIsNotNone(importlib.util.find_spec('history'), 'Native history module is missing')
    from history import History
    history = History(3, order=[0, 1, 2])
    self.assertFalse(history.navigate('previous'))
    for expected in [1, 2, 0]:
      self.assertTrue(history.navigate('next'))
      self.assertEqual(history.current, expected)
    self.assertTrue(history.navigate('previous'))
    self.assertEqual(history.current, 2)
    history.navigate('next')
    self.assertEqual(history.current, 0)

  def test_random_playlist_visits_every_demo_once_before_wrapping(self):
    from history import History
    history = History(7)
    visited = [history.current]
    for _ in range(6):
      self.assertTrue(history.navigate('next'))
      visited.append(history.current)
    self.assertEqual(sorted(visited), list(range(7)))
    self.assertTrue(history.navigate('next'))
    self.assertEqual(history.current, visited[0])

  def test_new_session_never_starts_with_the_previous_demo(self):
    from history import History
    for previous in range(7):
      history = History(7, excluded=previous)
      self.assertNotEqual(history.current, previous)
      self.assertEqual(sorted(history.order), list(range(7)))

  def test_guard_recovery_refuses_a_real_lock_and_retries_transient_loading(self):
    from unittest.mock import patch
    import state
    responses = iter(['preparing', 'input-unavailable', 'ok'])
    with patch.object(amiga, 'ipc', side_effect=lambda *args: next(responses)), patch.object(state.time, 'sleep'):
      owner = state.begin_guard('TEST')
    self.assertRegex(owner, r'^[a-f0-9]{32}$')
    with patch.object(amiga, 'ipc', return_value='locked'), patch.object(state.time, 'sleep') as sleep:
      with self.assertRaisesRegex(InterruptedError, 'locked'):
        state.begin_guard('TEST')
      self.assertEqual(sleep.call_count, 40)

  def test_canonical_lock_read_fails_closed(self):
    from unittest.mock import patch
    import state
    with patch.object(state.subprocess, 'check_output', return_value='false\n'):
      self.assertFalse(state.desktop_locked())
    with patch.object(state.subprocess, 'check_output', return_value='true\n'):
      self.assertTrue(state.desktop_locked())
    with patch.object(state.subprocess, 'check_output', side_effect=OSError('no shell')):
      self.assertTrue(state.desktop_locked())

  def test_rotation_has_a_bounded_timeout(self):
    import state
    self.assertEqual(state.MAX_DEMO_SECONDS, 600)
    self.assertGreater(state.MAX_DEMO_SECONDS, state.PRESENTATION_STARTUP_DEADLINE_SECONDS)
    self.assertEqual(state.max_demo_seconds({'OMARCHY_AMIGA_MAX_DEMO_SECONDS': '10'}), 10)
    for value in ('9', '3601', 'forever'):
      with self.subTest(value=value), self.assertRaisesRegex(ValueError, 'timeout'):
        state.max_demo_seconds({'OMARCHY_AMIGA_MAX_DEMO_SECONDS': value})

  def test_curated_playback_duration_overrides_the_fallback_timeout(self):
    import pack
    import state
    demo = {'task_id': 'fixture', 'playback': {'schema': 'amiga-playback-v1', 'duration_seconds': 137}}
    self.assertEqual(pack.playback_duration(demo), 137)
    self.assertEqual(state.demo_timeout(demo, {'OMARCHY_AMIGA_MAX_DEMO_SECONDS': '600'}), 137)
    self.assertEqual(state.demo_timeout(demo, {'OMARCHY_AMIGA_MAX_DEMO_SECONDS': '10'}), 10)
    self.assertEqual(state.demo_timeout({'task_id': 'fixture'}, {'OMARCHY_AMIGA_MAX_DEMO_SECONDS': '600'}), 600)

  def test_playback_metadata_rejects_unbounded_or_unknown_values(self):
    import pack
    invalid = (
      {}, {'schema': 'amiga-playback-v2', 'duration_seconds': 42},
      {'schema': 'amiga-playback-v1'}, {'schema': 'amiga-playback-v1', 'duration_seconds': 0},
      {'schema': 'amiga-playback-v1', 'duration_seconds': 3601},
      {'schema': 'amiga-playback-v1', 'duration_seconds': 42, 'extra': True},
    )
    for playback in invalid:
      with self.subTest(playback=playback), self.assertRaisesRegex(ValueError, 'playback'):
        pack.playback_duration({'task_id': 'fixture', 'playback': playback})

  def test_fullscreen_focuses_owned_window_before_covering_it(self):
    from unittest.mock import patch
    calls = []
    with patch.object(amiga.subprocess, 'run', side_effect=lambda command, **kwargs: calls.append(command)), \
         patch.object(amiga, '_fullscreen_confirmed', return_value=True):
      amiga.fullscreen_window('0xabc')
    self.assertEqual(calls[0][:2], ['hyprctl', 'dispatch'])
    self.assertIn('hl.dsp.focus', calls[0][2])
    self.assertIn('address:0xabc', calls[0][2])
    self.assertIn('hl.dsp.window.fullscreen', calls[1][2])

  def test_geometry_requires_observed_float_dimensions(self):
    self.assertFalse(amiga.source_geometry_ready(dict(floating=False, size=[640, 480])))
    self.assertFalse(amiga.source_geometry_ready(dict(floating=True, size=[853, 533])))
    self.assertTrue(amiga.source_geometry_ready(dict(floating=True, size=[640, 480])))

  def test_audio_only_mutates_owned_stream_and_rejects_unsafe_gain(self):
    from audio import OwnedAudio
    token = 'org.omarchy.amiga-screensaver.' + 'a' * 32
    stream = dict(index=17, mute=True, volume={'left': {'value': 65536}},
                  properties={'application.id': token, 'application.process.binary': 'fs-uae'})
    class Pulse(OwnedAudio):
      def command(self, *args):
        self.calls.append(args)
        return json.dumps(self.streams) if args == ('-f', 'json', 'list', 'sink-inputs') else ''
    audio = Pulse(token, {})
    audio.calls, audio.streams = [], [stream]
    with self.assertRaisesRegex(RuntimeError, 'Unsafe stream gain'):
      audio.apply(False)
    self.assertEqual([c for c in audio.calls if c[0].startswith('set-')], [('set-sink-input-mute', '17', '1')])
    stream['properties']['application.id'] = 'foreign'
    audio.calls = []
    self.assertIsNone(audio.apply(False))
    self.assertFalse(any(c[0].startswith('set-') for c in audio.calls))

  def test_restoration_requires_all_ordered_markers(self):
    import state
    markers = ["STATERESTORE: '/restore/Saved State 1.uss'", 'State restored',
               'savestate_restore_finish', 'on_restore_state_finished path = /restore/Saved State 1.uss']
    self.assertFalse(state.restore_completed('\n'.join(markers)))  # Stock completion is not a frame.
    self.assertFalse(state.restore_completed('\n'.join(reversed(markers))))
    for index in range(len(markers)):
      self.assertFalse(state.restore_completed('\n'.join(markers[:index] + markers[index + 1:])))

  def test_owned_generation_frame_protocol(self):
    import state
    token = 'a' * 32
    def records(*events, owner=token):
      return ''.join(f'OMARCHY_FRAME_V1 {owner} {event}\n' for event in events)
    valid = ('protocol 1', 'restored 1', 'frame 1 5 640 480 0123456789abcdef')
    self.assertTrue(state.restore_completed(records(*valid), token))
    for events in ((), valid[:1], valid[:2]):
      self.assertFalse(state.restore_completed(records(*events), token))
    self.assertFalse(state.restore_completed(records(*valid).rstrip('\n'), token))
    self.assertFalse(state.restore_completed(records(*valid) + f'OMARCHY_FRAME_V1 {token} error', token))
    for events in (valid[::-1], ('protocol 2',), valid + ('restored 1',),
                   valid[:2] + ('frame 0 5 640 480 0123456789abcdef',),
                   valid[:2] + ('frame 1 0 640 480 0123456789abcdef',),
                   valid[:2] + ('frame 1 5 9000 480 0123456789abcdef',),
                   valid + ('error unknown-state-chunk',),
                   ('protocol 1', 'error rejected-state-chunk') + valid[1:]):
      with self.subTest(events=events), self.assertRaises(ValueError):
        state.restore_completed(records(*events), token)
    with self.assertRaises(ValueError):
      state.restore_completed(records(*valid, owner='b' * 32), token)

  def test_play_reveals_only_after_owned_native_frame(self):
    import contextlib
    from unittest.mock import Mock, patch
    import state
    token = 'a' * 32
    completed = "\n".join(["STATERESTORE: '/restore/Saved State 1.uss'", 'State restored',
                            'savestate_restore_finish', 'on_restore_state_finished path = /restore/Saved State 1.uss']) + '\n'
    protocol = ''.join(f'OMARCHY_FRAME_V1 {token} {event}\n' for event in
                       ('protocol 1', 'restored 1', 'frame 1 7 640 480 0123456789abcdef'))
    for evidence, expected in ((completed, False), (protocol, True),
                               (protocol + "unknown chunk 'ZZZZ' size 128 bytes\n", False)):
      with self.subTest(evidence=evidence), tempfile.TemporaryDirectory() as tmp, contextlib.ExitStack() as stack:
        for target in ('os.kill', 'os.killpg', 'signal.pidfd_send_signal'):
          stack.enter_context(patch(target, side_effect=AssertionError('unexpected signal')))
        log = Path(tmp) / 'owned.log'
        log.write_text(evidence)
        calls, polls = [], []
        def ipc(method, *args):
          calls.append(method)
          if method == 'amigaPoll':
            polls.append(1)
            return json.dumps({'state': 'active' if len(polls) == 1 else 'dismissed'})
          return 'ok'
        stack.enter_context(patch.object(amiga, 'ipc', side_effect=ipc))
        stack.enter_context(patch.object(state, 'owned_window', return_value={'floating': True, 'size': [640, 480], 'address': '0xabc'}))
        fullscreen = stack.enter_context(patch.object(amiga, 'present_direct'))
        focus = stack.enter_context(patch.object(amiga, 'focus_window'))
        stack.enter_context(patch.object(state.subprocess, 'run'))
        audio = stack.enter_context(patch.object(state, 'OwnedAudio'))
        audio.return_value.find.return_value = None
        stack.enter_context(patch.object(state.time, 'sleep'))
        with self.assertRaises((InterruptedError, ValueError)):
          state.play(Mock(poll=lambda: None), {'title': 'Fixture'}, token, 'TEST',
                     amiga.APP_CLASS + '.' + token, type('Log', (), {'name': str(log)})(), Mock(), 0)
        self.assertEqual('amigaPresent' in calls, expected)
        self.assertEqual('amigaCommit' in calls, expected)
        self.assertEqual(focus.call_count, 1 if expected else 0)
        # The capture source stays at its checked floating size.
        fullscreen.assert_not_called()

  def test_capture_source_is_sized_before_presentation_and_fullscreened_only_on_capture_failure(self):
    import contextlib
    from unittest.mock import Mock, patch
    import state
    token = 'a' * 32
    protocol = ''.join(f'OMARCHY_FRAME_V1 {token} {event}\n' for event in
                       ('protocol 1', 'restored 1', 'frame 1 7 640 480 0123456789abcdef'))
    tiled = {'floating': False, 'size': [1920, 1080], 'address': '0xabc'}
    ready = {'floating': True, 'size': [640, 480], 'address': '0xabc'}
    with tempfile.TemporaryDirectory() as tmp, contextlib.ExitStack() as stack:
      log = Path(tmp) / 'owned.log'
      log.write_text(protocol)
      events, polls = [], [0]
      def ipc(method, *args):
        if method == 'amigaPoll':
          polls[0] += 1
          if polls[0] > 5:
            return json.dumps({'state': 'dismissed', 'reason': 'motion'})
          return json.dumps({'state': 'active', 'audioRevision': 0, 'requestedMuted': True,
                             'captureFailed': polls[0] >= 4})
        events.append(method)
        return 'ok'
      stack.enter_context(patch.object(amiga, 'ipc', side_effect=ipc))
      stack.enter_context(patch.object(state, 'owned_window', side_effect=[tiled, tiled, ready, ready, ready]))
      stack.enter_context(patch.object(amiga, 'stage_capture_source', side_effect=lambda address: events.append('stage')))
      stack.enter_context(patch.object(amiga, 'focus_window', side_effect=lambda address: events.append('focus')))
      stack.enter_context(patch.object(amiga, 'present_direct', side_effect=lambda address, monitor: events.append('direct:' + monitor)))
      clock = [0.0]
      stack.enter_context(patch.object(state.time, 'monotonic', side_effect=lambda: clock[0]))
      stack.enter_context(patch.object(state.time, 'sleep', side_effect=lambda seconds: clock.__setitem__(0, clock[0] + 1)))
      audio = stack.enter_context(patch.object(state, 'OwnedAudio'))
      audio.return_value.find.return_value = None
      process = Mock()
      process.poll.return_value = None
      with self.assertRaises(InterruptedError):
        state.play(process, {'title': 'Fixture'}, token, 'TEST', amiga.APP_CLASS + '.' + token,
                   type('Log', (), {'name': str(log)})(), Mock(), 0)
    self.assertEqual(events, ['stage', 'stage', 'focus', 'amigaPresent', 'amigaCommit', 'direct:TEST', 'amigaDirect'])

  def test_direct_presentation_moves_the_window_to_the_selected_output(self):
    from unittest.mock import Mock, patch
    client = {'address': '0xabc', 'monitor': 1, 'fullscreen': 0}
    monitors = [{'name': 'DP-1', 'id': 0, 'activeWorkspace': {'id': 3}}, {'name': 'HDMI-A-1', 'id': 1, 'activeWorkspace': {'id': 7}}]
    calls = []
    def hypr(*args):
      return monitors if args == ('monitors',) else [dict(client)]
    def run(command, **kwargs):
      calls.append(command)
      if 'hl.dsp.window.move' in command[2]:
        client['monitor'] = 0
      if 'hl.dsp.window.fullscreen' in command[2]:
        client['fullscreen'] = 2
      return Mock(returncode=0, stdout='ok\n')
    with patch.object(amiga, 'hypr', side_effect=hypr), patch.object(amiga.subprocess, 'run', side_effect=run):
      amiga.present_direct('0xabc', 'DP-1')
    moves = [command[2] for command in calls if 'hl.dsp.window.move' in command[2]]
    self.assertEqual(len(moves), 1)
    self.assertIn('workspace = "3"', moves[0])
    self.assertIn('address:0xabc', moves[0])
    self.assertLess(calls.index(next(c for c in calls if 'hl.dsp.window.move' in c[2])),
                    calls.index(next(c for c in calls if 'hl.dsp.window.fullscreen' in c[2])))
    client.update(monitor=1, fullscreen=0)
    with patch.object(amiga, 'hypr', side_effect=hypr), \
         patch.object(amiga.subprocess, 'run', return_value=Mock(returncode=0, stdout='ok\n')), \
         self.assertRaisesRegex(ValueError, 'selected output'):
      amiga.present_direct('0xabc', 'DP-1')

  def test_fullscreen_rejects_maximize_and_uses_real_fullscreen_classic_fallback(self):
    from unittest.mock import Mock, patch
    self.assertFalse(amiga._is_real_fullscreen({'fullscreen': 0}))
    self.assertFalse(amiga._is_real_fullscreen({'fullscreen': 1}))
    self.assertFalse(amiga._is_real_fullscreen({'fullscreen': True}))
    self.assertFalse(amiga._is_real_fullscreen({'fullscreen': '2'}))
    self.assertTrue(amiga._is_real_fullscreen({'fullscreen': 2}))
    self.assertTrue(amiga._is_real_fullscreen({'fullscreen': 3}))

    # Maximized state (fullscreen: 1) must be rejected by present_direct and fullscreen_window.
    client = {'address': '0xabc', 'monitor': 0, 'fullscreen': 1}
    monitors = [{'name': 'DP-1', 'id': 0, 'activeWorkspace': {'id': 3}}]
    calls = []
    def hypr(*args):
      return monitors if args == ('monitors',) else [dict(client)]
    def run_keep_maximized(command, **kwargs):
      calls.append(command)
      return Mock(returncode=0, stdout='ok\n')
    with patch.object(amiga, 'hypr', side_effect=hypr), \
         patch.object(amiga.subprocess, 'run', side_effect=run_keep_maximized), \
         self.assertRaisesRegex(ValueError, 'refused fullscreen'):
      amiga.present_direct('0xabc', 'DP-1')
    self.assertNotIn(['hyprctl', 'dispatch', 'fullscreen', '1'], calls)
    self.assertIn(['hyprctl', 'dispatch', 'fullscreenstate', '2', '2'], calls)
    self.assertIn(['hyprctl', 'dispatch', 'fullscreen', '0'], calls)

    # Classic fallback uses idempotent fullscreenstate 2 2 and skips toggle fullscreen 0 once confirmed.
    client['fullscreen'] = 0
    calls.clear()
    def run_classic_state(command, **kwargs):
      calls.append(command)
      if command == ['hyprctl', 'dispatch', 'fullscreenstate', '2', '2']:
        client['fullscreen'] = 2
      return Mock(returncode=0, stdout='ok\n')
    with patch.object(amiga, 'hypr', side_effect=hypr), \
         patch.object(amiga.subprocess, 'run', side_effect=run_classic_state):
      amiga.present_direct('0xabc', 'DP-1')
    self.assertIn(['hyprctl', 'dispatch', 'fullscreenstate', '2', '2'], calls)
    self.assertNotIn(['hyprctl', 'dispatch', 'fullscreen', '1'], calls)
    self.assertNotIn(['hyprctl', 'dispatch', 'fullscreen', '0'], calls)

    # Older Hyprland without fullscreenstate falls back to fullscreen 0 (never fullscreen 1).
    client['fullscreen'] = 0
    calls.clear()
    def run_classic_toggle(command, **kwargs):
      calls.append(command)
      if command == ['hyprctl', 'dispatch', 'fullscreen', '0']:
        client['fullscreen'] = 2
      return Mock(returncode=0, stdout='ok\n')
    with patch.object(amiga, 'hypr', side_effect=hypr), \
         patch.object(amiga.subprocess, 'run', side_effect=run_classic_toggle):
      amiga.present_direct('0xabc', 'DP-1')
    self.assertIn(['hyprctl', 'dispatch', 'fullscreenstate', '2', '2'], calls)
    self.assertIn(['hyprctl', 'dispatch', 'fullscreen', '0'], calls)
    self.assertNotIn(['hyprctl', 'dispatch', 'fullscreen', '1'], calls)

  def test_capture_source_staging_floats_and_sizes_the_exact_window(self):
    from unittest.mock import Mock, patch
    calls = []
    def run(command, **kwargs):
      calls.append(command)
      return Mock(returncode=0, stdout='ok\n')
    with patch.object(amiga.subprocess, 'run', side_effect=run):
      amiga.stage_capture_source('0xabc')
    self.assertEqual(len(calls), 3)
    self.assertIn('hl.dsp.window.float', calls[0][2])
    self.assertIn('hl.dsp.window.resize', calls[1][2])
    self.assertIn('x = 640, y = 480', calls[1][2])
    self.assertIn('hl.dsp.focus', calls[2][2])
    self.assertTrue(all('address:0xabc' in command[2] for command in calls))
    calls.clear()
    with patch.object(amiga.subprocess, 'run', side_effect=lambda command, **kwargs: calls.append(command) or Mock(returncode=0, stdout='Invalid dispatcher\n')):
      amiga.stage_capture_source('0xabc')
    self.assertIn(['hyprctl', 'dispatch', 'setfloating', 'address:0xabc'], calls)
    self.assertIn(['hyprctl', 'dispatch', 'resizewindowpixel', 'exact 640 480,address:0xabc'], calls)
    with self.assertRaises(ValueError):
      amiga.stage_capture_source('0xabc; reload')

  def test_restore_errors_override_completion_markers(self):
    import state
    markers = "\n".join(["STATERESTORE: '/restore/Saved State 1.uss'", 'State restored',
                         'savestate_restore_finish', 'on_restore_state_finished path = /restore/Saved State 1.uss'])
    for error in ("unknown chunk 'CPUX' size 128 bytes", "Chunk 'CPU ', size 128 bytes was not accepted!",
                  "Chunk 'CPU ' total size 128 bytes but read 100 bytes!", 'Savestate restore failed'):
      for text in (error + '\n' + markers, markers + '\n' + error):
        with self.subTest(error=error, text=text):
          with self.assertRaisesRegex(ValueError, 'restoration'):
            state.restore_completed(text)

  def test_state_session_three_children_cover_cleanup_and_fresh_logs(self):
    import contextlib
    from unittest.mock import patch
    import state
    events, tokens = [], []
    with tempfile.TemporaryDirectory() as tmp, contextlib.ExitStack() as stack:
      stack.enter_context(patch.dict(os.environ, HOME=tmp, XDG_RUNTIME_DIR=tmp))
      # Synthetic controller test: no emulator, IPC, or real signal is permitted.
      for target in ('os.kill', 'os.killpg', 'signal.pidfd_send_signal'):
        stack.enter_context(patch(target, side_effect=AssertionError('unexpected signal')))
      stack.enter_context(patch.object(state, 'runtime_check'))
      stack.enter_context(patch.object(state.pack, 'load', return_value=[{'task_id': 'fixture', 'title': 'Fixture', 'state_sha256': 'a' * 64}]))
      stack.enter_context(patch.object(amiga, 'hypr', return_value=[{'name': 'TEST', 'focused': True}]))
      def ipc(method, *args):
        events.append(method)
        return 'ok'
      stack.enter_context(patch.object(amiga, 'ipc', side_effect=ipc))
      def command(demo, temporary, token):
        tokens.append(token)
        (Path(temporary) / 'renderer.json').write_text('{}')
        return ['synthetic-child']
      stack.enter_context(patch.object(state, 'sandbox_command', side_effect=command))
      class Child:
        pid = 42
      stack.enter_context(patch.object(amiga, 'launch_command', side_effect=lambda *args: Child()))
      stack.enter_context(patch.object(amiga, 'stop', side_effect=lambda child: events.append('stop')))
      def play(process, demo, owner, monitor, appid, log, history, handled):
        self.assertEqual(Path(log.name).read_bytes(), b'')
        log.write('synthetic restore marker\n')
        log.flush()
        if len(tokens) == 3:
          raise InterruptedError('synthetic dismissal')
        return handled + 1, 'manual'
      stack.enter_context(patch.object(state, 'play', side_effect=play))
      with self.assertRaises(InterruptedError):
        state.run()
      self.assertEqual(len(set(tokens)), 3)
      self.assertEqual(events.count('stop'), 3)
      self.assertEqual(events.count('amigaBegin'), 1)
      self.assertEqual(events.count('amigaCover'), 2)
      self.assertLess(events.index('amigaCover'), events.index('stop'))
      self.assertEqual(events[-2:], ['stop', 'amigaEnd'])

  def test_metadata_failure_always_stops_owned_child(self):
    import contextlib
    from unittest.mock import Mock, patch
    import state
    for failure in (OSError('disk full'), InterruptedError('controller interrupted'), KeyboardInterrupt()):
      with self.subTest(failure=type(failure).__name__), tempfile.TemporaryDirectory() as tmp, contextlib.ExitStack() as stack:
        stack.enter_context(patch.dict(os.environ, HOME=tmp, XDG_RUNTIME_DIR=tmp))
        for target in ('os.kill', 'os.killpg', 'signal.pidfd_send_signal'):
          stack.enter_context(patch(target, side_effect=AssertionError('unexpected signal')))
        stack.enter_context(patch.object(state, 'runtime_check'))
        stack.enter_context(patch.object(state.pack, 'load', return_value=[{'task_id': 'fixture', 'title': 'Fixture', 'state_sha256': 'a' * 64}]))
        stack.enter_context(patch.object(amiga, 'hypr', return_value=[{'name': 'TEST', 'focused': True}]))
        events = []
        def ipc(method, *args):
          events.append(method)
          return 'ok'
        stack.enter_context(patch.object(amiga, 'ipc', side_effect=ipc))
        def command(demo, temporary, token):
          (Path(temporary) / 'renderer.json').write_text('{}')
          return ['synthetic-child']
        stack.enter_context(patch.object(state, 'sandbox_command', side_effect=command))
        child = Mock(pid=42)
        stack.enter_context(patch.object(amiga, 'launch_command', return_value=child))
        stop = stack.enter_context(patch.object(amiga, 'stop', side_effect=lambda child: events.append('stop')))
        play = stack.enter_context(patch.object(state, 'play'))
        original_write = Path.write_text
        def write(path, *args, **kwargs):
          if path.name == 'session.json':
            raise failure
          return original_write(path, *args, **kwargs)
        stack.enter_context(patch.object(Path, 'write_text', write))
        with self.assertRaises(type(failure)):
          state.run()
        stop.assert_called_once_with(child)
        play.assert_not_called()
        self.assertEqual(events[-2:], ['stop', 'amigaEnd'])

  def test_guard_dismissal_stops_state_playback_without_navigation(self):
    from unittest.mock import Mock, patch
    import state
    history = Mock()
    with patch.object(amiga, 'ipc', return_value=json.dumps({'state': 'dismissed', 'reason': 'motion'})):
      with self.assertRaises(InterruptedError):
        state.play(Mock(), {}, 'a' * 32, 'TEST', amiga.APP_CLASS + '.' + 'a' * 32, Mock(), history, 0)
    history.navigate.assert_not_called()

  def test_visible_emulator_exit_advances_but_pre_presentation_exit_fails(self):
    import contextlib
    from unittest.mock import Mock, patch
    import state
    token = 'a' * 32
    protocol = ''.join(f'OMARCHY_FRAME_V1 {token} {event}\n' for event in
                       ('protocol 1', 'restored 1', 'frame 1 7 640 480 0123456789abcdef'))
    with tempfile.TemporaryDirectory() as tmp, contextlib.ExitStack() as stack:
      log = Path(tmp) / 'owned.log'
      log.write_text(protocol)
      polls = 0
      def ipc(method, *args):
        nonlocal polls
        if method == 'amigaPoll':
          polls += 1
          return json.dumps({'state': 'active', 'audioRevision': 0, 'requestedMuted': True})
        return 'ok'
      stack.enter_context(patch.object(amiga, 'ipc', side_effect=ipc))
      stack.enter_context(patch.object(state, 'owned_window', return_value={'floating': True, 'size': [640, 480], 'address': '0xabc'}))
      stack.enter_context(patch.object(amiga, 'fullscreen_window'))
      stack.enter_context(patch.object(state.subprocess, 'run'))
      audio = stack.enter_context(patch.object(state, 'OwnedAudio'))
      audio.return_value.find.return_value = object()
      audio.return_value.apply.return_value = {'mute': True}
      process = Mock()
      process.poll.side_effect = [None, 0]
      self.assertEqual(state.play(process, {'title': 'Fixture'}, token, 'TEST', amiga.APP_CLASS + '.' + token,
                                  type('Log', (), {'name': str(log)})(), Mock(), 0), (0, 'ended'))
      process.poll.side_effect = [0]
      with self.assertRaisesRegex(ValueError, 'before presentation'):
        state.play(process, {'title': 'Fixture'}, token, 'TEST', amiga.APP_CLASS + '.' + token,
                   type('Log', (), {'name': str(log)})(), Mock(), 0)

  def test_demo_duration_counts_from_the_first_revealed_frame(self):
    import contextlib
    from unittest.mock import Mock, patch
    import state
    token = 'a' * 32
    protocol = ''.join(f'OMARCHY_FRAME_V1 {token} {event}\n' for event in
                       ('protocol 1', 'restored 1', 'frame 1 7 640 480 0123456789abcdef'))
    clock = [0.0]
    with tempfile.TemporaryDirectory() as tmp, contextlib.ExitStack() as stack:
      log = Path(tmp) / 'owned.log'
      log.write_text(protocol)
      def ipc(method, *args):
        if method == 'amigaPoll':
          # The saved state takes 30 seconds to reach a revealed frame.
          return json.dumps({'state': 'active', 'audioRevision': 0, 'requestedMuted': True,
                             'frameReady': clock[0] >= 30})
        return 'ok'
      def sleep(seconds):
        clock[0] += 1
      stack.enter_context(patch.object(amiga, 'ipc', side_effect=ipc))
      stack.enter_context(patch.object(state, 'owned_window', return_value={'floating': True, 'size': [640, 480], 'address': '0xabc'}))
      stack.enter_context(patch.object(amiga, 'focus_window'))
      stack.enter_context(patch.object(state.subprocess, 'run'))
      stack.enter_context(patch.object(state.time, 'monotonic', side_effect=lambda: clock[0]))
      stack.enter_context(patch.object(state.time, 'sleep', side_effect=sleep))
      audio = stack.enter_context(patch.object(state, 'OwnedAudio'))
      audio.return_value.find.return_value = object()
      audio.return_value.apply.return_value = {'mute': True}
      process = Mock()
      process.poll.return_value = None
      self.assertEqual(state.play(process, {'title': 'Fixture'}, token, 'TEST', amiga.APP_CLASS + '.' + token,
                                  type('Log', (), {'name': str(log)})(), Mock(), 0, timeout=10), (0, 'timeout'))
      self.assertGreaterEqual(clock[0], 40)

  def test_disappeared_owned_window_recovers_when_bwrap_is_still_alive(self):
    import contextlib
    from unittest.mock import Mock, patch
    import state
    token = 'a' * 32
    protocol = ''.join(f'OMARCHY_FRAME_V1 {token} {event}\n' for event in
                       ('protocol 1', 'restored 1', 'frame 1 7 640 480 0123456789abcdef'))
    with tempfile.TemporaryDirectory() as tmp, contextlib.ExitStack() as stack:
      log = Path(tmp) / 'owned.log'
      log.write_text(protocol)
      polls = 0
      def ipc(method, *args):
        nonlocal polls
        if method == 'amigaPoll':
          polls += 1
          return json.dumps({'state': 'active', 'audioRevision': 0, 'requestedMuted': True})
        return 'ok'
      stack.enter_context(patch.object(amiga, 'ipc', side_effect=ipc))
      stack.enter_context(patch.object(state, 'owned_window', side_effect=[{'floating': True, 'size': [640, 480], 'address': '0xabc'}, None]))
      stack.enter_context(patch.object(amiga, 'fullscreen_window'))
      stack.enter_context(patch.object(state.subprocess, 'run'))
      audio = stack.enter_context(patch.object(state, 'OwnedAudio'))
      audio.return_value.find.return_value = object()
      audio.return_value.apply.return_value = {'mute': True}
      process = Mock()
      process.poll.return_value = None
      self.assertEqual(state.play(process, {'title': 'Fixture'}, token, 'TEST', amiga.APP_CLASS + '.' + token,
                                  type('Log', (), {'name': str(log)})(), Mock(), 0), (0, 'crash'))


if __name__ == '__main__':
  unittest.main()
