echo "Move from Voxtype to Omarchy Dictation, or keep Voxtype working for those who set it up their own way"

omarchy-cmd-present voxtype || exit 0

# Whoever never changed the config Omarchy gave them moves to Omarchy Dictation.
# These are all it has shipped, and the first one after 1776617403 changed it.
untouched="8d3891aa3657a20452896244a15982301b841aa98a2ec188e9c5a6e19f9df354
6d36aeaf5b1623957dd0c8842ea1ef2a0fb84af9d5a21798da4ab0fb641dd584
0026bc1a85b92439e79a39f8a12a47f4148e91824c0c3ed893f77ba15a6902c3
2cf51ad1519304a36dda4517c6f8b3dc4b12a1ebd795c46388a40f3e7ca9150f
8c65099e517e09aa4aa839f62fce24b183040a3ce0cfa0f85f79c278cde179d4"
config="$HOME/.config/voxtype/config.toml"

if [[ $(omarchy-default-dictation 2>/dev/null) == "voxtype" && -f $config ]] && grep -qxF "$(sha256sum <"$config" | cut -d ' ' -f 1)" <<<"$untouched"; then
  packages=(omarchy-dictation)
  if omarchy-hw-intel-ptl; then
    packages+=(omarchy-dictation-npu)
  fi
  if omarchy-pkg-add-curated "${packages[@]}" && omarchy-dictation-use dictate; then
    systemctl --user disable --now voxtype.service || true
    # Omarchy's example bindings had a key for Voxtype.
    bindings="$HOME/.config/hypr/bindings.lua"
    if [[ -f $bindings ]]; then
      sed -i --follow-symlinks -E 's/voxtype record (start|stop|toggle)/omarchy dictation \1/' "$bindings"
    fi
    omarchy-notification-send -g  "$(omarchy-i18n dictation.dictateReady)" "$(omarchy-i18n dictation.hint)" || true
    exit 0
  fi
fi

# Everyone else keeps Voxtype.
adapter="$HOME/.local/bin/omarchy-dictation-voxtype"
[[ ! -e $adapter ]] || exit 0

mkdir -p "${adapter%/*}"
cat > "$adapter" <<'SH'
#!/bin/bash

# Lets `omarchy dictation` and its hotkeys record with Voxtype. This file is
# yours: Omarchy put it here once and doesn't update it.

start_recording() {
  # Voxtype may use a voice model of `omarchy models`, which this starts if it is stopped.
  if [[ $(voxtype config get engine) == "whisper" && $(voxtype config get whisper.mode) == "remote" && $(voxtype config get whisper.remote_endpoint) == http://127.0.0.1:* ]]; then
    omarchy-local-ai resolve voice --model "$(voxtype config get whisper.remote_model)"
  fi &>/dev/null &
  voxtype record start
}

case "${1:-}" in
  start) start_recording ;;
  toggle)
    case "$(voxtype status)" in
      recording|streaming) voxtype record stop ;;
      *) start_recording ;;
    esac
    ;;
  stop)
    if command -v voxtype >/dev/null && [[ $(voxtype status) != "stopped" ]]; then
      voxtype record stop
    fi
    ;;
  *) echo "Usage: omarchy dictation <start|stop|toggle>" >&2; exit 1 ;;
esac
SH
chmod +x "$adapter"
