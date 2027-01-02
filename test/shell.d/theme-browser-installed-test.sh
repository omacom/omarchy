#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "theme browser installed-list test"
require_command python3

# A fixture HOME with one user theme, hidden behind a marker. The real
# omarchy-theme-list omits a hidden theme without --all and prints display
# names rather than folder names without --folders, so the browser's installed
# list only contains the folder name when ThemeBrowser.qml reads the list the
# way it should. The theme name is unique to the fixture so no bundled theme
# can answer for it.
qml_fixture_scratch

hidden_theme="hidden-fixture-theme"
mkdir -p "$QML_FIXTURE_TMP/home/.config/omarchy/themes/$hidden_theme" \
  "$QML_FIXTURE_TMP/home/.config/omarchy/hidden-themes"
touch "$QML_FIXTURE_TMP/home/.config/omarchy/hidden-themes/$hidden_theme"

# A fake omarchy root for the browser's processes: the real list binary, so
# the --all filtering under test is the shipped one and not a stub's
# hardcoded answer, and a stub catalog, which needs the network the installed
# list does not depend on.
fake_omarchy="$QML_FIXTURE_TMP/fake-omarchy"
mkdir -p "$fake_omarchy/bin"
ln -s "$ROOT/bin/omarchy-theme-list" "$fake_omarchy/bin/omarchy-theme-list"
cat >"$fake_omarchy/bin/omarchy-theme-catalog" <<'SH'
#!/bin/bash
printf '[]\n'
SH
chmod +x "$fake_omarchy/bin/omarchy-theme-catalog"

browser_url=$(ROOT="$ROOT" python3 -c '
import os
from pathlib import Path
print((Path(os.environ["ROOT"]) / "shell/plugins/theme-browser/ThemeBrowser.qml").resolve().as_uri())
')

OMARCHY_QML_THEME_BROWSER_URL="$browser_url" \
OMARCHY_QML_FAKE_OMARCHY="$fake_omarchy" \
OMARCHY_QML_HIDDEN_THEME="$hidden_theme" \
  run_qml_fixture theme-browser-installed "the theme browser counts a hidden theme as installed" Ui Commons
