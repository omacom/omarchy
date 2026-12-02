import QtQuick
import Quickshell
import Quickshell.Io

Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  property var shell: null
  property var manifest: null
  readonly property var config: shell && shell.shellConfig ? shell.shellConfig.desktopIcons || ({}) : ({})
  readonly property var helper: ["env", "-u", "MALLOC_CONF", "python3", omarchyPath + "/shell/plugins/desktop-icons/files.py"]
  property string directory: ""
  property var items: []
  property var positions: []
  readonly property var directoryPositions: positions.filter(p => p.directory === directory)
  signal renamed(string oldName, string newName)
  signal failed(string output, string message)

  DesktopLayout { id: layout }

  readonly property var outputs: {
    const found = []
    for (const screen of Quickshell.screens) {
      if (layout.isFloating(screen.name)) found.push(screen)
    }
    return found
  }

  Process {
    command: root.helper.concat(["watch"])
    running: root.outputs.length > 0
    stdout: SplitParser {
      onRead: line => {
        try {
          const snapshot = JSON.parse(line)
          if (Array.isArray(snapshot.items) && typeof snapshot.directory === "string") {
            root.directory = snapshot.directory
            root.items = snapshot.items
          }
        } catch (error) {
          console.warn("Desktop icons:", error)
        }
      }
    }
  }

  Process {
    id: action
    property string origin: ""
    property string sourceDirectory: ""
    property string renameFrom: ""
    stdout: StdioCollector { id: result }
    stderr: StdioCollector { id: errors }
    onExited: code => {
      if (code !== 0) {
        if (root.directory === sourceDirectory) root.failed(origin, errors.text.trim())
      } else if (renameFrom !== "") {
        const name = JSON.parse(result.text)
        root.savePositions(root.positions.map(p => p.directory === sourceDirectory && p.name === renameFrom ? Object.assign({}, p, {name}) : p))
        if (root.directory === sourceDirectory) root.renamed(renameFrom, name)
      }
      renameFrom = ""
    }
  }

  function run(output, verb, name, newName) {
    if (action.running || !directory) return
    action.origin = output
    action.sourceDirectory = directory
    action.renameFrom = verb === "rename" ? name : ""
    action.command = helper.concat(verb === "rename" ? [verb, directory, name, newName] : [verb, directory, name])
    action.running = true
  }

  function savePositions(next) {
    positions = next
    stateFile.setText(JSON.stringify(next) + "\n")
  }

  function move(output, changes) {
    // Drop stale entries on the next save, after a complete directory snapshot.
    const names = new Set(items.map(item => item.name))
    const retained = positions.filter(p => p.directory !== directory || (names.has(p.name) && p.output !== output))
    savePositions(retained.concat(changes.map(p => Object.assign({directory}, p))))
  }

  FileView {
    id: stateFile
    path: (Quickshell.env("XDG_STATE_HOME") || Quickshell.env("HOME") + "/.local/state") + "/omarchy/desktop-icons.json"
    blockLoading: true
    atomicWrites: true
    printErrors: false
    onLoaded: {
      try {
        const saved = JSON.parse(text())
        if (Array.isArray(saved)) root.positions = saved.filter(p => p && typeof p.name === "string")
      } catch (error) { console.warn("Desktop icon positions:", error) }
    }
  }

  Variants {
    model: root.outputs
    DesktopSurface {
      required property var modelData
      desktop: root
      screen: modelData
    }
  }
}
