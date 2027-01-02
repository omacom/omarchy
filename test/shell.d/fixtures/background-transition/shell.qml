import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Window
import qs.Commons as Commons

ShellRoot {
  id: test
  readonly property string directory: Quickshell.env("VARIANT_RENDER_DIR")
  readonly property string images: directory + "/images/"
  readonly property string scenario: Quickshell.env("VARIANT_RENDER_SCENARIO")
  property int step: 0
  property int ticks: 0
  property bool grabbing: false
  property bool startupCleared: false

  function fail(message) {
    console.error("FAIL rendered transition: " + message)
    Qt.quit()
  }

  function capture(name, next) {
    grabbing = true
    if (!background.grabToImage(function(result) {
      if (!result.saveToFile(directory + "/" + name + ".png")) {
        test.fail("could not save " + name)
        return
      }
      test.grabbing = false
      next()
    })) test.fail("could not grab " + name)
  }

  Window {
    width: 270
    height: 160
    visible: true
    color: "black"

    BackgroundUnderTest {
      id: background
      anchors.fill: parent
      // The boot cover clears here, so the default image being drawn while the
      // catalog still scans must not count for an output that gets a variant.
      onStartupReadyChanged: {
        if (!startupReady || test.startupCleared) return
        test.startupCleared = true
        for (var panel of testPanels.instances) {
          if (!/(wide|portrait).png$/.test(panel.displayedPath) || !panel.testBase.ready || panel.drawnFrames < 2)
            test.fail("startup cleared before " + panel.displayedPath + " was drawn")
        }
      }
    }
  }

  Process {
    id: release
    command: ["touch", test.directory + "/release"]
  }

  Process {
    id: replaceImages
    command: ["bash", "-c", 'magick -size 160x90 xc:magenta "$1/new/wide.png" && magick -size 90x160 xc:red "$1/new/portrait.png"', "--", test.images]
    onExited: function(exitCode) {
      if (exitCode !== 0) test.fail("could not replace variant images")
      else test.step = 7
    }
  }

  Process {
    id: removeVariant
    command: ["rm", test.images + "new/wide.png"]
    onExited: function(exitCode) {
      if (exitCode !== 0) test.fail("could not remove the wide variant")
      else {
        test.step = 10
        // Keep the known catalog so the real Image.Error path is exercised.
        background.displayedVersion += 1
      }
    }
  }

  Timer {
    interval: 50
    repeat: true
    running: true
    onTriggered: {
      test.ticks++
      if (test.ticks > 400) { test.fail("timed out at step " + test.step); return }
      if (test.grabbing) return
      var panels = background.testPanels.instances
      if (panels.length !== 2) return
      var wide = panels[0]
      var portrait = panels[1]
      if (test.step === 0) {
        background.setBackground(test.images + "old.png", true)
        test.step = 1
      } else if (test.step === 1 && background.ready && test.startupCleared &&
                 /wide.png$/.test(wide.displayedPath) && /portrait.png$/.test(portrait.displayedPath)) {
        test.capture("initial", function() {
          background.transitionBackground("", test.images + "new.png", test.images + "new.png", false, false)
          test.step = 2
        })
      } else if (test.step === 2 && test.scenario !== "handoff" && wide.maskReady &&
                 portrait.testIncoming.status === Image.Loading) {
        // End the fast output's reveal while the portrait still has neither
        // replacement frame. Reduced motion reaches this point on its own.
        if (test.scenario !== "reduced-motion") background.testFinish()
        test.step = 20
      } else if (test.step === 20 && background.finishingTransition &&
                 wide.testBase.ready && !portrait.testBase.ready &&
                 portrait.testIncoming.status === Image.Loading) {
        test.capture("slow-incoming", function() {
          release.running = true
          test.step = 21
        })
      } else if (test.step === 21 && background.ready && !background.incomingBackground) {
        test.capture("finished", function() {
          console.log("PASS rendered transition")
          Qt.quit()
        })
      } else if (test.step === 2 && test.scenario === "handoff" && wide.maskReady && portrait.maskReady &&
                 wide.testIncoming.status === Image.Ready && portrait.testIncoming.status === Image.Ready) {
        background.testPause()
        // Reload the live bases with a different image. Frozen outgoing pixels
        // must remain each output's old variant, proving an actual capture.
        var known = Object.assign({}, background.nativeSizes)
        known[test.images + "decoy.png"] = {width: 100, height: 100}
        background.nativeSizes = known
        background.displayedCandidates = [{path: test.images + "decoy.png", width: 100, height: 100}]
        test.step = 3
      } else if (test.step === 3 && wide.testBase.ready && portrait.testBase.ready &&
                 /decoy.png$/.test(wide.displayedPath) && /decoy.png$/.test(portrait.displayedPath)) {
        test.capture("captured", function() {
          background.revealProgress = 0.5
          test.step = 31
        })
      } else if (test.step === 31) {
        test.capture("reveal", function() {
          // A change made mid-reveal must wait for it, not restart it from
          // the bases, which hold the decoy here.
          background.transitionBackgroundWithTheme("", test.images + "old.png", test.images + "old.png", "cXVldWVk", "")
          test.step = 32
        })
      } else if (test.step === 32) {
        if (background.selectedBackground !== test.images + "old.png" || background.incomingBackground !== test.images + "new.png") {
          test.fail("a change during a reveal was not queued behind it")
          return
        }
        test.capture("interrupted", function() {
          // Reselecting the incoming background withdraws the queued change.
          background.setBackground(test.images + "new.png", false)
          if (background.selectedBackground !== test.images + "new.png") {
            test.fail("reselecting the incoming background kept the queued change")
            return
          }
          if (Commons.Color.loadedColors !== "queued" || background.pendingThemeVersion !== -1) {
            test.fail("a withdrawn theme switch did not apply its palette at once")
            return
          }
          background.testFinish()
          test.step = 4
        })
      } else if (test.step === 4 && wide.testBase.ready && !portrait.testBase.ready) {
        if (!background.finishingTransition || !background.incomingBackground) {
          test.fail("incoming frame released while portrait is still loading")
          return
        }
        test.capture("held", function() {
          release.running = true
          test.step = 5
        })
      } else if (test.step === 5 && background.ready && !background.incomingBackground) {
        if (background.finishingTransition || background.oldBackground || background.preparedBackground) {
          test.fail("transition frames were not released")
          return
        }
        test.capture("finished", function() {
          test.step = 6
          replaceImages.running = true
        })
      } else if (test.step === 7) {
        background.setBackground(test.images + "new.png", true)
        if (background.ready) {
          test.fail("instant reload reported ready before the variant scan finished")
          return
        }
        test.step = 8
      } else if (test.step === 8 && background.ready &&
                 /wide.png$/.test(wide.displayedPath) && /portrait.png$/.test(portrait.displayedPath)) {
        test.capture("reloaded", function() {
          test.step = 9
          removeVariant.running = true
        })
      } else if (test.step === 10 && background.ready &&
                 wide.displayedPath === test.images + "new.png" && /portrait.png$/.test(portrait.displayedPath)) {
        if (background.currentBackground !== test.images + "new.png") {
          test.fail("a failed variant changed the shared selection")
          return
        }
        test.capture("variant-fallback", function() {
          // Neither a video held behind this still nor the next change may
          // send the output back to the variant that failed.
          background.setBackground(test.images + "clip.mp4", false)
          if (wide.displayedPath !== test.images + "new.png") {
            test.fail("choosing a video brought the failed variant back")
            return
          }
          background.setBackground(test.images + "old.png", false)
          test.step = 101
        })
      } else if (test.step === 101 && wide.maskReady && portrait.maskReady) {
        background.testPause()
        test.capture("fallback-outgoing", function() {
          background.testFinish()
          test.step = 102
        })
      } else if (test.step === 102 && background.ready && !background.incomingBackground) {
        test.capture("fallback-finished", function() {
          background.setBackground(test.images + "missing.png", true)
          test.step = 11
        })
      } else if (test.step === 11 && background.ready &&
                 background.currentBackground === test.images + "old.png" &&
                 /wide.png$/.test(wide.displayedPath) && /portrait.png$/.test(portrait.displayedPath)) {
        test.capture("recovered", function() {
          console.log("PASS rendered transition")
          Qt.quit()
        })
      }
    }
  }
}
