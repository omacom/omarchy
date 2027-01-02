pragma Singleton
import QtQuick
import Quickshell
import "Plural.js" as Plural
import "Numbers.js" as Numbers
import "RegionalFormat.js" as RegionalFormat

// Display-language strings for the shell. The selected code lives in
// ~/.config/omarchy/language (omarchy-language owns it); a missing file
// means English. Strings come from default/i18n/<code>/shell.json layered
// over the English catalog, so a missing translation falls back to English
// per string. Use as I18n.t("common.search"), with .arg(...) for %1 holes,
// and I18n.tn(key, count).arg(I18n.formatNumber(count)) for an
// entry with plural forms.
// The language file is watched, so switching language under Setup
// re-renders the shell without a restart.
QtObject {
  id: root

  readonly property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  readonly property string configHome: Quickshell.env("XDG_CONFIG_HOME") || (Quickshell.env("HOME") + "/.config")

  readonly property string language: languageCode(languageFile.text)
  readonly property var localeSettings: parseCatalog(registryFile.text)[root.language] || ({})
  readonly property string registryLocale: localeSettings.formatLocale || "en-US"
  // The registry's locale, unless the session's regional formats name a
  // region of the same language (en_AU, en_GB, fr_CA): then that region's.
  // omarchy-language and omarchy-region restart the shell, so the
  // environment read here is current.
  readonly property string formatLocale: RegionalFormat.pick(root.registryLocale,
    RegionalFormat.sessionLocale(Quickshell.env("LC_ALL"), Quickshell.env("LC_TIME"), Quickshell.env("LANG")))
  // Units (°C or °F) follow LC_MEASUREMENT the same way.
  readonly property string measurementLocale: RegionalFormat.pick(root.registryLocale,
    RegionalFormat.sessionLocale(Quickshell.env("LC_ALL"), Quickshell.env("LC_MEASUREMENT"), Quickshell.env("LANG")))
  readonly property bool dayFirst: RegionalFormat.dayFirst(Qt.locale(root.formatLocale).dateFormat(Locale.LongFormat))
  // From the registry: how numbers are written and which way text runs.
  readonly property string decimal: localeSettings.decimal || "."
  readonly property string zeroDigit: localeSettings.zeroDigit || "0"
  readonly property bool rightToLeft: localeSettings.direction === "rtl"
  // Arabic script joins its letters, and Hindi and Bengali join theirs with a
  // line along the top.
  readonly property bool joinedLetters: ["ar", "bn", "fa", "hi", "ur"].indexOf(root.language) !== -1

  // Reading text loads the catalog on the first lookup. These bindings
  // also rebuild the maps when a watched catalog changes.
  readonly property var englishStrings: parseCatalog(englishCatalogFile.text)
  readonly property var languageStrings: parseCatalog(languageCatalogFile.text)
  readonly property var strings: {
    var merged = ({})
    for (var k in root.englishStrings) merged[k] = root.englishStrings[k]
    for (var k2 in root.languageStrings) merged[k2] = root.languageStrings[k2]
    return merged
  }

  // The optional fallback is what imperative callers (the JS models) pass
  // as their English text: for a key the catalogs do not carry, they keep
  // sensible English instead of a raw key.
  function t(key, fallback) {
    var value = root.strings[key]
    if (value && typeof value === "object") value = value.other
    if (typeof value === "string" && value.length > 0) return value
    return fallback !== undefined ? fallback : key
  }

  // The form of a plural entry for count, by the language's plural rules
  // (Plural.js). The English entry answers when the translation has none.
  function tn(key, count, fallback) {
    var value = Plural.pick(root.languageStrings[key], root.language, count)
    if (typeof value !== "string" || value.length === 0) value = Plural.pick(root.englishStrings[key], "en", count)
    if (typeof value === "string" && value.length > 0) return value
    return fallback !== undefined ? fallback : key
  }

  // A catalog date pattern in the region's day and month order. Only the
  // English catalog is month first for every region; each translation
  // already writes its own order. Pass the pattern, not its key:
  // I18n.regionalDate(I18n.t("clock.dayMonthFormat")).
  function regionalDate(pattern) {
    return root.language === "en" ? RegionalFormat.orderDayMonth(pattern, root.dayFirst) : pattern
  }

  // A number with the language's decimal separator and digits, ungrouped:
  // formatNumber(13.14, 1) is "13,1" in Danish. Pass decimals to round;
  // without them the value is written as it is.
  function formatNumber(value, decimals) {
    return Numbers.format(value, decimals, root.decimal, root.zeroDigit)
  }

  // Letter spacing for a label, none where it would pull joined letters apart.
  function letterSpacing(pixels) {
    return root.joinedLetters ? 0 : pixels
  }

  function parseCatalog(raw) {
    try {
      var parsed = JSON.parse(raw || "{}")
      return (parsed && typeof parsed === "object" && !Array.isArray(parsed)) ? parsed : ({})
    } catch (e) {
      return ({})
    }
  }

  function languageCode(raw) {
    var code = String(raw || "").trim()
    if (!/^[a-z]{2,3}(-[A-Za-z]{2})?$/.test(code)) code = "en"
    return code
  }

  // The catalogs are small local files, read synchronously (WatchedFile) so
  // the first binding to call t() already gets the string rather than the raw key.
  property WatchedFile languageFile: WatchedFile {
    // OMARCHY_LANGUAGE_FILE overrides the location, as it does for
    // omarchy-i18n, so tests can pin a language whatever the machine uses.
    path: Quickshell.env("OMARCHY_LANGUAGE_FILE") || (root.configHome + "/omarchy/language")
  }

  property WatchedFile englishCatalogFile: WatchedFile {
    path: root.omarchyPath + "/default/i18n/en/shell.json"
  }

  property WatchedFile languageCatalogFile: WatchedFile {
    path: root.omarchyPath + "/default/i18n/" + root.language + "/shell.json"
  }

  property WatchedFile registryFile: WatchedFile {
    path: root.omarchyPath + "/default/i18n/locales.json"
  }
}
