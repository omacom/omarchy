#!/bin/bash

origin_focused() {
  origin_class=$(hyprctl activewindow -j 2>/dev/null | jq -er --arg target "$target" 'select(.address == $target) | .class // ""')
}

overlays_closed() {
  # An exclusive layer can take the keystroke while activewindow still reports the origin.
  local layers
  layers=$(hyprctl layers -j 2>/dev/null) || return 1
  jq -e 'all(.. | objects; .namespace | IN(
    "omarchy-clipboard", "omarchy-menu", "omarchy-dock-apps", "omarchy-emojis",
    "omarchy-keyboard-panel", "omarchy-image-selector", "omarchy-reminders", "omarchy-polkit",
    "omarchy-fingerprint", "omarchy-disk-lock", "omarchy-recovery-key", "omarchy-network-qr",
    "omarchy-network-speedtest", "omarchy-disk-speedtest", "omarchy-lock-preview", "omarchy-shutdown"
  ) | not)' <<<"$layers" >/dev/null
}

refocus_origin() {
  # The overlay holds keyboard focus until it closes. Then follow_mouse can
  # focus the tile under the pointer before the original window gets input.
  sleep 0.15
  [[ -n $target ]] || return 0

  target=${target,,}
  [[ $target =~ ^(0x)?[0-9a-f]+$ ]] || return 1
  [[ $target == 0x* ]] || target="0x$target"

  for _ in {1..15}; do
    if origin_focused; then
      overlays_closed && return 0
    elif overlays_closed; then
      # Restore focus without moving the pointer to the other tile.
      hyprctl eval "
        local focus = hl.dsp.focus({ window = \"address:$target\" })
        if hl.get_config('cursor.no_warps') then return hl.dispatch(focus) end
        hl.config({ cursor = { no_warps = true } })
        local ok, result = pcall(hl.dispatch, focus)
        hl.config({ cursor = { no_warps = false } })
        if not ok then error(result) end
        return result
      " >/dev/null 2>&1 ||
        hyprctl dispatch "hl.dsp.focus({ window = \"address:$target\" })" >/dev/null 2>&1 ||
          hyprctl dispatch focuswindow "address:$target" >/dev/null 2>&1
    fi
    sleep 0.04
  done
  origin_focused && overlays_closed
}

paste_clipboard() {
  # Graphical Emacs binds Ctrl+V to scroll-up-command and Shift+Insert to yank.
  if [[ -n $target && $1 == "--universal" && ${origin_class,,} != "emacs" ]]; then
    hyprctl dispatch 'o.universal_paste' >/dev/null 2>&1 && return
    origin_focused || return 0
    overlays_closed || return 0
  fi
  wtype -M shift -k Insert -m shift 2>/dev/null || true
}
