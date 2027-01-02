#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export HOME="$test_tmp/home"
export XDG_CONFIG_HOME="$HOME/.config"
stubs="$test_tmp/stubs"
mkdir -p "$stubs" "$HOME/.local/state/omarchy/current/theme"
export DCONF_STATE="$test_tmp/dconf-state"

# omarchy-theme-color stands in for the Go core: every theme here is dark.
printf '#!/bin/bash\necho dark\n' >"$stubs/omarchy-theme-color"
# dconf and gsettings share one state file, like the real user database.
# The gsettings stub parses booleans the way real gsettings does: GVariant
# boolean text accepts only true/false, so 0/1 are rejected.
cat >"$stubs/dconf" <<'SH'
#!/bin/bash
if [[ $1 == read && -f $DCONF_STATE ]]; then
  cat "$DCONF_STATE"
fi
SH
cat >"$stubs/gsettings" <<'SH'
#!/bin/bash
if [[ $1 == set ]]; then
  case "${@: -1}" in
    true | false) printf '%s' "${@: -1}" >"$DCONF_STATE" ;;
    *)
      echo "can not parse as value of type 'b': ${@: -1}" >&2
      exit 1
      ;;
  esac
fi
SH
chmod +x "$stubs/omarchy-theme-color" "$stubs/dconf" "$stubs/gsettings"
export PATH="$stubs:$ROOT/bin:$PATH"

settings() { cat "$XDG_CONFIG_HOME/$1/settings.ini" 2>/dev/null; }

reset() { rm -rf "$XDG_CONFIG_HOME" "$DCONF_STATE"; }

# --- omarchy-theme-set-gtk -------------------------------------------------

bash "$ROOT/bin/omarchy-theme-set-gtk"

grep -Fxq 'gtk-theme-name=Adwaita' <(settings gtk-3.0) || fail "theme set writes the GTK 3 theme" "$(settings gtk-3.0)"
grep -Fxq 'gtk-application-prefer-dark-theme=true' <(settings gtk-3.0) || fail "theme set writes the dark preference" "$(settings gtk-3.0)"
grep -Fxq 'gtk-interface-color-scheme=prefer-dark' <(settings gtk-4.0) || fail "theme set writes the GTK 4 color scheme" "$(settings gtk-4.0)"
if grep -q 'gtk-enable-primary-paste' <(settings gtk-3.0) <(settings gtk-4.0); then
  fail "theme set leaves middle-click paste alone" "$(settings gtk-3.0) $(settings gtk-4.0)"
fi
pass "theme set applies theme values without touching middle-click paste"

# A user's explicit choice survives a theme switch.
omarchy-gtk-settings gtk-3.0 gtk-enable-primary-paste=false
omarchy-gtk-settings gtk-4.0 gtk-enable-primary-paste=false
bash "$ROOT/bin/omarchy-theme-set-gtk"
grep -Fxq 'gtk-enable-primary-paste=false' <(settings gtk-3.0) || fail "GTK 3 paste choice survives a theme switch" "$(settings gtk-3.0)"
grep -Fxq 'gtk-enable-primary-paste=false' <(settings gtk-4.0) || fail "GTK 4 paste choice survives a theme switch" "$(settings gtk-4.0)"
pass "a user's middle-click paste choice survives theme switches"

# --- gtk-primary-paste.sh ---------------------------------------------------

leaf="$ROOT/install/user/first-run/gtk-primary-paste.sh"

# Nothing chosen anywhere: the default is seeded in every store GTK reads.
reset
bash "$leaf"
grep -Fxq 'gtk-enable-primary-paste=true' <(settings gtk-3.0) || fail "paste default seeds GTK 3 settings" "$(settings gtk-3.0)"
grep -Fxq 'gtk-enable-primary-paste=true' <(settings gtk-4.0) || fail "paste default seeds GTK 4 settings" "$(settings gtk-4.0)"
[[ $(cat "$DCONF_STATE" 2>/dev/null) == true ]] || fail "paste default seeds dconf for the portal" "$(cat "$DCONF_STATE" 2>/dev/null)"
pass "first run seeds the middle-click paste default in settings.ini and dconf"

# A choice in settings.ini is mirrored into dconf so GTK 4's portal sees it.
reset
mkdir -p "$XDG_CONFIG_HOME/gtk-3.0" "$XDG_CONFIG_HOME/gtk-4.0"
printf '%s\n' '[Settings]' 'gtk-enable-primary-paste=false' >"$XDG_CONFIG_HOME/gtk-3.0/settings.ini"
printf '%s\n' '[Settings]' 'gtk-enable-primary-paste=false' >"$XDG_CONFIG_HOME/gtk-4.0/settings.ini"
bash "$leaf"
[[ $(cat "$DCONF_STATE" 2>/dev/null) == false ]] || fail "a settings.ini choice is mirrored into dconf for the portal" "$(cat "$DCONF_STATE" 2>/dev/null)"
grep -Fxq 'gtk-enable-primary-paste=false' <(settings gtk-3.0) || fail "a settings.ini choice is preserved" "$(settings gtk-3.0)"
pass "first run mirrors a settings.ini paste choice into dconf for GTK 4"

# The INI reader also accepts 0/1, which GVariant boolean text rejects: the
# mirror must normalize them or gsettings refuses the write silently.
for pair in 0:false 1:true; do
  reset
  mkdir -p "$XDG_CONFIG_HOME/gtk-4.0"
  printf '%s\n' '[Settings]' "gtk-enable-primary-paste=${pair%%:*}" >"$XDG_CONFIG_HOME/gtk-4.0/settings.ini"
  bash "$leaf"
  [[ $(cat "$DCONF_STATE" 2>/dev/null) == "${pair##*:}" ]] ||
    fail "a settings.ini ${pair%%:*} choice is mirrored into dconf as ${pair##*:}" "$(cat "$DCONF_STATE" 2>/dev/null)"
done
pass "first run normalizes 0/1 settings.ini paste choices for the dconf mirror"

# A choice in dconf is left alone, and nothing is seeded into settings.ini.
reset
printf 'false' >"$DCONF_STATE"
bash "$leaf"
[[ ! -e $XDG_CONFIG_HOME/gtk-3.0/settings.ini ]] || fail "a dconf choice keeps settings.ini untouched" "$(settings gtk-3.0)"
[[ $(cat "$DCONF_STATE") == false ]] || fail "a dconf choice is preserved" "$(cat "$DCONF_STATE")"
pass "first run leaves an existing dconf paste choice alone"

# A dconf value left by the old first-login default is not duplicated either.
reset
printf 'true' >"$DCONF_STATE"
bash "$leaf"
[[ ! -e $XDG_CONFIG_HOME/gtk-3.0/settings.ini ]] || fail "an existing dconf value is not duplicated into settings.ini" "$(settings gtk-3.0)"
pass "first run does not re-seed over an existing dconf value"

# --- gtk-print-preview.sh ---------------------------------------------------

leaf="$ROOT/install/user/first-run/gtk-print-preview.sh"

# Omadoc present, no command chosen: the preview points at the Omadoc wrapper.
reset
printf '#!/bin/bash\nexit 0\n' >"$stubs/omadoc"
chmod +x "$stubs/omadoc"
bash "$leaf"
grep -Fxq 'gtk-print-preview-command=omarchy-print-preview %f' <(settings gtk-3.0) || fail "print preview seeds GTK 3" "$(settings gtk-3.0)"
grep -Fxq 'gtk-print-preview-command=omarchy-print-preview %f' <(settings gtk-4.0) || fail "print preview seeds GTK 4" "$(settings gtk-4.0)"
pass "first run points the GTK print preview at the Omadoc wrapper"

# A user's own command wins.
reset
mkdir -p "$XDG_CONFIG_HOME/gtk-3.0" "$XDG_CONFIG_HOME/gtk-4.0"
printf '%s\n' '[Settings]' 'gtk-print-preview-command=mypreviewer %f' >"$XDG_CONFIG_HOME/gtk-3.0/settings.ini"
printf '%s\n' '[Settings]' 'gtk-print-preview-command=mypreviewer %f' >"$XDG_CONFIG_HOME/gtk-4.0/settings.ini"
bash "$leaf"
grep -Fxq 'gtk-print-preview-command=mypreviewer %f' <(settings gtk-3.0) || fail "a custom preview command is preserved" "$(settings gtk-3.0)"
grep -Fxq 'gtk-print-preview-command=mypreviewer %f' <(settings gtk-4.0) || fail "a custom preview command is preserved in GTK 4" "$(settings gtk-4.0)"
pass "first run leaves a custom print preview command alone"

# Without Omadoc there is nothing to point at.
reset
rm -f "$stubs/omadoc"
bash "$leaf"
[[ ! -e $XDG_CONFIG_HOME/gtk-3.0/settings.ini ]] || fail "no Omadoc means no preview command" "$(settings gtk-3.0)"
pass "first run writes no preview command when Omadoc is absent"
