//@ pragma RespectSystemStyle
import QtQuick
import Quickshell
import qs.Commons

// Launches a child each way the shell launches apps; each records what it got.
ShellRoot {
  Component.onCompleted: {
    console.log("SHELL_STYLE " + Quickshell.env("QT_QUICK_CONTROLS_STYLE"))
    Util.execDetached('env >"$HOME/detached.tmp"; mv "$HOME/detached.tmp" "$HOME/detached.env"')
    Util.execArgv(["bash", "-c", 'env >"$HOME/argv.tmp"; mv "$HOME/argv.tmp" "$HOME/argv.env"'])
  }
  Timer { interval: 100; running: true; onTriggered: Qt.quit() }
}
