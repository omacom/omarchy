#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

# Nothing here reaches the host: sudo carries out only what lands in the
# scratch directory and logs the rest, and the commands it hands off to log.
log="$scratch/log"
mkdir -p "$scratch/bin" "$scratch/home"
cat > "$scratch/bin/sudo" <<SH
#!/bin/bash
printf 'sudo %s\n' "\$*" >> "$log"
if [[ \${@: -1} == "$scratch"/* ]]; then
  "\$@"
fi
SH
for command in omarchy-refresh-applications omarchy-refresh-pacman hyprctl; do
  printf '#!/bin/bash\necho "%s $*" >> "%s"\n' "$command" "$log" > "$scratch/bin/$command"
done
printf '#!/bin/bash\necho "update $* unattended=$OMARCHY_UPDATE_UNATTENDED" >> "%s"\n' "$log" > "$scratch/bin/omarchy-update"
printf '#!/bin/bash\necho "script $OMARCHY_UPDATE_LOGGED $*" >> "%s"\n' "$log" > "$scratch/bin/script"
chmod +x "$scratch/bin/"*

export PATH="$scratch/bin:$ROOT/bin:$PATH"
export HOME="$scratch/home"
unset OMARCHY_UPDATE_LOGGED HYPRLAND_INSTANCE_SIGNATURE
set_region() { "$ROOT/bin/omarchy-region-set" "$@"; }

for bad in '' CN zz 'cn global'; do
  # shellcheck disable=SC2086 # the last case is two arguments on purpose
  if set_region $bad > "$scratch/error" 2>&1; then
    fail "omarchy-region-set accepted: $bad"
  fi
done
[[ ! -e $log ]] || fail "a rejected edition changes nothing"
pass "only cn and global are accepted"

# Outside an update's log, it starts one first, so the update it hands off to
# shares the terminal sudo already asked in; nothing else happens yet.
set_region cn
[[ $(<"$log") == "script 1 -qefc "*"omarchy-region-set cn ; exit \$? /tmp/omarchy-update.log" ]] ||
  fail "setting the edition starts the update's log before anything else" "$(<"$log")"
[[ $(wc -l < "$log") == 1 ]] || fail "nothing changes before the log starts" "$(<"$log")"
pass "setting the edition reruns itself under the update's log first"
export OMARCHY_UPDATE_LOGGED=1

: > "$log"
HYPRLAND_INSTANCE_SIGNATURE=test set_region cn
expected="sudo install -D -m 644 /dev/stdin /etc/omarchy/region
sudo install -D -m 644 $ROOT/default/regions/cn/environment.conf /etc/environment.d/60-omarchy-region.conf
omarchy-refresh-applications 
hyprctl reload
omarchy-refresh-pacman 
update -y unattended=0"
[[ $(<"$log") == "$expected" ]] || fail "choosing China writes the marker, then the environment, launchers, hotkeys, pacman and update, in order" "$(<"$log")"
pass "choosing China writes the marker, then installs its environment, launchers and hotkeys, refreshes pacman and updates"

: > "$log"
set_region global
grep -qxF "sudo install -D -m 644 /dev/stdin /etc/omarchy/region" "$log" || fail "choosing global writes the marker" "$(<"$log")"
grep -qxF "sudo rm -f /etc/environment.d/60-omarchy-region.conf" "$log" || fail "choosing global removes China's environment" "$(<"$log")"
! grep -q '^hyprctl' "$log" || fail "outside Hyprland nothing is reloaded" "$(<"$log")"
[[ $(tail -n 1 "$log") == "update -y unattended=0" ]] || fail "choosing global updates last" "$(<"$log")"
pass "choosing global removes China's environment, and reloads nothing outside Hyprland"

# A failure part way says how to finish the switch.
printf '#!/bin/bash\nexit 1\n' > "$scratch/bin/omarchy-refresh-pacman"
if set_region cn > /dev/null 2> "$scratch/error"; then
  fail "a failed refresh fails the switch"
fi
grep -qF "rerun: omarchy-region-set cn" "$scratch/error" || fail "a failed switch says how to finish it" "$(<"$scratch/error")"
pass "a switch that fails part way says how to finish it"
