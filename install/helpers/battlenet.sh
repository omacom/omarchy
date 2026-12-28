# Battle.net keeps UMU's Proton files separate from Steam's compatibility tools.
# The isolated root lets UMU use its normal GE-Proton update and offline fallback
# behavior without accumulating releases alongside tools owned by Steam.

BATTLE_NET_DATA_HOME="$HOME/.local/share"
[[ ${XDG_DATA_HOME:-} == /* ]] && BATTLE_NET_DATA_HOME=$XDG_DATA_HOME
BATTLE_NET_UMU_FOLDERS_PATH="$BATTLE_NET_DATA_HOME/omarchy-battlenet"
BATTLE_NET_UMU_PROTON_DIR="$BATTLE_NET_UMU_FOLDERS_PATH/Steam/compatibilitytools.d"
BATTLE_NET_PROTON_LOCK="$BATTLE_NET_UMU_FOLDERS_PATH.lock"
BATTLE_NET_LEGACY_PROTON_DIR="$BATTLE_NET_DATA_HOME/Steam/compatibilitytools.d"
BATTLE_NET_SHARED_UMU="$BATTLE_NET_DATA_HOME/umu"

battlenet_proton_usable() {
  [[ -x $1/proton && -d $1/files ]]
}

battlenet_proton_paths() {
  local path

  for path in "$1"/GE-Proton*; do
    battlenet_proton_usable "$path" && printf '%s\n' "$path"
  done
}

battlenet_proton_prepare() {
  local latest legacy_link umu_dir="$BATTLE_NET_UMU_FOLDERS_PATH/umu"
  local -a managed=() legacy=()

  # UMU relocates its container runtime too. Reuse the existing runtime for offline launches.
  mkdir -p "$BATTLE_NET_UMU_PROTON_DIR" "$BATTLE_NET_SHARED_UMU"
  if [[ ! -d $umu_dir ]]; then
    ln -sT -- "$BATTLE_NET_SHARED_UMU" "$umu_dir" || [[ -d $umu_dir ]]
  fi

  mapfile -t managed < <(battlenet_proton_paths "$BATTLE_NET_UMU_PROTON_DIR")
  (( ${#managed[@]} > 0 )) && return 0

  mapfile -t legacy < <(battlenet_proton_paths "$BATTLE_NET_LEGACY_PROTON_DIR")
  if (( ${#legacy[@]} > 0 )); then
    latest=$(printf '%s\n' "${legacy[@]}" | sort -V | tail -n 1)
    legacy_link="$BATTLE_NET_UMU_PROTON_DIR/$(basename "$latest")"
  elif battlenet_proton_usable "$BATTLE_NET_SHARED_UMU/compatibilitytools/GE-Latest"; then
    legacy_link="$BATTLE_NET_UMU_PROTON_DIR/GE-Proton0-legacy"
    latest=$BATTLE_NET_SHARED_UMU/compatibilitytools/GE-Latest
  else
    return 0
  fi

  if [[ ! -e $legacy_link ]]; then
    ln -sT -- "$latest" "$legacy_link" || [[ -e $legacy_link ]]
  fi
}

battlenet_prefix_running() {
  local pid prefix

  for pid in $(pgrep -x wineserver); do
    prefix=$(tr '\0' '\n' 2>/dev/null </proc/"$pid"/environ | sed -n 's/^WINEPREFIX=//p')
    [[ -n $prefix && $(realpath "$prefix" 2>/dev/null) == "$(realpath "$HOME/Games/battlenet")" ]] && return 0
  done

  return 1
}

battlenet_proton_cleanup() (
  local newest path
  local -a managed=()

  flock -xn 9 || return 0
  # A child of this umu-run may have left wineserver running after the wrapper
  # exits. Keep every build until the prefix has no active wineserver.
  battlenet_prefix_running && return 0

  mapfile -t managed < <(battlenet_proton_paths "$BATTLE_NET_UMU_PROTON_DIR")
  (( ${#managed[@]} > 1 )) || return 0

  newest=$(printf '%s\n' "${managed[@]}" | sort -V | tail -n 1)
  for path in "${managed[@]}"; do
    [[ $path == "$newest" ]] || rm -rf -- "$path"
  done
) 9>"$BATTLE_NET_PROTON_LOCK"

battlenet_run() (
  local proton_lock path

  mkdir -p "${BATTLE_NET_PROTON_LOCK%/*}"
  exec {proton_lock}>"$BATTLE_NET_PROTON_LOCK"
  if flock -xn "$proton_lock" && ! battlenet_prefix_running; then
    # A cancelled update can leave a build directory that UMU would select.
    for path in "$BATTLE_NET_UMU_PROTON_DIR"/GE-Proton*; do
      if [[ -d $path || -L $path ]] && ! battlenet_proton_usable "$path"; then
        rm -rf -- "$path"
      fi
    done
  fi
  flock -s "$proton_lock"
  battlenet_proton_prepare
  # A second launch may still be using the previous build.
  trap 'exec {proton_lock}>&-; battlenet_proton_cleanup' EXIT
  UMU_FOLDERS_PATH="$BATTLE_NET_UMU_FOLDERS_PATH" PROTONPATH=GE-Proton umu-run "$@"
)
