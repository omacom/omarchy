import QtQuick
import qs.Commons
import qs.Commons as Commons

// The native Local surface. Unknown telemetry is never converted to zero.
// The clock invalidates live claims even when a collector dies without writing.
Text {
  id: root
  property var provider: null
  property double nowMs: Date.now()
  // A sample arriving between ticks can be newer than the displayed clock.
  onProviderChanged: if (provider) nowMs = Date.now()
  readonly property string statusText: formatStatus()
  text: statusText
  textFormat: Text.PlainText
  wrapMode: Text.Wrap
  color: Commons.Color.foreground
  font.family: Style.font.family
  font.pixelSize: Style.font.caption

  Timer {
    interval: 1000
    running: root.visible && !!root.provider && !!(root.provider.localLive || root.provider.calendarWeek)
    repeat: true
    onTriggered: root.nowMs = Date.now()
  }

  function numeric(value) {
    return typeof value === "number" && isFinite(value) && value >= 0 && value <= 9007199254740991
  }

  function valueText(value) {
    return numeric(value) ? Commons.I18n.formatNumber(value) : Commons.I18n.t("agents.router.unavailable")
  }

  function ageText(value) {
    if (!numeric(value)) return Commons.I18n.t("agents.router.unavailable")
    var age = nowMs / 1000 - value
    return age < 0 ? Commons.I18n.t("agents.router.clockCorrection")
      : Commons.I18n.t("agents.router.age").arg(valueText(Math.floor(age)))
  }

  function activityText(status) {
    // Keep the collector's more detailed diagnostics intact, including
    // lower bounds when only some workers could be sampled.
    var counts = /^(\d+) loaded model\(s\) · (\d+) processing$/.exec(status)
    if (counts) return Commons.I18n.tn("agents.router.loaded", Number(counts[1]))
      .arg(valueText(Number(counts[1]))).arg(valueText(Number(counts[2])))
    if (status === "No loaded model") return Commons.I18n.t("agents.router.noModel")
    return String(status || Commons.I18n.t("agents.router.unknown"))
  }

  function stateText(state) {
    if (state === "processing") return Commons.I18n.t("agents.router.processing")
    if (state === "idle") return Commons.I18n.t("agents.router.idle")
    if (state === "unavailable") return Commons.I18n.t("agents.router.unavailable")
    return String(state || Commons.I18n.t("agents.router.unknown"))
  }

  function mondayDate() {
    var date = new Date(nowMs)
    date.setDate(date.getDate() - (date.getDay() + 6) % 7)
    return date.getFullYear() + "-" + String(date.getMonth() + 1).padStart(2, "0") + "-" + String(date.getDate()).padStart(2, "0")
  }

  function formatStatus() {
    if (!provider) return Commons.I18n.t("agents.router.noObservation")
    var live = provider.localLive
    var week = provider.calendarWeek
    if (!live && !week)
      return Commons.I18n.t("agents.router.legacy") + "\n" + String(provider.usageStatusText || Commons.I18n.t("agents.router.noHistory"))
    var lines = [Commons.I18n.t("agents.router.title")]
    var age = live && numeric(live.observedAt) ? nowMs / 1000 - live.observedAt : -1
    var fresh = age >= 0 && live && numeric(live.staleAfterSec) && age <= Math.min(live.staleAfterSec, 30)
    if (!fresh) {
      lines.push(Commons.I18n.t("agents.router.stale"))
    } else {
      lines.push(activityText(live.status))
      var models = Array.isArray(live.models) ? live.models.slice(0, 16) : []
      for (var i = 0; i < models.length; i++) {
        var model = models[i] || {}
        lines.push(String(model.model || Commons.I18n.t("agents.unknownModel")).slice(0, 256) + " · " + stateText(model.state))
        lines.push(Commons.I18n.t("agents.router.requests").arg(valueText(model.activeRequests))
          .arg(valueText(model.queuedRequests)).arg(valueText(model.slotCount)))
        if (model.state === "processing") {
          var task = []
          var averages = []
          var rates = model.engineRates || {}
          for (var phase of ["generation", "prompt"]) {
            var label = phase === "generation" ? Commons.I18n.t("agents.router.generation") : Commons.I18n.t("agents.router.prompt")
            var rate = model[phase + "TokPerSec"]
            if (numeric(rate) && rate > 0 && numeric(model.rateWindowSec) && model.rateWindowSec > 0)
              task.push(label.arg(valueText(rate)))
            else if (numeric(rates[phase]) && rates[phase] > 0)
              averages.push(label.arg(valueText(rates[phase])))
          }
          if (task.length) {
            lines.push(task.join(" · "))
            lines.push(Commons.I18n.t("agents.router.sampled").arg(valueText(model.rateWindowSec)))
          }
          if (averages.length) lines.push(Commons.I18n.t("agents.router.averages"), averages.join(" · "))
          else if (!task.length) lines.push(Commons.I18n.t("agents.router.waiting"))
        }
        lines.push(Commons.I18n.t("agents.router.context").arg(valueText(model.contextUsed))
          .arg(valueText(model.contextCapacity)).arg(valueText(model.promptCacheTokens)))
        lines.push(Commons.I18n.t("agents.router.occupancy").arg(valueText(model.kvCacheTokens))
          + (numeric(model.kvCacheUsageRatio) && model.kvCacheUsageRatio <= 1 ? " · " + Commons.I18n.formatNumber(model.kvCacheUsageRatio * 100, 1) + "%" : ""))
        if (model.metricsState !== "available") lines.push(Commons.I18n.t("agents.router.metrics").arg(stateText(model.metricsState || "unavailable")))
        if (model.slotsState !== "available") lines.push(Commons.I18n.t("agents.router.slots").arg(stateText(model.slotsState || "unavailable")))
      }
    }
    lines.push(Commons.I18n.t("agents.router.liveSample").arg(ageText(live ? live.observedAt : null)))
    if (week) {
      var heading = String(week.startDate) === mondayDate() ? Commons.I18n.t("agents.router.thisWeek") : Commons.I18n.t("agents.router.pastWeek")
      lines.push(heading.arg(week.startDate || Commons.I18n.t("agents.router.unavailable")).arg(week.timezone || Commons.I18n.t("agents.router.localZone")))
      lines.push(numeric(week.totalTokens)
        ? Commons.I18n.tn("agents.router.observed", week.totalTokens).arg(valueText(week.totalTokens))
          .arg(valueText(week.inputTokens)).arg(valueText(week.outputTokens))
        : Commons.I18n.t("agents.router.noHistory"))
      lines.push(Commons.I18n.tn("agents.router.coverage", week.elapsedDays).arg(valueText(week.recordedDays)).arg(valueText(week.elapsedDays))
        + " · " + Commons.I18n.tn("agents.router.samples", week.samples).arg(valueText(week.samples)))
      if (week.legacySamplesUnknown) lines.push(Commons.I18n.t("agents.router.legacySamples"))
      lines.push(Commons.I18n.t("agents.router.lastSample").arg(ageText(week.lastSampleAt)))
    } else {
      lines.push(Commons.I18n.t("agents.router.noWeek"))
    }
    lines.push(Commons.I18n.t("agents.router.caveat"))
    return lines.join("\n")
  }
}
