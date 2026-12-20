// Pure JS parser and validator for the optional root-owned
// `/etc/omarchy/lock-policy.json` policy file.
//
// Desktop installs ship no lock-policy.json, in which case `active` is false
// and the lock/polkit services run zero extra helpers. Devices with hardware
// credential or biometric lockout policies (such as phones) ship a root-owned
// `/etc/omarchy/lock-policy.json` pointing exclusively at executables under
// `/usr/lib/` or `/usr/bin/`.

function isTrustedHelperPath(value) {
  if (typeof value !== "string") return false
  var p = value.trim()
  if (!/^\/usr\/(lib|bin)\/[A-Za-z0-9._/@+-]+$/.test(p)) return false
  var parts = p.split("/")
  for (var i = 1; i < parts.length; i++) {
    if (parts[i] === "" || parts[i] === "." || parts[i] === "..") return false
  }
  return true
}

function isSafePluginId(value) {
  if (typeof value !== "string") return false
  var id = value.trim()
  return /^[A-Za-z0-9][A-Za-z0-9._-]*$/.test(id) && id.indexOf("..") === -1
}

function isSafeEnvName(value) {
  if (typeof value !== "string") return false
  return /^[A-Z][A-Z0-9_]*$/.test(value.trim())
}

function defaultPolicy() {
  return {
    active: false,
    readinessHelper: "",
    readinessMinLength: 4,
    readinessMaxLength: 12,
    biometricPolicyHelper: "",
    biometricPolicyUseSudo: false,
    allowPreviewEnv: "",
    lockViewPlugin: "",
    polkitViewPlugin: ""
  }
}

function parsePolicy(raw) {
  var policy = defaultPolicy()
  var text = String(raw || "").trim()
  if (!text) return policy

  var parsed
  try {
    parsed = JSON.parse(text)
  } catch (e) {
    return policy
  }
  if (!parsed || typeof parsed !== "object" || Array.isArray(parsed)) return policy

  var anyValid = false

  if (isTrustedHelperPath(parsed.readinessHelper)) {
    policy.readinessHelper = parsed.readinessHelper.trim()
    anyValid = true
  }

  var minLen = Number(parsed.readinessMinLength)
  if (isFinite(minLen) && Math.floor(minLen) === minLen && minLen >= 1 && minLen <= 64) {
    policy.readinessMinLength = minLen
  }

  var maxLen = Number(parsed.readinessMaxLength)
  if (isFinite(maxLen) && Math.floor(maxLen) === maxLen && maxLen >= policy.readinessMinLength && maxLen <= 128) {
    policy.readinessMaxLength = maxLen
  }

  if (isTrustedHelperPath(parsed.biometricPolicyHelper)) {
    policy.biometricPolicyHelper = parsed.biometricPolicyHelper.trim()
    policy.biometricPolicyUseSudo = parsed.biometricPolicyUseSudo === true
    anyValid = true
  }

  if (isSafeEnvName(parsed.allowPreviewEnv)) {
    policy.allowPreviewEnv = parsed.allowPreviewEnv.trim()
    anyValid = true
  }

  if (isSafePluginId(parsed.lockViewPlugin)) {
    policy.lockViewPlugin = parsed.lockViewPlugin.trim()
    anyValid = true
  }

  if (isSafePluginId(parsed.polkitViewPlugin)) {
    policy.polkitViewPlugin = parsed.polkitViewPlugin.trim()
    anyValid = true
  }

  policy.active = anyValid
  return policy
}

function parseReadinessOutput(raw, exitCode, minLen, maxLen) {
  if (exitCode !== 0) return false
  var parsed
  try {
    parsed = JSON.parse(String(raw || "{}"))
  } catch (e) {
    return false
  }
  if (!parsed || typeof parsed !== "object" || Array.isArray(parsed)) return false
  if (parsed.ready === true) return true
  if (parsed.ready === false) return false

  var length = Number(parsed.pinLength || 0)
  var lo = isFinite(Number(minLen)) && Number(minLen) >= 1 ? Number(minLen) : 4
  var hi = isFinite(Number(maxLen)) && Number(maxLen) >= lo ? Number(maxLen) : 12
  return Math.floor(length) === length && length >= lo && length <= hi
}

function parseBiometricPolicyOutput(raw, exitCode) {
  var fallback = { allowed: false, reason: "unavailable", remainingSeconds: 0 }
  if (exitCode !== 0) return fallback
  var parsed
  try {
    parsed = JSON.parse(String(raw || "{}"))
  } catch (e) {
    return fallback
  }
  if (!parsed || typeof parsed !== "object" || Array.isArray(parsed)) return fallback
  var remaining = Number(parsed.remainingSeconds || 0)
  return {
    allowed: parsed.allowed === true,
    reason: String(parsed.reason || "unavailable"),
    remainingSeconds: isFinite(remaining) && remaining > 0 ? Math.floor(remaining) : 0
  }
}

function helperArgv(helperPath, useSudo, subcommand) {
  if (!isTrustedHelperPath(helperPath)) return []
  var argv = useSudo === true ? ["sudo", "-n", helperPath] : [helperPath]
  if (typeof subcommand === "string" && subcommand.length > 0) argv.push(subcommand)
  return argv
}

function previewAllowed(policy, envLookup) {
  if (!policy || !policy.allowPreviewEnv) return true
  if (typeof envLookup !== "function") return false
  return String(envLookup(policy.allowPreviewEnv) || "") === "1"
}

if (typeof module !== "undefined" && module.exports) {
  module.exports = {
    isTrustedHelperPath: isTrustedHelperPath,
    isSafePluginId: isSafePluginId,
    isSafeEnvName: isSafeEnvName,
    defaultPolicy: defaultPolicy,
    parsePolicy: parsePolicy,
    parseReadinessOutput: parseReadinessOutput,
    parseBiometricPolicyOutput: parseBiometricPolicyOutput,
    helperArgv: helperArgv,
    previewAllowed: previewAllowed
  }
}
