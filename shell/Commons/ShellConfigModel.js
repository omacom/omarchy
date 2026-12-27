function isPlainObject(value) {
  return !!value && typeof value === "object" && !Array.isArray(value)
}

function parseUserConfig(raw) {
  var text = String(raw || "").trim()
  if (!text) return { status: "empty", config: null }

  try {
    var parsed = JSON.parse(text)
    if (isPlainObject(parsed) && parsed.version === 1)
      return { status: "valid", config: parsed }
    return { status: "invalid", config: null }
  } catch (e) {
    return { status: "invalid", config: null }
  }
}

function resolveShellConfig(raw, defaults, previousConfig, hadValidUserConfig, fileExists) {
  // A missing file means the user deleted shell.json: fall back to the
  // defaults verbatim and stay writable so the next change writes a fresh
  // file. Only an existing-but-unusable file preserves the last config.
  // Checked before parsing so stale text() from a failed load cannot win.
  if (fileExists === false) {
    return {
      config: defaults,
      unreadable: false,
      hadValidUserConfig: false
    }
  }

  var parsed = parseUserConfig(raw)
  if (parsed.status === "valid") {
    return {
      config: parsed.config,
      unreadable: false,
      hadValidUserConfig: true
    }
  }

  // Only an empty read keeps the last good config. Text that is there but
  // unusable falls back to the defaults, so a hand edit is seen to have failed.
  if (parsed.status === "empty" && hadValidUserConfig && isPlainObject(previousConfig)) {
    return {
      config: previousConfig,
      unreadable: true,
      hadValidUserConfig: true
    }
  }

  return {
    config: defaults,
    unreadable: parsed.status === "invalid",
    hadValidUserConfig: hadValidUserConfig
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    isPlainObject: isPlainObject,
    parseUserConfig: parseUserConfig,
    resolveShellConfig: resolveShellConfig
  }
}
