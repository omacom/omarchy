#!/usr/bin/env python3
"""Opt-in llama.cpp router observations. No model loading or inference."""
import argparse
from contextlib import contextmanager, nullcontext
import datetime as dt
from decimal import Decimal, InvalidOperation
import fcntl
import hashlib
import json
import os
from pathlib import Path
import re
import signal
import stat
import sqlite3
import subprocess
import sys
import time
import urllib.error
import urllib.request

NAMES = ('llamacpp:prompt_tokens_total', 'llamacpp:tokens_predicted_total')
LIMIT = 1024 * 1024
ROUTER_PORT = 8080
ROUTER_UNIT = 'llama-router.service'
# A stored sample this far ahead of the clock means the clock was corrected.
CLOCK_SLACK = 300
RETAINED = ' · history retained'


def counters(text):
    result = {}
    for line in text.splitlines():
        parts = line.split()
        if not parts or parts[0] not in NAMES:
            continue
        if len(parts) != 2 or parts[0] in result:
            raise ValueError('ambiguous counters')
        try:
            value = Decimal(parts[1])
            if not value.is_finite() or value < 0 or value > 2**63 - 1 or value != value.to_integral_value():
                raise ValueError('invalid counter')
            result[parts[0]] = int(value)
        except InvalidOperation as exc:
            raise ValueError('invalid counter') from exc
    if set(result) != set(NAMES):
        raise ValueError('missing counters')
    return tuple(result[n] for n in NAMES)


MAX_MODELS = 16
MAX_SLOTS = 256
MAX_RATE_GAP = 30


def integer(value, maximum=2**63 - 1):
    if type(value) is not int or not 0 <= value <= maximum:
        raise ValueError('invalid numeric state')
    return value


def slots(raw):
    """Project slots immediately onto an allowlist; never retain prompt/params."""
    if not isinstance(raw, list) or not 0 < len(raw) <= MAX_SLOTS:
        raise ValueError('invalid slots')
    result, seen = [], set()
    for row in raw:
        if not isinstance(row, dict) or type(row.get('is_processing')) is not bool:
            raise ValueError('invalid slot state')
        sid = integer(row.get('id'), MAX_SLOTS - 1)
        if sid in seen:
            raise ValueError('duplicate slot')
        seen.add(sid)
        item = {'id': sid, 'active': row['is_processing']}
        for source, target in (('id_task', 'task'), ('n_ctx', 'capacity'), ('n_prompt_tokens', 'used'),
                               ('n_prompt_tokens_processed', 'input'), ('n_prompt_tokens_cache', 'cache')):
            item[target] = integer(row[source]) if source in row else None
        next_token = row.get('next_token')
        if next_token is not None:
            if not isinstance(next_token, list) or len(next_token) != 1 or not isinstance(next_token[0], dict):
                raise ValueError('invalid token state')
            item['output'] = integer(next_token[0].get('n_decoded'))
        else:
            item['output'] = None
        result.append(item)
    return result


class LiveSampler:
    """Bounded two-sample wall-clock throughput of unchanged active slot/tasks.

    Never consumes the engine's cumulative or scrape-bucket throughput gauges.
    Request/process changes, regressions, idle and stale intervals rebaseline.
    """
    def __init__(self):
        self.previous = {}

    def retain(self, models):
        self.previous = {k: v for k, v in self.previous.items() if k in models}

    def observe(self, model, identity, rows, metrics, now):
        old = self.previous.pop(model, None)
        active = [r for r in rows if r['active']]
        current = {r['id']: (r['task'], r['input'], r['output']) for r in active}
        self.previous[model] = (identity, now, current)
        span = now - old[1] if old else 0
        stable = bool(active) and old and old[0] == identity and 0 < span <= MAX_RATE_GAP and set(old[2]) == set(current)
        inp, out = 0, 0
        if stable:
            for sid, values in current.items():
                previous = old[2][sid]
                if values[0] is None or values[0] != previous[0] or any(v is None for v in values[1:] + previous[1:]) or values[1] < previous[1] or values[2] < previous[2]:
                    stable = False
                    break
                inp += values[1] - previous[1]
                out += values[2] - previous[2]
        def total(key):
            values = [r[key] for r in rows]
            return sum(values) if all(v is not None for v in values) else None
        return {'model': model, 'state': 'processing' if active else 'idle',
                'activeRequests': len(active), 'queuedRequests': metrics.get('requests_deferred'),
                'slotCount': len(rows), 'contextUsed': total('used'), 'contextCapacity': total('capacity'),
                'promptCacheTokens': sum(r['cache'] for r in active) if all(r['cache'] is not None for r in active) else None,
                'generationTokPerSec': round(out/span, 2) if stable and out > 0 else None,
                'promptTokPerSec': round(inp/span, 2) if stable and inp > 0 else None,
                'rateWindowSec': round(span, 3) if stable else None,
                'rateScope': 'sampled wall-clock, current slot/tasks', 'slotsState': 'available'}


class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, *args, **kwargs):
        return None


def get(port, path):
    # Loopback only; no redirects, proxies or authentication discovery.
    port = int(port)
    if not 1 <= port <= 65535 or path not in ('/models', '/metrics', '/slots'):
        raise ValueError('invalid metadata endpoint')
    opener = urllib.request.build_opener(urllib.request.ProxyHandler({}), NoRedirect())
    try:
        with opener.open(f'http://127.0.0.1:{port}{path}', timeout=2) as response:
            body = response.read(LIMIT + 1)
    except urllib.error.HTTPError as exc:
        exc.close()
        raise
    if len(body) > LIMIT:
        raise ValueError('response too large')
    return body.decode('utf-8')


# Bounded lexical schema, not a launcher or a deployed-version detector.
# common/arg.cpp at bed0a856606ee4a24a164066f73d2379447033f5:
# 819-869 consumes 0/1/2 values verbatim; names only normalize underscores.
# Definitions: 1517-1535,1639-1680,1716-1746,1754-1768,
# 2437-2462,2541-2552,2789-2850,2955-3042,3314-3349,
# 3574-3612,3670-3677,3810-3818.
# Equals forms are collector compatibility syntax; the pin accepts split only.
WORKER_ARG_SCHEMA = (
    ('--alias', 1, ('-a',)),
    ('--port', 1, ()),
    ('--sleep-idle-seconds', 1, ()),
    ('--path', 1, ()),
    ('--model', 1, ('-m',)),
    ('--host', 1, ()),
    ('--tags', 1, ()),
    ('--threads', 1, ('-t',)),
    ('--threads-batch', 1, ('-tb',)),
    ('--ctx-size', 1, ('-c',)),
    ('--parallel', 1, ('-np',)),
    ('--batch-size', 1, ('-b',)),
    ('--ubatch-size', 1, ('-ub',)),
    ('--cache-ram', 1, ('-cram',)),
    ('--cache-type-k', 1, ('-ctk',)),
    ('--cache-type-v', 1, ('-ctv',)),
    ('--flash-attn', 1, ('-fa',)),
    ('--gpu-layers', 1, ('-ngl', '--n-gpu-layers')),
    ('--split-mode', 1, ('-sm',)),
    ('--tensor-split', 1, ('-ts',)),
    ('--lora', 1, ()),
    ('--lora-scaled', 1, ()),
    ('--control-vector', 1, ()),
    ('--control-vector-scaled', 1, ()),
    ('--control-vector-layer-range', 2, ()),
    ('--jinja', 0, ()),
    ('--no-jinja', 0, ()),
    ('--metrics', 0, ()),
    ('--slots', 0, ()),
    ('--no-slots', 0, ()),
    ('--cache-prompt', 0, ()),
    ('--no-cache-prompt', 0, ()),
    ('--cache-idle-slots', 0, ()),
    ('--no-cache-idle-slots', 0, ()),
    ('--context-shift', 0, ()),
    ('--no-context-shift', 0, ()),
)
WORKER_ARG_NAMES = {name: (key, arity) for key, arity, aliases in WORKER_ARG_SCHEMA
                    for name in (key, *aliases)}


def worker_options(args, executable=False):
    """One value-aware pass. Unknown/incomplete syntax refuses all admission.

    A consumed value is never revisited as a name, even if it starts with '-'.
    Listed argv may omit argv[0]; child argv must include llama-server argv[0].
    The projection retains occurrences, so callers never guess precedence.
    """
    if not isinstance(args, list) or not all(isinstance(a, str) and '\0' not in a for a in args):
        raise ValueError('invalid worker arguments')
    i = 0
    if executable or (args and not args[0].startswith('-')):
        if not args or Path(args[0]).name != 'llama-server':
            raise ValueError('unknown worker executable')
        i = 1
    result = {}
    while i < len(args):
        name, equals, value = args[i].partition('=')
        if name.startswith('--'):
            name = name.replace('_', '-')
        if name not in WORKER_ARG_NAMES:
            raise ValueError('unsupported worker argument')
        key, arity = WORKER_ARG_NAMES[name]
        i += 1
        if equals:
            # One attached value only: no invented multi-value/boolean grammar.
            if arity != 1 or not value:
                raise ValueError('unsupported attached worker value')
            values = (value,)
        else:
            if i + arity > len(args):
                raise ValueError('missing worker value')
            values = tuple(args[i:i + arity])
            i += arity
        if any(not v for v in values):
            raise ValueError('empty worker value')
        # Safety values must be well formed even for metrics-only admission.
        if key in ('--port', '--alias', '--sleep-idle-seconds'):
            option({key: [values]}, key)
        result.setdefault(key, []).append(values)
    return result


def option(options, key):
    """Read one safety value from the lexical projection, never raw argv."""
    occurrences = options.get(key, [])
    if len(occurrences) > 1:
        raise ValueError('ambiguous worker option')
    value = occurrences[0][0] if occurrences else None
    if value is not None and key == '--port':
        if not value.isascii() or not value.isdigit() or not 1 <= int(value) <= 65535:
            raise ValueError('invalid worker port')
    if value is not None and key == '--alias':
        if value.startswith('-') or any(not alias or alias != alias.strip() or len(alias) > 256 or any(ord(ch) < 32 for ch in alias) for alias in value.split(',')):
            raise ValueError('invalid worker alias')
    if value is not None and key == '--sleep-idle-seconds':
        if not value.isascii() or not value.removeprefix('-').isdigit():
            raise ValueError('invalid worker sleep')
    return value


def children(root_pid, proc):
    # The router spawns workers from its HTTP threads, and a child is listed
    # under the thread that forked it, so the main thread alone sees none.
    pids = set()
    for task in proc.joinpath(str(root_pid), 'task').iterdir():
        try:
            pids.update(pid for pid in task.joinpath('children').read_text().split() if pid.isdigit())
        except OSError:
            continue
    return sorted(pids, key=int)


def worker(model, root_pid, proc=Path('/proc'), for_slots=False):
    """Return (identity, port) of the one router child serving this model.

    Only the command line is read: the alias and port the router rendered into
    it. The process environment is never opened.
    """
    status = model.get('status')
    listed = status.get('args', []) if isinstance(status, dict) else []
    listed_options = worker_options(listed)
    port = option(listed_options, '--port')
    alias = option(listed_options, '--alias')
    if alias is not None and model['id'] not in alias.split(','):
        raise ValueError('worker alias mismatch')
    if for_slots:
        if '--no-slots' in listed_options or len(listed_options.get('--slots', [])) > 1:
            raise ValueError('listed slots disabled or ambiguous')
        listed_sleep = option(listed_options, '--sleep-idle-seconds')
        if listed_sleep is not None and int(listed_sleep) > 0:
            raise ValueError('listed worker sleep not disabled')
    boot = proc.joinpath('sys/kernel/random/boot_id').read_text().strip()
    matches = []
    for pid in children(root_pid, proc):
        base = proc / pid
        try:
            args = base.joinpath('cmdline').read_bytes().decode().rstrip('\0').split('\0')
            child_options = worker_options(args, executable=True)
            child_port = option(child_options, '--port')
            if model['id'] not in (option(child_options, '--alias') or '').split(','):
                continue
            if not child_port or not child_port.isdigit() or (port and port != child_port):
                continue
            if for_slots:
                if '--no-slots' in child_options or len(child_options.get('--slots', [])) > 1:
                    continue
                sleep = option(child_options, '--sleep-idle-seconds')
                if sleep is None or int(sleep) > 0:
                    continue
            # Field 22, accounting for spaces/parentheses in process comm.
            start = base.joinpath('stat').read_text().rsplit(')', 1)[1].split()[19]
            matches.append((f'{boot}:{pid}:{start}', int(child_port)))
        except (OSError, ValueError, IndexError, UnicodeError):
            continue
    if len(matches) != 1:
        raise ValueError('worker identity unavailable')
    return matches[0]


def router_pid():
    result = subprocess.run(['systemctl', '--user', 'show', ROUTER_UNIT, '-p', 'MainPID', '--value'], capture_output=True, text=True, timeout=3, check=True)
    pid = int(result.stdout.strip())
    if pid <= 0:
        raise ValueError('router unavailable')
    return pid


class Ledger:
    def __init__(self, path):
        self.db = sqlite3.connect(path, timeout=5)
        self.db.execute('PRAGMA journal_mode=WAL')
        self.db.execute('PRAGMA synchronous=FULL')
        self.db.executescript('''
            CREATE TABLE IF NOT EXISTS snapshots (
                model TEXT PRIMARY KEY, epoch TEXT NOT NULL,
                input INTEGER NOT NULL, output INTEGER NOT NULL, sampled REAL NOT NULL);
            CREATE TABLE IF NOT EXISTS daily (
                day TEXT NOT NULL, model TEXT NOT NULL, input INTEGER NOT NULL,
                output INTEGER NOT NULL, PRIMARY KEY(day, model));
            CREATE TABLE IF NOT EXISTS coverage (day TEXT PRIMARY KEY, first REAL NOT NULL, last REAL NOT NULL);
            CREATE TABLE IF NOT EXISTS sample_counts (day TEXT PRIMARY KEY, count INTEGER NOT NULL);
            CREATE TABLE IF NOT EXISTS legacy_coverage (day TEXT PRIMARY KEY);
        ''')

    def observe(self, model, epoch, values, now, boundary_gap=25):
        if not isinstance(model, str) or not model or len(model) > 256 or any(ord(c) < 32 for c in model):
            raise ValueError('invalid model id')
        if not epoch or len(epoch) > 256:
            raise ValueError('invalid worker identity')
        if len(values) != 2 or any(type(v) is not int or not 0 <= v <= 2**63 - 1 for v in values):
            raise ValueError('invalid counters')
        day = dt.datetime.fromtimestamp(now).strftime('%Y-%m-%d')
        cutoff_day = str(dt.datetime.fromtimestamp(now).date() - dt.timedelta(days=364))
        cutoff = dt.datetime.combine(dt.date.fromisoformat(cutoff_day), dt.time()).timestamp()
        with self.db:
            self.db.execute('BEGIN IMMEDIATE')
            # Aliases can move between list positions or disappear. A worker's
            # cumulative counters must never be credited via two alias baselines.
            self.db.execute("UPDATE snapshots SET epoch='' WHERE epoch=? AND model<>?", (epoch, model))
            old = self.db.execute('SELECT epoch,input,output,sampled FROM snapshots WHERE model=?', (model,)).fetchone()
            if old and now <= old[3]:
                # A small backwards step is waited out so nothing is lost; a
                # sample stored far in the future would block collection.
                if old[3] - now <= CLOCK_SLACK:
                    raise ValueError('non-monotonic sample time')
                old = None
            self.db.execute('DELETE FROM daily WHERE day < ?', (cutoff_day,))
            self.db.execute('DELETE FROM coverage WHERE day < ?', (cutoff_day,))
            self.db.execute('DELETE FROM sample_counts WHERE day < ?', (cutoff_day,))
            self.db.execute('DELETE FROM legacy_coverage WHERE day < ?', (cutoff_day,))
            self.db.execute('DELETE FROM snapshots WHERE sampled < ?', (cutoff,))
            if old and old[3] < cutoff:
                old = None
            known = self.db.execute('SELECT 1 FROM snapshots WHERE model=?', (model,)).fetchone()
            if not known and self.db.execute('SELECT COUNT(*) FROM snapshots').fetchone()[0] >= 256:
                raise ValueError('retained model bound exceeded')
            delta = (0, 0)
            if old and old[0] == epoch and values[0] >= old[1] and values[1] >= old[2]:
                # Within one calendar day the interval is dated exactly. Across
                # midnight only a short interval is credited to the new day; a
                # longer one (collector downtime) cannot be dated and is a gap.
                same_day = dt.datetime.fromtimestamp(old[3]).strftime('%Y-%m-%d') == day
                if same_day or now - old[3] <= boundary_gap:
                    delta = (values[0] - old[1], values[1] - old[2])
            # First sample, new process, counter regression or undatable gap:
            # establish a new baseline. Never attribute lifetime counts to
            # today's calendar date.
            self.db.execute('INSERT OR REPLACE INTO snapshots VALUES (?,?,?,?,?)', (model, epoch, *values, now))
            previous = self.db.execute('SELECT input,output FROM daily WHERE day=? AND model=?', (day, model)).fetchone() or (0, 0)
            accumulated = tuple(integer(previous[i]) + delta[i] for i in range(2))
            for value in accumulated:
                integer(value)
            self.db.execute('INSERT OR REPLACE INTO daily VALUES (?,?,?,?)', (day, model, *accumulated))
            # Upgrading on a previously covered day cannot reconstruct its old
            # number of samples, even after this collector adds new samples.
            self.db.execute('INSERT OR IGNORE INTO legacy_coverage SELECT c.day FROM coverage c LEFT JOIN sample_counts s ON c.day=s.day WHERE c.day=? AND s.day IS NULL', (day,))
            self.db.execute('INSERT INTO coverage VALUES (?,?,?) ON CONFLICT(day) DO UPDATE SET first=min(first,excluded.first), last=max(last,excluded.last)', (day, now, now))
            self.db.execute('INSERT INTO sample_counts VALUES (?,1) ON CONFLICT(day) DO UPDATE SET count=count+1', (day,))
        return delta

    def record(self, now, status):
        live = status if isinstance(status, dict) else None
        status = live_text(live) if live else status
        today = dt.datetime.fromtimestamp(now).date()
        rows = self.db.execute('SELECT day,model,input,output FROM daily ORDER BY day,model')
        recorded = {day for (day,) in self.db.execute('SELECT day FROM coverage')}
        models, totals, today_models = {}, {}, {}
        for day, model, inp, out in rows:
            bucket = models.setdefault(model, {'inputTokens': 0, 'outputTokens': 0})
            bucket['inputTokens'] += inp
            bucket['outputTokens'] += out
            totals[day] = totals.get(day, 0) + inp + out
            if day == str(today):
                today_models[model] = inp + out
        days = []
        for offset in range(6, -1, -1):
            day = str(today - dt.timedelta(days=offset))
            days.append({'date': day, 'messageCount': totals.get(day) if day in recorded else None,
                         'recorded': day in recorded})
        # Every field is stable between samples that observe no change, so the
        # record is republished (and the panel redrawn) only when it differs.
        record = {'id': 'local', 'name': 'Local', 'ready': True, 'limits': [],
                'tierLabel': 'llama.cpp router', 'usageStatusText': status,
                'authHelpText': 'Sampled evaluated input + generated output on this machine; cached input is not counted. First samples are baselines. Model unloads, downtime and day-boundary sampling can leave gaps. Not full request accounting.',
                'hasPromptStats': False, 'hasLocalStats': bool(recorded),
                'todayTotalTokens': totals.get(str(today), 0), 'todayTokensByModel': today_models,
                'recentDays': days, 'modelUsage': models, 'totalPrompts': 0, 'totalSessions': 0,
                'activeDays': sum(v > 0 for v in totals.values())}
        record['localLive'] = live
        record['readOnly'] = True
        record['calendarWeek'] = self.week(now)
        week = record['calendarWeek']
        observed = str(week['totalTokens']) + ' observed tokens' if week['totalTokens'] is not None else 'unavailable (not zero usage)'
        record['usageStatusText'] = (status + '\nThis week (Monday ' + week['startDate'] + '): ' + observed
            + (' · evaluated input ' + str(week['inputTokens']) + ' + generated output ' + str(week['outputTokens']) if week['totalTokens'] is not None else '')
            + '\nPartial coverage · ' + str(week['recordedDays']) + '/' + str(week['elapsedDays']) + ' days recorded'
            + ' · ' + str(week['samples']) + ' new samples · last token sample ' + week['freshness']
            + (' · legacy sample counts unknown' if week['legacySamplesUnknown'] else '')
            + '\nSampled engine counts · cached input excluded · not full usage accounting')
        return record

    def week(self, now):
        today = dt.datetime.fromtimestamp(now).date()
        start = today - dt.timedelta(days=today.weekday())
        bounds = (str(start), str(today))
        # Python sums preserve exact counts across models even past SQLite's
        # signed-64-bit aggregate range; individual stored buckets remain bounded.
        token_rows = self.db.execute('SELECT input,output FROM daily WHERE day BETWEEN ? AND ?', bounds).fetchall()
        inp = sum(integer(row[0]) for row in token_rows)
        out = sum(integer(row[1]) for row in token_rows)
        coverage = self.db.execute('SELECT day,first,last FROM coverage WHERE day BETWEEN ? AND ? ORDER BY day', bounds).fetchall()
        samples = self.db.execute('SELECT coalesce(sum(count),0) FROM sample_counts WHERE day BETWEEN ? AND ?', bounds).fetchone()[0]
        last = max((r[2] for r in coverage), default=None)
        age = now - last if last is not None else None
        freshness = 'unavailable' if age is None else ('clock correction' if age < 0 else str(int(age)) + 's ago')
        legacy_unknown = self.db.execute('SELECT count(*) FROM coverage c LEFT JOIN sample_counts s ON c.day=s.day LEFT JOIN legacy_coverage l ON c.day=l.day WHERE c.day BETWEEN ? AND ? AND (s.day IS NULL OR l.day IS NOT NULL)', bounds).fetchone()[0] > 0
        return {'startDate': str(start), 'endDate': str(today), 'timezone': time.tzname[time.localtime(now).tm_isdst],
                'inputTokens': int(inp or 0) if coverage else None, 'outputTokens': int(out or 0) if coverage else None,
                'totalTokens': int(inp or 0) + int(out or 0) if coverage else None,
                'recordedDays': len(coverage), 'elapsedDays': today.weekday() + 1,
                'samples': samples, 'legacySamplesUnknown': legacy_unknown,
                'coverage': 'partial' if coverage else 'unavailable', 'lastSampleAt': last, 'freshness': freshness}


MAX_SAFE = 2**53 - 1


def metric_number(parts):
    if len(parts) != 2 or not re.fullmatch(r'[+]?(?:[0-9]+(?:\.[0-9]*)?|\.[0-9]+)(?:[eE][+-]?[0-9]+)?', parts[1]):
        return None
    try:
        value = Decimal(parts[1])
    except InvalidOperation:
        return None
    if not value.is_finite() or not 0 <= value <= MAX_SAFE or (value and not float(value)):
        return None
    return value


def engine_rates(text, counts):
    """Averages only, never task rates. One verified worker, one scrape."""
    gauges = {'llamacpp:prompt_tokens_seconds': 'prompt', 'llamacpp:predicted_tokens_seconds': 'generation'}
    durations = {'llamacpp:prompt_seconds_total': 'prompt', 'llamacpp:tokens_predicted_seconds_total': 'generation'}
    values, seconds = {}, {}
    for line in text.splitlines():
        parts = line.split()
        if not parts:
            continue
        if parts[0] in gauges:
            phase = gauges[parts[0]]
            value = metric_number(parts)
            if value is None or phase in values:
                return {}
            values[phase] = value
        elif parts[0] in durations:
            phase = durations[parts[0]]
            seconds[phase] = metric_number(parts) if phase not in seconds else None
    # Scraping can clear the short gauges during an active request. Use
    # recorded processing time, never the polling interval, as denominator.
    result = {}
    for phase, tokens in zip(('prompt', 'generation'), counts):
        rate = values.get(phase)
        duration = seconds.get(phase)
        if not rate and duration and 0 < tokens <= MAX_SAFE:
            rate = tokens / duration
        if rate and rate <= MAX_SAFE and round(float(rate), 2) > 0:
            result[phase] = round(float(rate), 2)
    return result


def metadata(text):
    """Known unlabelled Prometheus gauges; unrelated engine rates are ignored."""
    result = {}
    names = ('requests_processing', 'requests_deferred', 'kv_cache_tokens', 'kv_cache_usage_ratio')
    for line in text.splitlines():
        parts = line.split()
        if not parts or not parts[0].startswith('llamacpp:'):
            continue
        name = parts[0][9:]
        if name not in names:
            continue
        if len(parts) != 2 or name in result:
            raise ValueError('ambiguous gauge')
        value = Decimal(parts[1])
        if not value.is_finite() or value < 0 or value > 2**63 - 1:
            raise ValueError('invalid gauge')
        if name == 'kv_cache_usage_ratio':
            if value > 1:
                raise ValueError('invalid cache ratio')
            result[name] = float(value)
        else:
            if value != value.to_integral_value():
                raise ValueError('invalid gauge')
            result[name] = int(value)
    return result


def live_text(live):
    def value(n):
        return str(n) if n is not None else 'unavailable'
    lines = [live['status']]
    for model in live.get('models', []):
        lines.append(model['model'] + ' · ' + model['state']
            + ' · active ' + value(model.get('activeRequests')) + ' · queued ' + value(model.get('queuedRequests'))
            + ' · slots ' + value(model.get('slotCount')))
        if model['state'] == 'processing':
            task = [phase + ' ' + value(model[phase + 'TokPerSec']) + ' tok/s'
                    for phase in ('generation', 'prompt') if model.get(phase + 'TokPerSec') is not None]
            if task:
                lines.append(' · '.join(task) + ' · sampled ' + value(model.get('rateWindowSec')) + 's, current tasks (wall-clock)')
            rates = model.get('engineRates') or {}
            if rates:
                lines.append('Engine averages (not current-task) · ' + ' · '.join(
                    phase + ' ' + value(rate) + ' tok/s' for phase, rate in rates.items()))
            elif not task:
                lines.append('Waiting for stable task samples')
        lines.append('Context/cache sequence ' + value(model.get('contextUsed')) + '/' + value(model.get('contextCapacity'))
            + ' · reused prompt cache ' + value(model.get('promptCacheTokens'))
            + ' · KV occupancy ' + value(model.get('kvCacheTokens')))
        if model.get('metricsState') != 'available':
            lines.append('Metrics ' + model.get('metricsState', 'unavailable') + ' · token history retained')
        if model.get('slotsState') != 'available':
            lines.append('Slots ' + model.get('slotsState', 'unavailable') + ' · task rates/context unavailable')
    return '\n'.join(lines)


def sample(ledger, now, boundary_gap=25, sampler=None, clock=None):
    sampler = sampler or LiveSampler()
    observed = clock or (lambda: now)
    seen_workers = {}
    live = {'observedAt': now, 'staleAfterSec': MAX_RATE_GAP, 'status': 'No loaded model', 'models': []}
    try:
        listing = json.loads(get(ROUTER_PORT, '/models'))
    except (urllib.error.URLError, OSError):
        sampler.retain([])
        live['status'] = 'Router unreachable · history retained'
        return live
    models = listing.get('data') if isinstance(listing, dict) else None
    if not isinstance(models, list) or len(models) > 256 or not all(isinstance(m, dict) for m in models):
        raise ValueError('invalid model listing')
    # Unknown wire metadata invalidates the whole listing before any worker
    # selection. Known transitions are not proof of model absence or idleness.
    states = []
    for model in models:
        status = model.get('status')
        value = status.get('value') if isinstance(status, dict) else None
        if not isinstance(value, str) or value not in ('loaded', 'unloaded', 'loading', 'sleeping', 'downloading', 'downloaded'):
            sampler.retain([])
            live['status'] = 'Model listing unavailable · activity unknown · history retained'
            return live
        states.append(value)
    transitions = ' · '.join(str(states.count(state)) + ' ' + state for state in ('loading', 'downloading', 'sleeping') if state in states)
    loaded = [m for m in models if m['status']['value'] == 'loaded']
    ids = [m.get('id') for m in loaded]
    if len(ids) > MAX_MODELS or not all(isinstance(m, str) and m and len(m) <= 256 and not any(ord(ch) < 32 for ch in m) for m in ids) or len(set(ids)) != len(ids):
        raise ValueError('invalid loaded model listing')
    sampler.retain(ids)
    if not loaded:
        if transitions:
            live['status'] = 'Model state · ' + transitions + ' · activity unavailable'
        return live
    try:
        pid = router_pid()
    except (OSError, ValueError, subprocess.SubprocessError):
        sampler.retain([])
        live['status'] = 'Router service unavailable · history retained'
        return live
    for model in loaded:
        alias = model['id']
        row = {'model': alias, 'state': 'loaded (activity unknown)', 'metricsState': 'unavailable',
               'slotsState': 'unavailable', 'generationTokPerSec': None, 'promptTokPerSec': None}
        live['models'].append(row)
        try:
            identity, port = worker(model, pid)
            if identity in seen_workers:
                sampler.previous.pop(alias, None)
                row.update(state='alias of ' + seen_workers[identity], metricsState='shared worker (counted once)')
                continue
            seen_workers[identity] = alias
            values, gauges, rates = None, {}, {}
            metrics_at, slots_at = now, now
            try:
                text = get(port, '/metrics')
                metrics_at = observed()
                values, gauges = counters(text), metadata(text)
                rates = engine_rates(text, values)
                row['metricsState'] = 'available'
            except Exception as exc:
                row['metricsState'] = 'disabled (--metrics required)' if isinstance(exc, urllib.error.HTTPError) and exc.code == 501 else type(exc).__name__
            # Sleeping llama.cpp versions wake on /slots. Only an explicitly
            # disabled worker sleep policy permits this endpoint; no /props,
            # inference, router proxy or model-specific router request is used.
            slot_rows = None
            try:
                if worker(model, pid, for_slots=True) != (identity, port):
                    raise ValueError('worker changed')
                slot_rows = slots(json.loads(get(port, '/slots')))
                slots_at = observed()
                row['slotsState'] = 'available'
            except Exception as exc:
                row['slotsState'] = 'disabled (--slots required)' if isinstance(exc, urllib.error.HTTPError) and exc.code == 501 else ('unavailable or sleep policy not explicitly disabled' if isinstance(exc, ValueError) else type(exc).__name__)
            if worker(model, pid) != (identity, port):
                raise ValueError('worker changed during sample')
            if values is not None:
                ledger.observe(alias, identity, values, metrics_at, boundary_gap)
            if slot_rows is not None:
                row.update(sampler.observe(alias, identity, slot_rows, gauges, slots_at))
            else:
                sampler.previous.pop(alias, None)
                row['activeRequests'] = gauges.get('requests_processing')
                row['state'] = 'processing' if row['activeRequests'] else ('idle' if row['activeRequests'] == 0 else 'loaded (activity unknown)')
            if row['state'] == 'processing':
                # Preserve the unit and provenance of every task sample.
                row['engineRates'] = {key: rate for key, rate in rates.items()
                                      if row.get(key + 'TokPerSec') is None}
            row['queuedRequests'] = gauges.get('requests_deferred')
            row['kvCacheTokens'] = gauges.get('kv_cache_tokens')
            row['kvCacheUsageRatio'] = gauges.get('kv_cache_usage_ratio')
        except Exception as exc:
            sampler.previous.pop(alias, None)
            row.clear()
            row.update({'model': alias, 'state': 'unavailable', 'metricsState': type(exc).__name__, 'slotsState': 'unavailable'})
    independent = [m for m in live['models'] if m['metricsState'] != 'shared worker (counted once)']
    processing = sum(m['state'] == 'processing' for m in independent)
    unknown = sum(m['state'] not in ('processing', 'idle') for m in independent)
    live['status'] = str(len(loaded)) + ' loaded model(s) · '
    if unknown:
        live['status'] += ('at least ' + str(processing) + ' processing · ' + str(unknown) + ' worker(s) activity unknown'
                           if processing else 'activity unknown · ' + str(unknown) + ' worker(s) unknown')
    else:
        live['status'] += str(processing) + ' processing'
    if transitions:
        live['status'] += ' · ' + transitions + ' · activity unavailable for these states'
    return live

def safe_directory(path, create=False):
    """Refuse symlink components. Advisory locks do not defend against hostile
    same-UID parent swaps; the collector is not a same-user security sandbox.
    """
    path = Path(path)
    # Do not erase a symlink/.. traversal before checking its real components.
    # Publication must use the same admitted directory spelling as validation.
    if '..' in path.parts:
        raise ValueError('parent traversal in collector directory')
    path = Path(os.path.abspath(path))
    current = Path(path.anchor)
    for part in path.parts[1:]:
        current /= part
        try:
            info = current.lstat()
        except FileNotFoundError:
            if not create:
                raise
            current.mkdir(mode=0o700)
            info = current.lstat()
        if not stat.S_ISDIR(info.st_mode):
            raise ValueError('unsafe directory')
        # Writable ancestors permit replacement of the private leaf. A sticky
        # shared root is safe only when owned by this user or root.
        if info.st_uid not in (0, os.getuid()) or (info.st_mode & 0o022 and not info.st_mode & stat.S_ISVTX):
            raise ValueError('unsafe directory ancestor')
    info = path.lstat()
    if info.st_uid != os.getuid() or info.st_mode & 0o022:
        raise ValueError('unsafe collector directory')
    return path


def file_identity(path):
    try:
        info = Path(path).lstat()
    except FileNotFoundError:
        return None
    if not stat.S_ISREG(info.st_mode) or info.st_uid != os.getuid() or info.st_nlink != 1 or info.st_mode & 0o022:
        raise ValueError('unsafe collector file')
    return (info.st_dev, info.st_ino, info.st_size, info.st_mtime_ns, info.st_ctime_ns)


class PublicationTemporaryError(OSError):
    """The reserved sibling is not an owned private crash leftover."""


def publication_temporary(path):
    """One private sibling namespace per target name, unchanged across crashes."""
    path = Path(path)
    return path.with_name('.local-' + hashlib.sha256(os.fsencode(path.name)).hexdigest()[:24] + '.tmp')


def publication_lock(path):
    # The target inode changes on every atomic replacement. Its lock must not.
    return publication_temporary(path).with_suffix('.lock')


def publish(path, record):
    path = Path(path)
    safe_directory(path.parent)
    before = file_identity(path)
    temporary = publication_temporary(path).name
    directory = os.open(path.parent, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
    owned = None
    try:
        try:
            stale = os.stat(temporary, dir_fd=directory, follow_symlinks=False)
        except FileNotFoundError:
            pass
        else:
            # Reclaim only this writer's reserved, private, singly-linked shape.
            # Never glob/delete earlier random names or unfamiliar obstacles.
            if (not stat.S_ISREG(stale.st_mode) or stale.st_uid != os.geteuid()
                    or stale.st_nlink != 1 or stat.S_IMODE(stale.st_mode) != 0o600):
                raise PublicationTemporaryError('unsafe publication temporary')
            os.unlink(temporary, dir_fd=directory)
        fd = os.open(temporary, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW | os.O_NONBLOCK,
                     0o600, dir_fd=directory)
        with os.fdopen(fd, 'w') as stream:
            info = os.fstat(stream.fileno())
            if (not stat.S_ISREG(info.st_mode) or info.st_uid != os.geteuid()
                    or info.st_nlink != 1 or stat.S_IMODE(info.st_mode) != 0o600):
                raise PublicationTemporaryError('unsafe publication temporary')
            owned = (info.st_dev, info.st_ino)
            json.dump(record, stream, allow_nan=False)
            stream.flush()
            os.fsync(stream.fileno())
        current = os.stat(temporary, dir_fd=directory, follow_symlinks=False)
        if (current.st_dev, current.st_ino) != owned:
            owned = None
            raise PublicationTemporaryError('publication temporary changed')
        # Preserve the existing newer-target guard. This is not atomic CAS
        # against non-cooperating same-UID writers; CLI writers share a lock.
        if file_identity(path) != before:
            raise ValueError('publication target changed')
        os.replace(temporary, path.name, src_dir_fd=directory, dst_dir_fd=directory)
        owned = None
        os.fsync(directory)
    finally:
        try:
            if owned is not None:
                try:
                    current = os.stat(temporary, dir_fd=directory, follow_symlinks=False)
                except FileNotFoundError:
                    pass
                else:
                    if (current.st_dev, current.st_ino) == owned:
                        os.unlink(temporary, dir_fd=directory)
        finally:
            os.close(directory)


class PublicationAliasError(ValueError):
    """An explicit publication would replace the collector's retained storage."""


def validate_publication_paths(state_dir, output):
    """Reserve protected names/inodes before mkdir, flock or opening SQLite.

    This is admission-time alias rejection, not atomic compare-and-swap against
    non-cooperating same-UID writers. Existing traversal/type guards still apply.
    Reserve both private siblings as well as the final output.
    """
    if output is None:
        return
    if re.fullmatch(r'\.local-[0-9a-f]{24}\.(tmp|lock)', Path(output).name):
        raise PublicationAliasError('publication path aliases protected storage')
    state_dir = Path(state_dir)
    protected = [state_dir/'collector.lock',
                 *(state_dir/('tokens.sqlite3' + suffix)
                   for suffix in ('', '-wal', '-shm', '-journal'))]

    def keys(path):
        path = Path(path)
        canonical = path.resolve(strict=False)
        try:
            info = path.stat()
        except FileNotFoundError:
            identity = None
        else:
            identity = (info.st_dev, info.st_ino)
        return canonical, identity

    protected_keys = [keys(path) for path in protected]
    for path in (Path(output), publication_temporary(output), publication_lock(output)):
        canonical, identity = keys(path)
        if any(canonical == name or (identity is not None and identity == inode)
               for name, inode in protected_keys):
            raise PublicationAliasError('publication path aliases protected storage')
        protected_keys.append((canonical, identity))


@contextmanager
def collector_lock(path, resource):
    file_identity(path)
    fd = os.open(path, os.O_CREAT | os.O_RDWR | os.O_NOFOLLOW | os.O_NONBLOCK, 0o600)
    with os.fdopen(fd, 'a') as lock:
        info = os.fstat(fd)
        if (not stat.S_ISREG(info.st_mode) or info.st_uid != os.getuid()
                or info.st_nlink != 1 or info.st_mode & 0o022):
            raise ValueError('unsafe lock')
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            raise SystemExit(f'Another local-router collector owns this {resource}.') from None
        yield


def main():
    state_home = Path(os.environ.get('XDG_STATE_HOME') or Path.home()/'.local/state')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--state-dir', type=Path, default=state_home/'omarchy/local-router')
    parser.add_argument('--output', type=Path)
    parser.add_argument('--publish', action='store_true', help='Write optional native/clone Local data outside syncable account history')
    parser.add_argument('--run', action='store_true')
    parser.add_argument('--render-only', action='store_true', help='No network or service inspection; export stored history')
    parser.add_argument('--interval', type=int, default=5)
    args = parser.parse_args()
    if not 2 <= args.interval <= 3600:
        parser.error('interval must be between 2 and 3600 seconds')
    if args.publish:
        if args.output:
            parser.error('--publish and --output are mutually exclusive')
        args.output = state_home/'omarchy/local-router/agents/local.json'
    elif args.output and args.output.resolve().parent == (state_home/'omarchy/agents/usage').resolve():
        parser.error('refusing to publish into the native Agents usage directory')
    try:
        validate_publication_paths(args.state_dir, args.output)
    except PublicationAliasError:
        parser.error('publication path aliases protected storage')
    except (OSError, RuntimeError, ValueError):
        parser.error('cannot validate publication paths')
    os.umask(0o077)
    output_lock = nullcontext()
    if args.output:
        safe_directory(args.output.parent, create=True)
        file_identity(args.output)
        output_lock = collector_lock(publication_lock(args.output), 'publication target')
    args.state_dir = safe_directory(args.state_dir, create=True)
    # Different ledgers can publish to the same target, even between samples.
    with collector_lock(args.state_dir/'collector.lock', 'state directory'), output_lock:
        for suffix in ('', '-wal', '-shm', '-journal'):
            file_identity(args.state_dir/('tokens.sqlite3' + suffix))
        signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
        ledger = Ledger(args.state_dir/'tokens.sqlite3')
        try:
            collect(args, ledger)
        finally:
            ledger.db.close()


def collect(args, ledger):
    published = None
    sampler = LiveSampler()
    while True:
        now = time.time()
        status = 'Activation pending · not collecting'
        if not args.render_only:
            try:
                status = sample(ledger, now, 3 * args.interval + 10, sampler, clock=time.time)
            except Exception as exc:
                # Never publish errors containing source bodies or arguments.
                sampler.retain([])
                status = f'Collection unavailable ({type(exc).__name__})' + RETAINED
        record = ledger.record(time.time(), status)
        if not args.output:
            print(json.dumps(record, allow_nan=False), flush=True)
        elif record != published:
            publish(args.output, record)
            published = record
        if not args.run:
            break
        time.sleep(args.interval)


if __name__ == '__main__':
    try:
        main()
    except Exception as exc:
        print(f'Local collector unavailable ({type(exc).__name__})', file=sys.stderr)
        sys.exit(1)
