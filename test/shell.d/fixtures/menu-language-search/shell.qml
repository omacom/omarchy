import QtQuick
import Quickshell
import Quickshell.Io
import "plugins/menu" as MenuPlugin
import "plugins/menu/MenuModel.js" as MenuModel

ShellRoot {
  MenuPlugin.Menu { id: menu }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
  }

  Component.onCompleted: {
    const picker = "setup.region.language"
    const row = picker + ".fil"
    const items = MenuModel.mergeMenuSources([
      MenuModel.normalizeItem(picker, { label: "Language", provider: "languages" }),
      MenuModel.normalizeItem(picker + ".help", { label: "Language help", action: "help" })
    ], [])
    menu.items = items.items
    menu.itemOrder = items.itemOrder
    menu.rowsLoaded = true

    const failures = []
    menu.setFilter("language")
    if (!menu.displayRows.some(entry => entry.itemId === picker))
      failures.push("Root search hides the Language picker")
    if (!menu.displayRows.some(entry => entry.itemId === picker + ".help"))
      failures.push("Root search hides a static shortcut under the Language picker")
    if (menu.providersLoaded[picker])
      failures.push("Root search loads the languages provider")

    menu.mergeProviderRows("Filipino\tfil\ten", picker, "languages")
    menu.providersLoaded[picker] = true
    menu.setFilter("filip")
    if (menu.displayRows.some(entry => entry.itemId === row))
      failures.push("Root search shows an already loaded language")

    menu.activeMenu = picker
    menu.setFilter("filip")
    if (!menu.displayRows.some(entry => entry.itemId === row))
      failures.push("Language picker search hides a matching language")

    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }
}
