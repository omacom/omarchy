#!/usr/bin/env python3
"""Native headless Quickshell + real helper/UNIX fixture, never live acceptance."""
import base64
import json
import os
from pathlib import Path
import shutil
import socketserver
import subprocess
import tempfile
import threading
import time
from http.server import BaseHTTPRequestHandler
from urllib.parse import urlsplit, parse_qs

ROOT = Path(__file__).resolve().parents[3]
with tempfile.TemporaryDirectory(prefix='s-qml-') as td:
    fixture = Path(td)
    runtime = fixture/'runtime'
    runtime.mkdir(mode=0o700)
    shutil.copytree(ROOT/'shell/plugins/supersonic', fixture/'plugin')
    # Accelerate only the retry timers. The real IPC-only status poll must not
    # get a chance to rescue either lookup if its callback is missing.
    service = fixture/'plugin/Service.qml'
    service.write_text(service.read_text().replace('  id: root\n', '''  id: root
  property alias yearRetry: retryYear
  property alias albumRetry: retryAlbum
  readonly property bool lookupPending: yearRequest.busy || albumRequest.busy || retryYear.running || retryAlbum.running
''', 1))
    for name in ('Ui', 'Commons'):
        (fixture/name).symlink_to((ROOT/'shell')/name, target_is_directory=True)
    # Exercise the host's scoped lookup, not a second copy of the trusted bar.
    for name in ('PluginShellApi.qml', 'PluginFirstPartyServiceApi.qml'):
        shutil.copyfile(ROOT/'shell/services'/name, fixture/name)
    host = (ROOT/'shell/shell.qml').read_text()
    def host_function(name):
        start = host.index('  function ' + name + '(')
        return host[start:host.index('\n  }', start) + 4]
    functions = ('createScopedPluginShell', 'pluginFirstPartyServiceFor', 'pluginShellCapabilityProfile',
                 'manifestHasKind', 'pluginHasBarCapabilities', 'firstPartyServiceFor')
    (fixture/'bin').mkdir()
    (fixture/'bin/hyprctl').write_text('#!/bin/sh\nprintf \'int: 0\\n\'\n')
    (fixture/'bin/hyprctl').chmod(0o755)
    # Count even the status helpers that return before reaching the socket.
    (fixture/'bin/python3').write_text('''#!/bin/sh
if [ ! -S "$XDG_RUNTIME_DIR/supersonic.sock" ]; then echo probe >> "$HOME/absent"; fi
exec /usr/bin/python3 "$@"
''')
    (fixture/'bin/python3').chmod(0o755)
    timing_snapshot = {'type':'a{sv}', 'data':[{
        'Metadata': {'type':'a{sv}', 'data':{
            'mpris:trackid': {'type':'o','data':'/Supersonic/Track/' + base64.b32encode(b'fixture').decode().replace('=', '0')},
            'mpris:length': {'type':'x','data':217000000}}},
        'Position': {'type':'x','data':61800000},
        'PlaybackStatus': {'type':'s','data':'Playing'}}]}
    timing_calls = fixture/'timing-calls'
    (fixture/'bin/busctl').write_text('#!/usr/bin/env python3\nwith open(' + repr(str(timing_calls)) + ', "a") as f: f.write("timing\\n")\nprint(' + repr(json.dumps(timing_snapshot)) + ')\n')
    (fixture/'bin/busctl').chmod(0o755)
    calls = []
    current_track = fixture/'current-track.json'
    current_track.write_text(json.dumps({
        'Type': 0, 'ID': 'fixture', 'Name': 'Fixture song', 'Artists': ['日本 Artist'],
        'Album': 'Album', 'AlbumID': 'album', 'TrackNumber': 3,
    }))
    # Supersonic v0.22.1 writeErr sends HTTP 500 with an error string, not
    # the provider's HTTP status. A direct socket refusal is a separate case.
    search_errors = {
        'Denied song': (500, 'library access denied'),
        'Denied album': (500, 'library access denied'),
        'Forbidden': (403, 'library access denied'),
        'Unavailable': (503, 'library unavailable'),
    }
    class Handler(BaseHTTPRequestHandler):
        def log_message(self, format, *args): pass
        def do_GET(self):
            parsed = urlsplit(self.path)
            params = parse_qs(parsed.query)
            calls.append((parsed.path, params))
            q = params.get('s', [''])[0]
            if q in search_errors:
                status, error = search_errors[q]
                self.send_response(status)
                self.end_headers()
                try:
                    self.wfile.write(json.dumps({'data': None, 'error': error}).encode())
                except BrokenPipeError:
                    # The helper rejects a direct 403 on headers alone.
                    if status != 403:
                        raise
                return
            # Both library searches miss their first deadline. Playback stays on
            # the same song, so changing tracks can't rescue a cached failure.
            if parsed.path.startswith('/transport/search-') and calls.count((parsed.path, params)) == 1:
                time.sleep(2.5)
                return
            data = None
            if parsed.path == '/current_track':
                data = json.loads(current_track.read_text())
            elif parsed.path == '/transport/search-track':
                data = [{'ID': 'fixture' if q == 'Fixture song' else q, 'Title': 'Fixture song', 'ArtistNames':['日本 Artist'], 'Album':'Album', 'Year':2001}]
            elif parsed.path == '/transport/search-album':
                data = [{'ID':'album', 'Name':'Album', 'TrackCount':12}]
            self.send_response(200); self.end_headers()
            try: self.wfile.write(json.dumps({'data': data, 'error':''}).encode())
            except BrokenPipeError: pass
    class Server(socketserver.ThreadingUnixStreamServer):
        daemon_threads = True
    server = Server(str(runtime/'parked'), Handler)
    thread = threading.Thread(target=server.serve_forever, daemon=True)
    thread.start()
    catalog = json.loads((ROOT/'default/i18n/en/shell.json').read_text())
    labels = {key: value for key, value in catalog.items() if key.startswith('media.supersonic')}
    for code in ('en', 'bn', 'fa'):
        (fixture/('language.' + code)).write_text(code)
    (fixture/'shell.qml').write_text('''import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons as Commons
import "plugin" as Music
ShellRoot {
  id: root
  property int step: 0
  function containsPlainLabel(item, expected) {
    if (item.text === expected && item.textFormat === Text.PlainText) return true
    var children = item.children || []
    for (var i = 0; i < children.length; i++) {
      if (containsPlainLabel(children[i], expected)) return true
    }
    return false
  }
  QtObject {
    id: fixtureBar
    property var shell: fixtureBar
    property var backend: service
    function firstPartyServiceFor(id) { return id === "omarchy.supersonic" ? backend : null }
    property bool vertical: false
    property int barSize: 32
    property string position: "top"
    property color barForeground: "white"
    property color foreground: "white"
    property string fontFamily: "sans-serif"
    function showTooltip(owner, text) {}
    function hideTooltip(owner) {}
  }
  QtObject {
    id: shell
    property var pluginRegistry: shell
    property var installedPlugins: ({replacement: {id: "replacement", kinds: ["bar"]}})
    property var _pluginShellApis: ({})
    property var _pluginShellApiDescriptors: ({})
    property var _pluginFirstPartyServiceApis: ({})
    property bool sessionLocked: false
    property Component shellComponent: Component { id: pluginShellApiComponent; PluginShellApi {} }
    property Component serviceComponent: Component { id: pluginFirstPartyServiceApiComponent; PluginFirstPartyServiceApi {} }
    function resolveEnabledId(id) { return id }
    function serviceFor(id) { return fixtureBar.firstPartyServiceFor(id) }
    function pluginBarStateFor() { return null }
    function publicBarConfig() { return {} }
    function publicConfigFor() { return {} }
    HOST_FUNCTIONS
  }
  QtObject {
    id: replacementBar
    property var shell: null
    property bool vertical: false
    property int barSize: 32
    property string position: "top"
    property color barForeground: "white"
    property string fontFamily: "sans-serif"
    function showTooltip(owner, text) {}
    function hideTooltip(owner) {}
  }
  FloatingWindow {
    visible: true
    implicitWidth: 1600
    implicitHeight: 80
    Music.BarWidget { id: widget; bar: fixtureBar }
    Music.BarWidget { id: peer; bar: replacementBar }
  }
  Music.Service { id: service; active: false }
  Music.Service {
    id: shared
    yearRetry.interval: 200
    albumRetry.interval: 200
  }
  // Publish track changes through the socket so the IPC-only poll sees the same song.
  FileView {
    id: currentTrack
    path: Quickshell.env("HOME") + "/current-track.json"
    atomicWrites: true
    property string expectedId: ""
    function play(track) {
      expectedId = track.ID
      setText(JSON.stringify(track))
    }
    onSaved: shared.scheduleRefresh()
  }
  Process {
    id: publish
    property string dir: Quickshell.env("XDG_RUNTIME_DIR")
    command: ["mv", dir + "/parked", dir + "/supersonic.sock"]
  }
  // Finish the initial probe before publishing the socket. Otherwise a
  // slow helper and the socket watch can both read the first track.
  Timer { interval: 3400; running: shared.state === "absent"; onTriggered: publish.running = true }
  Component.onCompleted: {
    const labels = EXPECTED_LABELS
    replacementBar.shell = shell.createScopedPluginShell(shell.installedPlugins.replacement, "replacement", false, true)
    if (!peer.music || peer.music === service || peer.music.helperPath !== undefined || peer.music.acceptStatus !== undefined) {
      console.error("Replacement bar needs a narrow Supersonic proxy")
      Qt.callLater(function() { Qt.quit() })
      return
    }
    if (widget.music !== service || service.consumers !== 2) {
      console.error("Two bar instances did not attach to the same service")
      Qt.callLater(function() { Qt.quit() })
      return
    }
    const plugins = shell.installedPlugins
    shell.installedPlugins = ({})
    if (peer.music || service.consumers !== 1) throw new Error("revoked bar kept its subscription")
    shell.installedPlugins = plugins
    if (!peer.music || service.consumers !== 2) throw new Error("replacement bar did not reattach")
    if (widget.visible || widget.implicitWidth !== 0 || widget.implicitHeight !== 0)
      throw new Error("closed/loading app still occupies the bar")
    widget.music.acceptStatus({state:"ready",track:{id:"presence",title:"Present",type:1}})
    if (!widget.visible || widget.implicitWidth <= 0) throw new Error("open app did not reappear: " + JSON.stringify({visible:widget.visible,width:widget.implicitWidth,height:widget.implicitHeight,state:widget.music.state}))
    widget.music.acceptStatus({state:"absent"})
    if (widget.visible || widget.implicitWidth !== 0 || widget.implicitHeight !== 0)
      throw new Error("closed app retained icon/space")
    fixtureBar.vertical = true
    if (widget.visible || widget.implicitWidth !== 0 || widget.implicitHeight !== 0)
      throw new Error("closed app still occupies vertical bar")
    fixtureBar.vertical = false
    widget.music.acceptStatus({state:"idle"})
    if (!widget.visible || widget.implicitWidth <= 0) throw new Error("running idle app lost transport widget")
    if (!root.containsPlainLabel(widget, labels["media.supersonicIdle"])) throw new Error("missing idle label")
    for (var unavailable of ["timeout", "unsafe-socket", "invalid-response", "helper-error", "loading"]) {
      widget.music.acceptStatus({state:unavailable})
      if (widget.visible || widget.implicitWidth !== 0) throw new Error("unavailable indicator still on bar")
    }
    widget.music.acceptStatus({state:"ready",track:{id:"presence",title:"Present",type:1}})
    if (!widget.visible) throw new Error("app restart did not restore widget")
    if (widget.librarySearch !== undefined || widget.popupOpen !== undefined || widget.open !== undefined)
      throw new Error("removed library popup is still reachable")
    if (service.setQuery !== undefined || service.select !== undefined || service.searchNow !== undefined)
      throw new Error("removed library service API remains")
    if (service.action("play") || service.action("search")) throw new Error("removed operations still dispatched")
    if (service.timingLabel === undefined || typeof service.acceptTiming !== "function")
      throw new Error("decoded exact-track timing feature missing")
    if (widget.maxLabelWidth < 700) throw new Error("music bar still unnecessarily narrow")
    service.acceptStatus({state:"ready", track:{id:"timing", title:"Timing", type:1}})
    service.acceptTiming({state:"ready",id:"timing",elapsed:61.8,duration:217,playing:false}, "timing", service.timingGeneration)
    const timingLabel = labels["media.supersonicArtistUnknown"] + ' | "Timing" | ' + labels["media.supersonicAlbumUnknown"] + ' [?/?] | ' + labels["media.supersonicYearUnknown"]
    if (service.metadataLabel !== timingLabel)
      throw new Error("song title not quoted")
    if (!root.containsPlainLabel(widget, timingLabel + " | [1:01/3:37]"))
      throw new Error("actual bar label missing quoted title/bracketed timing")
    console.log("SUPERSONIC_FORMAT_PASS")
    if (service.timingLabel !== "[1:01/3:37]" || service.playing !== false) throw new Error("MPRIS seconds/paused state")
    if (service.formatTime(null) !== "--:--" || service.formatTime(NaN) !== "--:--" || service.formatTime(-1) !== "--:--")
      throw new Error("unknown time fabricated")
    if (service.formatTime(3601) !== "1:00:01" || service.formatTime(0) !== "0:00") throw new Error("time formatting")
    service.acceptTiming({state:"ready",id:"timing",elapsed:500,duration:217,playing:true}, "timing", service.timingGeneration)
    if (service.elapsed !== 217) throw new Error("position not clamped to duration")
    service.acceptTiming({state:"timing-unknown",id:"timing"}, "timing", service.timingGeneration)
    if (service.timingLabel !== "[--:--/--:--]" || service.playing !== null) throw new Error("unknown timing retained")
    service.acceptStatus({state:"ready",track:{id:"other-track",title:"Other",type:1}})
    service.acceptTiming({state:"ready",id:"timing",elapsed:61,duration:217,playing:true}, "timing", service.timingGeneration)
    if (service.elapsed !== null) throw new Error("stale timing accepted")
    var metadata = {state:"ready", track:{id:"one", title:"日本 <b>literal</b>", artist:"Artist", album:"Album", type:1, year:null}}
    service.acceptStatus(metadata)
    if (service.track.title !== "日本 <b>literal</b>" || service.year !== null) throw new Error("metadata")
    const literalLabel = 'Artist | "日本 <b>literal</b>" | Album [?/?] | ' + labels["media.supersonicYearUnknown"]
    if (service.metadataLabel !== literalLabel
        || service.timingLabel !== "[--:--/--:--]")
      throw new Error("literal title or unknown timing changed")
    if (!root.containsPlainLabel(widget, literalLabel + " | [--:--/--:--]"))
      throw new Error("bar did not preserve literal Unicode title/unknown timing")
    service.acceptStatus({state:"ready", track:{id:"counted", albumId:"album-one", artist:"Artist 2", title:"Song", album:"Album", trackNumber:3, type:1}})
    service.acceptAlbum({state:"ready", id:"album-one", albumTracks:12})
    service.year = 2001
    const prefix = 'Artist 2 | "Song" | Album '
    if (service.metadataLabel !== prefix + '[3/12] | 2001') throw new Error("album count placement")
    if (!root.containsPlainLabel(widget, prefix + '[3/12] | 2001 | [--:--/--:--]')) throw new Error("visible album position")
    service.acceptTiming({state:"ready",id:"counted",elapsed:61.8,duration:3601,playing:false}, "counted", service.timingGeneration)
    // Switch languages without a track update. Digits in the artist name stay literal.
    const numbers = {bn: "[৩/১২] | ২০০১ | [১:০১/১:০০:০১]", fa: "[۳/۱۲] | ۲۰۰۱ | [۱:۰۱/۱:۰۰:۰۱]", en: "[3/12] | 2001 | [1:01/1:00:01]"}
    for (var code of ["bn", "fa", "en"]) {
      Commons.I18n.languageFile.path = Quickshell.env("HOME") + "/language." + code
      Commons.I18n.languageFile.reread()
      const expected = prefix + numbers[code]
      if (Commons.I18n.language !== code || !root.containsPlainLabel(widget, expected) || !root.containsPlainLabel(peer, expected)) {
        console.error("Wrong digits for " + code + ": " + service.metadataLabel + " | " + service.timingLabel)
        Qt.callLater(function() { Qt.quit() })
        return
      }
    }
    console.log("SUPERSONIC_LOCALIZED_NUMBERS_PASS")
    service.acceptStatus({state:"ready", track:{id:"next-song", albumId:"album-one", title:"Next", trackNumber:4, type:1}})
    if (service.albumPositionLabel !== "[4/12]") throw new Error("same-album count lost")
    service.acceptStatus({state:"ready", track:{id:"new-album-song", albumId:"album-two", title:"Other", trackNumber:1, type:1}})
    service.acceptAlbum({state:"ready", id:"album-one", albumTracks:12})
    if (service.albumPositionLabel !== "[1/?]") throw new Error("stale album count accepted")
    for (var badCount of [true, 0, -1, 1.5, "12", 1000001, null]) {
      service.acceptAlbum({state:"ready", id:"album-two", albumTracks:badCount})
      if (service.albumPositionLabel !== "[1/?]") throw new Error("invalid count accepted")
    }
    console.log("SUPERSONIC_ALBUM_POSITION_PASS")
    service.acceptStatus({state:"absent"})
    if (service.track !== null || service.canControl) throw new Error("absent metadata retained")
    fixtureBar.backend = shared
    if (service.consumers !== 0 || shared.consumers !== 2) throw new Error("service replacement leaked consumers")
    if (peer.music === shared || peer.music.action("search")) throw new Error("replacement bar has unrestricted access")
    console.log("SUPERSONIC_QML_DATA_PASS")
  }
  Timer {
    interval: 50; repeat: true; running: root.step < 6
    onTriggered: {
      if (root.step === 0 && shared.state === "ready" && shared.year === 2001 && shared.albumTracks === 12
          && shared.track.trackNumber === 3 && shared.playing === true && shared.elapsed >= 61.8 && shared.duration === 217) {
        if (!widget.music.action("playpause") || peer.music.action("next")) throw new Error("concurrent transport accepted")
        root.step = 1
      } else if (root.step === 1 && shared.actionState === "requested") {
        peer.music.action("next"); root.step = 2
      } else if (root.step === 2 && shared.actionState === "requested") {
        widget.music.action("previous"); root.step = 3
      } else if (root.step === 3 && shared.actionState === "requested") {
        console.log("SUPERSONIC_QML_FLOW_PASS")
        root.step = 4
      } else if (root.step === 4 && widget.visible && peer.visible && shared.track && shared.track.id === "fixture"
          && shared.elapsed >= 63 && shared.elapsed <= shared.duration) {
        const seconds = Math.floor(shared.elapsed)
        const label = shared.metadataLabel + " | [" + Math.floor(seconds / 60) + ":" + String(seconds % 60).padStart(2, "0") + "/3:37]"
        if (!root.containsPlainLabel(widget, label) || !root.containsPlainLabel(peer, label))
          throw new Error("the two widgets did not display the same updated time")
        console.log("SUPERSONIC_QML_REAPPEAR_PASS")
        const song = shared.track
        shared.acceptStatus({state:"ready", track:{id:"radio", type:1, title:"Radio"}})
        if (shared.year !== null) throw new Error("previous year retained on radio")
        shared.acceptStatus({state:"ready", track:song})
        root.step = 5
      } else if (root.step === 5 && shared.year === 2001 && shared.albumTracks === 12 && shared.elapsed !== null) {
        console.log("SUPERSONIC_SONG_RETURN_PASS")
        root.step = 6
        currentTrack.play({ID:"denied-song", Type:0, Name:"Denied song", AlbumID:"denied-album", Album:"Denied album"})
      }
    }
  }
  // Wait for both searches to settle, then watch for unexpected retries.
  Timer {
    interval: 3 * Math.max(shared.yearRetry.interval, shared.albumRetry.interval)
    running: currentTrack.expectedId !== "" && shared.track?.id === currentTrack.expectedId
        && !shared.lookupPending
    onTriggered: {
      if (shared.year !== null || shared.albumTracks !== null) throw new Error("failed search retained metadata")
      if (root.step === 6) {
        root.step = 7
        currentTrack.play({ID:"forbidden", Type:0, Name:"Forbidden", AlbumID:"unavailable", Album:"Unavailable"})
      } else Qt.quit()
    }
  }
}
'''.replace('EXPECTED_LABELS', json.dumps(labels)).replace('HOST_FUNCTIONS', '\n'.join(map(host_function, functions))))
    env = os.environ.copy()
    env['OMARCHY_LANGUAGE_FILE'] = str(fixture/'language.en')
    for k in ('DISPLAY', 'WAYLAND_DISPLAY', 'HYPRLAND_INSTANCE_SIGNATURE', 'DBUS_SESSION_BUS_ADDRESS', 'QS_CONFIG_PATH', 'QS_CONFIG_NAME', 'QS_MANIFEST'):
        env.pop(k, None)
    env.update(HOME=str(fixture), OMARCHY_PATH=str(ROOT), XDG_CONFIG_HOME=str(fixture/'config'), XDG_RUNTIME_DIR=str(runtime), XDG_CACHE_HOME=str(fixture/'cache'), XDG_STATE_HOME=str(fixture/'state'), QT_QPA_PLATFORM='offscreen', QT_QPA_PLATFORMTHEME='', QT_STYLE_OVERRIDE='Fusion', QT_QUICK_CONTROLS_STYLE='Basic')
    env['PATH'] = str(fixture/'bin') + ':' + env['PATH']
    env['DBUS_SESSION_BUS_ADDRESS'] = 'unix:path=' + str(fixture/'no-session-bus')
    try:
        try:
            run = subprocess.run(['qs', '-p', str(fixture), '--no-color'], env=env, text=True, capture_output=True, timeout=30)
            output = run.stdout + run.stderr
            assert run.returncode == 0, (run.returncode, output)
        except subprocess.TimeoutExpired as exc:
            output = (exc.stdout or b'').decode() + (exc.stderr or b'').decode()
            raise AssertionError(f'Supersonic QML fixture did not complete before deadline: {calls}\n' + output) from exc
        print(output)
        assert 'Replacement bar needs a narrow Supersonic proxy' not in output, 'replacement bar service lookup failed'
        assert 'Two bar instances did not attach' not in output, 'bar instances did not share a service'
        assert 'SUPERSONIC_FORMAT_PASS' in output
        assert 'SUPERSONIC_LOCALIZED_NUMBERS_PASS' in output
        assert 'SUPERSONIC_QML_DATA_PASS' in output
        assert 'SUPERSONIC_QML_FLOW_PASS' in output
        assert 'SUPERSONIC_QML_REAPPEAR_PASS' in output, 'socket arrival did not restore both widgets and advance time'
        assert 'SUPERSONIC_SONG_RETURN_PASS' in output, 'song metadata did not return after radio'
        assert (fixture/'absent').read_text().splitlines() == ['probe'], 'expected one probe while absent'
        assert 'Failed to load' not in output and 'Error:' not in output
        assert 'Binding loop detected' not in output, 'widget geometry contains a binding loop'
        allowed = {'/current_track', '/transport/search-track', '/transport/search-album', '/transport/playpause', '/transport/next', '/transport/previous'}
        assert all(path in allowed for path, params in calls), calls
        recovery = calls[:calls.index(('/transport/playpause', {}))]
        assert recovery.count(('/current_track', {})) == 1, ('status polling masked a missing retry', recovery)
        for lookup, name, failures in [
                ('track', 'Fixture song', ['Denied song'] * 2 + ['Forbidden']),
                ('album', 'Album', ['Denied album'] * 2 + ['Unavailable'] * 2)]:
            path = '/transport/search-' + lookup
            assert recovery.count((path, {'s': [name]})) == 2, recovery
            # Timeout, recovery and return from radio, then one retry per
            # persistent 500/503 and no retry for a direct 403.
            queries = [params for url, params in calls if url == path]
            assert queries == [{'s': [q]} for q in [name] * 3 + failures], (path, queries)
        assert 'SUPERSONIC_ALBUM_POSITION_PASS' in output
        for op in ('playpause','next','previous'):
            assert calls.count(('/transport/'+op, {})) == 1, calls
        statuses = sum(path == '/current_track' for path, params in calls)
        assert 1 <= len(timing_calls.read_text().splitlines()) <= statuses + 2, 'at most one timing snapshot per status, including radio and return'
        print('Two widgets shared one service; socket arrival, local timing, metadata and serialized transport passed.')
    finally:
        server.shutdown(); server.server_close(); thread.join()
print('Headless fixture only; rendered/live acceptance not observed.')
