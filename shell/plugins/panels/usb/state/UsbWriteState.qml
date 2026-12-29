pragma Singleton
import Quickshell
import Quickshell.Io as Io
import qs.Commons as Commons

// One writer and one long-lived process for the whole shell. The bar creates
// one widget per monitor, so unloading the widget that started a write must
// not destroy its process or leave the global busy flag stuck.
Singleton {
  id: root
  property bool busy: false
  property string device: ""
  signal writeFinished(string target, bool ok, string output)

  function start(helper, image, target, serial) {
    if (busy) return false
    busy = true
    device = target
    writeProcess.command = serial !== ""
      ? ["pkexec", helper, image, target, serial]
      : ["pkexec", helper, image, target]
    writeProcess.running = true
    return true
  }

  function finish(output) {
    var target = device
    var ok = String(output || "").indexOf("OK") === 0
    busy = false
    device = ""
    writeFinished(target, ok, String(output || ""))
    notificationProcess.command = [
      "omarchy-notification-send",
      Commons.I18n.t("usb.title"),
      Commons.I18n.t(ok ? "usb.writeDone" : "usb.writeFailed")
    ]
    notificationProcess.running = true
  }

  Io.Process {
    id: notificationProcess
    running: false
  }

  Io.Process {
    id: writeProcess
    running: false
    onRunningChanged: if (!running && root.busy) root.finish("")
    stdout: Io.StdioCollector {
      waitForEnd: true
      onStreamFinished: UsbWriteState.finish(text)
    }
    stderr: Io.StdioCollector { waitForEnd: true }
  }

}
