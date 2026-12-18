#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/bin" "$tmp/home" "$tmp/dots"

for cmd in omarchy-pkg-add omarchy-cmd-missing omarchy-webapp-install omarchy-launch-webapp; do
  printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/$cmd"
done

cat >"$tmp/bin/systemctl" <<SH
#!/bin/bash
conf="\${XDG_CONFIG_HOME:-\$HOME/.config}/sunshine/sunshine.conf"
if [[ -f \$conf ]]; then
  cp "\$conf" "$tmp/conf-at-systemctl"
else
  rm -f "$tmp/conf-at-systemctl"
fi
SH

chmod +x "$tmp/bin/"*

run_installer() {
  rm -f "$tmp/conf-at-systemctl"
  HOME="$tmp/home" PATH="$tmp/bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-install-service-sunshine" >/dev/null
}

conf="$tmp/home/.config/sunshine/sunshine.conf"

# Fresh install writes capture = wlr before starting Sunshine.
run_installer
[[ -f $tmp/conf-at-systemctl ]] ||
  fail "omarchy-install-service-sunshine creates sunshine.conf before starting the service"
grep -Fxq "capture = wlr" "$tmp/conf-at-systemctl" ||
  fail "omarchy-install-service-sunshine writes capture = wlr before starting the service" "$(<"$tmp/conf-at-systemctl")"
pass "omarchy-install-service-sunshine writes capture = wlr before starting the service"

# Re-running the installer does not duplicate capture = wlr.
run_installer
count=$(grep -Ec '^[[:space:]]*capture[[:space:]]*=' "$conf")
(( count == 1 )) ||
  fail "omarchy-install-service-sunshine is idempotent on repeated runs" "$(<"$conf")"
pass "omarchy-install-service-sunshine does not duplicate capture setting"

# Existing explicit capture setting is preserved.
printf 'min_log_level = debug\ncapture = kms\n' >"$conf"
run_installer
[[ $(<"$conf") == $'min_log_level = debug\ncapture = kms' ]] ||
  fail "omarchy-install-service-sunshine preserves an existing capture setting" "$(<"$conf")"
pass "omarchy-install-service-sunshine preserves existing capture setting"

# Existing symlinked config with a comment and no trailing newline gets capture = wlr on a new line.
printf '# capture = kms\nmin_log_level = info' >"$tmp/dots/sunshine.conf"
ln -sfn "$tmp/dots/sunshine.conf" "$conf"
run_installer
[[ -L $conf ]] ||
  fail "omarchy-install-service-sunshine preserves symlinked sunshine.conf"
[[ $(<"$tmp/dots/sunshine.conf") == $'# capture = kms\nmin_log_level = info\ncapture = wlr' ]] ||
  fail "omarchy-install-service-sunshine appends capture = wlr on a new line through symlink" "$(<"$tmp/dots/sunshine.conf")"
pass "omarchy-install-service-sunshine appends capture = wlr cleanly to symlinked config"
