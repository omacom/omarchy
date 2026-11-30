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
chmod +x "$scratch/bin/"*

export PATH="$scratch/bin:$ROOT/bin:$PATH"
export HOME="$scratch/home"
export OMARCHY_REGION_FILE="$scratch/region"
export OMARCHY_MIRRORS_FILE="$scratch/etc/omarchy/mirrors"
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
pass "only cn and global are accepted"

china_home="$ROOT/default/regions/cn/home"
mkdir -p "$HOME/.cargo"
printf 'mine\n' > "$HOME/.cargo/config.toml"
: > "$log"
mirrors cn > /dev/null
[[ $(<"$OMARCHY_MIRRORS_FILE") == "cn" && $(mirrors) == "cn" ]] || fail "choosing China writes the marker"
[[ $(stat -c %a "$OMARCHY_MIRRORS_FILE") == 644 ]] || fail "the marker is world-readable, as refresh renders unprivileged"
grep -qxF "sudo install -D -m 644 $ROOT/default/regions/cn/environment.conf /etc/environment.d/60-omarchy-region.conf" "$log" ||
  fail "choosing China installs its session environment" "$(<"$log")"
[[ $(tail -n 1 "$log") == "refresh-pacman" ]] || fail "the pacman refresh runs last, once the choice is written" "$(<"$log")"
[[ $(<"$HOME/.cargo/config.toml") == "mine" ]] || fail "a config file already there is kept"
cmp "$china_home/.gemrc" "$HOME/.gemrc"
pass "choosing China writes the marker, the session environment and the missing config files, then refreshes pacman"

printf 'source = "edited"\n' >> "$HOME/.gemrc"
: > "$log"
mirrors global > /dev/null
[[ $(mirrors) == "global" ]] || fail "global wins over a China region once chosen"
grep -qxF "sudo rm -f /etc/environment.d/60-omarchy-region.conf" "$log" || fail "choosing global removes China's session environment" "$(<"$log")"
[[ ! -e $HOME/.config/composer/config.json && ! -e $HOME/.bundle/config ]] || fail "unedited China config files leave with China"
[[ -f $HOME/.gemrc && $(<"$HOME/.cargo/config.toml") == "mine" ]] || fail "edited and pre-existing config files stay"
[[ $(tail -n 1 "$log") == "refresh-pacman" ]] || fail "choosing global refreshes pacman" "$(<"$log")"
pass "choosing global takes back only what China put there unedited"
