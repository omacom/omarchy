#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

bin_dir="$work/bin"
mkdir -p "$bin_dir"
pkg_log="$work/pkg.log"

cat >"$bin_dir/omarchy-hw-pci" <<'SH'
#!/bin/bash
[[ ${FAKE_T2:-0} == "1" ]]
SH
cat >"$bin_dir/omarchy-hw-match" <<'SH'
#!/bin/bash
[[ ${FAKE_DMI:-} =~ $1 ]]
SH
cat >"$bin_dir/pacman" <<SH
#!/bin/bash
if [[ \$1 == "-Q" ]]; then
  [[ -s "$pkg_log" ]]
else
  printf '%s\\n' "\$*" >>"$pkg_log"
fi
SH
cat >"$bin_dir/sudo" <<'SH'
#!/bin/bash
exec "$@"
SH
chmod +x "$bin_dir"/*

export PATH="$bin_dir:$ROOT/bin:$PATH"
export OMARCHY_PKG_QUEUE_FILE="$pkg_log"
export OMARCHY_PATH="$ROOT"

# Non-T2 machine is a no-op
pw_dir="$work/pw-non-t2"
FAKE_T2=0 FAKE_DMI="MacBookAir9,1" OMARCHY_MBA9_1_PIPEWIRE_DIR="$pw_dir" \
  bash "$ROOT/install/hardware/apple/fix-mba9-1-mic-gain.sh"
[[ ! -e $pw_dir/90-apple-t2-mic-boost.conf ]] || fail "non-T2 machine wrote mic boost config"
[[ ! -s $pkg_log ]] || fail "non-T2 machine installed packages"
pass "non-T2 machine is untouched"

# Other T2 MacBook models are a no-op
pw_dir="$work/pw-mbp"
FAKE_T2=1 FAKE_DMI="MacBookPro16,1" OMARCHY_MBA9_1_PIPEWIRE_DIR="$pw_dir" \
  bash "$ROOT/install/hardware/apple/fix-mba9-1-mic-gain.sh"
[[ ! -e $pw_dir/90-apple-t2-mic-boost.conf ]] || fail "other T2 MacBook wrote MacBookAir9,1 mic boost config"
[[ ! -s $pkg_log ]] || fail "other T2 MacBook installed packages"
pass "non-MacBookAir9,1 T2 MacBook is untouched"

# MacBookAir9,1 writes PipeWire smart-filter drop-in and defers lsp-plugins-lv2
pw_dir="$work/pw-mba"
FAKE_T2=1 FAKE_DMI="MacBookAir9,1" OMARCHY_MBA9_1_PIPEWIRE_DIR="$pw_dir" \
  bash "$ROOT/install/hardware/apple/fix-mba9-1-mic-gain.sh"
conf="$pw_dir/90-apple-t2-mic-boost.conf"
[[ -f $conf ]] || fail "MacBookAir9,1 did not write mic boost config"
[[ $(stat -c %a "$conf") == "644" ]] || fail "mic boost config permissions must be 644" "$(stat -c %a "$conf")"
spa-json-dump "$conf" | jq -e '
  .["context.modules"][0].args |
  any(.["filter.graph"].nodes[]; .plugin == "http://lsp-plug.in/plugins/lv2/limiter_mono") and
  (.["playback.props"]["filter.smart.target"] == {"alsa.card_name":"Apple T2 Audio", "device.profile.name":"HiFi: Mic: source"})
' >/dev/null || fail "expected a limiter targeting only the built-in T2 microphone"
grep -Fqx 'lsp-plugins-lv2' "$pkg_log" || fail "expected deferred lsp-plugins-lv2 install" "$(cat "$pkg_log")"
pass "MacBookAir9,1 writes mic boost filter and defers lsp-plugins-lv2"

# First-boot deferred hardware mode installs lsp-plugins-lv2 immediately
unset OMARCHY_PKG_QUEUE_FILE
: >"$pkg_log"
FAKE_T2=1 FAKE_DMI="MacBookAir9,1" OMARCHY_IMAGE_DEFERRED_HARDWARE=1 OMARCHY_MBA9_1_PIPEWIRE_DIR="$pw_dir" \
  bash "$ROOT/install/hardware/apple/fix-mba9-1-mic-gain.sh"
grep -Eq '^-S .* lsp-plugins-lv2$' "$pkg_log" || fail "expected immediate lsp-plugins-lv2 install in deferred hardware mode" "$(cat "$pkg_log")"
pass "MacBookAir9,1 installs lsp-plugins-lv2 immediately in deferred hardware mode"
