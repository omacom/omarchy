#!/usr/bin/env python3
"""Check observed Supersonic glyph states in real, isolated QML."""
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[3]
with tempfile.TemporaryDirectory(prefix='s-icon-') as directory:
    fixture = Path(directory)
    runtime = fixture/'runtime'
    runtime.mkdir(mode=0o700)
    shutil.copytree(ROOT/'shell/plugins/supersonic', fixture/'plugin')
    for name in ('Ui', 'Commons'):
        (fixture/name).symlink_to(ROOT/'shell'/name, target_is_directory=True)
    (fixture/'shell.qml').write_text('''import QtQuick
import Quickshell
import "plugin" as Music
ShellRoot {
  id: root
  function hasPlainGlyph(item, expected) {
    if (item.text === expected && item.textFormat === Text.PlainText) return true
    var children = item.children || []
    for (var i = 0; i < children.length; i++) {
      if (hasPlainGlyph(children[i], expected)) return true
    }
    return false
  }
  QtObject {
    id: fixtureBar
    property var shell: fixtureBar
    function firstPartyServiceFor(id) { return id === "omarchy.supersonic" ? service : null }
    property bool vertical: false
    property int barSize: 32
    property string position: "top"
    property color barForeground: "white"
    property color foreground: "white"
    property string fontFamily: "sans-serif"
    function showTooltip(owner, text) {}
    function hideTooltip(owner) {}
  }
  Music.Service { id: service; active: false }
  FloatingWindow {
    visible: true
    implicitWidth: 1600
    implicitHeight: 80
    Music.BarWidget { id: widget; bar: fixtureBar }
  }
  Component.onCompleted: {
    try {
      widget.music.acceptStatus({state:"ready",track:{id:"icon",title:"State",type:1}})
      widget.music.acceptTiming({state:"ready",id:"icon",elapsed:1,duration:120,playing:true}, "icon", widget.music.timingGeneration)
      if (!root.hasPlainGlyph(widget, "󰐊")) throw new Error("playing state must show play glyph")
      if (root.hasPlainGlyph(widget, "󰏤")) throw new Error("playing state still shows paused glyph")
      widget.music.acceptTiming({state:"ready",id:"icon",elapsed:1,duration:120,playing:false}, "icon", widget.music.timingGeneration)
      if (!root.hasPlainGlyph(widget, "󰏤")) throw new Error("paused state must show pause glyph")
      if (root.hasPlainGlyph(widget, "󰐊")) throw new Error("paused state still shows playing glyph")
      widget.music.acceptTiming({state:"timing-unknown",id:"icon"}, "icon", widget.music.timingGeneration)
      if (!root.hasPlainGlyph(widget, "󰐎")) throw new Error("unknown playback state must stay neutral")
      widget.music.acceptStatus({state:"ready",track:{id:"new",title:"New",type:1}})
      widget.music.acceptTiming({state:"ready",id:"icon",elapsed:1,duration:120,playing:true}, "icon", widget.music.timingGeneration)
      if (!root.hasPlainGlyph(widget, "󰐎")) throw new Error("stale track must not alter glyph state")
      console.log("SUPERSONIC_ICON_PASS")
    } catch (error) {
      console.error("SUPERSONIC_ICON_FAIL: " + error.message)
    }
    Qt.callLater(function() { Qt.quit() })
  }
}
''')
    env = os.environ.copy()
    for key in ('DISPLAY', 'WAYLAND_DISPLAY', 'HYPRLAND_INSTANCE_SIGNATURE', 'DBUS_SESSION_BUS_ADDRESS', 'QS_CONFIG_PATH', 'QS_CONFIG_NAME', 'QS_MANIFEST'):
        env.pop(key, None)
    env.update(HOME=str(fixture), OMARCHY_PATH=str(ROOT), XDG_CONFIG_HOME=str(fixture/'config'), XDG_RUNTIME_DIR=str(runtime), XDG_CACHE_HOME=str(fixture/'cache'), XDG_STATE_HOME=str(fixture/'state'), QT_QPA_PLATFORM='offscreen', QT_QPA_PLATFORMTHEME='', QT_STYLE_OVERRIDE='Fusion', QT_QUICK_CONTROLS_STYLE='Basic', DBUS_SESSION_BUS_ADDRESS='unix:path='+str(fixture/'no-session-bus'))
    try:
        run = subprocess.run(['qs', '-p', str(fixture), '--no-color'], env=env, text=True, capture_output=True, timeout=15)
        output = run.stdout + run.stderr
        assert run.returncode == 0, (run.returncode, output)
    except subprocess.TimeoutExpired as error:
        output = (error.stdout or b'').decode() + (error.stderr or b'').decode()
        raise AssertionError('State-glyph fixture exceeded its deadline: ' + output) from error
    print(output)
    assert 'SUPERSONIC_ICON_PASS' in output, 'glyph must represent observed playing/paused state, not the next toggle action'
    assert 'SUPERSONIC_ICON_FAIL' not in output
    assert 'Failed to load' not in output and 'Error:' not in output and 'Binding loop detected' not in output
print('Native QML state-glyph fixture passed; live desktop not modified.')
