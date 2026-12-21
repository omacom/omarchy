# Battle.net keeps UMU's Proton files separate from Steam's compatibility tools.
# The isolated root lets UMU use its normal GE-Proton update and offline fallback
# behavior without accumulating releases alongside tools owned by Steam.

BATTLE_NET_UMU_FOLDERS_PATH="$HOME/.local/share/omarchy/battlenet"
BATTLE_NET_UMU_PROTON_DIR="$BATTLE_NET_UMU_FOLDERS_PATH/Steam/compatibilitytools.d"
BATTLE_NET_LEGACY_PROTON_DIR="$HOME/.local/share/Steam/compatibilitytools.d"
BATTLE_NET_LEGACY_UMU_PROTON="$HOME/.local/share/umu/compatibilitytools/GE-Latest"

battlenet_proton_paths() {
  local directory=$1
  local path

  while IFS= read -r path; do
    [[ -d $path ]] && printf '%s\n' "$path"
  done < <(compgen -G "$directory/GE-Proton*" || true)
}

battlenet_proton_prepare() {
  local latest legacy_link
  local -a managed=() legacy=()

  mkdir -p "$BATTLE_NET_UMU_PROTON_DIR"
  mapfile -t managed < <(battlenet_proton_paths "$BATTLE_NET_UMU_PROTON_DIR")
  (( ${#managed[@]} > 0 )) && return 0

  mapfile -t legacy < <(battlenet_proton_paths "$BATTLE_NET_LEGACY_PROTON_DIR")
  if (( ${#legacy[@]} > 0 )); then
    latest=$(printf '%s\n' "${legacy[@]}" | sort -V | tail -n 1)
    legacy_link="$BATTLE_NET_UMU_PROTON_DIR/$(basename "$latest")"
  elif [[ -d $BATTLE_NET_LEGACY_UMU_PROTON ]]; then
    legacy_link="$BATTLE_NET_UMU_PROTON_DIR/GE-Proton0-legacy"
    latest=$BATTLE_NET_LEGACY_UMU_PROTON
  else
    return 0
  fi

  [[ -e $legacy_link || -L $legacy_link ]] || ln -s -- "$latest" "$legacy_link"
}

battlenet_prefix_running() {
  local pid prefix

  for pid in $(pgrep -x wineserver); do
    prefix=$(tr '\0' '\n' </proc/"$pid"/environ 2>/dev/null | sed -n 's/^WINEPREFIX=//p')
    [[ -n $prefix && $(realpath "$prefix" 2>/dev/null) == "$(realpath "$HOME/Games/battlenet")" ]] && return 0
  done

  return 1
}

battlenet_proton_cleanup() {
  local newest path
  local -a managed=()

  # A child of this umu-run may have left wineserver running after the wrapper
  # exits. Keep every build until the prefix has no active wineserver.
  battlenet_prefix_running && return 0

  mapfile -t managed < <(battlenet_proton_paths "$BATTLE_NET_UMU_PROTON_DIR")
  (( ${#managed[@]} > 1 )) || return 0

  newest=$(printf '%s\n' "${managed[@]}" | sort -V | tail -n 1)
  for path in "${managed[@]}"; do
    [[ $path == "$newest" ]] || rm -rf -- "$path"
  done
}
