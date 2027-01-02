#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
unset SYSTEMD_SLEEP_ACTION

# Exercise a private copy without privileges, hardware or resume delays.
sed -e 's|/run/omarchy-force-igpu-integrated|./marker|g' \
  -e 's|/etc/supergfxd.conf|./supergfxd.conf|g' \
  -e 's|/usr/bin/supergfxctl|./supergfxctl|g' \
  -e 's/ -o root -g root / /' -e 's/sleep 4/sleep 0/' \
  "$ROOT/default/systemd/system-sleep/force-igpu" >hook

cat >supergfxctl <<'EOF'
#!/bin/bash
echo "$*" >>calls
case "$1" in
  -m)
    [[ $2 == "Integrated" && -e fail-restore ]] && exit 1
    printf '{"mode": "%s"}\n' "$2" >supergfxd.conf
    ;;
  -g) cut -d '"' -f4 supergfxd.conf ;;
esac
EOF
chmod +x supergfxctl

failed_resume() {
  echo '{"mode": "Integrated"}' >supergfxd.conf
  touch fail-restore
  bash hook pre hibernate
  if bash hook post hibernate 2>/dev/null; then
    fail "a failed Integrated restore is reported"
  fi
  rm fail-restore
  [[ -f marker && $(./supergfxctl -g) == "Vfio" ]] || fail "a failed restore retains the retry marker in Vfio"
}

failed_resume
bash hook pre suspend
bash hook post suspend
[[ ! -e marker && $(./supergfxctl -g) == "Integrated" ]] || fail "the next resume retries Integrated"
pass "force-igpu retries a failed hibernate restore on the next resume"

failed_resume
./supergfxctl -m Hybrid
: >calls
bash hook pre hibernate
bash hook post hibernate
[[ ! -e marker && ! -s calls ]] || fail "a stale retry overrides a new Hybrid selection" "$(cat calls)"
pass "force-igpu cancels a stale restore after switching to Hybrid"
