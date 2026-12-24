#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Sets Hermes up against both contracts its upstream installer has had: the one
# hermes-desktop 2026.9.7 ships, and the one from 1.0 on. Git is real; packages,
# services and the installer itself are stand-ins.
test_tmp=$(mktemp -d)
trap 'rm -rf -- "$test_tmp"' EXIT
export TEST_TMP="$test_tmp"
mkdir -p "$test_tmp/bin"

printf '#!/bin/bash\n[[ -e $HOME/package-installed ]]\n' >"$test_tmp/bin/omarchy-pkg-present"
printf '#!/bin/bash\ntouch "$HOME/package-installed"\n' >"$test_tmp/bin/omarchy-pkg-add"
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/bin/omarchy-hw-aarch64"
for command in systemctl systemd-run mise; do
  printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/$command"
done

# Arguments an installer does not know stop it, as upstream's do.
cat >"$test_tmp/install-common" <<'SH'
set -e
stage="" force=false
while (( $# )); do
  case "$1" in
    --dir) runtime=$2; shift ;;
    --commit) commit=$2; shift ;;
    --stage) stage=$2; shift ;;
    --branch | --hermes-home) shift ;;
    --skip-setup) ;;
    "$force_flag") force=true ;;
    *) echo "unknown option: $1" >&2; exit 1 ;;
  esac
  shift
done
echo "${stage:-setup}" >>"$HOME/stages"
[[ -z ${TEST_INSTALL_FAIL:-} ]] || exit 7

if [[ -z $stage ]]; then
  git clone -q "file://$TEST_TMP/$contract" "$runtime"
  git -C "$runtime" checkout -q --detach "$commit"
  mkdir -p "$runtime/$cli_dir"
  cat >"$runtime/$cli_dir/hermes" <<'CLI'
#!/bin/bash
echo "[-q QUERY, --query QUERY] [--tui]"
CLI
  chmod +x "$runtime/$cli_dir/hermes"
  touch "$runtime/.hermes-bootstrap-complete"
elif [[ $stage != "$command_stage" ]]; then
  echo "unknown stage: $stage" >&2
  exit 2
fi
command="$HOME/.local/bin/hermes"
# The newer installer never takes a name something else holds.
if [[ $contract == "modern" && -e $command ]] && ! grep -qF "$runtime/" "$command"; then
  exit 0
fi
mkdir -p "$HOME/.local/bin"
printf '#!/bin/bash\nexec "%s/hermes" "$@"\n' "$runtime/$cli_dir" >"$command"
chmod +x "$command"
SH

make_contract() {
  local contract=$1 force_flag=$2 command_stage=$3 cli_dir=$4 seed="$test_tmp/$1" package="$test_tmp/$1-package"
  mkdir -p "$seed/scripts" "$seed/hermes_cli" "$package/resources"
  cat >"$seed/scripts/install.sh" <<SH
#!/bin/bash
contract=$contract force_flag=$force_flag command_stage=$command_stage cli_dir=$cli_dir
source "\$TEST_TMP/install-common"
SH
  printf 'venv/\n.hermes/\n.hermes-bootstrap-complete\napps/desktop/release/\n__pycache__/\n' >"$seed/.gitignore"
  printf 'fixed\n' >"$seed/runtime.txt"
  printf 'def _write_desktop_build_stamp(root, *, source_mode):\n  (root.parent / "stamped").touch()\n' >"$seed/hermes_cli/main.py"
  git -C "$seed" init -q -b main
  git -C "$seed" add .
  git -C "$seed" -c user.name=Test -c user.email=test@example.invalid commit -qm release
  printf '{"branch":"main","commit":"%s"}\n' "$(git -C "$seed" rev-parse HEAD)" >"$package/resources/install-stamp.json"
  git -C "$seed" -c user.name=Test -c user.email=test@example.invalid commit -q --allow-empty -m newer
  cp "$seed/scripts/install.sh" "$package/install.sh"
  printf -- '--- a/runtime.txt\n+++ b/runtime.txt\n@@ -1 +1 @@\n-broken\n+fixed\n' >"$package/runtime.patch"
  touch "$package/resources/app.asar" "$package/chrome-sandbox"
  printf '#!/bin/bash\n' >"$package/Hermes"
  chmod +x "$package/Hermes"
  sed -e "s#/opt/hermes-desktop#$package#g" -e "s#/usr/share/hermes-desktop#$package#g" \
    "$ROOT/bin/omarchy-install-hermes-cli" >"$test_tmp/bin/setup-$contract"
}
make_contract legacy --force-commit path venv/bin
make_contract modern none products .hermes/bin
chmod +x "$test_tmp/bin/"*

# The older package records the seeded app with the runtime's own Python.
sed -i '/touch "$runtime\/.hermes-bootstrap-complete"/a\  if [[ $contract == "legacy" ]]; then ln -s /usr/bin/python3 "$runtime/venv/bin/python"; fi' "$test_tmp/install-common"

setup() {
  HOME="$test_home" HERMES_HOME="$test_home/.hermes" PATH="$test_tmp/bin:$test_home/.local/bin:$PATH" \
    "$test_tmp/bin/setup-$contract" "$@" >"$test_tmp/output" 2>&1
}

for contract in legacy modern; do
  test_home="$test_tmp/$contract-home"
  runtime="$test_home/.hermes/hermes-agent"
  command="$test_home/.local/bin/hermes"
  mkdir -p "$test_home/.local/bin"
  printf '#!/bin/bash\necho mine\n' >"$command"
  chmod +x "$command"

  if TEST_INSTALL_FAIL=1 setup --now; then fail "$contract: a failed setup is an error"; fi
  [[ $("$command") == "mine" ]] || fail "$contract: a failed setup gives the user's command back"
  pass "$contract: a failed setup gives the user's command back"

  setup --now || fail "$contract: setup succeeds" "$(cat "$test_tmp/output")"
  setup --check || fail "$contract: a finished setup is ready"
  [[ -x $runtime/apps/desktop/release/linux-unpacked/Hermes ]] || fail "$contract: the packaged app is seeded"
  grep -rqx 'echo mine' "$test_home/.local/bin"/.hermes-before-desktop.* || fail "$contract: the user's command is saved"
  pass "$contract: setup seeds the app and saves the command it replaces"

  release_commit=$(jq -r .commit "$test_tmp/$contract-package/resources/install-stamp.json")
  [[ $(git -C "$runtime" rev-parse HEAD) == "$release_commit" ]] || fail "$contract: the runtime is at the packaged release"
  branch=$(git -C "$runtime" branch --show-current)
  if [[ $contract == "legacy" ]]; then
    [[ $branch == "main" && -e $test_home/.hermes/stamped ]] || fail "legacy: main starts at the release and the app is recorded"
  else
    [[ -z $branch && ! -e $test_home/.hermes/stamped ]] || fail "modern: the runtime stays detached at the release"
  fi
  pass "$contract: the runtime is where its updater expects it"

  chmod -x "$command"
  : >"$test_home/stages"
  setup --now || fail "$contract: a broken command is repaired" "$(cat "$test_tmp/output")"
  setup --check || fail "$contract: a repaired command is ready"
  [[ $(cat "$test_home/stages") != *setup* ]] || fail "$contract: repair writes the commands without a new setup"
  pass "$contract: a broken command is repaired in place"
done
