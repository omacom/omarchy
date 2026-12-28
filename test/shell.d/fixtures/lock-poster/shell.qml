import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons as Commons

ShellRoot {
  id: root
  property var view
  property var splash
  property var wallpaper
  property int step: 0

  Item { id: host; width: 1000; height: 700 }

  function findItem(item, name) {
    if (item.objectName === name) return item
    for (var i = 0; i < item.children.length; i++) {
      var found = findItem(item.children[i], name)
      if (found) return found
    }
    return null
  }

  function check(condition, message) {
    if (!condition) throw new Error(message)
  }

  Process {
    id: installPicture
    command: ["install", "-D", Quickshell.env("OMARCHY_PATH") + "/icon.png", Commons.Color.currentThemePath + "/splash/unlock.png"]
  }

  Timer {
    interval: 150
    repeat: true
    running: true
    onTriggered: {
      try {
        if (root.step === 0) {
          var component = Qt.createComponent("file://" + Quickshell.env("OMARCHY_PATH") + "/shell/plugins/lock/LockView.qml")
          check(component.status === Component.Ready, component.errorString())
          root.view = component.createObject(host, {width: 1000, height: 700, backgroundPath: "/still.png", loadBackground: false})
          check(root.view !== null, component.errorString())
          root.wallpaper = findItem(root.view, "lockWallpaper")
          check(root.wallpaper.path === "", "hidden still must not decode")
          root.view.loadBackground = true
        } else if (root.step === 1) {
          check(root.wallpaper.path === "/still.png", "a still wallpaper shows itself")
          root.view.backgroundPath = "/video.mp4"
          root.view.videoPosterPath = "/poster.jpg"
        } else if (root.step === 2) {
          check(root.wallpaper.path === "/poster.jpg", "a video wallpaper shows its poster")
          root.view.loadBackground = false
        } else if (root.step === 3) {
          check(root.wallpaper.path === "", "unlock releases the poster image")
          var status = findItem(root.view, "lockStatus")
          check(!status.visible, "the status stays off the lock until it is asked for")
          root.view.status = {networkIcon: "N", batteryPresent: false, batteryIcon: "", batteryText: ""}
          check(status.visible && !findItem(status, "lockBattery").visible, "a machine with no battery shows the network alone")
          check(status.x + status.width <= root.view.width && status.y + status.height <= root.view.height, "the status stays on the output")
          root.view.status = null
          root.view.config = {layout: "splash"}
          root.view.loadBackground = true
          var mark = findItem(root.view, "lockMark")
          var field = findItem(root.view, "lockField")
          root.view.width = 640
          root.view.height = 360
          check(mark.scale > 0, "the splash stays visible on a short output")
          check(mark.mapToItem(root.view, 0, mark.item.markBottom).y < field.y, "the splash clears the password field on a short output")
          root.view.width = 1000
          root.view.height = 700
          root.splash = mark.item
        } else if (root.step === 4) {
          if (root.splash.loading) return
          check(root.splash.step === 0, "the first theme shows the fallback logo")
          installPicture.running = true
        } else if (root.step === 5) {
          if (installPicture.running) return
          Commons.Color.loadShell("")
        } else {
          if (root.splash.loading) return
          check(root.splash.step > 0, "the new theme's picture replaces the logo while splash stays open")

          console.log("LOCK_POSTER_TEST_PASS")
          Qt.quit()
        }
        root.step++
      } catch (error) {
        console.error("LOCK_POSTER_TEST_FAIL: " + error)
        Qt.quit()
      }
    }
  }
}
