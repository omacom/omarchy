#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Git is real; packages, services and upstream's installer are stand-ins.
test_tmp=$(mktemp -d)
trap 'rm -rf -- "$test_tmp"' EXIT
export HOME="$test_tmp/home" HERMES_HOME="$test_tmp/home/.hermes" TEST_SEED="$test_tmp/seed"
package="$test_tmp/package"
runtime="$HERMES_HOME/hermes-agent"
command="$HOME/.local/bin/hermes"
mkdir -p "$test_tmp/bin" "$TEST_SEED/scripts" "$package/resources" "$HOME/.local/bin"

for stub in omarchy-pkg-present systemctl systemd-run mise; do
  printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/$stub"
done
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/bin/omarchy-hw-aarch64"

cat >"$TEST_SEED/scripts/install.sh" <<'SH'
#!/bin/bash
set -e
args=("$@")
stage=""
while (( $# )); do
  case "$1" in
    --dir) runtime=$2; shift ;;
    --commit) commit=$2; shift ;;
    --stage) stage=$2; shift ;;
    --branch | --hermes-home) shift ;;
    --skip-setup) ;;
    *) echo "unknown option: $1" >&2; exit 1 ;;
  esac
  shift
done
[[ -z ${TEST_SETUP_FAILS:-} ]] || exit 1
case "$stage" in
  "")
    echo setup >>"$HOME/runs"
    printf '%s\n' "${args[@]}" >"$HOME/setup-args"
    git clone -q "$TEST_SEED" "$runtime"
    git -C "$runtime" checkout -q --detach "$commit"
    mkdir -p "$runtime/.hermes/bin"
    printf '#!/bin/bash\necho "[-q QUERY, --query QUERY] [--tui]"\n' >"$runtime/.hermes/bin/hermes"
    chmod +x "$runtime/.hermes/bin/hermes"
    touch "$runtime/.hermes-bootstrap-complete"
    ;;
  products) echo products >>"$HOME/runs" ;;
esac
[[ -z ${TEST_UNEXPOSED:-} ]] || exit 0
# Like upstream's, it never takes a name something else holds.
command="$HOME/.local/bin/hermes"
if [[ ! -e $command ]]; then
  printf '#!/bin/sh\nexec %s/.hermes/bin/hermes "$@"\n' "$runtime" >"$command"
  chmod +x "$command"
fi
SH
printf '.hermes/\n.hermes-bootstrap-complete\napps/desktop/release/\n' >"$TEST_SEED/.gitignore"
git -C "$TEST_SEED" init -q -b main
git -C "$TEST_SEED" add .
git -C "$TEST_SEED" -c user.name=Test -c user.email=test@example.invalid commit -qm release

release_commit=$(git -C "$TEST_SEED" rev-parse HEAD)
printf '{"branch":"main","commit":"%s"}\n' "$release_commit" >"$package/resources/install-stamp.json"
printf '#!/bin/bash\n' >"$package/Hermes"
chmod +x "$package/Hermes"
touch "$package/resources/app.asar" "$package/chrome-sandbox"

sed -e "s#/opt/hermes-desktop#$package#g" -e "s#/usr/share/hermes-desktop#$package#g" \
  "$ROOT/bin/omarchy-install-hermes-cli" >"$test_tmp/bin/setup"
chmod +x "$test_tmp/bin/"*
export PATH="$test_tmp/bin:$HOME/.local/bin:$PATH"

printf '#!/bin/bash\necho mine\n' >"$command"
chmod +x "$command"

echo 'path)' >"$package/install.sh"
if setup --now >/dev/null 2>&1; then fail "an older package is refused"; fi
[[ $("$command") == "mine" && ! -e $runtime ]] || fail "refusing an older package touches nothing"
pass "an older package is refused before anything is touched"

cp "$TEST_SEED/scripts/install.sh" "$package/install.sh"
if TEST_SETUP_FAILS=1 setup --now >/dev/null 2>&1; then fail "a failed setup is reported"; fi
[[ $("$command") == "mine" ]] || fail "a failed setup leaves the user's own command in place"
mkdir "$HOME/.local/bin/hermes-acp"
if setup --now >/dev/null 2>&1; then fail "a directory in a command's place is refused"; fi
[[ $("$command") == "mine" ]] || fail "a refusal leaves the user's own command in place"
rmdir "$HOME/.local/bin/hermes-acp"
pass "a setup that stops leaves the user's own command in place"

output=$(setup --now 2>&1) || fail "setup succeeds" "$output"
setup --check || fail "a finished setup is ready"
[[ -x $runtime/apps/desktop/release/linux-unpacked/Hermes ]] || fail "setup seeds the packaged app"
[[ $(git -C "$runtime" rev-parse HEAD) == "$release_commit" ]] || fail "setup installs the packaged release"
grep -qx 'echo mine' "$HOME/.local/bin"/.hermes-before-desktop.*/hermes || fail "setup saves the command it replaces"
pass "setup installs the packaged release, seeds the app and saves the command it replaces"

chmod -x "$command"
output=$(setup --now 2>&1) || fail "a broken command is repaired" "$output"
setup --check || fail "a repaired command is ready"
[[ $(cat "$HOME/runs") == $'setup\nproducts\nproducts' ]] || fail "repair does not set Hermes up again"
pass "a broken command is repaired without another setup"

printf '#!/bin/bash\necho mine\n' >"$command"
if TEST_UNEXPOSED=1 setup --now >/dev/null 2>&1; then fail "a command Hermes did not write is reported"; fi
[[ $("$command") == "mine" ]] || fail "a command Hermes did not replace is put back"
pass "a command Hermes did not replace is put back"

[[ -s $HOME/setup-args ]] && ! grep -qxF -- '--skip-computer-use' "$HOME/setup-args" ||
  fail "setup omits --skip-computer-use when the packaged installer does not support it"
rm -rf -- "$runtime" "$HOME/setup-args"
sed 's/--skip-setup)/--skip-setup | --skip-computer-use)/' "$TEST_SEED/scripts/install.sh" >"$package/install.sh"
output=$(setup --now 2>&1) || fail "setup succeeds when the packaged installer supports --skip-computer-use" "$output"
setup --check || fail "setup with --skip-computer-use is ready"
grep -qxF -- '--skip-computer-use' "$HOME/setup-args" ||
  fail "setup passes --skip-computer-use when the packaged installer supports it"
pass "setup passes --skip-computer-use only when the packaged installer supports it"
