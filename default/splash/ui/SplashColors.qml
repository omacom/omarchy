import QtQuick
import Quickshell
import Quickshell.Io

// The theme's colors for the splash and the login screen, as
// omarchy-theme-set-splash-colors writes them, with the default theme's (Tokyo
// Night's) for any it leaves out. The boot splash's copy comes off the unencrypted ESP,
// so the greeter reads the selector only from the system copy.
Scope {
  id: root

  required property string path

  readonly property string bootTheme: {
    const match = /^theme=([a-z0-9-]{1,32})$/m.exec(file.text())
    return match ? match[1] : ""
  }

  readonly property var colors: {
    const result = {
      background: "#1a1b26",
      foreground: "#c0caf5",
      accent: "#a8cd76",
      error: "#f7768e"
    }
    for (const line of file.text().split("\n")) {
      const match = /^(background|foreground|accent|error)=(#[0-9a-fA-F]{6})$/.exec(line.trim())
      if (match) result[match[1]] = match[2]
    }
    return result
  }

  FileView {
    id: file
    path: root.path
    blockLoading: true
    printErrors: false
  }
}
