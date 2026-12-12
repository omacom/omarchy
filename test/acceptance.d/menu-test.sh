#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

CONFIG_FILE="$HOME/.config/omarchy/shell.json"
DEFAULTS_FILE="$OMARCHY_PATH/config/omarchy/shell.json"
config_backup=$(mktemp)
config_existed=0

if [[ -f $CONFIG_FILE ]]; then
  cp "$CONFIG_FILE" "$config_backup"
  config_existed=1
fi

restore_bar_config() {
  omarchy-shell shell hide omarchy.menu >/dev/null 2>&1 || true

  if ((config_existed)); then
    mkdir -p "$(dirname "$CONFIG_FILE")"
    cp "$config_backup" "$CONFIG_FILE"
  else
    rm -f "$CONFIG_FILE"
  fi

  omarchy-shell shell reloadConfig >/dev/null 2>&1 || true
  rm -f "$config_backup"
}

trap restore_bar_config EXIT

bar_is_vertical() {
  local width height

  read -r width height < <(hyprctl -j layers | jq -r '
    [.. | objects | select(.namespace? == "omarchy-bar")][0]
    | [.w, .h] | @tsv
  ')

  [[ $width =~ ^[0-9]+$ && $height =~ ^[0-9]+$ ]] && ((width < height))
}

bar_is_horizontal() {
  local width height

  read -r width height < <(hyprctl -j layers | jq -r '
    [.. | objects | select(.namespace? == "omarchy-bar")][0]
    | [.w, .h] | @tsv
  ')

  [[ $width =~ ^[0-9]+$ && $height =~ ^[0-9]+$ ]] && ((width > height))
}

bar_position_is() {
  local expected="$1"

  [[ $(jq -r '.bar.position // "top"' "$CONFIG_FILE") == $expected ]]
}

source_file=$DEFAULTS_FILE
((config_existed)) && source_file=$CONFIG_FILE
original_position=$(jq -r '.bar.position // "top"' "$source_file")

omarchy-shell shell summon omarchy.menu '{"menu":"root"}' >/dev/null
wait_until "root menu opens" 15 layer_on_overlay "omarchy-menu"
wait_until "root menu content is visible" 15 screen_contains "Apps"
screenshot "success-menu-01-root"

# Open every shipped submenu that has child rows or a runtime provider. This
# exercises each route through the actual shell menu in the acceptance VM.
while IFS=$'\t' read -r menu_id menu_title; do
  [[ -n $menu_id && -n $menu_title ]] || continue
  printf -v menu_payload '{"menu":"%s"}' "$menu_id"
  omarchy-shell shell summon omarchy.menu "$menu_payload" >/dev/null
  wait_until "submenu $menu_id opens" 15 screen_contains "$menu_title"
done < <(node - "$DEFAULTS_FILE" <<'JS'
const fs = require('fs')
const menu = require(process.env.OMARCHY_PATH + '/shell/plugins/menu/MenuModel.js')
const items = menu.parseMenuJsonc(fs.readFileSync(process.argv[2], 'utf8'))
const submenuIds = new Set(items.filter(item => item.kind === 'menu' && item.provider).map(item => item.id))
for (const item of items) {
  if (item.kind !== 'menu') continue
  if (items.some(child => child.parent === item.id)) submenuIds.add(item.id)
}
for (const item of items) {
  if (submenuIds.has(item.id)) console.log(item.id + '\t' + (item.title || item.label))
}
JS
)

omarchy-shell shell summon omarchy.menu '{"menu":"root"}' >/dev/null
wait_until "root menu reopens after submenu checks" 15 screen_contains "Apps"

omarchy-shell shell summon omarchy.menu '{"menu":"apps"}' >/dev/null
wait_until "Apps provider submenu opens" 15 layer_on_overlay "omarchy-menu"
wait_until "Apps provider rows are visible" 20 screen_contains "Activity Monitor"
screenshot "success-menu-02-apps-submenu"
omarchy-shell shell summon omarchy.menu '{"menu":"root"}' >/dev/null
wait_until "root menu reopens after Apps" 15 screen_contains "Appearance"

wtype -k Down
sleep 1
screenshot "success-menu-02-appearance-selected"
wtype -k Return

wait_until "appearance submenu is visible" 15 screen_contains "Theme"
screenshot "success-menu-03-appearance-submenu"

wtype -k Down -k Down -k Down -k Down -k Return
wait_until "menu bar submenu is visible" 15 screen_contains "Position Bar"
screenshot "success-menu-04-menu-bar-submenu"

# Select Position Bar by label rather than row count: Hide Bar and Show Bar
# share the top slot while async menu guards settle.
wtype "Position Bar"
sleep 1
wtype -k Return
wait_until "position submenu is visible" 15 screen_contains "Left Bar"
screenshot "success-menu-05-position-submenu"

wtype -k Down -k Down -k Return
wait_until "menu bar position changes to left" 20 bar_position_is "left"
wait_until "menu bar becomes vertical" 20 bar_is_vertical
wait_until "menu closes after selecting a position" 15 layer_absent "omarchy-menu"
screenshot "success-menu-06-bar-left"

if ((config_existed)); then
  cp "$config_backup" "$CONFIG_FILE"
else
  rm -f "$CONFIG_FILE"
fi
omarchy-shell shell reloadConfig >/dev/null

if [[ $original_position == "left" || $original_position == "right" ]]; then
  wait_until "menu bar restores its original vertical position" 20 bar_is_vertical
else
  wait_until "menu bar restores its original horizontal position" 20 bar_is_horizontal
fi
screenshot "success-menu-07-bar-restored"

trap - EXIT
restore_bar_config
