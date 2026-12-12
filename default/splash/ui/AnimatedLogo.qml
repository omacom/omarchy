import QtQuick
import Quickshell.Io
import Omarchy.Ttfx as Ttfx

// The Omarchy wordmark played by TTFX (omarchy-plymouth-ttfx), which Logo.qml loads
// in place of its shape when the optional Omarchy.Ttfx module is installed:
// looping while the login screen waits for the password, then once to its end
// after Enter, a little faster, where it holds the whole logo; the startup and
// shutdown covers use the settled frame directly (and reverse on reveal).
//
// The effect and seed come from an optional /etc/omarchy/boot-splash-ttfx.conf
// of `effect=` and `seed=` lines. Without one, Decrypt with the Plymouth
// renderer's seed (#18522).
Ttfx.TtfxLogo {
  id: root

  // The Logo.qml that loaded this one.
  property Item host

  readonly property var settings: {
    const result = { effect: "decrypt", seed: "" }
    const text = String(systemSettings.text() || "")
    for (const line of text.split("\n")) {
      const effect = /^effect=([a-z][a-z0-9-]{0,63})$/.exec(line.trim())
      if (effect) result.effect = effect[1]
      const seed = /^seed=(0|[1-9][0-9]{0,19})$/.exec(line.trim())
      if (seed) result.seed = seed[1]
    }
    return result
  }

  effect: settings.effect
  seed: settings.seed
  color: host ? host.color : "white"
  background: host ? host.background : "black"
  errorColor: host ? host.errorColor : "#ff4057"
  mode: {
    if (!host) return Ttfx.TtfxLogo.Loop
    if (host.phase === "settled") return Ttfx.TtfxLogo.Settled
    if (host.phase === "reverse") return Ttfx.TtfxLogo.Reverse
    if (host.phase === "progress") return Ttfx.TtfxLogo.OneTime
    return Ttfx.TtfxLogo.Loop
  }
  // Gentle pace while waiting or typing the password (~180 calls/s, matching
  // Plymouth's hardware feel), then accelerate on submit to finish crisply.
  stepsPerTick: host && host.phase === "progress" ? 4 : 1
  speed: host && host.phase === "progress" ? 1.0 : 0.75
  reverseDuration: host ? host.reverseDuration : 700

  onFinished: {
    if (mode === Ttfx.TtfxLogo.Reverse && host) host.reverseFinished()
  }

  Connections {
    target: root.host
    function onFailedChanged() {
      if (root.host && root.host.failed) root.triggerError()
    }
  }

  FileView {
    id: systemSettings
    path: "/etc/omarchy/boot-splash-ttfx.conf"
    blockLoading: true
    printErrors: false
  }
}
