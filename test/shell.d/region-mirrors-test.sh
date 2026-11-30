#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

# Nothing here reaches the host: sudo carries out only what lands in the
# scratch directory and logs the rest, and the pacman refresh is a log line.
log="$scratch/log"
mkdir -p "$scratch/bin" "$scratch/home"
cat > "$scratch/bin/sudo" <<SH
#!/bin/bash
printf 'sudo %s\n' "\$*" >> "$log"
if [[ \${@: -1} == "$scratch"/* ]]; then
  "\$@"
fi
SH
printf '#!/bin/bash\necho refresh-pacman >> "%s"\n' "$log" > "$scratch/bin/omarchy-refresh-pacman"
printf '#!/bin/bash\necho "update $* unattended=$OMARCHY_UPDATE_UNATTENDED" >> "%s"\n' "$log" > "$scratch/bin/omarchy-update"
printf '#!/bin/bash\necho "script $OMARCHY_UPDATE_LOGGED $*" >> "%s"\n' "$log" > "$scratch/bin/script"
chmod +x "$scratch/bin/"*

export PATH="$scratch/bin:$ROOT/bin:$PATH"
export HOME="$scratch/home"
export OMARCHY_REGION_FILE="$scratch/region"
export OMARCHY_MIRRORS_FILE="$scratch/etc/omarchy/mirrors"
unset OMARCHY_UPDATE_LOGGED
mirrors() { "$ROOT/bin/omarchy-region-mirrors" "$@"; }

[[ $(mirrors) == "global" ]] || fail "a machine without a region uses the global mirrors"
printf 'cn\n' > "$OMARCHY_REGION_FILE"
[[ $(mirrors) == "cn" ]] || fail "a China machine without a choice uses China's mirrors"
pass "with no choice, the mirrors follow the region"

for bad in CN zz 'cn global'; do
  # shellcheck disable=SC2086 # the last case is two arguments on purpose
  if mirrors $bad > "$scratch/error" 2>&1; then
    fail "omarchy-region-mirrors accepted: $bad"
  fi
done
[[ ! -e $OMARCHY_MIRRORS_FILE ]] || fail "a rejected choice writes nothing"
mkdir -p "$scratch/old/default/regions/global"
if OMARCHY_PATH="$scratch/old" mirrors cn > "$scratch/error" 2>&1; then
  fail "a checkout without China's profile accepts China's mirrors"
fi
[[ ! -e $OMARCHY_MIRRORS_FILE && ! -s $log ]] || fail "a checkout without the profile changes nothing" "$(<"$log")"
pass "only cn and global are accepted, and only where the profile exists"

# Run outside an update's log, it starts one first, so the update it hands off
# to shares the terminal sudo already asked in; nothing else happens yet.
mirrors cn > /dev/null
[[ $(<"$log") == "script 1 -qefc "*"omarchy-region-mirrors cn ; exit \$? /tmp/omarchy-update.log" ]] ||
  fail "choosing mirrors starts the update's log before anything else" "$(<"$log")"
[[ ! -e $OMARCHY_MIRRORS_FILE && ! -e $HOME/.gemrc ]] || fail "nothing changes before the log starts"
pass "choosing mirrors reruns itself under the update's log first"
export OMARCHY_UPDATE_LOGGED=1

china_home="$ROOT/default/regions/cn/home"
mkdir -p "$HOME/.cargo"
printf 'mine\n' > "$HOME/.cargo/config.toml"
: > "$log"
mirrors cn > /dev/null
[[ $(<"$OMARCHY_MIRRORS_FILE") == "cn" && $(mirrors) == "cn" ]] || fail "choosing China writes the marker"
[[ $(stat -c %a "$OMARCHY_MIRRORS_FILE") == 644 ]] || fail "the marker is world-readable, as refresh renders unprivileged"
grep -qxF "sudo install -D -m 644 $ROOT/default/regions/cn/environment.conf /etc/environment.d/60-omarchy-region.conf" "$log" ||
  fail "choosing China installs its session environment" "$(<"$log")"
[[ $(tail -n 2 "$log") == $'refresh-pacman\nupdate -y unattended=0' ]] || fail "the pacman refresh runs once the choice is written, then the interactive update" "$(<"$log")"
[[ $(<"$HOME/.cargo/config.toml") == "mine" ]] || fail "a config file already there is kept"
cmp "$china_home/.gemrc" "$HOME/.gemrc"
[[ $(stat -c %a "$HOME/.gemrc") == 644 ]] || fail "seeded config files keep the shipped mode"
[[ $(mirrors cn) == *"Left ~/.cargo/config.toml as it is"* ]] || fail "choosing China names the config file it left alone"
pass "choosing China writes the marker, the session environment and the missing config files, then refreshes pacman and updates"

printf 'source = "edited"\n' >> "$HOME/.gemrc"
: > "$log"
mirrors global > "$scratch/out"
grep -qxF "Left ~/.gemrc as it is, since it differs from China's copy." "$scratch/out" || fail "choosing global names the edited file it left" "$(<"$scratch/out")"
[[ $(mirrors) == "global" ]] || fail "global wins over a China region once chosen"
grep -qxF "sudo rm -f /etc/environment.d/60-omarchy-region.conf" "$log" || fail "choosing global removes China's session environment" "$(<"$log")"
[[ ! -e $HOME/.config/composer/config.json && ! -e $HOME/.bundle/config ]] || fail "unedited China config files leave with China"
[[ -f $HOME/.gemrc && $(<"$HOME/.cargo/config.toml") == "mine" ]] || fail "edited and pre-existing config files stay"
[[ $(tail -n 2 "$log") == $'refresh-pacman\nupdate -y unattended=0' ]] || fail "choosing global refreshes pacman and updates" "$(<"$log")"
pass "choosing global takes back only what China put there unedited"
