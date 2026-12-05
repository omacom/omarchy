#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Stub omarchy-hw-x86, omarchy-hw-match, and sudo for isolated leaf testing.
mkdir -p "$test_tmp/bin" "$test_tmp/fw/ti/audio/tas2783"
for spkid in 0 1; do
  : >"$test_tmp/fw/ti/audio/tas2783/8EA2-${spkid}-0-0x9.bin.zst"
  : >"$test_tmp/fw/ti/audio/tas2783/8EA2-${spkid}-0-0xC.bin.zst"
done

# Synthetic efivarfs files: 4-byte attributes header + ASCII speaker ID byte.
printf '\x06\x00\x00\x000' >"$test_tmp/spkid-0"
printf '\x06\x00\x00\x001' >"$test_tmp/spkid-1"

cat >"$test_tmp/bin/omarchy-hw-x86" <<'EOF'
#!/bin/bash
exit 0
EOF
cat >"$test_tmp/bin/omarchy-hw-match" <<'EOF'
#!/bin/bash
[[ ${MOCK_MATCH:-0} == "1" ]]
EOF
cat >"$test_tmp/bin/sudo" <<'EOF'
#!/bin/bash
"$@"
EOF
chmod +x "$test_tmp/bin/omarchy-hw-x86" "$test_tmp/bin/omarchy-hw-match" "$test_tmp/bin/sudo"

# Non-matching machine is a no-op.
PATH="$test_tmp/bin:$PATH" MOCK_MATCH=0 \
  OMARCHY_HP_OMNIBOOK_FW_DIR="$test_tmp/fw" \
  OMARCHY_HP_OMNIBOOK_SPKID_EFIVAR="$test_tmp/spkid-1" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x-flip-audio.sh"
[[ ! -e $test_tmp/fw/8EA2-0-0x9.bin.zst && ! -e $test_tmp/fw/8EA2-0-0xC.bin.zst ]] ||
  fail "non-matching machine writes no firmware symlinks"
pass "non-matching machine writes no firmware symlinks"

# Missing HPSpeakerID EFI variable does not guess a speaker vendor.
PATH="$test_tmp/bin:$PATH" MOCK_MATCH=1 \
  OMARCHY_HP_OMNIBOOK_FW_DIR="$test_tmp/fw" \
  OMARCHY_HP_OMNIBOOK_SPKID_EFIVAR="$test_tmp/spkid-missing" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x-flip-audio.sh"
[[ ! -e $test_tmp/fw/8EA2-0-0x9.bin.zst && ! -e $test_tmp/fw/8EA2-0-0xC.bin.zst ]] ||
  fail "missing HPSpeakerID writes no firmware symlinks"
pass "missing HPSpeakerID writes no firmware symlinks"

# HPSpeakerID=1 links speaker ID 1 blobs.
PATH="$test_tmp/bin:$PATH" MOCK_MATCH=1 \
  OMARCHY_HP_OMNIBOOK_FW_DIR="$test_tmp/fw" \
  OMARCHY_HP_OMNIBOOK_SPKID_EFIVAR="$test_tmp/spkid-1" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x-flip-audio.sh"
[[ $(readlink "$test_tmp/fw/8EA2-0-0x9.bin.zst") == "ti/audio/tas2783/8EA2-1-0-0x9.bin.zst" &&
   $(readlink "$test_tmp/fw/8EA2-0-0xC.bin.zst") == "ti/audio/tas2783/8EA2-1-0-0xC.bin.zst" ]] ||
  fail "HPSpeakerID=1 creates speaker-ID-1 firmware symlinks"
pass "HPSpeakerID=1 creates speaker-ID-1 firmware symlinks"

# Re-running does not overwrite an existing 3-field firmware file.
rm "$test_tmp/fw/8EA2-0-0x9.bin.zst"
: >"$test_tmp/fw/8EA2-0-0x9.bin"
PATH="$test_tmp/bin:$PATH" MOCK_MATCH=1 \
  OMARCHY_HP_OMNIBOOK_FW_DIR="$test_tmp/fw" \
  OMARCHY_HP_OMNIBOOK_SPKID_EFIVAR="$test_tmp/spkid-1" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x-flip-audio.sh"
[[ -f $test_tmp/fw/8EA2-0-0x9.bin && ! -e $test_tmp/fw/8EA2-0-0x9.bin.zst ]] ||
  fail "re-run preserves existing 3-field firmware files"
pass "re-run preserves existing 3-field firmware files"

# HPSpeakerID=0 links speaker ID 0 blobs.
rm -f "$test_tmp/fw/8EA2-0-0x9.bin" "$test_tmp/fw/8EA2-0-0xC.bin.zst"
PATH="$test_tmp/bin:$PATH" MOCK_MATCH=1 \
  OMARCHY_HP_OMNIBOOK_FW_DIR="$test_tmp/fw" \
  OMARCHY_HP_OMNIBOOK_SPKID_EFIVAR="$test_tmp/spkid-0" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x-flip-audio.sh"
[[ $(readlink "$test_tmp/fw/8EA2-0-0x9.bin.zst") == "ti/audio/tas2783/8EA2-0-0-0x9.bin.zst" &&
   $(readlink "$test_tmp/fw/8EA2-0-0xC.bin.zst") == "ti/audio/tas2783/8EA2-0-0-0xC.bin.zst" ]] ||
  fail "HPSpeakerID=0 creates speaker-ID-0 firmware symlinks"
pass "HPSpeakerID=0 creates speaker-ID-0 firmware symlinks"

# Live non-destructive ALSA UCM2 parse check gated strictly to board 8EA2.
board_name=$(cat /sys/class/dmi/id/board_name 2>/dev/null || true)
amdsdw_card=""
if [[ $board_name == "8EA2" && -r /proc/asound/cards ]] &&
   grep -q 'HP-HPOmniBookXFlipLaptop16_cc0xxx-Type1ProductConfigId-8EA2' /proc/asound/cards; then
  for card_id in /proc/asound/card*/id; do
    if [[ -r $card_id && $(<"$card_id") == "amdsoundwire" ]]; then
      amdsdw_card=${card_id#/proc/asound/card}
      amdsdw_card=${amdsdw_card%/id}
      break
    fi
  done
fi

if [[ -n $amdsdw_card && -d /usr/share/alsa/ucm2 ]] && command -v alsaucm >/dev/null 2>&1; then
  ucm_overlay="$test_tmp/ucm2-overlay"
  cp -a /usr/share/alsa/ucm2 "$ucm_overlay"
  cp -a "$ROOT/default/alsa/ucm2/." "$ucm_overlay/"

  # Prove ALSA selects the HP OmniBook X Flip profile (not generic amd-soundwire
  # or another board): strip the generic fallback and verify HiFi still loads.
  rm -f "$ucm_overlay/conf.d/amd-soundwire/amd-soundwire.conf"

  verbs=$(ALSA_CONFIG_UCM2="$ucm_overlay" alsaucm -c "hw:$amdsdw_card" list _verbs)
  grep -q 'HiFi' <<<"$verbs" || fail "8EA2 selects HP-OmniBook-X-Flip HiFi verb" "$verbs"
  pass "8EA2 selects HP-OmniBook-X-Flip HiFi verb"

  dump=$(ALSA_CONFIG_UCM2="$ucm_overlay" alsaucm -c "hw:$amdsdw_card" dump text)
  if grep -q 'Device\.Speaker' <<<"$dump" &&
     grep -q 'Device\.Headphones' <<<"$dump" &&
     grep -q 'Device\.Mic' <<<"$dump" &&
     grep -q 'Device\.Headset' <<<"$dump" &&
     grep -q 'JackControl "Headphone Jack"' <<<"$dump" &&
     grep -q 'JackControl "Headset Mic Jack"' <<<"$dump" &&
     grep -q 'PlaybackPCM ".*hw:amdsoundwire,2"' <<<"$dump" &&
     grep -q 'PlaybackPCM ".*hw:amdsoundwire"' <<<"$dump" &&
     grep -q 'CapturePCM ".*hw:amdsoundwire,4"' <<<"$dump" &&
     grep -q 'CapturePCM ".*hw:amdsoundwire,1"' <<<"$dump" &&
     ! grep -q ',3"' <<<"$dump"; then
    pass "8EA2 HP-OmniBook-X-Flip UCM2 maps Speaker/Headphones/Mic/Headset on PCM 2/0/4/1 and omits PCM 3"
  else
    fail "8EA2 HP-OmniBook-X-Flip UCM2 maps Speaker/Headphones/Mic/Headset on PCM 2/0/4/1 and omits PCM 3" "$dump"
  fi
else
  skip "not running on HP OmniBook X Flip 16 (8EA2) with alsaucm; skipping live UCM2 parse check"
fi
