#!/bin/bash

origin_focused() {
  origin_class=$(hyprctl activewindow -j 2>/dev/null | jq -er --arg target "$target" 'select(.address == $target) | .class // ""')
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
    origin_focused && return 0
    hyprctl dispatch "hl.dsp.focus({ window = \"address:$target\" })" >/dev/null 2>&1 ||
      hyprctl dispatch focuswindow "address:$target" >/dev/null 2>&1
    sleep 0.04
  done
  origin_focused
}

paste_clipboard() {
  # Graphical Emacs binds Ctrl+V to scroll-up-command and Shift+Insert to yank.
  if [[ -n $target && $1 == "--universal" && ${origin_class,,} != "emacs" ]]; then
    hyprctl dispatch 'o.universal_paste' >/dev/null 2>&1 && return
    origin_focused || return 0
  fi
  wtype -M shift -k Insert -m shift 2>/dev/null || true
}
