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
submenu_routes=$(MENU_MODEL="$OMARCHY_PATH/shell/plugins/menu/MenuModel.js" node - "$OMARCHY_PATH/default/omarchy/omarchy-menu.jsonc" <<'JS'
const fs = require('fs')
const { execFileSync } = require('child_process')
const menu = require(process.env.MENU_MODEL)
const items = menu.parseMenuJsonc(fs.readFileSync(process.argv[2], 'utf8'))
const itemMap = Object.fromEntries(items.map(item => [item.id, item]))
const itemOrder = items.map(item => item.id)
const guardScript = menu.guardScript(itemMap)
const guardOutput = guardScript ? execFileSync('bash', ['-lc', guardScript], { encoding: 'utf8' }) : ''
const whenResults = {}
for (const line of guardOutput.split('\n')) {
  const lastColon = line.lastIndexOf(':')
  const tagColon = line.lastIndexOf(':', lastColon - 1)
  if (lastColon < 0 || tagColon < 0 || line.slice(tagColon + 1, lastColon) !== 'w') continue
  whenResults[line.slice(0, tagColon)] = line.slice(lastColon + 1) === '1'
}
const submenus = items.filter(item => {
  if (item.kind !== 'menu') return false
  if (!item.provider && !items.some(child => child.parent === item.id)) return false
  return menu.isVisible(itemMap, itemOrder, whenResults, item)
})
if (submenus.length === 0) process.exit(1)
for (const item of submenus) {
  const title = item.title || item.label
  const visibleChildren = items.filter(child => child.parent === item.id && menu.isVisible(itemMap, itemOrder, whenResults, child))
  const row = visibleChildren.find(child => (child.label || child.title) !== title) || visibleChildren[0]
  console.log([item.id, title, row ? (row.label || row.title) : '', item.provider || ''].join('\x1f'))
}
JS
) || fail "menu submenu routes can be parsed" "the menu definition did not yield any submenu routes"

provider_first_row() {
  local provider=$1

  case $provider in
    apps) echo "Activity Monitor" ;;
    fonts) omarchy-font-list | awk 'NF { print; exit }' ;;
    snapshots) omarchy-snapshot list | awk -F '\t' 'NF > 1 { sub(/ \(.*/, "", $2); print $2; exit }' ;;
    languages) omarchy-language list | awk -F '\t' 'NF > 2 { print $1; exit }' ;;
    kernels) omarchy-kernel list | awk 'NF { print; exit }' ;;
    users) omarchy-user-list | awk 'NF { print; exit }' ;;
    screensavers) jq -r '.["menu.screensaverTerminalEffects"]' "$OMARCHY_PATH/default/i18n/en/shell.json" ;;
    install-apps) omarchy-install-app --list | awk -F '\t' 'NF { print $1; exit }' ;;
    install-*) omarchy-install-catalog --list "${provider#install-}" | awk -F '\t' 'NF { print $1; exit }' ;;
  esac
}

while IFS=$'\x1f' read -r menu_id menu_title first_child_title provider; do
  [[ -n $menu_id && -n $menu_title ]] || continue
  if [[ -n $provider ]]; then
    menu_title=$(provider_first_row "$provider")
    [[ -n $menu_title ]] || fail "provider $provider has an expected row" "the visible provider returned no rows in the acceptance VM"
  elif [[ -n $first_child_title ]]; then
    menu_title=$first_child_title
  fi
  printf -v menu_payload '{"menu":"%s"}' "$menu_id"
  omarchy-shell shell hide omarchy.menu >/dev/null
  wait_until "previous submenu $menu_id closes" 10 layer_absent "omarchy-menu"
  omarchy-shell shell summon omarchy.menu "$menu_payload" >/dev/null
  wait_until "submenu $menu_id appears on the overlay" 15 layer_on_overlay "omarchy-menu"
  wait_until "submenu $menu_id opens" 15 screen_contains "$menu_title"
  screenshot "success-menu-submenu-${menu_id//./-}"
done <<<"$submenu_routes"

omarchy-shell shell hide omarchy.menu >/dev/null
wait_until "last submenu closes" 10 layer_absent "omarchy-menu"
omarchy-shell shell summon omarchy.menu '{"menu":"root"}' >/dev/null
wait_until "root menu reopens after submenu checks" 15 screen_contains "$(jq -r '.apps.label' "$OMARCHY_PATH/default/i18n/en/menu.json")"

wtype -k Down
sleep 1
screenshot "success-menu-02-appearance-selected"
wtype -k Return

wait_until "appearance submenu is visible" 15 screen_contains "Theme"
screenshot "success-menu-03-appearance-submenu"

# Select Menu Bar by label too, so a row added above it does not move the target.
wtype "Menu Bar"
sleep 1
wtype -k Return
wait_until "menu bar submenu is visible" 15 screen_contains "Position"
screenshot "success-menu-04-menu-bar-submenu"

# Select Position by label rather than row count: Hide and Show
# share the top slot while async menu guards settle.
wtype "Position"
sleep 1
wtype -k Return
wait_until "position submenu is visible" 15 screen_contains "Left"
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
