#!/usr/bin/env python3
"""Offline Local collector fixtures: no live HOME, bus, router or inference."""
import datetime as dt
import importlib.util
import json
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[3]
SOURCE = ROOT / 'default/agents/local-stats.py'
spec = importlib.util.spec_from_file_location('local_stats', SOURCE)
assert spec is not None and spec.loader is not None
c = importlib.util.module_from_spec(spec)
spec.loader.exec_module(c)

def epoch(day, hour=12):
  return dt.datetime(2026, 10, day, hour).timestamp()

class StatsTests(unittest.TestCase):
  def setUp(self):
    self.assertIsNotNone(c, 'canonical standalone collector must exist')
    # Fail closed even for negative fixtures: no accidental live loopback call.
    self.network_guard = patch('socket.socket.connect', side_effect=AssertionError('offline fixture attempted network'))
    self.network_guard.start()
    self.addCleanup(self.network_guard.stop)
    self.tmp = tempfile.TemporaryDirectory()
    self.addCleanup(self.tmp.cleanup)
    self.root = Path(self.tmp.name)
    self.ledger = c.Ledger(self.root / 'tokens.sqlite3')
    self.addCleanup(self.ledger.db.close)

  def test_calendar_week_is_monday_based_partial_not_rolling(self):
    for day in (4, 5, 7):
      self.ledger.observe('model', 'worker', (day*100, day*10), epoch(day))
      self.ledger.observe('model', 'worker', (day*100+20, day*10+3), epoch(day)+5)
    record = self.ledger.record(epoch(7)+5, 'Idle')
    week = record['calendarWeek']
    self.assertEqual(week['startDate'], '2026-10-05')
    self.assertEqual((week['inputTokens'], week['outputTokens'], week['totalTokens']), (40, 6, 46))
    self.assertEqual((week['recordedDays'], week['elapsedDays']), (2, 3))
    self.assertEqual(week['coverage'], 'partial')
    self.assertIn('46 observed tokens', record['usageStatusText'])
    self.assertIn('Monday', record['usageStatusText'])
    self.assertIn('cached input excluded', record['usageStatusText'])
    self.assertNotEqual(sum(d['messageCount'] or 0 for d in record['recentDays']), week['totalTokens'])

class LiveTests(StatsTests):
  def test_current_task_sampled_rates_not_engine_average(self):
    self.assertTrue(hasattr(c, 'LiveSampler'), 'current task sampler must exist')
    sampler = c.LiveSampler()
    first = [{'id': 0, 'is_processing': True, 'id_task': 17, 'n_ctx': 4096,
              'n_prompt_tokens': 120, 'n_prompt_tokens_processed': 100, 'n_prompt_tokens_cache': 20,
              'next_token': [{'n_decoded': 0}], 'prompt': 'SECRET_SENTINEL', 'params': {'secret': 'SECRET_SENTINEL'}}]
    raw = json.loads(json.dumps(first))
    a = sampler.observe('model', 'worker1', c.slots(raw), {}, 100)
    self.assertIsNone(a['generationTokPerSec'])
    raw[0]['n_prompt_tokens_processed'] = 200
    b = sampler.observe('model', 'worker1', c.slots(raw), {}, 105)
    self.assertEqual(b['promptTokPerSec'], 20)
    raw[0]['next_token'][0]['n_decoded'] = 50
    raw[0]['n_prompt_tokens'] = 250
    d = sampler.observe('model', 'worker1', c.slots(raw), {}, 110)
    self.assertEqual(d['generationTokPerSec'], 10)
    self.assertEqual((d['contextUsed'], d['contextCapacity'], d['promptCacheTokens']), (250, 4096, 20))
    self.assertEqual(d['rateWindowSec'], 5)
    self.assertEqual(d['state'], 'processing')
    self.assertNotIn('SECRET_SENTINEL', json.dumps(d))
    raw[0]['id_task'] = 18
    raw[0]['next_token'][0]['n_decoded'] = 900
    self.assertIsNone(sampler.observe('model', 'worker1', c.slots(raw), {}, 115)['generationTokPerSec'])
    self.assertIsNone(sampler.observe('model', 'worker2', c.slots(raw), {}, 120)['generationTokPerSec'])
    raw[0]['is_processing'] = False
    idle = sampler.observe('model', 'worker2', c.slots(raw), {}, 125)
    self.assertEqual(idle['state'], 'idle')
    self.assertIsNone(idle['generationTokPerSec'])

class SamplingTests(StatsTests):
  def test_unused_slot_contributes_capacity_but_no_context(self):
    active = {'id': 0, 'is_processing': True, 'id_task': 1, 'n_ctx': 4096, 'n_prompt_tokens': 250}
    idle = {'id': 1, 'is_processing': False, 'n_ctx': 4096}
    for other, used in [({}, 250), ({'n_prompt_tokens': 0}, 250), ({'n_prompt_tokens': 16}, 266),
                        ({'id_task': 0}, None), ({'is_processing': True}, None)]:
      with self.subTest(other=other):
        rows = c.slots([active, {**idle, **other}])
        result = c.LiveSampler().observe('m', 'worker', rows, {}, epoch(7))
        self.assertEqual((result['contextUsed'], result['contextCapacity']), (used, 8192))

  def test_history_write_failure_keeps_live_activity_and_task_rates(self):
    listing = json.dumps({'data': [{'id': 'model', 'status': {'value': 'loaded'}}]})
    sampler = c.LiveSampler()
    def read(offset, decoded):
      metrics = f'llamacpp:prompt_tokens_total 300\nllamacpp:tokens_predicted_total {decoded}\n'
      slots = json.dumps([{'id': 0, 'is_processing': True, 'id_task': 7, 'n_prompt_tokens': 300,
                           'n_prompt_tokens_processed': 300, 'next_token': [{'n_decoded': decoded}]}])
      with patch.object(c, 'get', side_effect=[listing, metrics, slots]), patch.object(c, 'router_pid', return_value=10), \
           patch.object(c, 'worker', return_value=('worker', 9001)):
        now = epoch(7) + offset
        live = c.sample(self.ledger, now, sampler=sampler)
        return self.ledger.record(now, live)

    read(0, 10)
    rollback = read(-120, 20)
    self.assertEqual(rollback['localLive']['models'][0]['state'], 'processing')
    self.assertIsNone(rollback['localLive']['models'][0]['generationTokPerSec'])
    for record in [read(-115, 30), read(-110, 40)]:
      self.assertEqual(record['localLive']['models'][0]['generationTokPerSec'], 2)
      self.assertEqual(record['calendarWeek']['samples'], 1)
    read(5, 50)
    with patch.object(self.ledger, 'observe', side_effect=c.sqlite3.OperationalError('private detail')) as write:
      failed = read(10, 60)
    write.assert_called_once()
    self.assertNotIn('private detail', json.dumps(failed))
    self.assertIn('history not recorded', failed['localLive']['models'][0]['metricsState'])
    self.assertEqual(failed['localLive']['models'][0]['generationTokPerSec'], 2)
    self.assertEqual(failed['calendarWeek']['totalTokens'], 40)
    recovered = read(15, 80)
    self.assertEqual(recovered['localLive']['models'][0]['generationTokPerSec'], 4)
    self.assertEqual(recovered['calendarWeek']['totalTokens'], 70)

  def test_worker_rates_from_one_scrape_without_slots(self):
    metrics = ('llamacpp:prompt_tokens_total 300\nllamacpp:tokens_predicted_total 60\n'
               'llamacpp:requests_processing 1\nllamacpp:prompt_tokens_seconds 0\n'
               'llamacpp:prompt_seconds_total 1.5\nllamacpp:tokens_predicted_seconds_total 3e0\n')
    def worker(model, pid, for_slots=False):
      if for_slots: raise ValueError('sleep policy')
      return 'worker', 9001
    listing = json.dumps({'data': [{'id': 'model', 'status': {'value': 'loaded'}}]})
    with patch.object(c, 'get', side_effect=[listing, metrics]) as get, patch.object(c, 'worker', side_effect=worker), patch.object(c, 'router_pid', return_value=10):
      live = c.sample(self.ledger, epoch(7))
    self.assertEqual([call.args[1] for call in get.call_args_list], ['/models', '/metrics'])
    row = live['models'][0]
    self.assertIsNone(row['generationTokPerSec'])
    self.assertEqual(row['engineRates'], {'prompt': 200, 'generation': 20})
    self.assertIn('not current-task', c.live_text(live))
    self.assertEqual(self.ledger.record(epoch(7), live)['calendarWeek']['totalTokens'], 0, 'first scrape is only a baseline')
    for invalid in ['0', '-1', 'NaN', '1_2', '1e-999', '3 4', '3\nllamacpp:prompt_seconds_total 1']:
      with self.subTest(invalid=invalid):
        self.assertEqual(c.engine_rates(metrics.replace('1.5', invalid), (300, 60)), {'generation': 20})
    self.assertEqual(c.engine_rates(metrics + 'llamacpp:predicted_tokens_seconds 8.25', (300, 60)),
                     {'prompt': 200, 'generation': 8.25})
    for invalid in ['NaN', '1e500', '-1', '3 4', '3\nllamacpp:predicted_tokens_seconds 3']:
      self.assertEqual(c.engine_rates(metrics + 'llamacpp:predicted_tokens_seconds ' + invalid, (300, 60)), {})

  def test_loaded_only_multiple_models_compatibility_status(self):
    import inspect
    self.assertIn("sampler", inspect.signature(c.sample).parameters, "sample must retain live task baselines")
    listing = json.dumps({'data': [{'id': 'busy', 'status': {'value': 'loaded'}},
                                  {'id': 'idle', 'status': {'value': 'loaded'}},
                                  {'id': 'unloaded', 'status': {'value': 'unloaded'}}]})
    metrics = 'llamacpp:prompt_tokens_total 100\nllamacpp:tokens_predicted_total 20\nllamacpp:requests_processing 1\nllamacpp:requests_deferred 2\nllamacpp:predicted_tokens_seconds 99999'
    active = [{'id': 0, 'is_processing': True, 'id_task': 1, 'n_ctx': 4096,
               'n_prompt_tokens': 100, 'n_prompt_tokens_processed': 90, 'n_prompt_tokens_cache': 10,
               'next_token': [{'n_decoded': 10}], 'prompt': 'SECRET_SENTINEL'}]
    idle = [{'id': 0, 'is_processing': False, 'n_ctx': 4096}]
    seen = []
    def get(port, path):
      seen.append((port, path))
      if path == '/models': return listing
      if path == '/metrics': return metrics
      if path == '/slots': return json.dumps(active if port == 9001 else idle)
      self.fail('unapproved endpoint')
    def worker(model, pid, **kwargs):
      return ('worker' + model['id'], 9001 if model['id'] == 'busy' else 9002)
    with patch.object(c, 'get', side_effect=get), patch.object(c, 'worker', side_effect=worker), patch.object(c, 'router_pid', return_value=10):
      sampler = c.LiveSampler()
      a = c.sample(self.ledger, epoch(7), sampler=sampler)
      self.assertIsInstance(a, dict, 'sample returns structured live DTO')
      active[0]['next_token'][0]['n_decoded'] = 60
      b = c.sample(self.ledger, epoch(7)+5, sampler=sampler)
    record = self.ledger.record(epoch(7)+5, b)
    self.assertEqual(record['localLive']['models'][0]['generationTokPerSec'], 10)
    self.assertIn('busy', record['usageStatusText'])
    self.assertIn('generation 10', record['usageStatusText'])
    self.assertIn('sampled 5', record['usageStatusText'])
    self.assertIn('idle', record['usageStatusText'])
    self.assertNotIn('99999', record['usageStatusText'])
    self.assertNotIn('SECRET_SENTINEL', json.dumps(record))
    self.assertEqual(len(seen), 10, 'one listing and two reads per loaded model per poll')

class RobustnessTests(StatsTests):
  def test_numeric_payloads_and_slot_allowlist(self):
    self.assertEqual(c.counters('llamacpp:prompt_tokens_total 1e2\nllamacpp:tokens_predicted_total 4'), (100, 4))
    for value in ('NaN', 'Infinity', '-1', '0.5', str(2**63), 'SECRET_SENTINEL'):
      with self.subTest(value=value), self.assertRaises((ValueError, ArithmeticError)):
        c.counters('llamacpp:prompt_tokens_total ' + value + '\nllamacpp:tokens_predicted_total 4')
    for text in ('', 'llamacpp:prompt_tokens_total 1', 'llamacpp:prompt_tokens_total 1\nllamacpp:prompt_tokens_total 2\nllamacpp:tokens_predicted_total 4'):
      with self.assertRaises(ValueError): c.counters(text)
    for value in (True, -1, 1.5, '2', None, 2**63):
      with self.subTest(value=value), self.assertRaises(ValueError):
        c.slots([{'id': 0, 'is_processing': True, 'n_ctx': value}])
    for payload in ([], {}, [{'id': 0, 'is_processing': 'yes'}], [{'id': 0, 'is_processing': False}]*2,
                    [{'id': i, 'is_processing': False} for i in range(257)]):
      with self.assertRaises(ValueError): c.slots(payload)
    for text in ('llamacpp:requests_deferred NaN', 'llamacpp:requests_processing -1',
                 'llamacpp:kv_cache_usage_ratio 1.1', 'llamacpp:requests_deferred 0.5',
                 'llamacpp:requests_processing 1\nllamacpp:requests_processing 1'):
      with self.assertRaises((ValueError, ArithmeticError)): c.metadata(text)
    self.assertEqual(c.metadata('llamacpp:predicted_tokens_seconds 99999'), {})

  def test_first_baseline_worker_reset_and_counter_reset(self):
    self.assertEqual(self.ledger.observe('m', 'p', (100, 20), epoch(7)), (0, 0))
    self.assertEqual(self.ledger.observe('m', 'p', (120, 25), epoch(7)+5), (20, 5))
    self.assertEqual(self.ledger.observe('m', 'q', (900, 100), epoch(7)+10), (0, 0))
    self.assertEqual(self.ledger.observe('m', 'q', (10, 101), epoch(7)+15), (0, 0))
    self.assertEqual(self.ledger.observe('m', 'q', (12, 103), epoch(7)+20), (2, 2))
    self.assertEqual(self.ledger.week(epoch(7)+20)['totalTokens'], 29)
    with self.assertRaises(ValueError): self.ledger.observe('m', 'q', (20, 110), epoch(7)+19)
    self.assertEqual(self.ledger.observe('m', 'q', (999, 999), epoch(7)-600), (0, 0))
    self.assertEqual(self.ledger.week(epoch(7)-600)['freshness'], 'clock correction')

  def test_midnight_week_and_dst(self):
    before = dt.datetime(2026, 10, 4, 23, 59, 58).timestamp()
    self.ledger.observe('m', 'p', (100, 20), before)
    self.ledger.observe('m', 'p', (110, 23), before+5)
    self.assertEqual(self.ledger.week(before+5)['totalTokens'], 13)
    self.assertEqual(self.ledger.week(before+5)['startDate'], '2026-10-05')
    self.assertEqual(self.ledger.observe('m', 'p', (1000, 100), epoch(6)), (0, 0))
    import time
    saved = os.environ.get('TZ')
    try:
      os.environ['TZ'] = 'America/New_York'
      time.tzset()
      before = dt.datetime(2026, 11, 1, 1, 59, 58, fold=0).timestamp()
      self.ledger.observe('dst', 'p', (0, 0), before)
      self.assertEqual(self.ledger.observe('dst', 'p', (10, 2), before+5), (10, 2))
      self.assertEqual(self.ledger.week(before+5)['startDate'], '2026-10-26')
      spring = dt.datetime(2026, 3, 8, 1, 59, 58).timestamp()
      self.ledger.observe('spring', 'p', (0, 0), spring)
      self.assertEqual(self.ledger.observe('spring', 'p', (10, 2), spring+5), (10, 2))
      self.assertEqual(self.ledger.week(spring+5)['startDate'], '2026-03-02')
    finally:
      if saved is None: os.environ.pop('TZ', None)
      else: os.environ['TZ'] = saved
      time.tzset()

  def test_unknown_legacy_coverage_and_retention(self):
    self.assertIsNone(self.ledger.week(epoch(7))['totalTokens'])
    with self.ledger.db:
      self.ledger.db.execute('INSERT INTO daily VALUES (?,?,?,?)', ('2026-10-05', 'legacy', 295, 19))
      self.ledger.db.execute('INSERT INTO coverage VALUES (?,?,?)', ('2026-10-05', epoch(5), epoch(5)+5))
    self.ledger.observe('new', 'p', (0, 0), epoch(7))
    week = self.ledger.week(epoch(7))
    self.assertEqual(week['totalTokens'], 314)
    self.assertTrue(week['legacySamplesUnknown'], 'mixed legacy/new coverage must not claim all sample counts known')
    self.assertEqual((week['samples'], week['recordedDays'], week['elapsedDays']), (1, 2, 3))
    self.ledger.observe('same-day', 'new-worker', (0, 0), epoch(5)+10)
    self.assertTrue(self.ledger.week(epoch(5)+10)['legacySamplesUnknown'], 'new samples cannot recover legacy sample counts on that same day')
    self.ledger.observe('future', 'p', (0, 0), epoch(7)+366*86400)
    self.assertEqual(list(self.ledger.record(epoch(7)+366*86400, 'idle')['modelUsage']), ['future'])
    with self.ledger.db:
      self.ledger.db.executemany('INSERT INTO snapshots VALUES (?,?,?,?,?)', [(f'm{i}', 'p', 0, 0, epoch(7)+366*86400) for i in range(255)])
    with self.assertRaises(ValueError): self.ledger.observe('overflow', 'p', (0, 0), epoch(7)+366*86400+5)

  def test_stale_sampling_and_unknown_idle(self):
    sampler = c.LiveSampler()
    raw = [{'id': 0, 'is_processing': True, 'id_task': 1, 'n_prompt_tokens_processed': 10, 'next_token': [{'n_decoded': 10}]}]
    sampler.observe('m', 'p', c.slots(raw), {}, 100)
    raw[0]['next_token'][0]['n_decoded'] = 100
    self.assertIsNone(sampler.observe('m', 'p', c.slots(raw), {}, 131)['generationTokPerSec'])
    raw[0]['next_token'][0]['n_decoded'] = 5
    self.assertIsNone(sampler.observe('m', 'p', c.slots(raw), {}, 136)['generationTokPerSec'])
    self.assertIsNone(sampler.observe('m', 'p', c.slots(raw), {}, 130)['generationTokPerSec'])
    sampler.retain([])
    self.assertEqual(sampler.previous, {})
    listing = json.dumps({'data': [{'id': 'm', 'status': {'value': 'loaded'}}]})
    import urllib.error
    def get(port, path):
      if path == '/models': return listing
      error = urllib.error.HTTPError('http://fixture/SECRET_SENTINEL', 501, 'SECRET_SENTINEL', {}, None)
      error.close()
      raise error
    with patch.object(c, 'get', side_effect=get), patch.object(c, 'worker', return_value=('p', 9001)), patch.object(c, 'router_pid', return_value=10):
      live = c.sample(self.ledger, epoch(7))
    self.assertEqual(live['models'][0]['state'], 'loaded (activity unknown)')
    text = self.ledger.record(epoch(7), live)['usageStatusText']
    self.assertIn('--metrics required', text)
    self.assertNotIn('SECRET_SENTINEL', text)
    self.assertNotIn('0 tok/s', text)

  def test_sleep_policy_worker_identity_and_no_environments(self):
    proc = self.root/'proc'
    (proc/'10/task/11').mkdir(parents=True)
    (proc/'10/task/11/children').write_text('20')
    (proc/'20').mkdir()
    (proc/'20/stat').write_text('20 (llama server) ' + ' '.join(['S'] + ['0']*18 + ['888']))
    (proc/'sys/kernel/random').mkdir(parents=True)
    (proc/'sys/kernel/random/boot_id').write_text('fixture-boot')
    model = {'id': 'm', 'status': {}}
    command = b'llama-server\0--alias\0m\0--port\09001\0'
    (proc/'20/cmdline').write_bytes(command)
    self.assertEqual(c.worker(model, 10, proc), ('fixture-boot:20:888', 9001))
    with self.assertRaises(ValueError): c.worker(model, 10, proc, for_slots=True)
    (proc/'20/cmdline').write_bytes(command + b'--sleep-idle-seconds\0' + b'0\0')
    self.assertEqual(c.worker(model, 10, proc, for_slots=True), ('fixture-boot:20:888', 9001))
    model['status']['args'] = ['--port', '9002']
    with self.assertRaises(ValueError): c.worker(model, 10, proc)

  def test_ambiguous_worker_options_refuse_slots_and_identity(self):
    proc = self.root/'proc-options'
    (proc/'10/task/11').mkdir(parents=True)
    (proc/'10/task/11/children').write_text('20')
    (proc/'20').mkdir()
    (proc/'20/stat').write_text('20 (llama server) ' + ' '.join(['S'] + ['0']*18 + ['888']))
    (proc/'sys/kernel/random').mkdir(parents=True)
    (proc/'sys/kernel/random/boot_id').write_text('fixture-boot')
    model = {'id': 'm', 'status': {'value': 'loaded'}}
    base = ['llama-server', '--alias', 'm', '--port', '9001']
    real_worker = c.worker
    def resolve(row, pid, **kwargs):
      return real_worker(row, pid, proc, **kwargs)
    sample_times = iter(epoch(7) + offset for offset in range(100))
    def exercise(args, listed=None):
      (proc/'20/cmdline').write_bytes(('\0'.join(args) + '\0').encode())
      row = dict(model, status=dict(model['status']))
      if listed is not None: row['status']['args'] = listed
      requested = []
      def get(port, path):
        requested.append((port, path))
        if path == '/models': return json.dumps({'data': [row]})
        if path == '/metrics': return 'llamacpp:prompt_tokens_total 0\nllamacpp:tokens_predicted_total 0'
        if path == '/slots': return json.dumps([{'id': 0, 'is_processing': False}])
        self.fail('unapproved endpoint')
      with patch.object(c, 'get', side_effect=get), patch.object(c, 'worker', side_effect=resolve), patch.object(c, 'router_pid', return_value=10):
        live = c.sample(self.ledger, next(sample_times))
      return row, requested, live
    policies = [
      ['--sleep-idle-seconds', '0', '--sleep-idle-seconds', '60'],
      ['--sleep-idle-seconds=0', '--sleep-idle-seconds=60'],
      ['--sleep-idle-seconds', '0', '--sleep-idle-seconds=60'],
      ['--sleep-idle-seconds=60', '--sleep-idle-seconds', '0'],
      ['--sleep-idle-seconds=0', '--sleep-idle-seconds=0'],
      ['--sleep-idle-seconds', '0', '--sleep-idle-seconds'],
      ['--sleep-idle-seconds', '--slots'], ['--sleep-idle-seconds='],
      ['--sleep-idle-seconds', '--1'], ['--sleep-idle-seconds', '0.0'],
      ['--sleep-idle-seconds', '60'], []]
    for policy in policies:
      with self.subTest(policy=policy):
        row, requested, _ = exercise(base + policy)
        self.assertNotIn((9001, '/slots'), requested, 'ambiguous/non-disabled sleep must never admit /slots')
        with self.assertRaises(ValueError): real_worker(row, 10, proc, for_slots=True)
    for policy in (['--sleep-idle-seconds', '0'], ['--sleep-idle-seconds=-1']):
      with self.subTest(disabled=policy):
        row, requested, live = exercise(base + policy)
        self.assertIn((9001, '/slots'), requested)
        self.assertEqual(real_worker(row, 10, proc, for_slots=True), ('fixture-boot:20:888', 9001))
        self.assertEqual(live['models'][0]['state'], 'idle')
    for key, value in (('--port', '9001'), ('--alias', 'm')):
      variants = [[key, value, key, value], [key+'='+value, key+'='+value],
                  [key, value, key+'='+value], [key+'='+value, key, value],
                  [key, value, key], [key], [key, '--slots'], [key+'=']]
      variants += [[key, bad] for bad in (('0', '65536', 'not-a-port') if key == '--port' else ('m,', ',m', 'm\n'))]
      without = ['llama-server', '--alias', 'm'] if key == '--port' else ['llama-server', '--port', '9001']
      for options in variants:
        with self.subTest(identity=options):
          row, requested, _ = exercise(without + options + ['--sleep-idle-seconds=0'])
          with self.assertRaises(ValueError): real_worker(row, 10, proc)
          self.assertEqual(requested, [(c.ROUTER_PORT, '/models')], 'invalid identity must refuse all worker HTTP')
    for listed in (['--port', '9001', '--port=9002'], ['--port'], ['--port='],
                   ['--port', 'not-a-port'], ['--alias=m', '--alias=m'],
                   ['--alias'], ['--alias='], ['--alias=other'], 'wrong-shape'):
      with self.subTest(listed=listed):
        row, requested, _ = exercise(base + ['--sleep-idle-seconds=0'], listed)
        with self.assertRaises(ValueError): real_worker(row, 10, proc)
        self.assertEqual(requested, [(c.ROUTER_PORT, '/models')])

  def test_equivalent_safety_options_through_worker_and_sample(self):
    # Source pin bed0a856: common/arg.cpp normalizes '_' only in long names;
    # -a/--alias share a handler. Port has no short alias; -p is not a port.
    from itertools import product
    assert c is not None
    proc = self.root/'proc-equivalent-options'
    (proc/'10/task/11').mkdir(parents=True)
    (proc/'10/task/11/children').write_text('20')
    (proc/'20').mkdir()
    (proc/'20/stat').write_text('20 (synthetic worker) ' + ' '.join(['S'] + ['0']*18 + ['888']))
    (proc/'sys/kernel/random').mkdir(parents=True)
    (proc/'sys/kernel/random/boot_id').write_text('fixture-boot')
    base = ['llama-server', '--alias', 'm', '--port', '9001']
    disabled = ['--sleep-idle-seconds', '-1']
    names = {'--port': ('--port',), '--alias': ('--alias', '-a'),
             '--sleep-idle-seconds': ('--sleep-idle-seconds', '--sleep_idle-seconds',
                                      '--sleep-idle_seconds', '--sleep_idle_seconds')}
    def render(name, value, equals):
      return [name+'='+value] if equals else [name, value]
    cases = []
    for key, spellings in names.items():
      value = {'--port': '9001', '--alias': 'm', '--sleep-idle-seconds': '-1'}[key]
      other = {'--port': '9002', '--alias': 'other', '--sleep-idle-seconds': '60'}[key]
      without = {'--port': ['llama-server', '--alias', 'm'],
                 '--alias': ['llama-server', '--port', '9001'],
                 '--sleep-idle-seconds': base}[key]
      for left, right, eq_left, eq_right, second in product(spellings, spellings, (False, True), (False, True), (value, other)):
        options = render(left, value, eq_left) + render(right, second, eq_right)
        actual = without + options + ([] if key == '--sleep-idle-seconds' else disabled)
        cases.append(('duplicate-actual', key, actual, [], key == '--sleep-idle-seconds', False, 'm'))
        cases.append(('duplicate-listed', key, base + disabled, options, key == '--sleep-idle-seconds', False, 'm'))
      for name in spellings:
        for options in ([name], [name+'='], [name, '--slots'], [name, '-a'], [name, '-m']):
          actual = without + ([] if key == '--sleep-idle-seconds' else disabled) + options
          # Structural admission refuses incomplete/malformed numeric syntax,
          # including sleep syntax, before any worker reads (arg.cpp 810-869).
          identity_ok = False
          cases.append(('missing-actual', key, actual, [], identity_ok, False, 'm'))
          cases.append(('missing-listed', key, base + disabled, options, identity_ok, False, 'm'))
        bad_values = {'--port': ('0', '65536', '9001tail', '９００１'),
                      '--alias': ('m,', ',m', 'm\n'),
                      '--sleep-idle-seconds': ('60', '-1tail', '--1', '0.0', 'NaN', '−1')}[key]
        for bad, equals in product(bad_values, (False, True)):
          options = render(name, bad, equals)
          identity_ok = key == '--sleep-idle-seconds' and bad == '60'
          cases.append(('malformed-actual', key, without + options + ([] if key == '--sleep-idle-seconds' else disabled), [], identity_ok, False, 'm'))
          cases.append(('malformed-listed', key, base + disabled, options, identity_ok, False, 'm'))
        for equals in (False, True):
          options = render(name, value, equals)
          cases.append(('single-actual', key, without + options + ([] if key == '--sleep-idle-seconds' else disabled), [], True, True, 'm'))
          cases.append(('single-listed', key, base + disabled, options, True, True, 'm'))
    # Every hyphen/underscore combination, equals/split form, and legacy zero
    # control remains safe. Listed sleep cannot substitute for missing actual.
    for name, equals, value in product(names['--sleep-idle-seconds'], (False, True), ('0', '-1', '-2')):
      cases.append(('disabled-control', '--sleep-idle-seconds', base + render(name, value, equals), [], True, True, 'm'))
    cases += [('missing-actual-sleep', 'sleep', base, disabled, True, False, 'm'),
              ('missing-actual-port', 'port', ['llama-server', '--alias', 'm'] + disabled, ['--port', '9001'], False, False, 'm'),
              ('missing-actual-alias', 'alias', ['llama-server', '--port', '9001'] + disabled, ['-a', 'm'], False, False, 'm'),
              ('prompt-is-not-port', 'port', ['llama-server', '--alias', 'm', '-p', '9001'] + disabled, [], False, False, 'm'),
              ('listed-alias-mismatch', 'alias', base + disabled, ['-a', 'other'], False, False, 'm')]
    # Normalize option names, NEVER aliases or values (including '=' and '_').
    literal = 'Model_Name=Exact'
    for alias_name, sleep_name, equals in product(names['--alias'], names['--sleep-idle-seconds'], (False, True)):
      options = render(alias_name, literal+',Other_Name', equals) + ['--port', '9001'] + render(sleep_name, '-1', equals)
      cases.append(('literal-value', 'alias', ['llama-server'] + options, options, True, True, literal))
    real_worker = c.worker
    def resolve(row, pid, **kwargs):
      self.assertEqual(pid, 10)
      return real_worker(row, pid, proc=proc, **kwargs)
    with patch('socket.socket.connect_ex', side_effect=AssertionError('offline fixture attempted network')), \
         patch.object(c.subprocess, 'run', side_effect=AssertionError('offline fixture attempted live command')):
      for index, (kind, key, actual, listed, identity_ok, slots_ok, model_id) in enumerate(cases):
        with self.subTest(index=index, kind=kind, key=key, actual=actual, listed=listed):
          (proc/'20/cmdline').write_bytes(('\0'.join(actual)+'\0').encode())
          row = {'id': model_id, 'status': {'value': 'loaded', 'args': listed}}
          admissions = []
          for for_slots in (False, True):
            try: admissions.append(real_worker(row, 10, proc=proc, for_slots=for_slots))
            except ValueError: admissions.append(None)
          requested = []
          def get(port, path):
            requested.append((port, path))
            if (port, path) == (c.ROUTER_PORT, '/models'): return json.dumps({'data': [row]})
            if (port, path) == (9001, '/metrics'): return 'llamacpp:prompt_tokens_total 0\nllamacpp:tokens_predicted_total 0'
            if (port, path) == (9001, '/slots'): return '[{"id":0,"is_processing":false}]'
            self.fail('unapproved mock route')
          with patch.object(c, 'get', side_effect=get), patch.object(c, 'worker', side_effect=resolve), patch.object(c, 'router_pid', return_value=10):
            live = c.sample(self.ledger, epoch(7)+index)
          expected = [(c.ROUTER_PORT, '/models')]
          if identity_ok: expected.append((9001, '/metrics'))
          if slots_ok: expected.append((9001, '/slots'))
          safe = [bool(x) for x in admissions] == [identity_ok, slots_ok] and requested == expected
          print('SAFETY_OPTION_CASE ' + json.dumps({'index': index, 'kind': kind, 'key': key, 'safe_requirement_met': safe}), flush=True)
          self.assertEqual([bool(x) for x in admissions], [identity_ok, slots_ok])
          self.assertEqual(requested, expected, 'ambiguity must deny before unsafe worker requests')
          if slots_ok:
            self.assertEqual(admissions[1], ('fixture-boot:20:888', 9001))
            self.assertEqual(live['models'][0]['state'], 'idle')
          else:
            self.assertIn('activity unknown', live['status'])
            self.assertEqual(live['models'][0]['slotsState'], 'unavailable' if not identity_ok else 'unavailable or sleep policy not explicitly disabled')
            self.assertIsNone(live['models'][0].get('activeRequests'))
            self.assertIsNone(live['models'][0].get('generationTokPerSec'))

  def _worker_request_cases(self, cases, prefix, retained_tokens=None):
    """Exercise actual worker admission and sample; only proc/HTTP are fixtures."""
    assert c is not None
    proc = self.root/'proc-structural'
    (proc/'10/task/11').mkdir(parents=True)
    (proc/'10/task/11/children').write_text('20')
    (proc/'20').mkdir()
    (proc/'20/stat').write_text('20 (synthetic worker) ' + ' '.join(['S'] + ['0']*18 + ['888']))
    (proc/'sys/kernel/random').mkdir(parents=True)
    (proc/'sys/kernel/random/boot_id').write_text('fixture-boot')
    real_worker = c.worker
    def resolve(row, pid, **kwargs):
      self.assertEqual(pid, 10)
      return real_worker(row, pid, proc=proc, **kwargs)
    with patch('socket.socket.connect_ex', side_effect=AssertionError('offline fixture attempted network')), \
         patch.object(c.subprocess, 'run', side_effect=AssertionError('offline fixture attempted live command')):
      for index, (name, actual, listed, identity_ok, slots_ok, model_id) in enumerate(cases):
        with self.subTest(index=index, name=name, actual=actual, listed=listed):
          (proc/'20/cmdline').write_bytes(('\0'.join(actual)+'\0').encode())
          row = {'id': model_id, 'status': {'value': 'loaded', 'args': listed}}
          admissions = []
          for for_slots in (False, True):
            try: admissions.append(real_worker(row, 10, proc=proc, for_slots=for_slots))
            except ValueError: admissions.append(None)
          requested = []
          def get(port, path):
            requested.append((port, path))
            if (port, path) == (c.ROUTER_PORT, '/models'): return json.dumps({'data': [row]})
            if (port, path) == (9001, '/metrics'): return 'llamacpp:prompt_tokens_total 0\nllamacpp:tokens_predicted_total 0'
            if (port, path) == (9001, '/slots'): return '[{"id":0,"is_processing":false}]'
            self.fail('unapproved mock route')
          with patch.object(c, 'get', side_effect=get), patch.object(c, 'worker', side_effect=resolve), patch.object(c, 'router_pid', return_value=10):
            live = c.sample(self.ledger, epoch(7)+index)
          expected = [(c.ROUTER_PORT, '/models')]
          if identity_ok: expected.append((9001, '/metrics'))
          if slots_ok: expected.append((9001, '/slots'))
          safe = [bool(x) for x in admissions] == [identity_ok, slots_ok] and requested == expected
          print(prefix + ' ' + json.dumps({'index': index, 'name': name, 'safe_requirement_met': safe}), flush=True)
          self.assertEqual([bool(x) for x in admissions], [identity_ok, slots_ok])
          self.assertEqual(requested, expected)
          if not identity_ok:
            self.assertIn('activity unknown', live['status'])
          if not slots_ok:
            self.assertIsNone(live['models'][0].get('generationTokPerSec'))
          if retained_tokens is not None:
            record = self.ledger.record(epoch(7)+index, live)
            self.assertEqual(record['calendarWeek']['totalTokens'], retained_tokens)
            self.assertEqual([r['model'] for r in live['models']], [model_id])
            self.assertIn('activity unknown', live['status'])
            self.assertIsNone(live['models'][0].get('activeRequests'))
            self.assertNotIn('0 processing', live['status'])
            self.assertNotIn('0 tok/s', record['usageStatusText'])

  def test_jinja_boolean_worker_launch_admission(self):
    # common/arg.cpp:3670-3677 at bed0a856: both forms consume zero values.
    base = ['/synthetic/bin/llama-server', '--host', '127.0.0.1',
            '--model', 'Model_Name=Exact.gguf', '--ctx-size', '8192',
            '--alias', 'm', '--port', '9001', '--sleep-idle-seconds', '-1',
            '--metrics', '--slots']
    cases = [(name, base + [name], base[1:] + [name], True, True, 'm')
             for name in ('--jinja', '--no-jinja')]
    self._worker_request_cases(cases, 'JINJA_COMPAT_CASE')

  def test_router_log_colors_worker_launch_admission(self):
    # v0.6.0 routers pass --log-colors to their workers, even when off.
    base = ['llama-server', '--host', '127.0.0.1', '--model', 'Model_Name=Exact.gguf',
            '--ctx-size', '8192', '--alias', 'm', '--port', '9001', '--metrics', '--slots']
    ready = base + ['--sleep-idle-seconds', '-1']
    cases = [(color, ready + ['--log-colors', color], ready[1:] + ['--log-colors', color], True, True, 'm')
             for color in ('on', 'off', 'auto')]
    cases.append(('missing color', ready + ['--log-colors'], ready[1:], False, False, 'm'))
    consumed = base + ['--log-colors', '--sleep-idle-seconds=-1']
    cases.append(('color is not sleep policy', consumed, consumed[1:], True, False, 'm'))
    self._worker_request_cases(cases, 'LOG_COLORS_CASE')

  def test_parallel_worker_launch_admission(self):
    # common/arg.cpp:2541-2552 at bed0a856: -np/--parallel consume one int.
    base = ['/synthetic/bin/llama-server', '--host', '127.0.0.1', '--jinja',
            '--model', 'Model_Name=Exact.gguf', '--ctx-size', '8192',
            '--alias', 'm', '--port', '9001', '--sleep-idle-seconds', '-1',
            '--metrics', '--slots']
    cases = [(name, base + [name, '2'], base[1:] + [name, '2'], True, True, 'm')
             for name in ('--parallel', '-np')]
    self._worker_request_cases(cases, 'PARALLEL_COMPAT_CASE')

  def test_worker_compat_shapes_and_consumption(self):
    # Split launches use pin-valid payloads; equals forms are collector-only.
    from itertools import product
    assert c is not None
    model_id = 'Model_Name=Exact'
    base = ['/synthetic/bin/llama-server', '--host', '127.0.0.1',
            '-m', 'Model_Name=Exact.gguf', '-c', '8192', '-ngl', '0',
            '-ctk', 'q8_0', '--cache_type_v', 'q8_0', '-a', model_id+',Other_Name',
            '--port', '9001', '--metrics', '--slots']
    cases = []
    for jinja, parallel, attached, listed_shape in product(
        ('--jinja', '--no-jinja', '--no_jinja'), ('--parallel', '-np'),
        (False, True), ('full', 'options', 'empty')):
      tail = [parallel+'=2', '--sleep_idle_seconds=-1'] if attached else [parallel, '2', '--sleep_idle_seconds', '-1']
      args = base + [jinja] + tail
      listed = args if listed_shape == 'full' else (args[1:] if listed_shape == 'options' else [])
      cases.append(('routine-'+listed_shape, args, listed, True, True, model_id))
    identity = ['llama-server', '--jinja', '--alias', model_id, '--port', '9001']
    disabled = ['--sleep-idle-seconds', '-1']
    literals = ('--sleep-idle-seconds=-1', '--sleep_idle_seconds=-1', '--port=9001',
                '-a='+model_id, '--metrics', '--slots', '--no-slots', '--no_jinja',
                '--parallel=2', '-np=2', 'Value_Name=Exact')
    for consumer, literal, attached in product(('--parallel', '-np'), literals, (False, True)):
      tail = [consumer+'='+literal] if attached else [consumer, literal]
      args = identity + tail
      # Non-numeric values are lexical adversaries, not valid engine payloads.
      self.assertEqual(c.worker_options(args, executable=True),
                       dict(c.worker_options(identity, executable=True), **{'--parallel': [(literal,)]}))
      cases += [('parallel-consumed-no-sleep', args, args[1:], True, False, model_id),
                ('parallel-consumed-real-sleep-after', args+disabled, args[1:]+disabled, True, True, model_id)]
    for consumer, missing_key in product(('--parallel', '-np'), ('--alias', '--port')):
      without = ['llama-server', '--jinja', '--port', '9001'] if missing_key == '--alias' else ['llama-server', '--jinja', '--alias', model_id]
      value = '-a='+model_id if missing_key == '--alias' else '--port=9001'
      args = without + [consumer, value] + disabled
      cases.append(('consumed-identity-not-an-option', args, args[1:], False, False, model_id))
    self._worker_request_cases(cases, 'WORKER_COMPAT_CASE')

  def test_worker_compat_refusals_preserve_history(self):
    base = ['llama-server', '--jinja', '--parallel', '2', '--alias', 'm', '--port', '9001']
    disabled = ['--sleep-idle-seconds', '-1']
    # Preserve measured history through every lexical/policy refusal.
    self.ledger.observe('m', 'history-worker', (100, 20), epoch(7)-10)
    self.ledger.observe('m', 'history-worker', (105, 22), epoch(7)-5)
    cases = []
    refused = [['--jinja=true'], ['--jinja='], ['--no-jinja=false'], ['--no_jinja=0'],
               ['--jinja', 'true'], ['--no-jinja', 'false'],
               ['--parallel'], ['-np'], ['--parallel='], ['-np='],
               ['--parallel', ''], ['-np', ''], ['-np2'], ['--parallel2'],
               ['-np', '2', '3'], ['--parallel', '2', 'extra'],
               ['--unknown-worker-option'], ['--'], ['positional']]
    for tail in refused:
      cases += [('refuse-child', base+disabled+tail, [], False, False, 'm'),
                ('refuse-listed', base+disabled, tail, False, False, 'm')]
    policies = [([], True), (['--sleep-idle-seconds', '60'], True),
                (['--sleep-idle-seconds', '--slots'], False),
                (['--sleep_idle_seconds='], False),
                (disabled+['--sleep_idle_seconds=-1'], True),
                (disabled+['--sleep_idle_seconds=60'], True)]
    for policy, identity_ok in policies:
      cases.append(('child-sleep-refusal', base+policy, [], identity_ok, False, 'm'))
    for listed in (['--sleep-idle-seconds', '60'], disabled+['--sleep_idle_seconds=-1'],
                   ['--no_slots'], ['--slots', '--slots']):
      cases.append(('listed-policy-veto', base+disabled, listed, True, False, 'm'))
    cases.append(('listed-sleep-cannot-substitute', base, disabled, True, False, 'm'))
    for tail in (['--alias=m'], ['-a=m'], ['--port=9001']):
      cases += [('duplicate-child-identity', base+disabled+tail, [], False, False, 'm'),
                ('duplicate-listed-identity', base+disabled, base[1:]+tail, False, False, 'm')]
    self._worker_request_cases(cases, 'COMPAT_REFUSAL_CASE', retained_tokens=7)

  def test_consumed_values_never_disable_sleep(self):
    base = ['llama-server', '--alias', 'm', '--port', '9001']
    cases = []
    for literal in ('--sleep-idle-seconds=-1', '--sleep_idle_seconds=-1'):
      args = base + ['--path', literal]
      cases.append(('consumed-sleep-path', args, args[1:], True, False, 'm'))
    self._worker_request_cases(cases, 'CONSUMED_VALUE_CASE')

  def test_structural_worker_grammar_and_requests(self):
    # Independently declared consumption oracle from pinned arg.cpp 819-869.
    # Non-safety payloads are lexical fixtures, not engine-valid launch claims.
    from itertools import product
    assert c is not None
    base = ['llama-server', '--alias', 'm', '--port', '9001']
    disabled = ['--sleep-idle-seconds', '-1']
    consumers = ('--path', '--model', '-m', '--host', '--tags', '--threads', '-t',
                 '--threads-batch', '-tb', '--ctx-size', '-c', '--batch-size', '-b',
                 '--ubatch-size', '-ub', '--cache-ram', '-cram', '--cache-type-k', '-ctk',
                 '--cache-type-v', '-ctv', '--flash-attn', '-fa', '--gpu-layers', '-ngl',
                 '--n-gpu-layers', '--split-mode', '-sm', '--tensor-split', '-ts',
                 '--lora', '--lora-scaled', '--control-vector', '--control-vector-scaled')
    literals = ('--sleep-idle-seconds=-1', '--sleep_idle_seconds=-1',
                '--alias=m', '-a=m', '--port=9001', '--metrics', '--slots')
    cases = []
    for consumer, literal, attached in product(consumers, literals, (False, True)):
      tail = [consumer+'='+literal] if attached else [consumer, literal]
      args = base + tail
      cases += [('consumed-without-real-sleep', args, args[1:], True, False, 'm'),
                ('genuine-sleep-after-consumed-value', args+disabled, args[1:]+disabled, True, True, 'm')]
      projection = c.worker_options(args, executable=True)
      self.assertEqual(c.option(projection, '--alias'), 'm')
      self.assertEqual(c.option(projection, '--port'), '9001')
      self.assertIsNone(c.option(projection, '--sleep-idle-seconds'))
      self.assertNotIn('--metrics', projection)
      self.assertNotIn('--slots', projection)
    for literal, position in product(literals, (0, 1)):
      values = ['1', '12']
      values[position] = literal
      tail = ['--control-vector-layer-range'] + values
      args = base + tail
      projection = c.worker_options(args, executable=True)
      self.assertEqual(projection['--control-vector-layer-range'], [tuple(values)])
      self.assertIsNone(c.option(projection, '--sleep-idle-seconds'))
      self.assertNotIn('--metrics', projection)
      self.assertNotIn('--slots', projection)
      cases += [('multi-value-consumed', args, args[1:], True, False, 'm'),
                ('multi-value-genuine-sleep-after', args+disabled, args[1:]+disabled, True, True, 'm')]
    for consumer, literal in product(('--path', '-m', '--tags'), ('--alias=m', '--port=9001')):
      missing = ['llama-server', '--port', '9001'] if 'alias' in literal else ['llama-server', '--alias', 'm']
      args = missing + [consumer, literal] + disabled
      cases.append(('consumed-identity-not-real', args, args[1:], False, False, 'm'))
    # A listed disabled-looking value cannot negate actual positive sleep, and
    # listed explicit enabled sleep must veto an actually disabled worker.
    for consumer in ('--path', '-m', '--tags'):
      consumed = [consumer, '--sleep_idle_seconds=-1']
      cases += [('child-enabled-listed-consumed', base+consumed+['--sleep-idle-seconds', '60'], consumed, True, False, 'm'),
                ('listed-enabled-child-disabled', base+consumed+disabled, consumed+['--sleep-idle-seconds=60'], True, False, 'm'),
                ('listed-disabled-child-missing', base+consumed, consumed+disabled, True, False, 'm')]
    refused = [['--unknown', '--sleep-idle-seconds=-1'], ['--unknown=-1'], ['--'],
               ['-am'], ['-ngl20'], ['--path'], ['--path='],
               ['--control-vector-layer-range'], ['--control-vector-layer-range', '1'],
               ['--control-vector-layer-range=1', '12'], ['--metrics=true'], ['--slots=1'],
               ['--sleep-idle-seconds'], ['--sleep-idle-seconds='],
               ['--sleep-idle-seconds', '--slots'], ['--alias', '--sleep-idle-seconds=-1'],
               ['unexpected-positional'], ['--path', ''], ['--path', 'literal', 'extra'],
               ['--alias', ' m'], ['--sleep-idle-seconds', '-1tail']]
    for tail in refused:
      cases += [('refuse-child-syntax', base+disabled+tail, [], False, False, 'm'),
                ('refuse-listed-syntax', base+disabled, tail, False, False, 'm')]
    for listed in (['--port=9002'], ['-a=other'], ['--port=9001', '--port=9001'],
                   ['--alias=m', '-a=m'], 'wrong-shape', [None]):
      cases.append(('listed-identity-contradiction', base+disabled, listed, False, False, 'm'))
    for tail in (['--no-slots'], ['--slots', '--no-slots'], ['--slots', '--slots']):
      cases += [('child-slots-policy-refusal', base+disabled+tail, [], True, False, 'm'),
                ('listed-slots-policy-refusal', base+disabled, tail, True, False, 'm')]
    literal_id = 'Model_Name=Exact'
    realistic = ['-m', 'Model_Name=Exact.gguf', '-c', '8192', '-ngl', '0',
                 '-ctk', 'q8_0', '--cache_type_v=q8_0', '-b', '512', '-ub', '128',
                 '--threads=2', '-tb', '2', '-fa', 'off', '-sm', 'none', '-ts', '1,0',
                 '--cache-ram', '0', '--cache-prompt', '--cache-idle-slots', '--context-shift',
                 '--control-vector-layer-range', '1', '12', '--metrics', '--slots']
    for alias_name, sleep_name, attached in product(('-a', '--alias'),
          ('--sleep-idle-seconds', '--sleep_idle-seconds', '--sleep-idle_seconds', '--sleep_idle_seconds'), (False, True)):
      alias = [alias_name+'='+literal_id+',Other_Name'] if attached else [alias_name, literal_id+',Other_Name']
      sleep = [sleep_name+'=-1'] if attached else [sleep_name, '-1']
      args = ['/synthetic/bin/llama-server'] + realistic + alias + ['--port=9001'] + sleep
      cases.append(('realistic-literal-shared-alias-positive', args, args[1:], True, True, literal_id))
    cases += [('unknown-executable', ['other-server']+base[1:]+disabled, [], False, False, 'm'),
              ('unavailable-child-argv', base[1:]+disabled, [], False, False, 'm'),
              ('slot-name-consumed-not-disabled', base+['--path', '--no-slots']+disabled, [], True, True, 'm')]
    self._worker_request_cases(cases, 'STRUCTURAL_CASE')

  def test_model_status_validation_never_fabricates_absence(self):
    known = {'id': 'known', 'status': {'value': 'loaded'}}
    malformed = [{'id': 'm'}, {'id': 'm', 'status': None}, {'id': 'm', 'status': 'loaded'},
                 {'id': 'm', 'status': []}, {'id': 'm', 'status': {}},
                 {'id': 'm', 'status': {'value': None}}, {'id': 'm', 'status': {'value': 1}},
                 {'id': 'm', 'status': {'value': ['loaded']}},
                 {'id': 'm', 'status': {'value': 'SECRET_UNKNOWN_STATUS'}},
                 {'id': 'm', 'status': {'value': 'unknown'}}]
    for row in malformed:
      for rows in ([row], [known, row]):
        with self.subTest(rows=rows):
          sampler = c.LiveSampler()
          sampler.previous['known'] = ('old', 0, {})
          with patch.object(c, 'get', return_value=json.dumps({'data': rows})) as requested, patch.object(c, 'router_pid') as pid, patch.object(c, 'worker') as worker:
            live = c.sample(self.ledger, epoch(7), sampler=sampler)
          self.assertIn('unavailable', live['status'].lower(), 'malformed/unknown statuses cannot prove model absence')
          self.assertNotIn('No loaded model', live['status'])
          self.assertEqual(live['models'], [])
          self.assertEqual(sampler.previous, {})
          requested.assert_called_once_with(c.ROUTER_PORT, '/models')
          pid.assert_not_called()
          worker.assert_not_called()
          self.assertNotIn('SECRET_UNKNOWN_STATUS', self.ledger.record(epoch(7), live)['usageStatusText'])
    # Wire states follow the pinned server-models.h state diagram; only loaded
    # is admitted for worker reads. Transitions and sleeping remain explicit.
    for states in ([], ['unloaded'], ['downloaded'], ['loading'], ['downloading'], ['sleeping'], ['unloaded', 'loading']):
      rows = [{'id': str(i), 'status': {'value': state}} for i, state in enumerate(states)]
      with self.subTest(states=states), patch.object(c, 'get', return_value=json.dumps({'data': rows})) as requested, patch.object(c, 'router_pid') as pid:
        live = c.sample(self.ledger, epoch(7))
        self.assertEqual(live['models'], [])
        if any(state in ('loading', 'downloading', 'sleeping') for state in states):
          self.assertIn('activity unavailable', live['status'])
          self.assertNotIn('No loaded model', live['status'])
          for state in states:
            if state != 'unloaded': self.assertIn(state, live['status'])
        else:
          self.assertEqual(live['status'], 'No loaded model')
        requested.assert_called_once_with(c.ROUTER_PORT, '/models')
        pid.assert_not_called()
    rows = [known, {'id': 'transition', 'status': {'value': 'loading'}}]
    def get(port, path):
      if path == '/models': return json.dumps({'data': rows})
      if path == '/metrics': return 'llamacpp:prompt_tokens_total 0\nllamacpp:tokens_predicted_total 0'
      return json.dumps([{'id': 0, 'is_processing': False}])
    with patch.object(c, 'get', side_effect=get) as requested, patch.object(c, 'router_pid', return_value=10), patch.object(c, 'worker', return_value=('known-worker', 9001)) as worker:
      live = c.sample(self.ledger, epoch(7))
    self.assertEqual([row['model'] for row in live['models']], ['known'])
    self.assertIn('1 loading', live['status'])
    self.assertEqual(requested.call_count, 3)
    self.assertTrue(all(call.args[0]['id'] == 'known' for call in worker.call_args_list))

  def test_activity_summary_requires_known_independent_workers(self):
    cases = [
      ('unknown-only', [None], False, '1 loaded model(s) · activity unknown · 1 worker(s) unknown'),
      ('mixed', [1, None], False, '2 loaded model(s) · at least 1 processing · 1 worker(s) activity unknown'),
      ('known-idle', [0], False, '1 loaded model(s) · 0 processing'),
      ('known-processing', [2, 0], False, '2 loaded model(s) · 1 processing'),
      ('shared-unknown', [None, None], True, '2 loaded model(s) · activity unknown · 1 worker(s) unknown'),
      ('shared-processing', [1, 1], True, '2 loaded model(s) · 1 processing'),
      ('unproven-worker', [None], False, '1 loaded model(s) · activity unknown · 1 worker(s) unknown')]
    summaries = []
    for index, (name, activities, shared, expected) in enumerate(cases):
      with self.subTest(case=name):
        rows = [{'id': 'm'+str(i), 'status': {'value': 'loaded'}} for i in range(len(activities))]
        requested = []
        def get(port, path):
          requested.append((port, path))
          if path == '/models': return json.dumps({'data': rows})
          activity = activities[port-9001]
          if path == '/metrics' and activity is not None:
            return 'llamacpp:prompt_tokens_total 0\nllamacpp:tokens_predicted_total 0\nllamacpp:requests_processing ' + str(activity)
          raise ValueError('SECRET_ACTIVITY_ERROR')
        def worker(model, pid, **kwargs):
          if name == 'unproven-worker': raise ValueError('SECRET_IDENTITY_ERROR')
          i = 0 if shared else int(model['id'][1:])
          return (name+'-worker'+str(i), 9001+i)
        now = epoch(7)+index*5
        with patch.object(c, 'get', side_effect=get), patch.object(c, 'worker', side_effect=worker), patch.object(c, 'router_pid', return_value=10):
          live = c.sample(self.ledger, now)
        record = self.ledger.record(now, live)
        summaries.append({'name': name, 'record': record, 'expected': expected})
        self.assertEqual(live['status'], expected, 'unknown activity must not masquerade as an exact zero/lower count')
        self.assertEqual(record['usageStatusText'].splitlines()[0], expected)
        self.assertNotIn('SECRET_', json.dumps(record))
        if name in ('unknown-only', 'mixed', 'shared-unknown', 'unproven-worker'):
          unknown = live['models'][1 if name == 'mixed' else 0]
          self.assertIsNone(unknown.get('activeRequests'))
          self.assertIsNone(unknown.get('generationTokPerSec'))
          self.assertIn('active unavailable', record['usageStatusText'])
        if shared:
          self.assertEqual(len(requested), 3, 'shared aliases must be sampled and counted only once')
          self.assertIsNone(live['models'][1].get('activeRequests'))
        if name == 'unproven-worker':
          self.assertEqual(requested, [(c.ROUTER_PORT, '/models')])
    # Feed current real collector/compatibility outputs into native formatter
    # proof, rather than manufacturing improved status strings in JS/QML.
    evidence = os.environ.get('LOCAL_STATS_EVIDENCE')
    if evidence:
      target = Path(evidence)/'activity-summaries.json'
      with target.open('w') as stream:
        json.dump(summaries, stream); stream.flush(); os.fsync(stream.fileno())

  def test_http_bounds_and_redirect_proxy_refusal(self):
    from io import BytesIO
    opener = unittest.mock.Mock()
    opener.open.return_value = BytesIO(b'x'*(c.LIMIT+1))
    with patch.object(c.urllib.request, 'build_opener', return_value=opener) as build:
      with self.assertRaises(ValueError): c.get(9001, '/metrics')
      self.assertEqual(build.call_args.args[0].proxies, {})
      self.assertIsInstance(build.call_args.args[1], c.NoRedirect)
      self.assertEqual(opener.open.call_args.kwargs['timeout'], 2)
    self.assertIsNone(c.NoRedirect().redirect_request(None, None, None))
    with self.assertRaises(ValueError): c.get(0, '/metrics')
    with self.assertRaises(ValueError): c.get(9001, '/completion')
    with patch.object(c, 'get', return_value=json.dumps({'data': [{'id': str(i), 'status': {'value': 'loaded'}} for i in range(17)]})), patch.object(c, 'router_pid') as pid:
      with self.assertRaises(ValueError): c.sample(self.ledger, epoch(7))
      pid.assert_not_called()

  def test_received_slot_times_and_shared_worker_are_not_double_counted(self):
    listing = json.dumps({'data': [{'id': 'm', 'status': {'value': 'loaded'}}]})
    raw = [{'id': 0, 'is_processing': True, 'id_task': 1, 'n_prompt_tokens_processed': 10, 'next_token': [{'n_decoded': 10}]}]
    def get(port, path):
      if path == '/models': return listing
      if path == '/metrics': return 'llamacpp:prompt_tokens_total 100\nllamacpp:tokens_predicted_total 20'
      return json.dumps(raw)
    with patch.object(c, 'get', side_effect=get), patch.object(c, 'worker', return_value=('p', 9001)), patch.object(c, 'router_pid', return_value=10):
      sampler = c.LiveSampler()
      c.sample(self.ledger, epoch(7), sampler=sampler, clock=unittest.mock.Mock(side_effect=[epoch(7), epoch(7)+2]))
      raw[0]['next_token'][0]['n_decoded'] = 60
      live = c.sample(self.ledger, epoch(7)+5, sampler=sampler, clock=unittest.mock.Mock(side_effect=[epoch(7)+5, epoch(7)+9]))
      self.assertEqual(live['models'][0]['rateWindowSec'], 7)
      self.assertEqual(live['models'][0]['generationTokPerSec'], 7.14)
      listing = json.dumps({'data': [{'id': name, 'status': {'value': 'loaded'}} for name in ('m', 'alias')]})
      with patch.object(c, 'get', side_effect=get) as requested:
        live = c.sample(self.ledger, epoch(7)+15)
        self.assertEqual(requested.call_count, 3, 'shared-worker aliases must not duplicate metadata requests or engine totals')
      self.assertIn('shared worker', live['models'][1]['metricsState'])
    self.ledger.observe('alias', 'p', (200, 30), epoch(7)+20)
    self.ledger.observe('m', 'p', (300, 40), epoch(7)+25)
    self.assertEqual(self.ledger.week(epoch(7)+25)['totalTokens'], 0, 'alias swaps rebaseline instead of crediting an already observed worker twice')

  def test_worker_change_and_unloaded_do_not_credit_samples(self):
    listing = json.dumps({'data': [{'id': 'm', 'status': {'value': 'loaded'}}]})
    def get(port, path):
      if path == '/models': return listing
      if path == '/metrics': return 'llamacpp:prompt_tokens_total 100\nllamacpp:tokens_predicted_total 20'
      return json.dumps([{'id': 0, 'is_processing': False}])
    with patch.object(c, 'get', side_effect=get), patch.object(c, 'worker', side_effect=[('p', 9001), ('p', 9001), ('q', 9001)]), patch.object(c, 'router_pid', return_value=10):
      live = c.sample(self.ledger, epoch(7))
    self.assertEqual(live['models'][0]['state'], 'unavailable')
    self.assertIsNone(self.ledger.week(epoch(7))['totalTokens'])
    listing = json.dumps({'data': [{'id': 'm', 'status': {'value': 'unloaded'}}]})
    with patch.object(c, 'get', side_effect=get) as requested, patch.object(c, 'router_pid') as pid:
      live = c.sample(self.ledger, epoch(7))
      requested.assert_called_once_with(c.ROUTER_PORT, '/models')
      pid.assert_not_called()
    self.assertEqual(live['status'], 'No loaded model')

  def test_lock_database_sidecars_parent_symlinks_and_publication_fsync(self):
    import subprocess, sys
    state = self.root/'state'
    state.mkdir()
    other = self.root/'untouched'
    other.write_text('untouched')
    env = dict(os.environ, HOME=str(self.root), XDG_STATE_HOME=str(self.root/'xdg'))
    args = [sys.executable, str(SOURCE), '--state-dir', str(state), '--render-only']
    for name in ('collector.lock', 'tokens.sqlite3-wal', 'tokens.sqlite3-shm', 'tokens.sqlite3-journal'):
      target = state/name
      target.symlink_to(other)
      run = subprocess.run(args, env=env, capture_output=True, text=True, timeout=10)
      self.assertNotEqual(run.returncode, 0, name)
      target.unlink()
      self.assertEqual(other.read_text(), 'untouched')
    link = self.root/'linked'
    link.symlink_to(state, target_is_directory=True)
    run = subprocess.run([sys.executable, str(SOURCE), '--state-dir', str(link), '--render-only'], env=env, capture_output=True, text=True, timeout=10)
    self.assertNotEqual(run.returncode, 0)
    target = self.root/'published.json'
    target.write_text('old')
    with patch.object(c.os, 'fsync', side_effect=OSError('fixture failure')):
      with self.assertRaises(OSError): c.publish(target, {'id': 'local'})
    self.assertEqual(target.read_text(), 'old')
    self.assertEqual(list(self.root.glob('.local-*')), [])
    c.publish(target, {'id': 'local'})
    self.assertEqual(json.loads(target.read_text()), {'id': 'local'})

  def test_parent_traversal_cannot_redirect_publication_past_checked_directory(self):
    assert c is not None
    checked = self.root/'checked'
    checked.mkdir(mode=0o700)
    actual = self.root/'actual'
    nested = actual/'nested'
    nested.mkdir(parents=True)
    actual.chmod(0o777)  # Private fixture: this directory must never be admitted.
    (checked/'link').symlink_to(nested, target_is_directory=True)
    target = actual/'output.json'
    target.write_text('retained original')
    target.chmod(0o600)
    unsafe = checked/'link'/'..'/'output.json'
    before = (target.read_bytes(), target.stat().st_ino, sorted(p.name for p in actual.iterdir()))
    refused = False
    real_open = c.os.open
    creations = []
    def observe_create(path, flags, *args, **kwargs):
      if flags & os.O_CREAT:
        creations.append(os.fspath(path))
      return real_open(path, flags, *args, **kwargs)
    with patch.object(c.os, 'open', side_effect=observe_create):
      try:
        c.publish(unsafe, {'id': 'local'})
      except ValueError:
        refused = True
      self.assertEqual(creations, [], 'observe forbidden creation independently of product catches')
      self.assertTrue(refused)
      self.assertEqual(before, (target.read_bytes(), target.stat().st_ino,
                                sorted(p.name for p in actual.iterdir())))
      c.publish(checked/'ordinary.json', {'id': 'local'})
      self.assertTrue(creations, 'the healthy control must exercise this creation observer')
    self.assertEqual(json.loads((checked/'ordinary.json').read_text()), {'id': 'local'})

  def test_cli_parent_traversal_refuses_before_creating_state_or_output(self):
    assert c is not None
    import subprocess, sys
    checked = self.root/'checked-cli'
    checked.mkdir(mode=0o700)
    actual = self.root/'actual-cli'
    nested = actual/'nested'
    nested.mkdir(parents=True)
    actual.chmod(0o777)
    (checked/'link').symlink_to(nested, target_is_directory=True)
    target = actual/'output.json'
    target.write_text('retained original')
    target.chmod(0o600)
    before = (target.read_bytes(), target.stat().st_ino, sorted(p.name for p in actual.iterdir()))
    env = dict(os.environ, HOME=str(self.root), XDG_STATE_HOME=str(self.root/'xdg'))
    for relative in (False, True):
      with self.subTest(relative=relative):
        state = self.root/('new-state-' + str(relative))
        unsafe = Path('checked-cli/link/../output.json') if relative else checked/'link'/'..'/'output.json'
        args = [sys.executable, '-I', '-B', str(SOURCE), '--state-dir', str(state),
                '--render-only', '--output', str(unsafe)]
        run = subprocess.run(args, cwd=self.root, env=env, capture_output=True, text=True, timeout=15)
        self.assertNotEqual(run.returncode, 0, 'unsafe output must be refused')
        self.assertFalse(state.exists(), 'refuse before the ledger or lock is created')
        self.assertEqual(before, (target.read_bytes(), target.stat().st_ino,
                                  sorted(p.name for p in actual.iterdir())))

  def test_sqlite_accumulation_refuses_numeric_overflow_and_rolls_back(self):
    self.ledger.observe('m', 'p', (0, 0), epoch(7))
    self.ledger.observe('m', 'p', (2**63-1, 0), epoch(7)+5)
    self.ledger.observe('m', 'q', (0, 0), epoch(7)+10)
    with self.assertRaises(ValueError): self.ledger.observe('m', 'q', (1, 0), epoch(7)+15)
    self.assertEqual(self.ledger.db.execute('SELECT input FROM daily').fetchone()[0], 2**63-1)
    self.ledger.observe('other', 'p', (0, 0), epoch(7)+10)
    self.ledger.observe('other', 'p', (1, 0), epoch(7)+15)
    self.assertEqual(self.ledger.week(epoch(7)+15)['inputTokens'], 2**63)

  def test_atomic_publish_failure_concurrent_change_and_symlink(self):
    target = self.root/'local.json'
    target.write_text('old')
    record = self.ledger.record(epoch(7), 'idle')
    with patch.object(c.os, 'replace', side_effect=OSError('SECRET_SENTINEL')):
      with self.assertRaises(OSError): c.publish(target, record)
    self.assertEqual(target.read_text(), 'old')
    self.assertEqual(list(self.root.glob('.local-*')), [])
    original_dump = c.json.dump
    def edit_during_dump(*args, **kwargs):
      target.write_text('newer')
      return original_dump(*args, **kwargs)
    with patch.object(c.json, 'dump', side_effect=edit_during_dump):
      with self.assertRaises(ValueError): c.publish(target, record)
    self.assertEqual(target.read_text(), 'newer')
    target.unlink()
    other = self.root/'other'
    other.write_text('untouched')
    target.symlink_to(other)
    with self.assertRaises(ValueError): c.publish(target, record)
    self.assertEqual(other.read_text(), 'untouched')

  def test_cli_lock_paths_and_legacy_database(self):
    import fcntl, subprocess, sys
    state = self.root/'state'
    state.mkdir()
    args = [sys.executable, str(SOURCE), '--state-dir', str(state), '--render-only']
    env = dict(os.environ, HOME=str(self.root), XDG_STATE_HOME=str(self.root/'xdg'))
    with (state/'collector.lock').open('a') as stream:
      fcntl.flock(stream, fcntl.LOCK_EX | fcntl.LOCK_NB)
      run = subprocess.run(args, env=env, capture_output=True, text=True, timeout=10)
      self.assertEqual(run.returncode, 1)
      self.assertIn('Another local-router collector', run.stderr)
    (state/'tokens.sqlite3').symlink_to(self.root/'tokens.sqlite3')
    run = subprocess.run(args, env=env, capture_output=True, text=True, timeout=10)
    self.assertNotEqual(run.returncode, 0, 'symlinked database must be refused')
    (state/'tokens.sqlite3').unlink()
    run = subprocess.run(args + ['--publish'], env=env, capture_output=True, text=True, timeout=10)
    self.assertEqual(run.returncode, 0, run.stderr)
    record = json.loads((self.root/'xdg/omarchy/local-router/agents/local.json').read_text())
    self.assertIn('Activation pending', record['usageStatusText'])
    self.assertIsNone(record['calendarWeek']['totalTokens'])
    run = subprocess.run(args + ['--output', str(self.root/'xdg/omarchy/agents/usage/local.json')], env=env, capture_output=True, text=True, timeout=10)
    self.assertNotEqual(run.returncode, 0)
    with self.ledger.db:
      self.ledger.db.execute('DROP TABLE sample_counts')
    legacy = c.Ledger(self.root/'tokens.sqlite3')
    legacy.db.close()

class PublicationAliasTests(unittest.TestCase):
  """Execute only the render-only CLI in private storage; never collect."""
  def setUp(self):
    self.tmp = tempfile.TemporaryDirectory()
    self.addCleanup(self.tmp.cleanup)
    self.root = Path(self.tmp.name)
    self.env = dict(os.environ, HOME=str(self.root), HERMES_HOME=str(self.root/'hermes'),
                    XDG_STATE_HOME=str(self.root/'xdg'), XDG_CONFIG_HOME=str(self.root/'config'),
                    XDG_DATA_HOME=str(self.root/'data'), PYTHONDONTWRITEBYTECODE='1')

  def snapshot(self):
    return {str(p.relative_to(self.root)): (p.stat().st_ino, p.read_bytes())
            for p in self.root.rglob('*') if p.is_file()}

  def run_cli(self, state, output):
    import subprocess, sys
    return subprocess.run([sys.executable, '-I', '-B', str(SOURCE), '--render-only',
                           '--state-dir', str(state), '--output', str(output)],
                          cwd=self.root, env=self.env, capture_output=True, text=True, timeout=15)

  def seed(self, state):
    state.mkdir(mode=0o700)
    ledger = c.Ledger(state/'tokens.sqlite3')
    try:
      now = c.time.time()
      ledger.observe('fixture', 'worker', (0, 0), now)
      ledger.observe('fixture', 'worker', (20, 5), now+0.001)
    finally:
      ledger.db.close()
    (state/'collector.lock').write_text('retained lock identity')

  def test_absent_reserved_names_refuse_before_any_creation(self):
    names = ['tokens.sqlite3', 'collector.lock', 'tokens.sqlite3-wal',
             'tokens.sqlite3-shm', 'tokens.sqlite3-journal',
             '.local-' + 'a'*24 + '.tmp', '.local-' + 'b'*24 + '.lock']
    for relative in (False, True):
      for index, name in enumerate(names):
        with self.subTest(name=name, relative=relative):
          state = self.root/f'absent-{relative}-{index}'
          output = (state/name).relative_to(self.root) if relative else state/name
          before = self.snapshot()
          result = self.run_cli(state, output)
          self.assertEqual(result.returncode, 2, result.stderr)
          self.assertIn('publication path aliases protected storage', result.stderr)
          self.assertFalse(state.exists(), 'alias refusal must precede mkdir/lock/SQLite')
          self.assertEqual(self.snapshot(), before)

  def test_seeded_ledger_and_lock_aliases_preserve_storage(self):
    for kind in ('ledger', 'lock', 'ledger-hardlink', 'lock-hardlink', 'active-lock'):
      with self.subTest(kind=kind):
        import fcntl
        state = self.root/kind
        self.seed(state)
        output = state/('tokens.sqlite3' if kind.startswith('ledger') else 'collector.lock')
        if kind.endswith('hardlink'):
          alias = self.root/(kind+'.json')
          os.link(output, alias)
          output = alias
        held = (state/'collector.lock').open('a') if kind == 'active-lock' else None
        if held:
          fcntl.flock(held, fcntl.LOCK_EX | fcntl.LOCK_NB)
        try:
          before = self.snapshot()
          result = self.run_cli(state, output)
          self.assertEqual(result.returncode, 2, result.stderr)
          self.assertIn('publication path aliases protected storage', result.stderr)
          self.assertEqual(self.snapshot(), before, 'retained bytes and every inode must survive')
        finally:
          if held:
            held.close()

  def test_publishers_with_distinct_ledgers_share_one_output_lock(self):
    import subprocess, sys, time
    target = self.root/'xdg/omarchy/local-router/agents/local.json'
    other = self.root/'other'
    cli = [sys.executable, '-I', '-B', str(SOURCE), '--render-only', '--publish']
    with subprocess.Popen(cli + ['--run', '--interval', '3600'], env=self.env) as owner:
      try:
        deadline = time.monotonic() + 5
        while not target.exists() and owner.poll() is None and time.monotonic() < deadline:
          time.sleep(0.02)
        before = target.stat().st_ino
        for run in (self.run_cli(other, target),
                    subprocess.run(cli + ['--state-dir', str(other)], env=self.env,
                                   capture_output=True, text=True, timeout=10)):
          self.assertEqual(run.returncode, 1, run.stderr)
          self.assertIn('publication target', run.stderr)
        self.assertEqual(target.stat().st_ino, before)
        self.assertFalse((other/'tokens.sqlite3').exists())
        independent = self.run_cli(other, target.with_name('other.json'))
        self.assertEqual(independent.returncode, 0, independent.stderr)
      finally:
        owner.kill()
    recovered = self.run_cli(other, target)
    self.assertEqual(recovered.returncode, 0, recovered.stderr)

  def test_ordinary_output_succeeds_and_retains_measured_history(self):
    state = self.root/'ordinary'
    self.seed(state)
    result = self.run_cli(state, self.root/'publication/local.json')
    self.assertEqual(result.returncode, 0, result.stderr)
    payload = json.loads((self.root/'publication/local.json').read_text())
    self.assertIn('Activation pending', payload['usageStatusText'])
    ledger = c.Ledger(state/'tokens.sqlite3')
    try:
      self.assertEqual(tuple(ledger.db.execute('SELECT SUM(input), SUM(output) FROM daily').fetchone()), (20, 5))
    finally:
      ledger.db.close()


_CANONICAL_PUBLISH_CHILD = r'''
import importlib.util, os, signal, sys
source, target, mode = sys.argv[1:]
spec = importlib.util.spec_from_file_location('canonical_publish_fixture', source)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
def crash(*args, **kwargs):
    os.kill(os.getpid(), signal.SIGKILL)
if mode == 'crash-fsync':
    os.fsync = crash
elif mode == 'crash-rename':
    os.replace = os.rename = crash
module.publish(target, {'attempt': mode})
print('PUBLISHED')
'''


class CanonicalCrashPublicationTests(unittest.TestCase):
  def setUp(self):
    self.tmp = tempfile.TemporaryDirectory()
    self.addCleanup(self.tmp.cleanup)
    self.root = Path(self.tmp.name)

  def invoke(self, target, mode):
    import subprocess, sys
    return subprocess.run([sys.executable, '-I', '-B', '-c', _CANONICAL_PUBLISH_CHILD,
                           str(SOURCE), str(target), mode], capture_output=True, text=True, timeout=15)

  def crash(self, target, mode):
    import signal
    result = self.invoke(target, mode)
    self.assertEqual(result.returncode, -signal.SIGKILL, result.stderr)

  def leftovers(self, target):
    return sorted(p.name for p in target.parent.iterdir() if p.name != target.name)

  def test_repeated_crashes_are_bounded_and_next_publication_recovers(self):
    directory = self.root/'publication'
    directory.mkdir(mode=0o700)
    target = directory/'local.json'
    c.publish(target, {'lastGood': True})
    names = set()
    for mode in ('crash-rename', 'crash-fsync', 'crash-rename', 'crash-rename'):
      self.crash(target, mode)
      remaining = self.leftovers(target)
      self.assertLessEqual(len(remaining), 1, 'repeated process deaths must not accumulate temporaries')
      names.update(remaining)
      self.assertEqual(json.loads(target.read_text()), {'lastGood': True})
    self.assertEqual(len(names), 1, 'all attempts reserve the same per-target name')
    result = self.invoke(target, 'recovered')
    self.assertEqual(result.returncode, 0, result.stderr)
    self.assertEqual(json.loads(target.read_text()), {'attempt': 'recovered'})
    self.assertEqual(self.leftovers(target), [])

  def test_foreign_or_nonregular_temporary_is_preserved(self):
    for kind in ('symlink', 'hardlink', 'directory', 'fifo', 'shared'):
      with self.subTest(kind=kind):
        directory = self.root/kind
        directory.mkdir(mode=0o700)
        target = directory/'local.json'
        c.publish(target, {'lastGood': True})
        self.crash(target, 'crash-rename')
        remaining = self.leftovers(target)
        self.assertEqual(len(remaining), 1)
        temporary = directory/remaining[0]
        temporary.unlink()  # Exact owned leftover produced by the preceding child.
        victim = self.root/(kind+'-victim')
        victim.write_bytes(b'foreign fixture data')
        if kind == 'symlink':
          temporary.symlink_to(victim)
        elif kind == 'hardlink':
          os.link(victim, temporary)
        elif kind == 'directory':
          temporary.mkdir()
        elif kind == 'fifo':
          os.mkfifo(temporary, 0o600)
        else:
          temporary.write_text('foreign shared file')
          temporary.chmod(0o644)
        before = temporary.lstat().st_ino
        result = self.invoke(target, 'must-refuse')
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('unsafe publication temporary', result.stderr)
        self.assertEqual(temporary.lstat().st_ino, before)
        self.assertEqual(victim.read_bytes(), b'foreign fixture data')
        self.assertEqual(json.loads(target.read_text()), {'lastGood': True})

  def test_reserved_temporary_storage_alias_refuses_before_state_effects(self):
    import subprocess, sys
    for protected_name in ('tokens.sqlite3', 'collector.lock'):
      with self.subTest(protected_name=protected_name):
        directory = self.root/protected_name
        directory.mkdir(mode=0o700)
        target = directory/'local.json'
        c.publish(target, {'lastGood': True})
        self.crash(target, 'crash-rename')
        temporary = directory/self.leftovers(target)[0]
        temporary.unlink()
        state = directory/'state'
        state.mkdir(mode=0o700)
        protected = state/protected_name
        if protected_name == 'tokens.sqlite3':
          ledger = c.Ledger(protected)
          ledger.db.close()
        else:
          protected.write_text('retained lock')
        os.link(protected, temporary)
        before = {str(p.relative_to(directory)): (p.stat().st_ino, p.read_bytes())
                  for p in directory.rglob('*') if p.is_file()}
        result = subprocess.run([sys.executable, '-I', '-B', str(SOURCE), '--render-only',
                                 '--state-dir', str(state), '--output', str(target)],
                                capture_output=True, text=True, timeout=15)
        self.assertEqual(result.returncode, 2, result.stderr)
        self.assertIn('publication path aliases protected storage', result.stderr)
        after = {str(p.relative_to(directory)): (p.stat().st_ino, p.read_bytes())
                 for p in directory.rglob('*') if p.is_file()}
        self.assertEqual(after, before, 'preflight must precede mkdir, lock and SQLite acquisition')


if __name__ == '__main__':
  unittest.main(verbosity=2)
