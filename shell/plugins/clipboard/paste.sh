#!/bin/bash

# Shared overlay-dismiss, origin-window refocus, and paste helpers sourced by
# omarchy-menu-emoji-insert, omarchy-clipboard-paste-text, and
# omarchy-clipboard-paste-file.

origin_target=""
origin_class=""

normalize_origin() {
  local raw="${1,,}"

  [[ $raw =~ ^(0x)?[0-9a-f]+$ ]] || return 1
  [[ $raw == 0x* ]] || raw="0x$raw"
  origin_target="$raw"
}

active_window_class() {
  hyprctl activewindow -j 2>/dev/null | jq -r '.class // ""' 2>/dev/null || true
}

origin_focused() {
  local info active

  [[ -n $origin_target ]] || return 0
  info=$(hyprctl activewindow -j 2>/dev/null) || return 1
  active=$(jq -r '.address // ""' <<<"$info" 2>/dev/null) || return 1
  active=${active,,}
  if [[ $active != "$origin_target" ]]; then
    return 1
  fi
  origin_class=$(jq -r '.class // ""' <<<"$info" 2>/dev/null || true)
  return 0
}

origin_window_exists() {
  local clients

  [[ -n $origin_target ]] || return 0
  clients=$(hyprctl clients -j 2>/dev/null) || return 0
  jq -e --arg target "$origin_target" 'any(.[]; ((.address // "") | ascii_downcase) == $target)' <<<"$clients" >/dev/null 2>&1
}

# An exclusive layer can take the keystroke while activewindow still reports the
# origin. Unreadable layers count as open, so a failed query never pastes.
overlays_closed() {
  local layers

  layers=$(hyprctl layers -j 2>/dev/null) || return 1
  jq -e 'all(.. | objects; .namespace? | IN(
    "omarchy-menu", "omarchy-emojis", "omarchy-clipboard", "omarchy-dock-apps",
    "omarchy-image-selector", "omarchy-keyboard-panel", "omarchy-reminders",
    "omarchy-polkit", "omarchy-fingerprint", "omarchy-disk-lock", "omarchy-recovery-key",
    "omarchy-network-qr", "omarchy-network-speedtest", "omarchy-disk-speedtest",
    "omarchy-lock-preview", "omarchy-shutdown"
  ) | not)' <<<"$layers" >/dev/null 2>&1
}

wait_for_overlay_close() {
  local attempt

  for attempt in {1..25}; do
    if overlays_closed; then
      sleep 0.03
      return 0
    fi
    sleep 0.02
  done

  return 1
}

# Callers without an origin window may be pasting into an open menu.
origin_ready() {
  [[ -n $origin_target ]] || return 0
  origin_focused && overlays_closed
}

focus_origin_window() {
  # Suppress pointer warps atomically inside a single Hyprland eval tick so
  # restoring the origin window never jumps the cursor or leaks no_warps=true.
  hyprctl eval "local prev = hl.get_config('cursor.no_warps') == true; hl.config({ cursor = { no_warps = true } }); local ok = pcall(hl.dispatch, hl.dsp.focus({ window = 'address:$origin_target' })); hl.config({ cursor = { no_warps = prev } }); if not ok then error('focus failed') end" >/dev/null 2>&1 ||
    hyprctl dispatch "hl.dsp.focus({ window = \"address:$origin_target\" })" >/dev/null 2>&1 ||
    hyprctl dispatch focuswindow "address:$origin_target" >/dev/null 2>&1 || true
}

refocus_origin() {
  local attempt

  [[ -n $origin_target ]] || return 0

  for attempt in {1..15}; do
    if origin_focused; then
      return 0
    fi
    if ! origin_window_exists; then
      return 1
    fi
    focus_origin_window
    sleep 0.04
  done

  origin_focused
}

paste_clipboard() {
  local mode="${1:---universal}"
  local target_class=""

  origin_ready || return 1
  if [[ -n $origin_target ]]; then
    target_class="$origin_class"
  else
    target_class=$(active_window_class)
  fi

  # Graphical Emacs binds Ctrl+V to scroll-up-command and Shift+Insert to yank.
  if [[ $mode == "--universal" && ${target_class,,} != "emacs" ]]; then
    if hyprctl dispatch 'o.universal_paste' >/dev/null 2>&1; then
      return 0
    fi
    origin_ready || return 1
  fi

  wtype -M shift -k Insert -m shift 2>/dev/null || true
}
