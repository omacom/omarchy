echo "Take the T2 Mac packages from the Omarchy repository"

# Omarchy builds linux-t2 and the T2 support packages in its own repository
# now, so the extra repository T2 installs used to add is no longer needed.
# Done once per machine; other users find the marker.
marker="${OMARCHY_T2_REPO_MARKER:-/var/lib/omarchy/migrations/1794859637}"
[[ ! -e $marker ]] || exit 0

pacman_conf=/etc/pacman.conf
old_repo=arch-mact2
t2_packages=(linux-t2 linux-t2-headers apple-t2-audio-config apple-bcm-firmware-fetcher t2fanrd)

repos=$(pacman-conf --repo-list)
grep -qx "$old_repo" <<<"$repos" || exit 0

# Every installed T2 package must come from [omarchy]. Reinstall them from
# there by name first, while the old repository is still configured, so a
# failed transaction leaves this migration pending with nothing removed.
targets=()
for pkg in "${t2_packages[@]}"; do
  # pacman -Q also answers for a package that only provides the name, like
  # t2bce_audio-alsa-ucm-conf for apple-t2-audio-config; leave those alone.
  [[ $(pacman -Qq -- "$pkg" 2>/dev/null) == "$pkg" ]] || continue
  if ! pacman -Si "omarchy/$pkg" &>/dev/null; then
    echo "omarchy/$pkg is not available on this channel yet; leaving the $old_repo repository in place" >&2
    exit 1
  fi
  targets+=("omarchy/$pkg")
done
if (( ${#targets[@]} )); then
  sudo pacman -S --noconfirm "${targets[@]}"
fi

# Walk pacman.conf and its Include files (whole-line '#' comments only,
# canonical paths) to find every file defining [arch-mact2].
canon=$(realpath -e -- "$pacman_conf")
conf_files=("$canon")
declare -A seen=(["$canon"]=1)
holders=()

for (( i = 0; i < ${#conf_files[@]}; i++ )); do
  file=${conf_files[i]}
  if awk -v want="[$old_repo]" '{ h=$0; gsub(/^[[:space:]]+|[[:space:]]+$/, "", h) } h == want { found=1 } END { exit !found }' "$file"; then
    holders+=("$file")
  fi
  includes=$(awk '/^[[:space:]]*#/ { next } /^[[:space:]]*Include[[:space:]]*=/ { sub(/^[^=]*=[[:space:]]*/, ""); sub(/[[:space:]]+$/, ""); print }' "$file")
  while IFS= read -r pattern; do
    [[ -n $pattern ]] || continue
    mapfile -t matches < <(compgen -G "$pattern" || true)
    for match in "${matches[@]}"; do
      [[ -f $match ]] && canon=$(realpath -e -- "$match") && [[ -z ${seen[$canon]:-} ]] || continue
      seen[$canon]=1
      conf_files+=("$canon")
    done
  done <<<"$includes"
done

if (( ${#holders[@]} == 0 )); then
  echo "Could not find [$old_repo] in ${conf_files[*]}; remove it by hand and rerun omarchy-migrate" >&2
  exit 1
fi

# Strip [arch-mact2] in one privileged pass with dot-prefixed temp files
# (invisible to Include globs) and restore originals if pacman-conf disagrees.
sudo bash -euo pipefail -s -- "$old_repo" "$marker" "${holders[@]}" <<'EOF'
old_repo=$1 marker=$2; shift 2
exec {lock_fd}>/run/omarchy-t2-repo-migration.lock
flock "$lock_fd"
[[ ! -e $marker ]] || exit 0

backup_dir=/var/lib/omarchy/t2-repo-backup
saved=$(mktemp -d)
targets=()
tmp=""

put_file() {
  local src=$1 dst=$2 ref=$3 t
  t=$(mktemp "$(dirname -- "$dst")/.$(basename -- "$dst").XXXXXX") || return 1
  tmp=$t
  if cat -- "$src" >"$t" && chown --reference="$ref" "$t" && chmod --reference="$ref" "$t" && mv -f -T -- "$t" "$dst"; then
    tmp=""
    return 0
  fi
  rm -f -- "$t"
  tmp=""
  return 1
}

cleanup() {
  trap '' HUP INT TERM
  set +e
  [[ -n $tmp ]] && rm -f -- "$tmp"
  local ok=1 i
  if [[ ! -e $marker ]]; then
    for i in "${!targets[@]}"; do
      put_file "$saved/$i" "${targets[i]}" "$saved/$i" || ok=0
    done
  fi
  if (( ok )); then
    rm -rf -- "$saved"
  else
    echo "Warning: rollback failed; originals kept in $saved" >&2
  fi
}
trap cleanup EXIT
# Wait for any in-flight rename before cleanup checks the marker.
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 143' TERM

trim_line() {
  local s=$1
  s=${s#"${s%%[![:space:]]*}"}
  s=${s%"${s##*[![:space:]]}"}
  REPLY=$s
}

# Walk an Include pattern the way pacman parses ini files (CWD-relative globs,
# sorted matches, recursion capped at 10) to find its ending section and whether
# it enters any section other than $drop.
walk_include() {
  local pattern=$1 drop=$2 depth=$3
  (( depth < 10 )) || return 0
  local -a matches=()
  mapfile -t matches < <({ compgen -G "$pattern" </dev/null || true; } | sort)
  # pacman falls back to the literal path if its glob has no matches.
  if (( ${#matches[@]} == 0 )); then
    matches=("$pattern")
  fi
  local match line sub
  for match in "${matches[@]}"; do
    [[ -f $match && -r $match ]] || continue
    while IFS= read -r line || [[ -n $line ]]; do
      trim_line "$line"
      if [[ -z $REPLY || $REPLY == \#* ]]; then
        continue
      elif [[ $REPLY =~ ^\[.*\]$ ]]; then
        inc_section=$REPLY
        if [[ $REPLY != "$drop" ]]; then
          inc_kept_other=1
        fi
      elif [[ $REPLY =~ ^Include[[:space:]]*=[[:space:]]*(.*)$ ]]; then
        sub=${BASH_REMATCH[1]}
        if [[ -n $sub ]]; then
          walk_include "$sub" "$drop" $(( depth + 1 ))
        fi
      fi
    done <"$match"
  done
}

strip_section() {
  local src=$1 drop=$2
  local section="" line sub inc_section inc_kept_other
  while IFS= read -r line || [[ -n $line ]]; do
    trim_line "$line"
    if [[ $REPLY =~ ^\[.*\]$ ]]; then
      section=$REPLY
      if [[ $section != "$drop" ]]; then
        printf '%s\n' "$line"
      fi
    elif [[ $REPLY =~ ^Include[[:space:]]*=[[:space:]]*(.*)$ ]]; then
      sub=${BASH_REMATCH[1]}
      inc_section=$section
      inc_kept_other=0
      if [[ -n $sub ]]; then
        walk_include "$sub" "$drop" 0
      fi
      if [[ $section != "$drop" ]] || (( inc_kept_other )); then
        printf '%s\n' "$line"
      fi
      section=$inc_section
    elif [[ $section != "$drop" ]]; then
      printf '%s\n' "$line"
    fi
  done <"$src"
}

pacman-conf | awk -v drop="[$old_repo]" '/^\[.*\]$/ { skip = ($0 == drop) } !skip' >"$saved/expected"

origs=("$@")
for i in "${!origs[@]}"; do
  cp -p -- "${origs[i]}" "$saved/$i"
  strip_section "$saved/$i" "[$old_repo]" >"$saved/$i.new"
done

for i in "${!origs[@]}"; do
  targets+=("${origs[i]}")
  put_file "$saved/$i.new" "${origs[i]}" "$saved/$i"
done

if ! pacman-conf >"$saved/actual" || ! cmp -s -- "$saved/expected" "$saved/actual"; then
  echo "Could not remove [$old_repo] from ${targets[*]} by itself; remove it by hand and rerun omarchy-migrate" >&2
  if [[ -s $saved/actual ]]; then
    lost=$(comm -23 \
      <(awk '/^\[.*\]$/ { print }' "$saved/expected" | sort -u) \
      <(awk '/^\[.*\]$/ { print }' "$saved/actual" | sort -u))
    if [[ -n $lost ]]; then
      echo "Would also drop sections: ${lost//$'\n'/ }" >&2
    fi
  fi
  exit 1
fi

for i in "${!targets[@]}"; do
  dst="$backup_dir/${targets[i]#/}"
  [[ -e $dst ]] || { install -d -- "$(dirname -- "$dst")"; cp -p -- "$saved/$i" "$dst"; }
done

# Publishing the marker commits the new configuration, even if Bash is interrupted next.
install -m644 -- /dev/null "$saved/complete"
mkdir -p -- "$(dirname -- "$marker")"
put_file "$saved/complete" "$marker" "$saved/complete"
EOF
