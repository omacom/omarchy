.pragma library

// Whether a completed write belongs to the widget that is showing it: only
// the widget whose writingTo names the completed drive updates its form, so
// one monitor's write never reports success on another monitor's drive.
function belongsToWidget(writingTo, completedDevice) {
  return writingTo !== "" && writingTo === completedDevice
}

// The first result line the helper printed ("OK <sha>" or "FAIL <code>
// <detail>"). The helper keeps stdout to result lines only, but scan for one
// anywhere so stray noise cannot hide it.
function resultLine(output) {
  var lines = String(output || "").split("\n")
  for (var i = 0; i < lines.length; i++) {
    if (lines[i].indexOf("OK") === 0 || lines[i].indexOf("FAIL") === 0) return lines[i]
  }
  return ""
}

// Whether the helper verified the write: an OK line in the output. A locked
// mapping's chatter must not be able to flip a verified write to a failure.
function writeSucceeded(output) {
  return resultLine(output).indexOf("OK") === 0
}

// A stable, untranslated status id for a finished write, derived from the
// helper's FAIL code or the pkexec exit code. The widget turns the id into a
// translated message at display time, because a stored value stays English
// and only the binding translates it (docs/i18n.md). pkexec exits 126 when
// the user dismisses the authorization prompt.
function failureStatus(output, exitCode) {
  if (exitCode === 126) return "cancelled"
  var line = resultLine(output)
  if (line.indexOf("OK") === 0) return "writeDone"
  var code = line.indexOf("FAIL") === 0 ? line.split(" ")[1] : ""
  switch (code) {
    case "no-image": return "noImage"
    case "image-too-big": return "imageTooBig"
    case "empty-image": return "emptyImage"
    case "busy-mount": return "busyMount"
    case "busy-device": return "busyDevice"
    case "different-drive": return "differentDrive"
    case "busy": return "busy"
    case "mismatch": return "mismatch"
    case "system-mount": return "systemMount"
    case "live-volume": return "liveVolume"
    case "lock-mapping": return "lockMapping"
    case "write-error": return "writeError"
    default: return "writeFailed"
  }
}

// The detail a FAIL line carries after its code (the mountpoint or device),
// for the messages that name it. Rejoin with spaces: a mountpoint may
// contain them.
function failureDetail(output) {
  var line = resultLine(output)
  if (line.indexOf("FAIL") !== 0) return ""
  var parts = line.split(" ")
  return parts.length > 2 ? parts.slice(2).join(" ") : ""
}

// Fill a catalog template's %1..%9 holes from values in one pass over the
// template. Chained .arg() calls cannot do this: each call rescans the whole
// string, so a value that itself contains "%1" (a drive model can) gets its
// own text replaced by the next call instead of the template's hole. A
// multi-argument .arg(a, b, c) is not available either — QML's arg() takes
// exactly one argument on the Qt the ISO ships (qtdeclarative 6.11 throws
// "String.arg(): Invalid arguments" otherwise). Substituting directly keeps
// replacement text unscanned, the way bin/omarchy-i18n substitutes through
// sentinels, and a translation may reorder the placeholders freely. A hole
// with no value is left as it is.
function fillPlaces(template, values) {
  return String(template).replace(/%([1-9])/g, function(match, digit) {
    var value = values[Number(digit) - 1]
    return value === undefined || value === null ? match : String(value)
  })
}
