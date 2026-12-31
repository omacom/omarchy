import Quickshell.Io
import QtQuick

// Watches the default JSONC menu, user extension JSONC, active language file,
// and active language catalog so live edits take effect without a shell restart.
Item {
  id: sources
  visible: false

  property string defaultMenuPath: ""
  property string userMenuPath: ""
  property string languagePath: ""
  property string omarchyPath: ""
  property string language: "en"

  signal defaultMenuLoaded(string content)
  signal defaultMenuFailed()
  signal userMenuLoaded(string content)
  signal userMenuFailed()
  signal languageLoaded(string content)
  signal catalogLoaded(string content)
  signal catalogFailed()

  function reloadAll() {
    defaultMenuFile.reload()
    userMenuFile.reload()
    languageFile.reload()
    menuCatalogFile.reload()
  }

  function reloadDefault() {
    defaultMenuFile.reload()
  }

  function reloadCatalog() {
    menuCatalogFile.reload()
  }

  FileView {
    id: defaultMenuFile
    path: sources.defaultMenuPath
    watchChanges: true
    printErrors: false
    onLoaded: sources.defaultMenuLoaded(text())
    onLoadFailed: sources.defaultMenuFailed()
    onFileChanged: reload()
  }

  FileView {
    id: userMenuFile
    path: sources.userMenuPath
    watchChanges: true
    printErrors: false
    onLoaded: sources.userMenuLoaded(text())
    onLoadFailed: sources.userMenuFailed()
    onFileChanged: reload()
  }

  FileView {
    id: languageFile
    path: sources.languagePath
    watchChanges: true
    printErrors: false
    onLoaded: sources.languageLoaded(text())
    onLoadFailed: sources.languageLoaded("")
    onFileChanged: reload()
  }

  FileView {
    id: menuCatalogFile
    path: sources.omarchyPath + "/default/i18n/" + sources.language + "/menu.json"
    watchChanges: true
    printErrors: false
    onLoaded: sources.catalogLoaded(text())
    onLoadFailed: sources.catalogFailed()
    onFileChanged: reload()
  }
}
