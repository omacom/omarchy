#!/usr/bin/env python3
"""Exercise real Service/IPCRequest completions with a private controlled helper.

The copied Service has one observation-only alias added. Its completion handler
and all IPCRequest process/watchdog code remain production code. No app, bus,
router, transport controls, display or credentials are used by this fixture.
"""
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[3]
with tempfile.TemporaryDirectory(prefix='s-gen-') as td:
    fixture = Path(td)
    plugin = fixture/'plugin'
    plugin.mkdir()
    (fixture/'Commons').symlink_to(ROOT/'shell/Commons', target_is_directory=True)
    runtime = fixture/'runtime'
    runtime.mkdir(mode=0o700)
    source = (ROOT/'shell/plugins/supersonic/Service.qml').read_text()
    anchor = '  id: root\n'
    assert source.count(anchor) == 1
    observed = source.replace(anchor, anchor + '  property alias fixtureTimingRequest: timingRequest\n', 1)
    (plugin/'Service.qml').write_text(observed)
    shutil.copyfile(ROOT/'shell/plugins/supersonic/IPCRequest.qml', plugin/'IPCRequest.qml')
    calls = fixture/'timing-calls.jsonl'
    helper = fixture/'helper.py'
    helper.write_text('''import json,sys
from pathlib import Path
calls = Path(''' + repr(str(calls)) + ''')
value = json.loads(sys.stdin.read())
assert value == {'op':'timing', 'id':'A'}, value
index = len(calls.read_text().splitlines()) + 1 if calls.exists() else 1
assert index <= 4
with calls.open('a') as log:
    log.write(json.dumps(value) + '\\n')
print(json.dumps({'state':'ready', 'id':'A', 'elapsed':11*index, 'duration':100, 'playing':True}))
''')
    (fixture/'shell.qml').write_text('''import QtQuick
import Quickshell
import "plugin" as Music
ShellRoot {
  id: root
  property int step: 0
  property bool failed: false
  Music.Service { id: service; helperPath: ''' + json.dumps(str(helper)) + ''' }
  function status(id, title) {
    service.acceptStatus({state:"ready",track:{id:id,title:title,type:1}})
  }
  function fail(message) {
    failed = true
    console.error("SUPERSONIC_TIMING_GENERATION_FAIL " + message)
    Qt.quit()
  }
  function emptyTiming() {
    return service.elapsed === null && service.duration === null && service.playing === null
  }
  function completed(value) {
    if (failed) return
    if (value.state !== "ready" || value.elapsed !== 11 * (step + 1)) {
      fail("unexpected actual helper completion at step " + step)
      return
    }
    if (step === 0) {
      if (!emptyTiming()) { fail("stale A-B-A reply restored timing/state"); return }
      console.log("SUPERSONIC_TIMING_ABA_PASS")
      step = 1
      service.refreshTiming()
      status("A", "same ID, refreshed metadata")
    } else if (step === 1) {
      if (service.elapsed !== 22 || service.duration !== 100 || service.playing !== true) {
        fail("same-ID metadata refresh invalidated a current request"); return
      }
      console.log("SUPERSONIC_TIMING_SAME_ID_PASS")
      step = 2
      service.refreshTiming()
      service.acceptStatus({state:"absent"})
      status("A", "reappeared A")
    } else if (step === 2) {
      if (!emptyTiming()) { fail("reply from before absence restored timing/state"); return }
      console.log("SUPERSONIC_TIMING_REAPPEAR_PASS")
      step = 3
      service.refreshTiming()
      status("A", "current A metadata")
    } else if (step === 3) {
      if (service.elapsed !== 44 || service.duration !== 100 || service.playing !== true) {
        fail("fresh current-generation reply was rejected"); return
      }
      console.log("SUPERSONIC_TIMING_FRESH_PASS")
      Qt.quit()
    }
  }
  Component.onCompleted: {
    service.fixtureTimingRequest.completed.connect(function(value) {
      // Observe after the production onCompleted handler, not instead of it.
      Qt.callLater(function() { root.completed(value) })
    })
    status("A", "original A")
    service.refreshTiming()
    status("B", "intervening B")
    status("A", "returned A")
  }
}
''')
    env = dict(os.environ)
    for key in ('DISPLAY', 'WAYLAND_DISPLAY', 'HYPRLAND_INSTANCE_SIGNATURE',
                'QS_CONFIG_PATH', 'QS_CONFIG_NAME', 'QS_MANIFEST'):
        env.pop(key, None)
    env.update(HOME=str(fixture), OMARCHY_PATH=str(ROOT), XDG_RUNTIME_DIR=str(runtime),
               XDG_CONFIG_HOME=str(fixture/'config'), XDG_CACHE_HOME=str(fixture/'cache'),
               XDG_STATE_HOME=str(fixture/'state'), QT_QPA_PLATFORM='offscreen',
               QT_QUICK_BACKEND='software', QSG_RHI_BACKEND='software',
               QT_QPA_PLATFORMTHEME='', QT_STYLE_OVERRIDE='Fusion',
               QT_QUICK_CONTROLS_STYLE='Basic',
               DBUS_SESSION_BUS_ADDRESS='unix:path=' + str(fixture/'no-session-bus'),
               DBUS_SYSTEM_BUS_ADDRESS='unix:path=' + str(fixture/'no-system-bus'))
    run = subprocess.run(['/usr/bin/qs', '-p', str(fixture), '--no-color'], env=env,
                         text=True, capture_output=True, timeout=8)
    output = run.stdout + run.stderr
    print(output, end='')
    assert run.returncode == 0, run.returncode
    assert 'SUPERSONIC_TIMING_GENERATION_FAIL' not in output, 'production completion guard failed'
    for marker in ('SUPERSONIC_TIMING_ABA_PASS', 'SUPERSONIC_TIMING_SAME_ID_PASS',
                   'SUPERSONIC_TIMING_REAPPEAR_PASS', 'SUPERSONIC_TIMING_FRESH_PASS'):
        assert marker in output, 'missing completed scenario: ' + marker
    assert 'Failed to load' not in output and 'Error:' not in output
    requests = [json.loads(line) for line in calls.read_text().splitlines()]
    assert requests == [{'op':'timing', 'id':'A'}] * 4, requests
print('Actual helper completions and natural Qt.quit observed; offline fixture only, not live acceptance.')
