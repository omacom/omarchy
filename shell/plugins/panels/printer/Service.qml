import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import "Model.js" as Model

// One source of printer state for every monitor's printer widget. status.py
// feeds it: one long-lived process that talks to CUPS (and, for fresh toner
// and paper readings, to network printers directly) and prints a line when
// something changes. Running it here, not in the widget, keeps it to one
// process and one notification per event however many bars there are.
Item {
  id: root

  property var shell: null
  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  readonly property string pluginDir: omarchyPath + "/shell/plugins/panels/printer"

  // Whether there is a printer at all. CUPS keeps the queues it has in
  // /etc/printcap for everyone to read and rewrites the file within half a
  // minute of one being added or removed, so watching it costs no process.
  property WatchedFile printcap: WatchedFile {
    path: "/etc/printcap"
  }
  readonly property bool present: Model.printcapQueues(printcap.text) > 0

  // The printer widgets on the bars. status.py runs only while there is one
  // and a printer for it to show, so a desktop without either starts nothing.
  property var widgets: []
  readonly property bool wanted: widgets.length > 0 && present
  readonly property bool panelOpen: {
    for (var i = 0; i < widgets.length; i++) if (widgets[i].opened) return true
    return false
  }
  // Every bar shows the same layout entry, so any widget's settings are the
  // widget's settings. Not named `settings`: the shell assigns that name on
  // the entry points it loads.
  readonly property var widgetSettings: wanted && widgets[0].settings ? widgets[0].settings : ({})
  readonly property bool notifications: Model.boolSetting(widgetSettings.notifications, true)
  readonly property bool notifyJobNames: Model.boolSetting(widgetSettings.notifyJobNames, false)

  property var status: Model.emptyStatus()

  readonly property string glyphPrinter: "\u{f042a}"

  function attach(widget) {
    if (widgets.indexOf(widget) < 0) widgets = widgets.concat([widget])
  }

  function detach(widget) {
    widgets = widgets.filter(function(other) { return other !== widget })
  }

  onWantedChanged: {
    restart.stop()
    feed.running = wanted
  }
  onPanelOpenChanged: tell(panelOpen ? "open" : "close")

  function tell(command) {
    if (feed.running) feed.write(command + "\n")
  }

  function refresh() {
    tell("refresh")
  }

  function read(line) {
    var data = Model.parseLine(line)
    if (!data) return
    if (data.event) notify(data)
    else status = Model.statusFrom(data)
  }

  function notify(event) {
    if (!notifications) return
    var toast = Model.notification(event, notifyJobNames, I18n.t, I18n.tn, I18n.formatNumber)
    if (!toast) return
    // Not critical: a critical toast never expires and comes back on every
    // shell start, so it would outlive the paper going in.
    Util.execArgv(["omarchy-notification-send", "-g", glyphPrinter,
      "-u", toast.urgent ? "normal" : "low", toast.title, toast.body])
  }

  Process {
    id: feed
    command: ["python3", root.pluginDir + "/status.py"]
    stdinEnabled: true
    stdout: SplitParser {
      onRead: line => root.read(line)
    }
    onStarted: if (root.panelOpen) root.tell("open")
    onExited: {
      root.status = Model.emptyStatus()
      if (root.wanted) restart.restart()
    }
  }

  Timer {
    id: restart
    interval: 5000
    onTriggered: if (root.wanted) feed.running = true
  }

  // ---------- Actions ----------
  // Each runs with fixed arguments, never through a shell, and the status is
  // read again when it is done.
  Process {
    id: action
    onExited: root.refresh()
  }

  function run(argv) {
    if (!argv || action.running) return false
    action.command = argv
    action.running = true
    return true
  }

  function cancelJobs(ids) { return run(Model.cancelCommand(ids)) }
  function resume(printer) { return run(Model.resumeCommand(printer)) }
  function makeDefault(printer) { return run(Model.defaultCommand(printer)) }
  function printTestPage(printer) { return run(Model.testPageCommand(printer, I18n.t("printer.testPage"))) }

  function searchSupply(printer, marker) {
    var query = Model.supplyQuery(printer, marker)
    if (query === "") return false
    Util.execArgv(["omarchy-launch-browser", "? " + query])
    return true
  }

  function openSettings() {
    Quickshell.execDetached(["uwsm-app", "--", "system-config-printer"])
  }
}
