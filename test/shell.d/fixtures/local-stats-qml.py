#!/usr/bin/env python3
"""Native QML and pixel captures with a private offscreen runtime."""
import copy
import datetime as dt
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import time
from unittest.mock import patch

# The ledger and the isolated QML clock must agree on when Monday starts.
os.environ['TZ'] = 'UTC'
time.tzset()

ROOT = Path(__file__).resolve().parents[3]
spec = importlib.util.spec_from_file_location('local_stats', ROOT/'default/agents/local-stats.py')
assert spec is not None and spec.loader is not None
c = importlib.util.module_from_spec(spec)
spec.loader.exec_module(c)

catalog = json.loads((ROOT/'default/i18n/en/shell.json').read_text())

def label(key, *args, count=None):
  text = catalog['agents.router.' + key]
  if count is not None:
    text = text['one' if count == 1 else 'other']
  for index, arg in enumerate(args, 1):
    text = text.replace('%' + str(index), str(arg))
  return text

with tempfile.TemporaryDirectory(prefix='lq-') as directory:
  fixture = Path(directory)
  for name in ('r', 'h', 'b', 'out'):
    (fixture/name).mkdir(mode=0o700)
  exe = shutil.which('bwrap')
  sandbox = None
  if exe:
    probe = subprocess.run([exe, '--unshare-all', '--die-with-parent', '--ro-bind', '/usr', '/usr',
                            '--symlink', 'usr/lib', '/lib', '--symlink', 'usr/lib', '/lib64',
                            '--proc', '/proc', '--dev', '/dev',
                            '/usr/bin/true'], capture_output=True, timeout=10)
    sandbox = exe if probe.returncode == 0 else None
  repo = Path('/repo') if sandbox else ROOT
  work = Path('/f') if sandbox else fixture
  for name in ('Ui', 'Commons', 'services'):
    (fixture/name).symlink_to(repo/'shell'/name, target_is_directory=True)
  (fixture/'plugin').symlink_to(repo/'shell/plugins/agents', target_is_directory=True)
  for name in ('omarchy-agent-usage-update', 'omarchy-agent-account-add'):
    script = fixture/'b'/name
    script.write_text('#!/bin/bash\nprintf "%s\\n" "$0" >> "$FIXTURE/calls"\n')
    script.chmod(0o755)
  script = fixture/'b/hyprctl'
  script.write_text('#!/bin/bash\nprintf "int: 0\\n"\n')
  script.chmod(0o755)
  # Keep both samples on one day of a partially recorded week, even at midnight UTC.
  now = dt.datetime(2026, 10, 7, 12, tzinfo=dt.timezone.utc).timestamp()
  ledger = c.Ledger(fixture/'tokens.sqlite3')
  ledger.observe('fixture-model', 'worker', (0, 0), now-10)
  ledger.observe('fixture-model', 'worker', (295, 19), now-5)
  rows = [{'id': 0, 'is_processing': True, 'id_task': 17, 'n_ctx': 4096,
           'n_prompt_tokens': 120, 'n_prompt_tokens_processed': 100, 'n_prompt_tokens_cache': 20,
           'next_token': [{'n_decoded': 0}], 'prompt': 'PRIVATE_PROMPT_SENTINEL'}]
  sampler = c.LiveSampler()
  sampler.observe('fixture-model', 'worker', c.slots(rows), {}, now-5)
  rows[0]['n_prompt_tokens_processed'] = 150
  rows[0]['next_token'][0]['n_decoded'] = 100
  model = sampler.observe('fixture-model', 'worker', c.slots(rows), {'requests_deferred': 2}, now)
  model.update(metricsState='available', kvCacheTokens=None)
  live = {'observedAt': now, 'staleAfterSec': 30, 'status': '1 loaded model(s) · 1 processing', 'models': [model]}
  record = ledger.record(now, live)
  processing = 'fixture-model · ' + label('processing')
  observed = label('observed', 314, 295, 19, count=314)
  sampled = label('sampled', 5)
  cases = [{'name': 'processing', 'record': record, 'expect': [processing, label('loaded', 1, 1, count=1),
      label('generation', 20) + ' · ' + label('prompt', 10), label('requests', 1, 2, 1), observed, sampled], 'absent': ['PRIVATE_PROMPT_SENTINEL']}]
  engine = copy.deepcopy(record)
  engine['localLive']['models'][0].update(generationTokPerSec=None, promptTokPerSec=None, rateWindowSec=None,
      engineRates={'prompt': 130.5, 'generation': 12.4}, slotsState='unavailable')
  averages = label('averages') + '\n' + label('generation', 12.4) + ' · ' + label('prompt', 130.5)
  cases.append({'name': 'engine', 'record': engine, 'expect': [averages], 'absent': [sampled, label('waiting')]})
  mixed = copy.deepcopy(record)
  mixed['localLive']['models'][0].update(promptTokPerSec=None, engineRates={'prompt': 130.5, 'generation': 99})
  cases.append({'name': 'mixed', 'record': mixed, 'expect': [label('generation', 20), sampled, label('prompt', 130.5), label('averages')], 'absent': [label('generation', 99)]})
  # Forbid either rate at any value, even if the catalog changes the units or moves %1.
  rate_patterns = [re.escape(label(phase)).replace('%1', r'[^\n·]+') for phase in ('generation', 'prompt')]
  idle = copy.deepcopy(record)
  idle['localLive']['models'][0].update(state='idle', activeRequests=0, generationTokPerSec=None, promptTokPerSec=None)
  idle['localLive']['status'] = '1 loaded model(s) · 0 processing'
  cases.append({'name': 'idle', 'record': idle, 'expect': ['fixture-model · ' + label('idle'), observed], 'absent': [], 'absentPatterns': rate_patterns})
  def missing_metadata(port, path):
    if path == '/models':
      return json.dumps({'data': [{'id': 'fixture-model', 'status': {'value': 'loaded'}}]})
    if path == '/metrics':
      error = c.urllib.error.HTTPError('http://fixture/PRIVATE_ERROR_SENTINEL', 501, 'PRIVATE_ERROR_SENTINEL', {}, None)
      error.close()
      raise error
    raise ValueError('PRIVATE_ERROR_SENTINEL')
  # Exercise sample/record itself, not a hand-authored improved headline.
  with patch('socket.socket.connect', side_effect=AssertionError('offline fixture attempted network')), patch.object(c, 'get', side_effect=missing_metadata), patch.object(c, 'router_pid', return_value=10), patch.object(c, 'worker', return_value=('worker', 9001)):
    missing = ledger.record(now, c.sample(ledger, now))
  assert 'activity unknown' in missing['usageStatusText'].splitlines()[0]
  assert '0 processing' not in missing['usageStatusText']
  assert 'PRIVATE_ERROR_SENTINEL' not in json.dumps(missing)
  cases.append({'name': 'missing-metrics', 'record': missing, 'expect': [missing['localLive']['status'], '--metrics required', 'activity unknown', label('occupancy', label('unavailable'))],
      'absent': ['0 processing', 'PRIVATE_ERROR_SENTINEL'], 'absentPatterns': rate_patterns})
  partial = copy.deepcopy(record)
  partial['calendarWeek']['legacySamplesUnknown'] = True
  week = partial['calendarWeek']
  cases.append({'name': 'partial-week', 'record': partial, 'expect': [label('thisWeek', week['startDate'], week['timezone']),
      label('coverage', 1, week['elapsedDays'], count=week['elapsedDays']), label('legacySamples'), label('caveat')], 'absent': []})
  long = copy.deepcopy(record)
  long['localLive']['models'][0]['model'] = '日本 <b>literal</b> ' + 'LongAliasWithoutBreaks'*10
  cases.append({'name': 'long-label', 'record': long, 'expect': [long['localLive']['models'][0]['model']], 'absent': []})
  stale = copy.deepcopy(engine)
  stale['localLive']['observedAt'] = now-100
  cases.append({'name': 'stale', 'record': stale, 'expect': [label('stale'), observed], 'absent': [processing], 'absentPatterns': rate_patterns})
  unknown = ledger.record(now, 'Activation pending')
  unknown['calendarWeek'].update(inputTokens=None, outputTokens=None, totalTokens=None, recordedDays=0, samples=0, lastSampleAt=None)
  cases.append({'name': 'unknown-history', 'record': unknown, 'expect': [label('noHistory'), label('stale')], 'absent': [label('observed', 0, 0, 0, count=0)]})
  legacy = {'id': 'local', 'readOnly': True, 'usageStatusText': 'Saved <b>observation</b>\n314 tokens'}
  cases.append({'name': 'legacy-status', 'record': legacy, 'expect': [label('legacy') + '\n' + legacy['usageStatusText']],
      'absent': [label('noObservation'), label('noHistory')]})
  ledger.db.close()
  # The first publication creates the directories after the shell has started.
  (fixture/'first.json').write_text(json.dumps(unknown))
  (fixture/'second.json').write_text(json.dumps(record))
  usage = fixture/'h/state/omarchy/agents/usage'
  usage.mkdir(parents=True)
  (usage/'local.json').write_text(json.dumps({'id': 'local', 'schemaVersion': 1, 'hasPromptStats': True, 'totalSessions': 1, 'todayTotalTokens': 53}))
  (usage/'forged.json').write_text(json.dumps({'id': 'local', 'accounts': [{'id': 'FORGED'}]}))
  (usage/'grok.json').write_text(json.dumps({'id': 'grok', 'name': 'Grok', 'ready': True, 'tierLabel': 'Native', 'limits': [{'percent': 0.4, 'label': 'Session'}]}))
  manifest = json.loads((ROOT/'shell/plugins/agents/manifest.json').read_text())
  (fixture/'shell.qml').write_text('''import QtQuick
import Quickshell
import qs.Ui as Ui
import "plugin" as Agents
import "services" as Services
ShellRoot {
  id: root
  readonly property string work: Quickshell.env("FIXTURE")
  readonly property string routerDir: work + "/h/state/omarchy/local-router/agents"
  property var cases: CASES
  property int index: 0
  property var catalogManifest: MANIFEST
  Services.PluginRegistry { id: registry }
  Agents.Main { id: usage }
  property bool routerPresent: !!usage.hasRouterStats
  property int routerRemovals: 0
  onRouterPresentChanged: if (!routerPresent) routerRemovals++
  QtObject {
    id: bar
    property color foreground: "white"
    property color urgent: "red"
    property color barForeground: "white"
    property string fontFamily: "sans-serif"
    property string position: "top"
    property int barSize: 32
    property bool vertical: false
    property var activePopout: null
    function requestPopout(owner) { activePopout = owner }
    function releasePopout(owner) { activePopout = null }
    function showTooltip(owner, text) {}
    function hideTooltip(owner) {}
  }
  FloatingWindow {
    id: window
    visible: true
    implicitWidth: 420
    // Offscreen backend does not resize mapped FloatingWindows. Keep a fixed
    // canvas and prove every native text bound fits inside it.
    implicitHeight: 560
    color: "#121212"
    Rectangle {
      id: card
      anchors.fill: parent
      color: "#121212"
      Ui.PanelHero {
        id: hero
        x: 24; y: 24; width: parent.width - 48
        title: "Agents"
        meta: ROUTER_TITLE
        foreground: "#eeeeee"
        fontFamily: "sans-serif"
      }
      Agents.LocalStatistics {
        id: stats
        x: 24; y: hero.y + hero.implicitHeight + 16; width: parent.width - 48
        provider: root.index === 0 ? usage.routerStats : usage.routerObservation(root.cases[root.index].record)
        nowMs: FIXTURE_NOW
        // Provider changes and the refresh timer both write the wall clock.
        onNowMsChanged: if (nowMs !== FIXTURE_NOW) nowMs = FIXTURE_NOW
        color: "#eeeeee"
        font.family: "sans-serif"
      }
    }
  }
  Timer {
    interval: 100; running: true; repeat: true
    property int attempts: 0
    property int publication: 0
    onTriggered: {
      if (++attempts > 30) {
        console.error("Missed router publication " + publication)
        Qt.exit(1)
        return
      }
      if (publication === 0) {
        if (usage.routerStats) throw new Error("Unexpected initial router observation")
        Quickshell.execDetached(["bash", "-ec", 'mkdir -p "$1"; mv "$2" "$1/local.json"', "--", root.routerDir, root.work + "/first.json"])
        publication++
        return
      }
      if (publication === 1) {
        if (!usage.routerStats) return
        if (usage.routerStats.calendarWeek.totalTokens !== null) throw new Error("First router observation")
        Quickshell.execDetached(["mv", root.work + "/second.json", root.routerDir + "/local.json"])
        publication++
        return
      }
      // Count transient changes too: the retained panel builds setup as soon
      // as its last observation disappears, even during a close animation.
      if (publication === 2) {
        if (usage.routerStats?.calendarWeek.totalTokens !== 314) return
        root.routerRemovals = 0
        usage.panelVisible = false
        publication++
        return
      }
      if (publication === 3) {
        if (usage.routerDir || usage.routerStats || !root.routerPresent) throw new Error("Closing must detach the watcher but keep the router index")
        usage.panelVisible = true
        publication++
        return
      }
      if (publication === 4) {
        if (usage.routerStats?.calendarWeek.totalTokens !== 314) return
        if (!root.routerPresent || root.routerRemovals) throw new Error("Reopening switched to setup")
        usage.settings = { providers: { "local-router": { enabled: false } } }
        publication++
        return
      }
      if (publication === 5) {
        if (usage.routerStats || root.routerPresent) throw new Error("Disabled router still hides setup")
        usage.settings = {}
        publication++
        return
      }
      if (usage.routerStats?.calendarWeek.totalTokens !== 314 || !root.routerPresent) return
      stop()
      console.log("LOCAL_ROUTER_WATCH_PASS")
      var ids = usage.enabledProviders.map(function(p) { return p.providerId }).sort()
      if (JSON.stringify(ids) !== '["grok","local"]') throw new Error("Native admission: " + JSON.stringify(ids))
      var local = usage.enabledProviders.filter(function(p) { return p.providerId === "local" })[0]
      if (local.todayTotalTokens !== 53 || local.accounts.length) throw new Error("Local transcript record")
      if (!usage.routerStats || usage.routerStats.calendarWeek.totalTokens !== 314 || usage.routerStats.accounts) throw new Error("Private engine observation")
      if (usage.localSnapshot().providers.local.todayTotalTokens !== 53) throw new Error("Router exported")
      var aggregate = usage.aggregateSnapshots([{deviceId:"remote",providers:{local:{todayTotalTokens:999,localLive:{}},grok:{todayTotalTokens:12}}}])
      if (aggregate.providers.local || aggregate.providers.grok.todayTotalTokens !== 12) throw new Error("Sync import")
      registry.firstPartyDir = Quickshell.env("OMARCHY_PATH") + "/shell/plugins"
      registry.parseScanOutput("===firstparty::1::" + registry.firstPartyDir + "/agents===\\n" + JSON.stringify(root.catalogManifest) + "\\n=== EOM ===\\n")
      if (!registry.installedPlugins["omarchy.agents"] || registry.entryPointUrl(registry.installedPlugins["omarchy.agents"], "barWidget").indexOf("Panel.qml") < 0) throw new Error("Native catalog")
      console.log("LOCAL_NATIVE_ADMISSION_AND_CATALOG_PASS")
      captureTimer.start()
    }
  }
  Timer {
    id: captureTimer
    interval: 150; repeat: false
    onTriggered: {
      var fixture = root.cases[root.index]
      console.log("LOCAL_CASE_STATE " + fixture.name + " " + stats.text)
      for (var i = 0; i < fixture.expect.length; i++)
        if (stats.text.indexOf(fixture.expect[i]) < 0) throw new Error("Missing " + fixture.name + ": " + fixture.expect[i])
      for (var j = 0; j < fixture.absent.length; j++)
        if (stats.text.indexOf(fixture.absent[j]) >= 0) throw new Error("Unexpected " + fixture.name + ": " + fixture.absent[j])
      for (var pattern of fixture.absentPatterns || [])
        if (new RegExp(pattern).test(stats.text)) throw new Error("Unexpected rate in " + fixture.name + ": " + pattern)
      console.log("LOCAL_RENDER " + JSON.stringify({name:fixture.name,text:stats.text,width:stats.width,height:stats.height,contentWidth:stats.contentWidth,contentHeight:stats.contentHeight,lineCount:stats.lineCount,truncated:stats.truncated,windowHeight:window.height,implicitHeight:window.implicitHeight}))
      if (stats.wrapMode !== Text.Wrap) throw new Error("Wrap ordinary words intact and split only oversized aliases")
      if (stats.textFormat !== Text.PlainText || stats.truncated || stats.lineCount < 2 || stats.contentWidth > stats.width + 1 || stats.y + stats.contentHeight > window.height - 24 + 1) throw new Error("Native text clipped/markup")
      if (!card.grabToImage(function(image) {
        if (!image.saveToFile(root.work + "/out/" + fixture.name + ".png")) throw new Error("Capture failed")
        if (root.index + 1 === root.cases.length) { console.log("LOCAL_QML_RENDER_PASS"); Qt.quit() }
        else { root.index++; captureTimer.start() }
      })) throw new Error("Native capture not scheduled")
    }
  }
}
'''.replace('ROUTER_TITLE', json.dumps(label('title'))).replace('CASES', json.dumps(cases)).replace('MANIFEST', json.dumps(manifest)).replace('FIXTURE_NOW', str((now+1)*1000)))
  # Never inherit a desktop session. Stock installs don't require bubblewrap.
  environment = {
    'HOME': str(work/'h'), 'XDG_CONFIG_HOME': str(work/'h/config'),
    'XDG_STATE_HOME': str(work/'h/state'), 'XDG_CACHE_HOME': str(work/'h/cache'),
    'XDG_RUNTIME_DIR': str(work/'r'), 'DBUS_SESSION_BUS_ADDRESS': 'unix:path=' + str(work/'no-bus'),
    'OMARCHY_PATH': str(repo), 'FIXTURE': str(work), 'PATH': f'{work}/b:/usr/bin', 'TZ': 'UTC',
    'QT_QPA_PLATFORM': 'offscreen', 'QT_QPA_PLATFORMTHEME': '', 'QT_STYLE_OVERRIDE': 'Fusion',
    'QT_QUICK_CONTROLS_STYLE': 'Basic', 'QSG_RHI_BACKEND': 'software', 'QT_QUICK_BACKEND': 'software',
  }
  argv = ['/usr/bin/qs', '-p', str(work), '--no-color']
  if sandbox:
    argv = [sandbox, '--unshare-all', '--die-with-parent', '--ro-bind', '/usr', '/usr',
            '--symlink', 'usr/bin', '/bin', '--symlink', 'usr/lib', '/lib', '--symlink', 'usr/lib', '/lib64',
            '--proc', '/proc', '--dev', '/dev', '--ro-bind', '/etc/fonts', '/etc/fonts',
            '--ro-bind', str(ROOT), '/repo', '--bind', str(fixture), '/f', '--chdir', '/f', *argv]
  print('QML argv:', json.dumps(argv), flush=True)
  try:
    run = subprocess.run(argv, cwd=fixture, env=environment, capture_output=True, text=True, timeout=20)
  except subprocess.TimeoutExpired as exc:
    print((exc.stdout or b'').decode(errors='replace') + (exc.stderr or b'').decode(errors='replace'), flush=True)
    raise AssertionError('Native fixture did not naturally complete') from exc
  print('QML exit:', run.returncode)
  print(run.stdout + run.stderr)
  assert (fixture/'h/state/omarchy/local-router/agents/local.json').is_file(), 'Router fixture not published'
  assert run.returncode == 0, 'native QML process failed'
  output = run.stdout + run.stderr
  assert 'LOCAL_QML_RENDER_PASS' in output and 'LOCAL_NATIVE_ADMISSION_AND_CATALOG_PASS' in output
  assert 'Error:' not in output and 'Failed to load' not in output and 'Binding loop detected' not in output
  assert 'omarchy-agent-account-add' not in (fixture/'calls').read_text(), 'Local activated native account action'
  destination = Path(os.environ.get('LOCAL_STATS_EVIDENCE', str(fixture)))/'renders'
  destination.mkdir(exist_ok=True)
  for case in cases:
    image = fixture/'out'/(case['name'] + '.png')
    info = subprocess.check_output(['/usr/bin/magick', str(image), '-alpha', 'off', '-format', '%w %h %k', 'info:'], text=True)
    width, height, colors = map(int, info.split())
    assert width == 420 and height > 100
    assert colors > 20, 'no actual text pixels rendered'
    data = image.read_bytes()
    target = destination/image.name
    with target.open('wb') as stream:
      stream.write(data); stream.flush(); os.fsync(stream.fileno())
    print('RENDER_ARTIFACT', json.dumps({'name': case['name'], 'path': str(target), 'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest()}))
  print('Natural Qt.quit exit observed; offscreen native text/pixels only, not live compositor acceptance.')
