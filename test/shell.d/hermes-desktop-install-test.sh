#!/bin/bash

set -euo pipefail
unset HERMES_HOME HERMES_DESKTOP_USER_DATA_DIR HERMES_DATA_DIR_SUFFIX OMARCHY_TEST_HOME XDG_CONFIG_HOME XDG_CACHE_HOME XDG_DATA_HOME XDG_STATE_HOME GIT_DIR GIT_WORK_TREE GIT_COMMON_DIR GIT_INDEX_FILE GIT_OBJECT_DIRECTORY GIT_ALTERNATE_OBJECT_DIRECTORIES GIT_NAMESPACE GIT_PREFIX GIT_TEMPLATE_DIR
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

for command in git jq python3 lua; do require_command "$command"; done

test_tmp=$(mktemp -d)
trap 'rm -rf -- "$test_tmp"' EXIT
export OMARCHY_TEST_ROOT="$test_tmp"
mkdir -p "$test_tmp/bin" "$test_tmp/package/resources" "$test_tmp/share" "$test_tmp/seed"

# Real Git exercises patch checks and preservation; all package, desktop and
# service commands are mocks. No command reaches the live user installation.
git -C "$test_tmp/seed" init -q -b main
printf 'venv/\nnode_modules/\n.hermes-bootstrap-complete\napps/desktop/release/\n__pycache__/\n' >"$test_tmp/seed/.gitignore"
printf 'before\n' >"$test_tmp/seed/runtime.txt"
mkdir -p "$test_tmp/seed/apps/desktop/src"
printf '{"name":"hermes-desktop"}\n' >"$test_tmp/seed/apps/desktop/package.json"
printf 'desktop source\n' >"$test_tmp/seed/apps/desktop/src/main.js"
mkdir -p "$test_tmp/seed/hermes_cli"
cat >"$test_tmp/seed/hermes_cli/main.py" <<'PY'
import os
import sys
from pathlib import Path

def _write_desktop_build_stamp(project_root, *, source_mode):
    home = Path(os.environ['HERMES_HOME'])
    assert project_root == home / 'hermes-agent'
    assert source_mode is False
    app_dir = os.environ.get('OMARCHY_TEST_APP_DIR', 'linux-unpacked')
    assert (project_root / 'apps/desktop/release' / app_dir / 'resources/app.asar').is_file()
    (home / 'desktop-build-stamp.json').write_text('upstream build stamp')
    with (Path(os.environ['OMARCHY_TEST_ROOT']) / 'events').open('a') as log:
        log.write('build-stamp\n')

def main():
    if len(sys.argv) >= 3 and sys.argv[1] == '--test-sleep':
        Path(sys.argv[2]).write_text(str(os.getpid()))
        import time
        time.sleep(30)
        return 0
    if sys.argv[1:3] == ['chat', '--help']:
        print('[-q QUERY, --query QUERY] [--tui]')
    else:
        print('hermes-agent 0.0.0-test')
    return 0
PY
mkdir -p "$test_tmp/seed/acp_adapter"
: >"$test_tmp/seed/acp_adapter/__init__.py"
cat >"$test_tmp/seed/acp_adapter/entry.py" <<'PY'
def main():
    print('hermes-acp 0.0.0-test')
    return 0
PY
cat >"$test_tmp/seed/hermes_cli/_launchers.py" <<'PY'
ENTRY_POINTS = {
    'hermes': ('hermes_cli.main', 'main'),
    'hermes-agent': ('hermes_cli.main', 'main'),
    'hermes-acp': ('acp_adapter.entry', 'main'),
}

def _launcher_script(name, repo_root, dependencies=None):
    root = str(repo_root)
    module, func = ENTRY_POINTS[name]
    return (
        "import os, re, sys\n"
        "os.environ.pop('PYTHONHOME', None)\n"
        "os.environ.pop('PYTHONPATH', None)\n"
        f"sys.path.insert(0, {root!r})\n"
        f"from {module} import {func}\n"
        "sys.argv[0] = re.sub(r'(-script\\.pyw|\\.exe)?$', '', sys.argv[0])\n"
        f"sys.exit({func}())\n"
    )
PY
printf 'packaged app\n' >"$test_tmp/package/resources/app.asar"
printf '#!/bin/bash\nif [[ ${1:-} == "--sleep" ]]; then fifo=$(mktemp -u); mkfifo "$fifo"; exec 9<>"$fifo"; rm -f "$fifo"; read -r -t "$2" -u 9 || true; fi\nexit 0\n' >"$test_tmp/package/Hermes"
touch "$test_tmp/package/chrome-sandbox"
chmod 755 "$test_tmp/package/Hermes"
chmod 4755 "$test_tmp/package/chrome-sandbox"

cat >"$test_tmp/share/install.sh" <<'MOCK'
#!/bin/bash
set -e
manifest=false
skip_setup=false
commit=$OMARCHY_TEST_RELEASE_COMMIT
force=false
stage=""
orig_args=("$@")
while (( $# )); do
  case "$1" in
    --manifest) manifest=true ;;
    --skip-setup) skip_setup=true ;;
    --dir) runtime=$2; shift ;;
    --commit) commit=$2; shift ;;
    --force-commit) force=true ;;
    --stage) stage=$2; shift ;;
    --hermes-home) [[ $2 == "$HERMES_HOME" ]]; shift ;;
  esac
  shift
done
if [[ $manifest == true ]]; then
  if [[ -n ${PYTHONPATH:-} || -n ${PYTHONHOME:-} ]]; then
    echo "WARN: PYTHONPATH/PYTHONHOME detected"
  fi
  printf '{"protocol_version":1,"stages":[{"name":"prerequisites","needs_user_input":false},{"name":"repository","needs_user_input":false},{"name":"venv","needs_user_input":false},{"name":"python-deps","needs_user_input":false},{"name":"node-deps","needs_user_input":false},{"name":"path","needs_user_input":false},{"name":"config","needs_user_input":false},{"name":"complete","needs_user_input":false}]}\n'
  exit 0
fi
printf '%s\n' "${orig_args[@]}" >"$OMARCHY_TEST_ROOT/install-args"
printf '%s=%s\n' "${stage:-all}" "${npm_config_yes:-unset}" >>"$OMARCHY_TEST_ROOT/install-npx-answer"
[[ ${OMARCHY_TEST_INSTALL_FAIL:-0} != 1 ]] || exit 7
[[ -z ${OMARCHY_TEST_FAIL_STAGE:-} || $stage != "$OMARCHY_TEST_FAIL_STAGE" ]] || exit 7
# The commands upstream writes last: executable wrappers into the runtime's venv
# the way the real 2026.9.7 installer writes them.
write_commands() {
  mkdir -p "$HOME/.local/bin"
  for command in hermes hermes-agent hermes-acp; do
    rm -f "$HOME/.local/bin/$command"
    printf '#!/bin/bash\nexec "%s/venv/bin/%s" "$@"\n' "$runtime" "$command" >"$HOME/.local/bin/$command"
    chmod +x "$HOME/.local/bin/$command"
  done
}
setup_venv() {
  local pyver sp
  if [[ -d $runtime/venv ]]; then
    rm -rf "$runtime/venv" 2>/dev/null || true
  fi
  pyver=$(/usr/bin/python3 -c 'import sys; print(f"python{sys.version_info.major}.{sys.version_info.minor}")')
  sp="$runtime/venv/lib/$pyver/site-packages"
  mkdir -p "$runtime/venv/bin" "$sp"
  printf 'home = /usr/bin\n# commit=%s\n' "$(git -C "$runtime" rev-parse HEAD)" >"$runtime/venv/pyvenv.cfg"
  ln -sf /usr/bin/python3 "$runtime/venv/bin/python"
  printf '%s\n' "$runtime" >"$sp/hermes_agent.pth"
  /usr/bin/python3 - "$runtime" <<'PY'
import shlex, sys
from pathlib import Path
rt = Path(sys.argv[1])
py = shlex.quote(str(rt / 'venv/bin/python'))
for cmd, mod in (('hermes', 'hermes_cli.main'), ('hermes-agent', 'run_agent'), ('hermes-acp', 'acp_adapter.entry')):
    h = rt / 'venv/bin' / cmd
    h.write_text(
        f"#!/bin/sh\n'''exec' {py} \"$0\" \"$@\"\n' '''\n"
        f"import re\nimport sys\nfrom {mod} import main\n"
        "if __name__ == '__main__':\n"
        "    sys.argv[0] = re.sub(r'(-script\\.pyw|\\.exe)?$', '', sys.argv[0])\n"
        "    sys.exit(main())\n",
        encoding='utf-8',
    )
    h.chmod(0o755)
PY
}
if [[ $stage == "prerequisites" ]]; then
  mkdir -p "$HERMES_HOME/bin"
  exit 0
fi
# The path stage writes the commands alone, without touching the checkout.
if [[ $stage == "path" ]]; then
  if [[ $skip_setup == false ]]; then
    printf 'path\n' >>"$OMARCHY_TEST_ROOT/events"
  fi
  write_commands
  exit 0
fi
clone_repo() {
  mkdir -p -- "${runtime%/*}"
  if [[ ! -d $runtime ]]; then
    git clone -q --depth 1 "file://$OMARCHY_TEST_ROOT/seed" "$runtime"
  else
    git -C "$runtime" checkout -q main
    git -C "$runtime" pull -q --ff-only origin main
  fi
  git -C "$runtime" fetch -q origin "$commit"
  if [[ $force == true ]] || ! git -C "$runtime" merge-base --is-ancestor "$commit" HEAD; then
    git -C "$runtime" checkout -q --detach "$commit"
  fi
}
if [[ $stage == "repository" ]]; then
  printf 'repository\n' >>"$OMARCHY_TEST_ROOT/stage-events"
  clone_repo
  exit 0
fi
if [[ $stage == "venv" ]]; then
  setup_venv
  if [[ -n ${OMARCHY_TEST_AFTER_VENV_HOOK:-} && -x $OMARCHY_TEST_AFTER_VENV_HOOK ]]; then
    "$OMARCHY_TEST_AFTER_VENV_HOOK" "$runtime"
  fi
  exit 0
fi
if [[ $stage == "python-deps" ]]; then
  printf 'python-deps\n' >>"$OMARCHY_TEST_ROOT/stage-events"
  exit 0
fi
if [[ $stage == "node-deps" || $stage == "config" ]]; then
  exit 0
fi
printf 'bootstrap\n' >>"$OMARCHY_TEST_ROOT/events"
if [[ $stage != "complete" ]]; then
  clone_repo
  setup_venv
  write_commands
fi
[[ ${OMARCHY_TEST_NO_MARKER:-0} == 1 ]] || touch "$runtime/.hermes-bootstrap-complete"
MOCK
# A checkout carries the installer of its own release, and that copy is the one
# Omarchy asks which contract the runtime follows.
mkdir -p "$test_tmp/seed/scripts"
cp "$test_tmp/share/install.sh" "$test_tmp/seed/scripts/install.sh"
git -C "$test_tmp/seed" add .
git -C "$test_tmp/seed" -c user.name=Test -c user.email=test@example.invalid commit -qm fixture
release_commit=$(git -C "$test_tmp/seed" rev-parse HEAD)
printf 'after\n' >"$test_tmp/seed/runtime.txt"
git -C "$test_tmp/seed" diff >"$test_tmp/share/runtime.patch"
printf 'before\n' >"$test_tmp/seed/runtime.txt"
printf 'newer desktop source\n' >"$test_tmp/seed/apps/desktop/src/main.js"
git -C "$test_tmp/seed" add apps/desktop/src/main.js
git -C "$test_tmp/seed" -c user.name=Test -c user.email=test@example.invalid commit -qm newer-main
origin_commit=$(git -C "$test_tmp/seed" rev-parse HEAD)
export OMARCHY_TEST_RELEASE_COMMIT="$release_commit"
printf '{"branch":"main","commit":"%s"}\n' "$release_commit" >"$test_tmp/package/resources/install-stamp.json"

cat >"$test_tmp/bin/omarchy-pkg-add" <<'MOCK'
#!/bin/bash
printf 'package %s\n' "$*" >>"$OMARCHY_TEST_ROOT/events"
[[ ${OMARCHY_TEST_PACKAGE_FAIL:-0} != 1 ]] || exit 1
touch "$OMARCHY_TEST_ROOT/package-installed"
MOCK
cat >"$test_tmp/bin/omarchy-pkg-present" <<'MOCK'
#!/bin/bash
[[ -e $OMARCHY_TEST_ROOT/package-installed ]]
MOCK
cat >"$test_tmp/bin/omarchy-pkg-drop" <<'MOCK'
#!/bin/bash
printf 'drop %s\n' "$*" >>"$OMARCHY_TEST_ROOT/events"
if [[ -n ${OMARCHY_TEST_DROP_HOOK:-} && -x $OMARCHY_TEST_DROP_HOOK ]]; then
  "$OMARCHY_TEST_DROP_HOOK"
fi
[[ ${OMARCHY_TEST_DROP_FAIL:-0} != 1 ]] || exit 1
rm -f "$OMARCHY_TEST_ROOT/package-installed"
MOCK
cat >"$test_tmp/bin/git" <<'MOCK'
#!/bin/bash
if [[ " $* " == *" --unshallow "* ]]; then
  touch "$OMARCHY_TEST_ROOT/unshallow-attempted"
  [[ ${OMARCHY_TEST_FETCH_FAIL:-0} != 1 ]] || exit 8
fi
exec /usr/bin/git "$@"
MOCK
cat >"$test_tmp/bin/setsid" <<'MOCK'
#!/bin/bash
if [[ ${1:-} == "uwsm-app" ]]; then
  exec "$@"
fi
exec /usr/bin/setsid "$@"
MOCK
cat >"$test_tmp/bin/cp" <<'MOCK'
#!/bin/bash
if [[ ${OMARCHY_TEST_COPY_FAIL:-0} == 1 && $* == *"$OMARCHY_TEST_ROOT/package/"* ]]; then
  touch "${@: -1}/partial-copy"
  exit 9
fi
exec /usr/bin/cp "$@"
MOCK
cat >"$test_tmp/bin/mv" <<'MOCK'
#!/bin/bash
if [[ ${OMARCHY_TEST_COPY_RACE:-0} == 1 && $1 == -T ]]; then
  mkdir -p "${@: -1}"
fi
if [[ ${OMARCHY_TEST_RESTORE_FAIL:-0} == 1 && $1 == -n ]]; then
  exit 1
fi
exec /usr/bin/mv "$@"
MOCK
cat >"$test_tmp/bin/uwsm-app" <<'MOCK'
#!/bin/bash
[[ $1 == -- ]] || exit 1
shift
exec "$@"
MOCK
cat >"$test_tmp/bin/hermes-desktop" <<'MOCK'
#!/bin/bash
: >"$OMARCHY_TEST_ROOT/launch-attempted"
sleep 0.05
root=$(realpath -ms -- "${HERMES_HOME:-$HOME/.hermes}")
parent=$(dirname -- "$root")
if [[ ${parent##*/} == [Pp][Rr][Oo][Ff][Ii][Ll][Ee][Ss] ]]; then
  root=$(dirname -- "$parent")
fi
native="$root/hermes-agent/apps/desktop/release/${OMARCHY_TEST_APP_DIR:-linux-unpacked}"
if [[ -x $native/Hermes && -f $native/resources/app.asar ]]; then
  printf 'launch\n' >>"$OMARCHY_TEST_ROOT/events"
else
  printf 'launch-before-copy\n' >>"$OMARCHY_TEST_ROOT/events"
fi
MOCK
# The scenarios are x86_64 unless one says otherwise, whatever the host is.
cat >"$test_tmp/bin/omarchy-hw-aarch64" <<'MOCK'
#!/bin/bash
[[ ${OMARCHY_TEST_AARCH64:-0} == 1 ]]
MOCK
cat >"$test_tmp/bin/systemctl" <<'MOCK'
#!/bin/bash
if [[ $2 == "is-active" ]]; then
  if [[ ${3:-} == *@.service ]]; then
    echo "Unit name $3 is neither a valid invocation ID nor unit name." >&2
    exit 1
  fi
  echo "inactive"
  exit 3
elif [[ $2 == "list-units" ]]; then
  exit 0
fi
printf 'theme-stop\n' >>"$OMARCHY_TEST_ROOT/events"
MOCK
cat >"$test_tmp/bin/systemd-run" <<'MOCK'
#!/bin/bash
if [[ -e $HOME/.local/bin/.hermes-install.lock ]]; then
  if ! flock -s -n "$HOME/.local/bin/.hermes-install.lock" true; then
    printf 'theme-start-while-locked\n' >>"$OMARCHY_TEST_ROOT/events"
    exit 1
  fi
fi
printf 'theme-start\n' >>"$OMARCHY_TEST_ROOT/events"
MOCK
# The only thing the installer asks mise is to remove what the retired wrapper
# built. `where` finds that environment and `ls -g` lists it while a test says
# it was built and it has not been uninstalled and unrequested; uninstalling
# also takes the shim stand-in named in OMARCHY_TEST_SHIM, as mise's does.
cat >"$test_tmp/bin/mise" <<'MOCK'
#!/bin/bash
printf 'mise %s\n' "$*" >>"$OMARCHY_TEST_ROOT/mise-log"
case "$1" in
  where) [[ ${OMARCHY_TEST_MISE_BUILT:-0} == 1 && ! -e $OMARCHY_TEST_ROOT/mise-removed ]] ;;
  ls)
    if [[ ${OMARCHY_TEST_MISE_BUILT:-0} == 1 && ! -e $OMARCHY_TEST_ROOT/mise-unrequested ]]; then
      echo '{"pipx:hermes-agent[extras=all]": [{"version": "latest"}]}'
    else
      echo '{}'
    fi
    ;;
  rm) touch "$OMARCHY_TEST_ROOT/mise-unrequested" ;;
  uninstall) touch "$OMARCHY_TEST_ROOT/mise-removed"; rm -f "${OMARCHY_TEST_SHIM:-}" ;;
esac
MOCK
chmod +x "$test_tmp/bin/"*

# Substitute only system package paths in scratch copies of the actual scripts.
# The runtime setup lives in omarchy-install-hermes-cli, which the desktop
# installer finds on PATH under its own name.
python3 - "$ROOT/bin" "$test_tmp" <<'PY'
from pathlib import Path
import re
import sys
source, scratch = Path(sys.argv[1]), Path(sys.argv[2])
substitutions = {
    '/opt/hermes-desktop': str(scratch / 'package'),
    '/usr/share/hermes-desktop': str(scratch / 'share'),
    '/usr/bin/hermes-desktop': str(scratch / 'bin/hermes-desktop'),
    '/var/lib/pacman/db.lck': str(scratch / 'pacman-db.lck'),
}
for name, target in (('omarchy-install-ai-hermes', scratch / 'installer'),
                     ('omarchy-install-hermes-cli', scratch / 'bin/omarchy-install-hermes-cli'),
                     ('omarchy-remove-ai-hermes', scratch / 'bin/omarchy-remove-ai-hermes')):
    script = (source / name).read_text()
    for original, replacement in substitutions.items():
        if any(ch.isspace() for ch in replacement):
            escaped = replacement.replace('\\', '\\\\').replace('"', '\\"')
            # Quote bare shell occurrences when TMPDIR contains whitespace while
            # leaving already-quoted shell/Python literals un-nested.
            script = re.sub(
                r'(?<!["\'])' + re.escape(original) + r'([^\s"\';&|)]*)',
                lambda m: f'"{escaped}{m.group(1)}"',
                script,
            )
        script = script.replace(original, replacement)
    if name == 'omarchy-install-hermes-cli':
        # The lock-wait and fetch-retry polls are 2s; the scenarios only
        # need the waiting to happen, not its real duration.
        script = script.replace('sleep 2', 'sleep 0.1')
    target.write_text(script)
    target.chmod(0o755)
PY

new_home() {
  test_home="$test_tmp/$1"
  hermes_home="$test_home/.hermes"
  runtime="$hermes_home/hermes-agent"
  native="$runtime/apps/desktop/release/${OMARCHY_TEST_APP_DIR:-linux-unpacked}"
  mkdir -p "$test_home"
  rm -f "$test_tmp/package-installed" "$test_tmp/install-npx-answer" "$test_tmp/launch-attempted"
  : >"$test_tmp/events"
}
resolve_test_hermes_home() {
  local target="${OMARCHY_TEST_HOME:-$hermes_home}" real_tmp real_target
  real_tmp=$(realpath -ms -- "$test_tmp")
  real_target=$(realpath -ms -- "$target")
  [[ $real_target == "$real_tmp/"* ]] || fail "OMARCHY_TEST_HOME must stay inside scratch tree ($target)"
  printf '%s' "$target"
}
# The app opens in the background, so a run that got that far is joined to it
# before anything is asserted; one that stopped earlier started nothing.
run_installer() {
  local hh
  hh=$(resolve_test_hermes_home)
  rm -f "$test_tmp/launch-attempted"
  HOME="$test_home" HERMES_HOME="$hh" SHELL=/bin/bash \
    XDG_CONFIG_HOME="$test_home/.config" XDG_CACHE_HOME="$test_home/.cache" \
    XDG_DATA_HOME="$test_home/.local/share" XDG_STATE_HOME="$test_home/.local/state" \
    PATH="$test_tmp/bin:$test_home/.local/bin:$PATH" npm_config_yes= \
    bash "$test_tmp/installer" >"$test_tmp/output" 2>&1 || return
  for (( attempt=0; attempt<200; attempt++ )); do
    if grep -qx 'launch' "$test_tmp/events"; then return 0; fi
    sleep 0.01
  done
  return 1
}
# ~/.local/bin is on PATH the way Omarchy puts it there, after the mocks.
run_cli() {
  local hh
  hh=$(resolve_test_hermes_home)
  HOME="$test_home" HERMES_HOME="$hh" SHELL=/bin/bash \
    XDG_CONFIG_HOME="$test_home/.config" XDG_CACHE_HOME="$test_home/.cache" \
    XDG_DATA_HOME="$test_home/.local/share" XDG_STATE_HOME="$test_home/.local/state" \
    PATH="$test_tmp/bin:$test_home/.local/bin:$PATH" npm_config_yes= \
    bash "$test_tmp/bin/omarchy-install-hermes-cli" "$@" >"$test_tmp/output" 2>&1
}
run_remove() {
  if [[ -n ${OMARCHY_TEST_HOME:-} ]]; then
    local hh
    hh=$(resolve_test_hermes_home)
    HOME="$test_home" HERMES_HOME="$hh" XDG_CONFIG_HOME="$test_home/.config" PATH="$test_tmp/bin:$test_home/.local/bin:$PATH" \
      bash "$test_tmp/bin/omarchy-remove-ai-hermes" </dev/null >"$test_tmp/output" 2>&1
  else
    env -u HERMES_HOME HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" PATH="$test_tmp/bin:$test_home/.local/bin:$PATH" \
      bash "$test_tmp/bin/omarchy-remove-ai-hermes" </dev/null >"$test_tmp/output" 2>&1
  fi
}
pid_running() {
  local stat
  stat=$(ps -o stat= -p "$1" 2>/dev/null || true)
  stat=${stat//[[:space:]]/}
  [[ -n $stat && $stat != Z* ]]
}
snapshot_test_venv_records() {
  local target_rt="${1:-$runtime}" target_hh="${2:-$hermes_home}"
  python3 - "$target_rt" "$target_hh" <<'PY'
import hashlib, os, re, subprocess, sys
from pathlib import Path

rt = Path(sys.argv[1])
hh = Path(sys.argv[2])
gd = subprocess.run(['git', '-C', str(rt), 'rev-parse', '--path-format=absolute', '--git-dir'], stdout=subprocess.PIPE, stderr=subprocess.DEVNULL)
if gd.returncode != 0:
    sys.exit(1)
git_dir = Path(gd.stdout.decode('utf-8', 'surrogateescape').strip())
rt_real = os.path.realpath(str(rt))
install_id = hashlib.sha256(rt_real.encode('utf-8', 'surrogateescape')).hexdigest()[:16]
lines = []
def collect(scope, vroot, rel_base):
    if not vroot.is_dir() or vroot.is_symlink():
        return
    for lib_name in ('lib', 'lib64'):
        ld = vroot / lib_name
        if not ld.is_dir() or ld.is_symlink():
            continue
        for rec in sorted(ld.glob('python*/site-packages/*.dist-info/RECORD')):
            if rec.is_file() and not rec.is_symlink():
                lines.append(f'{scope}\t{hashlib.sha256(rec.read_bytes()).hexdigest()}\t{os.path.relpath(str(rec), str(rel_base))}\n')
collect('venv', rt / 'venv', rt)
slot = hh / 'installs' / install_id
if slot.is_dir() and not slot.is_symlink():
    collect('slot', slot / 'venv', slot)
    ed = slot / 'environments'
    if ed.is_dir() and not ed.is_symlink():
        for c in sorted(ed.iterdir(), key=lambda p: p.name):
            if re.fullmatch(r'[0-9a-f]{16,64}', c.name) and c.is_dir() and not c.is_symlink():
                collect('slot', c / 'venv', slot)
    gd_p = slot / 'pm-runtime' / 'generations'
    if gd_p.is_dir() and not gd_p.is_symlink():
        for c in sorted(gd_p.iterdir(), key=lambda p: p.name):
            if re.fullmatch(r'[0-9a-f]{16,64}', c.name) and c.is_dir() and not c.is_symlink():
                collect('slot', c, slot)
(git_dir / 'omarchy-desktop-venv-records').write_text(''.join(sorted(set(lines))), encoding='utf-8')
PY
}
assert_stopped() {
  sleep 0.08
  if [[ -e $test_tmp/launch-attempted ]] || grep -Eq '^(launch|theme-|build-stamp)' "$test_tmp/events"; then fail "$1"; fi
}

new_home fresh
run_installer || fail "fresh setup succeeds" "$(cat "$test_tmp/output")"
expected=$(printf '%s\n' --skip-setup --stage complete --branch main --commit "$release_commit" --force-commit --dir "$runtime" --hermes-home "$hermes_home")
[[ $(cat "$test_tmp/install-args") == "$expected" ]] || fail "upstream installer receives the pinned main arguments" "$(cat "$test_tmp/install-args")"
# npx asks before fetching a package it does not have, Playwright's included,
# and the floating terminal the menu opens has nobody to answer. The runners
# clear the variable, so only the installer can have set it.
grep -qx 'node-deps=true' "$test_tmp/install-npx-answer" || fail "upstream installer node-deps stage runs with npx's question answered" "$(cat "$test_tmp/install-npx-answer")"
[[ $(head -2 "$test_tmp/events") == $'package hermes-desktop\nbootstrap' ]] || fail "the package precedes runtime bootstrap" "$(cat "$test_tmp/events")"
[[ $(sed -n '3p' "$test_tmp/events") == build-stamp ]] || fail "upstream build stamp follows the app copy" "$(cat "$test_tmp/events")"
[[ $(tail -1 "$test_tmp/events") == launch ]] || fail "the app opens only once setup and the theme hand-over are in place" "$(cat "$test_tmp/events")"
grep -qx theme-start "$test_tmp/events" || fail "setup hands Hermes the theme"
[[ $(cat "$hermes_home/desktop-build-stamp.json") == 'upstream build stamp' ]] || fail "the upstream helper records the completed packaged build"
[[ $(cat "$runtime/runtime.txt") == after ]] || fail "the release runtime receives its patch"
[[ $(stat -c %a "$native/chrome-sandbox") == 755 ]] || fail "the user sandbox is not setuid"
[[ $(stat -c %a "$test_tmp/package/chrome-sandbox") == 4755 ]] || fail "package sandbox permissions remain unchanged"
[[ $(git -C "$runtime" symbolic-ref --short HEAD) == main && $(git -C "$runtime" rev-parse main) == "$release_commit" ]] || fail "main starts at the release rather than the clone tip"
grep -qx "# commit=$release_commit" "$runtime/venv/pyvenv.cfg" || fail "dependencies are installed for the release"
[[ $(git -C "$runtime" rev-parse --is-shallow-repository) == false ]] || fail "first update has connected history"
# Reproduce the updater's checkout/count/pull sequence while origin stays put.
git clone -q "$runtime" "$test_tmp/first-update"
git -C "$test_tmp/first-update" remote set-url origin "file://$test_tmp/seed"
git -C "$test_tmp/first-update" fetch -q origin main
git -C "$test_tmp/first-update" checkout -q main
[[ $(git -C "$test_tmp/first-update" rev-list HEAD..origin/main --count) == 1 ]] || fail "first update detects work even when origin has not moved since install"
git -C "$test_tmp/first-update" pull -q --ff-only origin main
[[ $(git -C "$test_tmp/first-update" rev-parse HEAD) == "$origin_commit" ]] || fail "first update fast-forwards to origin"
pass "fresh setup pins main, patches the matching runtime and copies the complete app before launch"

printf 'user app\n' >"$native/resources/app.asar"
printf 'user build stamp\n' >"$hermes_home/desktop-build-stamp.json"
: >"$test_tmp/events"
run_installer || fail "repeat setup succeeds" "$(cat "$test_tmp/output")"
! grep -qx bootstrap "$test_tmp/events" || fail "repeat setup does not bootstrap again"
! grep -qx build-stamp "$test_tmp/events" || fail "existing app never reruns the build stamp writer"
[[ $(cat "$hermes_home/desktop-build-stamp.json") == 'user build stamp' ]] || fail "existing native build stamp remains unchanged"
[[ $(cat "$native/resources/app.asar") == 'user app' ]] || fail "existing native app remains unchanged"
pass "repeat setup accepts the applied patch and preserves the existing native app"

# Advancing the runtime must never reinstall the release or reapply its patch.
printf 'new main\n' >"$runtime/runtime.txt"
git -C "$runtime" add runtime.txt
git -C "$runtime" -c user.name=Test -c user.email=test@example.invalid commit -qm update
: >"$test_tmp/events"
run_installer || fail "a complete updated runtime and native app are reused"
[[ $(cat "$runtime/runtime.txt") == 'new main' ]] || fail "updated runtime is not release-patched"
mv "$native" "$test_tmp/saved-native"
: >"$test_tmp/events"
run_installer && fail "a newer runtime cannot receive an older native app"
[[ ! -e $native ]] || fail "no mismatched native app was copied"
grep -q 'hermes desktop --build-only' "$test_tmp/output" || fail "missing newer native app has actionable guidance"
assert_stopped "a missing updated app prevents launch and theme setup"
# The refusal comes before anything is touched: a launcher of the user's own
# beside that newer runtime is neither saved aside nor replaced by a run that
# is going to stop anyway.
own_launcher="#!/bin/bash
exec \"$test_home/tools/hermes\" \"\$@\""
printf '%s\n' "$own_launcher" >"$test_home/.local/bin/hermes"
: >"$test_tmp/events"
run_cli --now && fail "a newer runtime with a launcher of its own still stops"
grep -q 'hermes desktop --build-only' "$test_tmp/output" || fail "the stop still carries the build-only guidance" "$(cat "$test_tmp/output")"
[[ $(cat "$test_home/.local/bin/hermes") == "$own_launcher" ]] || fail "a run that stops leaves the user's launcher as it was"
[[ -z $(find "$test_home/.local/bin" -maxdepth 1 -name '.hermes-before-desktop.*' -print) ]] || fail "a run that stops saves nothing aside"
[[ ! -s $test_tmp/events ]] || fail "a run that stops writes no commands" "$(cat "$test_tmp/events")"
# A git state that cannot be read is a refusal too, not a clean tree: back at
# the release with the index unreadable, the launcher is still left alone.
git -C "$runtime" checkout -q --detach "$release_commit"
chmod 000 "$runtime/.git/index"
: >"$test_tmp/events"
run_cli --now && { chmod 644 "$runtime/.git/index"; fail "an unreadable git state is not a clean tree"; }
chmod 644 "$runtime/.git/index"
grep -q 'Could not read' "$test_tmp/output" || fail "an unreadable git state is named" "$(cat "$test_tmp/output")"
[[ $(cat "$test_home/.local/bin/hermes") == "$own_launcher" ]] || fail "an unreadable git state leaves the user's launcher as it was"
[[ ! -s $test_tmp/events ]] || fail "an unreadable git state writes no commands" "$(cat "$test_tmp/events")"
pass "updated runtimes are preserved and never seeded with the old packaged app"

new_home dirty-desktop
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
printf 'local desktop edit\n' >"$runtime/apps/desktop/src/main.js"
: >"$test_tmp/events"
run_installer && fail "modified desktop sources cannot be certified as the packaged build"
[[ ! -e $native && ! -e $hermes_home/desktop-build-stamp.json ]] || fail "modified desktop sources receive neither packaged app nor build stamp"
[[ $(cat "$runtime/apps/desktop/src/main.js") == 'local desktop edit' ]] || fail "desktop source edits are preserved"
grep -q 'hermes desktop --build-only' "$test_tmp/output" || fail "modified desktop sources have build guidance"
assert_stopped "modified desktop sources prevent stamping, launch and theme setup"
pass "a matching commit with modified desktop sources is preserved without seeding or stamping"

for failure in package install marker; do
  new_home "$failure-failure"
  case "$failure" in
    package) OMARCHY_TEST_PACKAGE_FAIL=1 run_installer && fail "package failure stops setup" ;;
    install) OMARCHY_TEST_INSTALL_FAIL=1 run_installer && fail "installer failure stops setup" ;;
    marker) OMARCHY_TEST_NO_MARKER=1 run_installer && fail "missing marker stops setup" ;;
  esac
  [[ ! -e $native ]] || fail "failed setup does not seed the app"
  assert_stopped "failed setup prevents launch and theme setup"
done
pass "package, upstream installer and readiness failures stop before launch"

for failure in copy race; do
  new_home "$failure-failure"
  if [[ $failure == "copy" ]]; then
    OMARCHY_TEST_COPY_FAIL=1 run_installer && fail "copy failure stops setup"
    [[ ! -e $native ]] || fail "partial copy is never published"
  else
    OMARCHY_TEST_COPY_RACE=1 run_installer && fail "concurrent native app stops publication"
    [[ -d $native && -z $(ls -A "$native") ]] || fail "concurrent empty app directory is preserved"
  fi
  [[ -z $(find "${native%/*}" -maxdepth 1 -name ".${native##*/}.*" -print) ]] || fail "owned staging directory is cleaned up"
  assert_stopped "publication failure prevents launch"
done
pass "failed copies and concurrent app creation preserve existing work and clean only staging"

new_home incomplete-native
run_installer || fail "incomplete native fixture sets up"
rm "$native/resources/app.asar"
: >"$test_tmp/events"
run_installer && fail "incomplete existing app requires repair"
[[ ! -e $native/resources/app.asar ]] || fail "incomplete existing app is not overwritten"
assert_stopped "incomplete native app prevents launch"
pass "an incomplete existing native app is preserved"

# A runtime already at the release, edited where the patch lands, before Omarchy
# has prepared it: the conflict is reported and nothing is touched.
new_home patch-conflict
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
printf 'local edit\n' >"$runtime/runtime.txt"
: >"$test_tmp/events"
run_installer && fail "unexpected patch conflict stops setup"
[[ $(cat "$runtime/runtime.txt") == 'local edit' ]] || fail "conflicting runtime changes are preserved"
assert_stopped "patch conflict prevents launch"
rm "$runtime/.hermes-bootstrap-complete"
: >"$test_tmp/events"
run_installer && fail "incomplete modified runtime cannot be reset by upstream installer"
! grep -qx bootstrap "$test_tmp/events" || fail "modified runtime never reaches upstream installer"
pass "patch conflicts and incomplete modified runtimes retain local changes and stop safely"

# Every refusal comes before anything of the user's is touched, whatever state
# the runtime is in: a launcher of their own is neither saved aside nor
# replaced, and no bootstrap runs, by a run that is going to stop anyway.
own_launcher="#!/bin/bash
exec \"$test_home/tools/hermes\" \"\$@\""
assert_untouched() {
  [[ $(cat "$test_home/.local/bin/hermes") == "$own_launcher" ]] || fail "$1: the user's launcher is not as it was"
  [[ -z $(find "$test_home/.local/bin" -maxdepth 1 -name '.hermes-before-desktop.*' -print) ]] || fail "$1: something was saved aside"
  [[ ! -s $test_tmp/events ]] || fail "$1: setup ran" "$(cat "$test_tmp/events")"
}
# A finished runtime at the release whose edit the runtime patch cannot land on.
new_home patch-conflict-own-launcher
touch "$test_tmp/package-installed"
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
printf 'local edit\n' >"$runtime/runtime.txt"
printf '%s\n' "$own_launcher" >"$test_home/.local/bin/hermes"
: >"$test_tmp/events"
run_cli --now && fail "a conflicting edit still stops setup"
grep -q 'patch conflicts' "$test_tmp/output" || fail "a conflicting edit is named" "$(cat "$test_tmp/output")"
assert_untouched "a patch conflict"
# An unfinished runtime beside a half-built app.
new_home incomplete-app
touch "$test_tmp/package-installed"
OMARCHY_TEST_NO_MARKER=1 HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
mkdir -p "$native/resources"
printf 'half\n' >"$native/resources/app.asar"
printf '%s\n' "$own_launcher" >"$test_home/.local/bin/hermes"
: >"$test_tmp/events"
run_cli --now && fail "a half-built app beside an unfinished runtime still stops setup"
grep -q 'is incomplete' "$test_tmp/output" || fail "a half-built app is named" "$(cat "$test_tmp/output")"
assert_untouched "a half-built app"
# An unfinished runtime whose git state cannot be read is not a clean one.
new_home unreadable-incomplete
touch "$test_tmp/package-installed"
OMARCHY_TEST_NO_MARKER=1 HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
printf '%s\n' "$own_launcher" >"$test_home/.local/bin/hermes"
chmod 000 "$runtime/.git/index"
: >"$test_tmp/events"
run_cli --now && { chmod 644 "$runtime/.git/index"; fail "an unreadable git state beside an unfinished runtime is not a clean tree"; }
chmod 644 "$runtime/.git/index"
grep -q 'incomplete at' "$test_tmp/output" || fail "an unreadable git state is refused as incomplete" "$(cat "$test_tmp/output")"
assert_untouched "an unreadable git state"
pass "a refusal leaves the user's launcher and runtime as they were, whatever state the runtime is in"

# Once set up, a runtime is the user's to edit; a finished install is not
# re-patched or re-verified, only opened.
new_home finished-edit
run_installer || fail "finished-edit fixture sets up" "$(cat "$test_tmp/output")"
printf 'local edit\n' >"$runtime/runtime.txt"
: >"$test_tmp/events"
run_installer || fail "a finished install with local edits is accepted" "$(cat "$test_tmp/output")"
[[ $(cat "$runtime/runtime.txt") == 'local edit' ]] || fail "local edits to a finished runtime are preserved"
[[ $(cat "$test_tmp/events") == launch ]] || fail "a finished install is only opened" "$(cat "$test_tmp/events")"
pass "a finished install is left as the user has it"

new_home full-history-retry
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$release_commit"
run_installer || fail "clean incomplete full-history release checkout is repaired" "$(cat "$test_tmp/output")"
grep -qx "# commit=$release_commit" "$runtime/venv/pyvenv.cfg" || fail "full-history retry pins before installing dependencies"
[[ $(git -C "$runtime" rev-parse HEAD) == "$release_commit" && -f $native/resources/app.asar ]] || fail "full-history retry seeds the matching release"
pass "full-history retries force the guarded release pin before dependency setup"

# A main that is neither the release nor origin/main is kept under another name
# and main still starts at the release: a user's own commits stay reachable,
# and a clone whose main is off origin/main only because upstream rewrote its
# history is not refused for work it never did.
new_home local-main
git clone -q "$test_tmp/seed" "$runtime"
printf 'local branch work\n' >"$runtime/keep"
git -C "$runtime" add keep
git -C "$runtime" -c user.name=Test -c user.email=test@example.invalid commit -qm local-work
local_main=$(git -C "$runtime" rev-parse main)
git -C "$runtime" checkout -q --detach "$release_commit"
run_installer || fail "a runtime whose main carries other work still sets up" "$(cat "$test_tmp/output")"
[[ $(git -C "$runtime" rev-parse main) == "$release_commit" ]] || fail "main starts at the release"
kept=$(git -C "$runtime" for-each-ref --format='%(objectname)' 'refs/heads/main-before-omarchy-*')
[[ $kept == "$local_main" ]] || fail "what main pointed at is kept under another name" "$kept"
grep -q 'main-before-omarchy-' "$test_tmp/output" || fail "the kept branch is named in the output"
[[ -f $native/resources/app.asar ]] || fail "setup carries on to seed the app"
pass "work on main is kept under another name rather than refused"

# A shallow.lock nothing has touched for a minute is what a probe that killed
# Hermes mid-fetch leaves behind; it must not stop the history fetch for good.
new_home stale-lock
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
printf 'stale\n' >"$runtime/.git/shallow.lock"
touch -d '5 minutes ago' "$runtime/.git/shallow.lock"
run_installer || fail "a stale shallow.lock does not stop setup" "$(cat "$test_tmp/output")"
[[ ! -e $runtime/.git/shallow.lock ]] || fail "the stale lock is cleared"
[[ $(git -C "$runtime" rev-parse --is-shallow-repository) == false ]] || fail "the history fetch went ahead after the stale lock"
pass "a stale shallow.lock is cleared rather than left to block every history fetch"

# The same old lock with a git still working in the runtime is somebody's: it
# is waited for, not taken. Each way a live git is found gets its own run: a
# stand-in git that lives until this test releases it, only after setup has
# said it is waiting, and that says if its lock was stolen while it lived; it
# then leaves the lock behind orphaned the way a killed fetch would.
live_lock_case() {
  local name=$1 where=$2 output_line='Waiting for Hermes' attempt
  shift 2
  new_home "$name"
  ln -s "$test_home" "$test_tmp/$name-link"
  HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
  printf 'live\n' >"$runtime/.git/shallow.lock"
  touch -d '5 minutes ago' "$runtime/.git/shallow.lock"
  rm -f "$test_tmp/lock-stolen" "$test_tmp/release-git"
  (cd "$where" && { if (( $# )); then export "$@"; fi; } && export LOCK="$runtime/.git/shallow.lock" && exec -a "${OMARCHY_TEST_GIT_ARGV0:-git}" bash -c 'for (( i = 0; i < 900; i++ )); do [[ -e "$1" ]] && exit; [[ -e $LOCK ]] || { touch "$2"; exit; }; sleep 0.1; done' _ "$test_tmp/release-git" "$test_tmp/lock-stolen") &
  fake_git=$!
  : >"$test_tmp/output"
  # The runtime is reached through a link, as a symlinked home would, since
  # /proc reports canonical paths and the runtime path keeps links.
  OMARCHY_TEST_HOME="$test_tmp/$name-link/.hermes" run_installer &
  installer=$!
  for (( attempt = 0; attempt < 300; attempt++ )); do
    grep -q "$output_line" "$test_tmp/output" 2>/dev/null && break
    sleep 0.1
  done
  if ! grep -q "$output_line" "$test_tmp/output"; then
    touch "$test_tmp/release-git"; wait "$installer" || true
    fail "setup says it is waiting for the live git ($name)" "$(cat "$test_tmp/output")"
  fi
  [[ ! -e $test_tmp/lock-stolen ]] || fail "the lock was cleared while a git still worked in the runtime ($name)"
  touch "$test_tmp/release-git"
  wait "$installer" || fail "setup goes ahead once the git is gone ($name)" "$(cat "$test_tmp/output")"
  wait "$fake_git" 2>/dev/null || true
  [[ ! -e $test_tmp/lock-stolen ]] || fail "the lock was cleared while a git still worked in the runtime ($name)"
  [[ ! -e $runtime/.git/shallow.lock ]] || fail "the orphaned lock is cleared once nothing holds it ($name)"
  [[ $(git -C "$runtime" rev-parse --is-shallow-repository) == false ]] || fail "the history fetch went ahead after the wait ($name)"
}
# Found by its working directory.
live_lock_case live-lock-cwd "$test_tmp/live-lock-cwd/.hermes/hermes-agent"
pass "a lock a live git holds is waited for, not taken, through a linked runtime path"
# Found by GIT_DIR alone, with a trailing slash, from elsewhere, with a large
# environment: read whole and NUL-delimited, or it would go unseen.
big_env=$(head -c 120000 /dev/zero | tr '\0' 'x')
live_lock_case live-lock-env "$test_tmp" BIG_ENV="$big_env" GIT_DIR="$test_tmp/live-lock-env/.hermes/hermes-agent/.git/"
pass "a git working from elsewhere with GIT_DIR naming the runtime is found by its environment"
# Named by its path, as a git run as /usr/bin/git is.
live_lock_case live-lock-path "$test_tmp/live-lock-path/.hermes/hermes-agent" OMARCHY_TEST_GIT_ARGV0=/usr/bin/git
pass "a git that names itself by its path is found too"
# A process that only names git on its command line, an editor opened on
# /usr/bin/git from inside the runtime say, is not a git at work there: the
# stale lock goes and setup carries on without waiting.
new_home bystander
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
printf 'stale\n' >"$runtime/.git/shallow.lock"
touch -d '5 minutes ago' "$runtime/.git/shallow.lock"
rm -f "$test_tmp/release-bystander"
(cd "$runtime" && exec -a nvim bash -c 'for (( i = 0; i < 900; i++ )); do [[ -e "$1" ]] && exit; sleep 0.1; done' _ "$test_tmp/release-bystander" /usr/bin/git) &
bystander=$!
run_installer || { touch "$test_tmp/release-bystander"; fail "setup goes ahead beside a process that only names git" "$(cat "$test_tmp/output")"; }
touch "$test_tmp/release-bystander"
wait "$bystander" 2>/dev/null || true
! grep -q 'Waiting for Hermes' "$test_tmp/output" || fail "a process that only names git is waited for"
[[ ! -e $runtime/.git/shallow.lock ]] || fail "the stale lock is cleared beside a process that only names git"
pass "a process that only names git on its command line is not waited for"

new_home deepen-retry
OMARCHY_TEST_FETCH_FAIL=1 run_installer && fail "history fetch failure stops setup"
[[ ! -e $native ]] || fail "failed history fetch does not seed the app"
assert_stopped "failed history fetch prevents launch"
: >"$test_tmp/events"
run_installer || fail "history fetch can be retried after runtime setup" "$(cat "$test_tmp/output")"
! grep -qx bootstrap "$test_tmp/events" || fail "history retry does not repeat upstream installation"
pass "a history fetch failure can be retried without reinstalling the ready runtime"

new_home existing-commands
mkdir -p "$test_home/.local/bin"
printf 'foreign wrapper\n' >"$test_home/.local/bin/hermes"
printf 'symlink target\n' >"$test_home/target"
ln -s "$test_home/target" "$test_home/.local/bin/hermes-agent"
ln -s "$test_home/missing" "$test_home/.local/bin/hermes-acp"
run_installer || fail "existing commands are preserved before upstream replaces them" "$(cat "$test_tmp/output")"
backups=("$test_home/.local/bin/".hermes-before-desktop.*)
[[ ${#backups[@]} == 1 && -d ${backups[0]} ]] || fail "one backup directory preserves existing command names"
[[ $(cat "${backups[0]}/hermes") == 'foreign wrapper' ]] || fail "foreign wrapper bytes are saved"
[[ $(readlink "${backups[0]}/hermes-agent") == "$test_home/target" && $(readlink "${backups[0]}/hermes-acp") == "$test_home/missing" ]] || fail "working and broken symlinks are saved as links"
[[ $(cat "$test_home/target") == 'symlink target' ]] || fail "upstream does not overwrite the original symlink target"
grep -qF "${backups[0]}" "$test_tmp/output" || fail "backup location is reported"
pass "pre-existing command files and symlinks are backed up before replacement"

new_home old-package
mv "$test_tmp/package/resources/install-stamp.json" "$test_tmp/saved-install-stamp.json"
run_installer && fail "an old installed package cannot bootstrap"
grep -q 'omarchy update' "$test_tmp/output" || fail "old package has actionable upgrade guidance"
! grep -qx bootstrap "$test_tmp/events" || fail "old package never reaches upstream installer"
mv "$test_tmp/saved-install-stamp.json" "$test_tmp/package/resources/install-stamp.json"
pass "old package fails with upgrade guidance before changing the runtime"

# Choosing Hermes as the default agent runs the same setup, short of opening
# the app: the package, the runtime, the seeded app and the theme hand-over.
new_home terminal-agent
run_cli --now || fail "the default agent path sets Hermes up" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == $'package hermes-desktop\nbootstrap\nbuild-stamp\ntheme-stop\ntheme-start' ]] ||
  fail "the default agent path installs the app's runtime without opening the app" "$(cat "$test_tmp/events")"
[[ -x $test_home/.local/bin/hermes && -f $native/resources/app.asar ]] || fail "the default agent path leaves the command and the seeded app in place"
: >"$test_tmp/events"
run_cli --now || fail "a finished install is accepted by the default agent path" "$(cat "$test_tmp/output")"
[[ ! -s $test_tmp/events ]] || fail "a finished install is set up again" "$(cat "$test_tmp/events")"
run_cli --check || fail "--check follows the installed runtime"
pass "choosing Hermes as the default agent installs the app's runtime without opening the app"

# A Hermes from elsewhere is not the app's: choosing Hermes installs the app
# over it, with the previous command saved aside.
new_home own-hermes
mkdir -p "$test_home/.local/bin"
cat >"$test_home/.local/bin/hermes" <<'SH'
#!/bin/bash
if [[ ${1:-} == "chat" && ${2:-} == "--help" ]]; then
  echo "[-q QUERY, --query QUERY] [--tui]"
else
  echo "hermes-agent 0.0.0-user"
fi
SH
chmod +x "$test_home/.local/bin/hermes"
own_hermes=$(cat "$test_home/.local/bin/hermes")
run_cli --check && fail "--check calls a Hermes from elsewhere the app's"
run_cli --now || fail "choosing Hermes installs the app over a Hermes from elsewhere" "$(cat "$test_tmp/output")"
[[ $(head -2 "$test_tmp/events") == $'package hermes-desktop\nbootstrap' ]] || fail "the app and its runtime are installed over a Hermes from elsewhere" "$(cat "$test_tmp/events")"
backups=("$test_home/.local/bin/".hermes-before-desktop.*)
[[ ${#backups[@]} == 1 && $(cat "${backups[0]}/hermes") == "$own_hermes" ]] || fail "the previous hermes command is saved aside"
grep -qF "$hermes_home/" "$test_home/.local/bin/hermes" || fail "the command is now the app's"
run_cli --check || fail "--check follows the app's Hermes"
pass "Hermes is only installed through the app: a Hermes from elsewhere is superseded, its command saved aside"

# A finished runtime whose command is gone, or not its own, gets its command
# back from upstream's path stage alone: no bootstrap, the runtime untouched,
# and what held the name saved aside. Until then --check says no, so the menu
# opens a terminal for the repair rather than running the agent on the wrong
# Hermes.
new_home command-repair
run_cli --now || fail "command-repair fixture sets up" "$(cat "$test_tmp/output")"
rm "$test_home/.local/bin/hermes"
run_cli --check && fail "--check calls a runtime installed without its command"
: >"$test_tmp/events"
run_cli --now || fail "a missing command is restored" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == path ]] || fail "a missing command is restored without bootstrapping again" "$(cat "$test_tmp/events")"
run_cli --check || fail "--check follows the restored command"
printf '%s\n' "#!/bin/bash" "exec /usr/local/bin/somebody-elses-hermes \"\$@\"" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
run_cli --check && fail "--check calls the app installed while the terminal is on another Hermes"
: >"$test_tmp/events"
run_cli --now || fail "a foreign command beside the app's runtime is replaced" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == path ]] || fail "a foreign command is replaced without bootstrapping again" "$(cat "$test_tmp/events")"
grep -lF somebody-elses-hermes "$test_home/.local/bin/".hermes-before-desktop.*/hermes >/dev/null 2>&1 || fail "the foreign command is saved aside"
grep -qF "$hermes_home/" "$test_home/.local/bin/hermes" || fail "the runtime's own command is back"
run_cli --check || fail "--check follows the runtime's own command"
chmod -x "$test_home/.local/bin/hermes"
run_cli --check && fail "--check calls the runtime's own command installed when it cannot run"
: >"$test_tmp/events"
run_cli --now || fail "the runtime's own command is rewritten when it cannot run" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == path && -x $test_home/.local/bin/hermes ]] || fail "a command that cannot run is rewritten by the path stage alone" "$(cat "$test_tmp/events")"
pass "a finished runtime gets its own command back without bootstrapping again"

# A hermes ahead of ~/.local/bin on PATH is what the default agent would run,
# so a finished install behind it is not installed, and --now names it rather
# than setting anything up again.
cp "$test_home/.local/bin/hermes" "$test_tmp/bin/hermes"
run_cli --check && fail "--check calls a shadowed install installed"
: >"$test_tmp/events"
run_cli --now && fail "--now reports a shadowed install as ready"
grep -qF "$test_tmp/bin/hermes" "$test_tmp/output" || fail "--now names the command in the way" "$(cat "$test_tmp/output")"
[[ ! -s $test_tmp/events ]] || fail "a shadowed install is set up again" "$(cat "$test_tmp/events")"
rm -f "$test_tmp/bin/hermes"
run_cli --check || fail "--check follows the install once nothing shadows it"
pass "a hermes ahead of ~/.local/bin on PATH is reported, not set up over"

# A machine that chose Hermes before its migration ran: the wrapper's copy the
# runtime setup saved aside proves the mise environment Omarchy's, and mise's
# shim for it sits ahead of ~/.local/bin. Choosing Hermes again finishes the
# handover: the environment goes, the shim and the saved copy with it, and
# only then is the command the one PATH finds.
new_home handover
run_cli --now || fail "handover fixture sets up" "$(cat "$test_tmp/output")"
saved="$test_home/.local/bin/.hermes-before-desktop.mise01"
mkdir -p "$saved"
printf '%s\n' "#!/bin/bash" "# Written by omarchy-install-hermes-cli." >"$saved/hermes"
cp "$test_home/.local/bin/hermes" "$test_tmp/bin/hermes"
: >"$test_tmp/mise-log"; rm -f "$test_tmp/mise-removed" "$test_tmp/mise-unrequested"
OMARCHY_TEST_MISE_BUILT=1 run_cli --check && fail "--check calls a handover with the mise environment still there finished"
: >"$test_tmp/events"
OMARCHY_TEST_MISE_BUILT=1 OMARCHY_TEST_SHIM="$test_tmp/bin/hermes" run_cli --now || fail "--now finishes the handover" "$(cat "$test_tmp/output")"
grep -q 'mise uninstall --all' "$test_tmp/mise-log" || fail "the environment the saved wrapper proves Omarchy's is removed" "$(cat "$test_tmp/mise-log")"
[[ ! -e $test_tmp/bin/hermes ]] || fail "the shim is gone with the environment"
[[ ! -e $saved/hermes && ! -d $saved ]] || fail "the saved wrapper and its directory go once the environment is gone"
[[ ! -s $test_tmp/events ]] || fail "the handover sets nothing up again" "$(cat "$test_tmp/events")"
run_cli --check || fail "--check follows the finished handover"
pass "choosing Hermes again before the migration finishes the handover: the mise Hermes and its shim go"

new_home custom-profile
hermes_home="$test_home/custom home"
runtime="$hermes_home/hermes-agent"
OMARCHY_TEST_HOME="$hermes_home/PrOfIlEs/coder/../coder/" run_installer || fail "profile setup succeeds"
[[ -x $runtime/apps/desktop/release/linux-unpacked/Hermes ]] || fail "profile uses the canonical root runtime"
grep -qxF "$hermes_home" "$test_tmp/install-args" || fail "canonical custom home reaches upstream installer"
pass "custom profile paths normalize to the shared Hermes home"

# electron-builder names the ARM app linux-arm64-unpacked, and that is where
# `hermes update` rebuilds it, so an ARM machine is seeded there.
export OMARCHY_TEST_AARCH64=1 OMARCHY_TEST_APP_DIR=linux-arm64-unpacked
new_home arm
run_installer || fail "ARM setup succeeds" "$(cat "$test_tmp/output")"
[[ -x $native/Hermes && -f $native/resources/app.asar ]] || fail "ARM seeds the app under the name its rebuilds use"
[[ ! -e $runtime/apps/desktop/release/linux-unpacked ]] || fail "ARM seeds no app under the x86_64 name"
[[ -z $(find "${native%/*}" -maxdepth 1 -name ".${native##*/}.*" -print) ]] || fail "ARM staging directory is cleaned up"
[[ $(tail -1 "$test_tmp/events") == launch ]] || fail "ARM opens the seeded app" "$(cat "$test_tmp/events")"
run_cli --check || fail "--check finds the ARM seeded app"
pass "ARM seeds the app under linux-arm64-unpacked"

# An ARM machine seeded under the x86_64 name before this keeps that app
# rather than gaining a second copy.
unset OMARCHY_TEST_AARCH64 OMARCHY_TEST_APP_DIR
new_home arm-seeded-before
run_cli --now || fail "earlier ARM fixture sets up" "$(cat "$test_tmp/output")"
export OMARCHY_TEST_AARCH64=1
run_cli --check || fail "--check finds an ARM app seeded under the x86_64 name" "$(cat "$test_tmp/output")"
: >"$test_tmp/events"
run_cli --now || fail "--now accepts an ARM app seeded under the x86_64 name" "$(cat "$test_tmp/output")"
[[ ! -s $test_tmp/events ]] || fail "an ARM app seeded under the x86_64 name is not set up again" "$(cat "$test_tmp/events")"
[[ ! -e $runtime/apps/desktop/release/linux-arm64-unpacked ]] || fail "an ARM app seeded under the x86_64 name gains no second copy"
unset OMARCHY_TEST_AARCH64
pass "an ARM app seeded under the x86_64 name still counts"

# New releases moved the stamp writer out of main. Keep the earlier cases on
# the old layout and exercise a fresh installation with the relocated helper.
git -C "$test_tmp/seed" mv hermes_cli/main.py hermes_cli/main_desktop.py
cat >"$test_tmp/seed/hermes_cli/main.py" <<'PY'
import os
import sys
from pathlib import Path

def _write_desktop_build_stamp(*args, **kwargs):
    raise AssertionError("legacy module imported after desktop split")

def main():
    if len(sys.argv) >= 3 and sys.argv[1] == '--test-sleep':
        Path(sys.argv[2]).write_text(str(os.getpid()))
        import time
        time.sleep(30)
        return 0
    if sys.argv[1:3] == ['chat', '--help']:
        print('[-q QUERY, --query QUERY] [--tui]')
    else:
        print('hermes-agent 0.0.0-test')
    return 0
PY
git -C "$test_tmp/seed" add hermes_cli/main.py
git -C "$test_tmp/seed" -c user.name=Test -c user.email=test@example.invalid commit -qm split-desktop
release_commit=$(git -C "$test_tmp/seed" rev-parse HEAD)
export OMARCHY_TEST_RELEASE_COMMIT="$release_commit"
printf '{"branch":"main","commit":"%s"}\n' "$release_commit" >"$test_tmp/package/resources/install-stamp.json"
new_home split-desktop
run_installer || fail "setup supports the relocated desktop helper" "$(cat "$test_tmp/output")"
[[ $(cat "$hermes_home/desktop-build-stamp.json") == 'upstream build stamp' ]] || fail "relocated helper writes the build stamp"
grep -qx launch "$test_tmp/events" || fail "setup launches after the relocated helper writes the stamp"
pass "new releases use the relocated desktop stamp writer"

# Upstream's current installer contract. The seed moves on to it the way
# upstream did, so the release before is still there for a runtime or a
# package that stayed behind.
legacy_release=$release_commit
git -C "$test_tmp/seed" rm -rq hermes_cli
mkdir -p "$test_tmp/seed/hermes_cli" "$test_tmp/seed/pm"
printf '# source completion\n' >"$test_tmp/seed/hermes_cli/source_completion.py"
cat >"$test_tmp/seed/hermes_cli/main.py" <<'PY'
import os
import sys
from pathlib import Path

def main():
    if len(sys.argv) >= 3 and sys.argv[1] == '--test-sleep':
        Path(sys.argv[2]).write_text(str(os.getpid()))
        import time
        time.sleep(30)
        return 0
    if sys.argv[1:3] == ['chat', '--help']:
        print('[-q QUERY, --query QUERY] [--tui]')
    else:
        print('hermes-agent 0.0.0-test')
    return 0
PY
mkdir -p "$test_tmp/seed/acp_adapter"
: >"$test_tmp/seed/acp_adapter/__init__.py"
cat >"$test_tmp/seed/acp_adapter/entry.py" <<'PY'
def main():
    print('hermes-acp 0.0.0-test')
    return 0
PY
cat >"$test_tmp/seed/hermes_cli/_launchers.py" <<'PY'
ENTRY_POINTS = {
    'hermes': ('hermes_cli.main', 'main'),
    'hermes-agent': ('hermes_cli.main', 'main'),
    'hermes-acp': ('acp_adapter.entry', 'main'),
}

def _launcher_script(name, repo_root, dependencies=None):
    root = str(repo_root)
    module, func = ENTRY_POINTS[name]
    return (
        "import os, re, sys\n"
        "os.environ.pop('PYTHONHOME', None)\n"
        "os.environ.pop('PYTHONPATH', None)\n"
        f"sys.path.insert(0, {root!r})\n"
        f"from {module} import {func}\n"
        "sys.argv[0] = re.sub(r'(-script\\.pyw|\\.exe)?$', '', sys.argv[0])\n"
        f"sys.exit({func}())\n"
    )
PY
printf '.hermes/\n' >>"$test_tmp/seed/.gitignore"
printf 'locked dependencies\n' >"$test_tmp/seed/pnpm-lock.yaml"
printf 'packages:\n  - apps/*\n' >"$test_tmp/seed/pnpm-workspace.yaml"
printf '{"packages":{"pnpm":{"version":"12.15.0"}}}\n' >"$test_tmp/seed/pm/lock.json"
cat >"$test_tmp/seed/scripts/install.sh" <<'MOCK'
#!/bin/bash
set -e
manifest=false
skip_setup=false
commit=$OMARCHY_TEST_RELEASE_COMMIT
branch=main
stage=""
orig_args=("$@")
while (( $# )); do
  case "$1" in
    --manifest) manifest=true ;;
    --skip-setup) skip_setup=true ;;
    --branch) branch=$2; shift ;;
    --dir) runtime=$2; shift ;;
    --commit) commit=$2; shift ;;
    --stage) stage=$2; shift ;;
    --hermes-home) [[ $2 == "$HERMES_HOME" ]]; shift ;;
    *) echo "unknown option: $1" >&2; exit 1 ;;
  esac
  shift
done
if [[ $manifest == true ]]; then
  printf '{"protocol_version":1,"stages":[{"name":"prerequisites","needs_user_input":false},{"name":"repository","needs_user_input":false},{"name":"venv","needs_user_input":false},{"name":"python-deps","needs_user_input":false},{"name":"config","needs_user_input":false},{"name":"products","needs_user_input":false},{"name":"complete","needs_user_input":false}]}\n'
  exit 0
fi
printf '%s\n' "${orig_args[@]}" >"$OMARCHY_TEST_ROOT/install-args"
# Unlike the path stage before it, this leaves a name somebody else holds, and
# it names the runtime with its links resolved, quoted as Python's shlex does.
publish_commands() {
  local resolved launcher
  # With cli.expose_on_path off, upstream succeeds having published nothing.
  (( ${OMARCHY_TEST_EXPOSE_OFF:-0} != 1 )) || return 0
  if [[ ! -x $runtime/.hermes/bin/hermes || ! -x $runtime/.hermes/bin/hermes-acp ]]; then
    setup_runtime_bin
  fi
  resolved=$(realpath -- "$runtime")
  mkdir -p "$HOME/.local/bin"
  for command in hermes hermes-agent hermes-acp; do
    target="$HOME/.local/bin/$command"
    if [[ $command == "hermes-agent" ]]; then
      launcher="exec $(python3 -c 'import shlex, sys; print(shlex.join(sys.argv[1:]))' "$resolved/.hermes/bin/hermes") --run-module run_agent \"\$@\""
    else
      launcher="exec $(python3 -c 'import shlex, sys; print(shlex.join(sys.argv[1:]))' "$resolved/.hermes/bin/$command") \"\$@\""
    fi
    if [[ -e $target || -L $target ]] && ! grep -qsxF -- "$launcher" "$target"; then
      continue
    fi
    printf '#!/bin/sh\n%s\n' "$launcher" >"$target"
    chmod +x "$target"
  done
}
setup_runtime_bin() {
  mkdir -p "$runtime/.hermes/bin"
  /usr/bin/python3 - "$runtime" "$HERMES_HOME" <<'PY'
import hashlib, os, shlex, sys
from pathlib import Path
rt = Path(sys.argv[1]).resolve()
hh = Path(sys.argv[2]).resolve()
install_id = hashlib.sha256(str(rt).encode('utf-8', 'surrogateescape')).hexdigest()[:16]
venv_dir = hh / 'installs' / install_id / 'venv'
py_exe = venv_dir / 'bin' / 'python'
if not py_exe.exists() and not py_exe.is_symlink():
    (venv_dir / 'bin').mkdir(parents=True, exist_ok=True)
    cfg = venv_dir / 'pyvenv.cfg'
    if not cfg.exists() and not cfg.is_symlink():
        cfg.write_text('home = /usr/bin\n', encoding='utf-8')
    os.symlink('/usr/bin/python3', py_exe)
sys.path.insert(0, str(rt))
from hermes_cli._launchers import _launcher_script
for cmd in ('hermes', 'hermes-acp'):
    script = _launcher_script(cmd, rt, None)
    target = rt / '.hermes/bin' / cmd
    target.write_text(f'#!/bin/sh\nexec {shlex.join([str(py_exe), "-I", "-c", script])} "$@"\n', encoding='utf-8')
    target.chmod(0o755)
PY
}
if [[ $stage == "prerequisites" ]]; then
  exit 0
elif [[ $stage == "products" ]]; then
  if [[ $skip_setup == false ]]; then
    printf 'products\n' >>"$OMARCHY_TEST_ROOT/events"
  fi
  publish_commands
  # Upstream publishes its commands before it builds the products.
  (( ${OMARCHY_TEST_PRODUCTS_FAIL:-0} != 1 )) || exit 6
  exit 0
elif [[ $stage == "repository" ]]; then
  printf 'repository\n' >>"$OMARCHY_TEST_ROOT/stage-events"
  if [[ ! -d $runtime ]]; then
    git init -q "$runtime"
    git -C "$runtime" remote add origin "file://$OMARCHY_TEST_ROOT/seed"
  fi
  git -C "$runtime" fetch -q origin "+refs/heads/$branch:refs/remotes/origin/$branch"
  git -C "$runtime" merge-base --is-ancestor "$commit" "origin/$branch" 2>/dev/null || {
    echo "commit $commit is not on branch $branch" >&2
    exit 1
  }
  git -C "$runtime" branch -f "$branch" "origin/$branch"
  git -C "$runtime" checkout -q --detach "$commit"
  exit 0
elif [[ $stage == "venv" ]]; then
  setup_runtime_bin
  exit 0
elif [[ $stage == "python-deps" ]]; then
  if [[ -n ${PYTHONHOME:-} || -n ${PYTHONPATH:-} ]]; then
    echo "stale PYTHONHOME/PYTHONPATH leaked into python-deps" >&2
    exit 91
  fi
  exit 0
elif [[ $stage == "config" ]]; then
  exit 0
elif [[ -n $stage && $stage != "complete" ]]; then
  echo "unknown stage: $stage" >&2
  exit 1
fi
printf 'bootstrap\n' >>"$OMARCHY_TEST_ROOT/events"
if [[ $stage != "complete" ]]; then
  if [[ ! -d $runtime ]]; then
    git init -q "$runtime"
    git -C "$runtime" remote add origin "file://$OMARCHY_TEST_ROOT/seed"
  fi
  git -C "$runtime" fetch -q origin "+refs/heads/$branch:refs/remotes/origin/$branch"
  git -C "$runtime" merge-base --is-ancestor "$commit" "origin/$branch" 2>/dev/null || {
    echo "commit $commit is not on branch $branch" >&2
    exit 1
  }
  git -C "$runtime" checkout -q --detach "$commit"
  setup_runtime_bin
  publish_commands
fi
printf '{"commit":"%s"}\n' "$commit" >"$runtime/.hermes-bootstrap-complete"
MOCK
git -C "$test_tmp/seed" add .
git -C "$test_tmp/seed" -c user.name=Test -c user.email=test@example.invalid commit -qm current-installer
current_release=$(git -C "$test_tmp/seed" rev-parse HEAD)
# The package of a release ships that release's installer and names its commit.
use_package() {
  local pkg_branch="${2:-main}"
  release_commit=$1
  export OMARCHY_TEST_RELEASE_COMMIT="$release_commit"
  git -C "$test_tmp/seed" show "$release_commit:scripts/install.sh" >"$test_tmp/share/install.sh"
  printf '{"branch":"%s","commit":"%s"}\n' "$pkg_branch" "$release_commit" >"$test_tmp/package/resources/install-stamp.json"
}
own_command() {
  grep -qF -e "$runtime/$1/hermes" -e "$(realpath -- "$runtime")/$1/hermes" "$test_home/.local/bin/hermes"
}

use_package "$current_release"
new_home current-fresh
rm -f "$test_tmp/unshallow-attempted"
run_installer || fail "fresh setup succeeds with the current installer" "$(cat "$test_tmp/output")"
expected=$(printf '%s\n' --skip-setup --stage complete --branch main --commit "$release_commit" --dir "$runtime" --hermes-home "$hermes_home")
[[ $(cat "$test_tmp/install-args") == "$expected" ]] || fail "the current installer is not handed the flag it dropped" "$(cat "$test_tmp/install-args")"
[[ $(head -2 "$test_tmp/events") == $'package hermes-desktop\nbootstrap' ]] || fail "the package precedes the current runtime's bootstrap" "$(cat "$test_tmp/events")"
! grep -qx build-stamp "$test_tmp/events" || fail "no build stamp is written for a release whose receipt only a build can write" "$(cat "$test_tmp/events")"
[[ ! -e $hermes_home/desktop-build-stamp.json && ! -e $runtime/venv ]] || fail "the current runtime gains neither a build stamp nor a venv"
grep -qx theme-start "$test_tmp/events" || fail "current setup hands Hermes the theme" "$(cat "$test_tmp/events")"
[[ -f $native/resources/app.asar && $(tail -1 "$test_tmp/events") == launch ]] || fail "the seeded app opens beside the current runtime" "$(cat "$test_tmp/events")"
[[ $(cat "$runtime/runtime.txt") == after ]] || fail "the current runtime receives its patch"
[[ -z $(git -C "$runtime" symbolic-ref -q HEAD) && $(git -C "$runtime" rev-parse HEAD) == "$release_commit" ]] || fail "the checkout stays detached at the release" "$(git -C "$runtime" status -sb)"
[[ $(git -C "$runtime" rev-parse main) == "$(git -C "$runtime" rev-parse origin/main)" ]] || fail "local main stays at the clone tip without being rewritten"
[[ ! -e $test_tmp/unshallow-attempted ]] || fail "a full clone is not asked for its history again"
own_command .hermes/bin || fail "the command is the current runtime's own launcher" "$(cat "$test_home/.local/bin/hermes")"
run_cli --check || fail "--check follows the current runtime"
pass "fresh setup with the current installer leaves the pinned checkout as upstream made it and seeds the app"

# Omarchy keeps the Hermes home as it is spelled and the current installer
# resolves it, so through a linked home the launcher names a path Omarchy
# never used, and is the runtime's own all the same.
new_home current-linked-home
mkdir -p "$test_home/elsewhere"
ln -s "$test_home/elsewhere" "$hermes_home"
run_cli --now || fail "the current installer sets up through a linked home" "$(cat "$test_tmp/output")"
grep -qF "$test_home/elsewhere/hermes-agent/.hermes/bin/hermes" "$test_home/.local/bin/hermes" && ! grep -qF "$hermes_home/" "$test_home/.local/bin/hermes" ||
  fail "the launcher names the linked home resolved" "$(cat "$test_home/.local/bin/hermes")"
run_cli --check || fail "--check follows a launcher that names the linked home resolved"
: >"$test_tmp/events"
run_cli --now || fail "a finished install through a linked home is accepted" "$(cat "$test_tmp/output")"
[[ ! -s $test_tmp/events ]] || fail "a launcher that names the linked home resolved is written again" "$(cat "$test_tmp/events")"
pass "a launcher that names a linked home resolved is the runtime's own"

# A runtime kept elsewhere behind a link: the launcher names where the link
# leads, which is under no spelling of the Hermes home.
new_home current-linked-runtime
git clone -q "$test_tmp/seed" "$test_home/elsewhere"
git -C "$test_home/elsewhere" checkout -q --detach "$release_commit"
mkdir -p "$hermes_home"
ln -s "$test_home/elsewhere" "$runtime"
run_cli --now || fail "the current installer sets up a runtime behind a link" "$(cat "$test_tmp/output")"
grep -qF "$test_home/elsewhere/.hermes/bin/hermes" "$test_home/.local/bin/hermes" && ! grep -qF "$hermes_home/" "$test_home/.local/bin/hermes" ||
  fail "the launcher names the linked runtime resolved" "$(cat "$test_home/.local/bin/hermes")"
run_cli --check || fail "--check follows a launcher that names the linked runtime resolved"
pass "a launcher that names a linked runtime resolved is the runtime's own"

# shlex quotes a path with an apostrophe by closing the quotes around it, so
# the launcher never carries the Hermes home as it is spelled.
new_home current-apostrophe
hermes_home="$test_home/Hermes's/.hermes"
runtime="$hermes_home/hermes-agent"
run_cli --now || fail "the current installer sets up a home with an apostrophe in its path" "$(cat "$test_tmp/output")"
grep -qF "Hermes'\"'\"'s/.hermes/hermes-agent/.hermes/bin/hermes" "$test_home/.local/bin/hermes" || fail "the launcher quotes the apostrophe as shlex does" "$(cat "$test_home/.local/bin/hermes")"
run_cli --check || fail "--check follows a launcher that quotes an apostrophe in the home"
pass "a launcher that quotes an apostrophe in the Hermes home is the runtime's own"

# The current installer keeps a hermes it did not write, so Omarchy frees the
# name it saved aside and has the runtime publish its commands again.
new_home current-own-hermes
mkdir -p "$test_home/.local/bin"
cat >"$test_home/.local/bin/hermes" <<'SH'
#!/bin/bash
if [[ ${1:-} == "chat" && ${2:-} == "--help" ]]; then
  echo "[-q QUERY, --query QUERY] [--tui]"
else
  echo "hermes-agent 0.0.0-user"
fi
SH
chmod +x "$test_home/.local/bin/hermes"
own_hermes=$(cat "$test_home/.local/bin/hermes")
run_cli --now || fail "the current installer sets up over a Hermes from elsewhere" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == $'package hermes-desktop\nbootstrap\nproducts\ntheme-stop\ntheme-start' ]] ||
  fail "the runtime publishes its commands again once the saved name is free" "$(cat "$test_tmp/events")"
backups=("$test_home/.local/bin/".hermes-before-desktop.*)
(( ${#backups[@]} == 1 )) && [[ $(cat "${backups[0]}/hermes") == "$own_hermes" ]] || fail "the hermes the current installer kept is saved aside"
own_command .hermes/bin || fail "the command the current installer kept is replaced by the runtime's own" "$(cat "$test_home/.local/bin/hermes")"
run_cli --check || fail "--check follows the current runtime's command"
pass "a Hermes from elsewhere that the current installer keeps is saved aside and superseded"

# The wrapper the retired installer wrote is one more command the current
# installer keeps, and its saved copy is what proves the mise Hermes Omarchy's.
new_home current-handover
mkdir -p "$test_home/.local/bin"
printf '%s\n' "#!/bin/bash" "# Written by omarchy-install-hermes-cli." >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
: >"$test_tmp/mise-log"; rm -f "$test_tmp/mise-removed" "$test_tmp/mise-unrequested"
OMARCHY_TEST_MISE_BUILT=1 run_cli --now || fail "the current installer sets up over the retired wrapper" "$(cat "$test_tmp/output")"
own_command .hermes/bin || fail "the retired wrapper is replaced by the current runtime's own command" "$(cat "$test_home/.local/bin/hermes")"
grep -q 'mise uninstall --all' "$test_tmp/mise-log" && [[ -e $test_tmp/mise-removed && -e $test_tmp/mise-unrequested ]] ||
  fail "the environment the retired wrapper built is removed" "$(cat "$test_tmp/mise-log")"
[[ -z $(find "$test_home/.local/bin" -maxdepth 1 -name '.hermes-before-desktop.*' -print) ]] || fail "the saved wrapper and its directory go once the environment is gone"
OMARCHY_TEST_MISE_BUILT=1 run_cli --check || fail "--check follows the current runtime once the wrapper is retired"
pass "the retired wrapper is superseded under the current installer, and the mise Hermes goes with it"

# A Hermes set not to expose its commands leaves a fresh setup without one, and
# with nothing saved aside either: the run names the setting, not an update.
new_home current-unexposed
OMARCHY_TEST_EXPOSE_OFF=1 run_installer && fail "a fresh setup that ends without a command stops"
[[ $(cat "$test_tmp/events") == $'package hermes-desktop\nbootstrap\nproducts' ]] ||
  fail "the runtime is asked for its commands once more before the run stops" "$(cat "$test_tmp/events")"
grep -qxF 'Hermes did not write its commands; its cli.expose_on_path setting can turn that off.' "$test_tmp/output" ||
  fail "a fresh setup without a command names the setting, with no backup to point at" "$(cat "$test_tmp/output")"
! grep -q 'does not run the interactive seeded sessions' "$test_tmp/output" || fail "a fresh setup without a command is not told to update Hermes"
assert_stopped "a fresh setup without a command prevents launch and theme setup"
pass "a fresh setup whose Hermes is set not to expose its commands names that setting"

# The current installer has no path stage: a finished current runtime gets its
# command back from its own products stage, which only writes a free name.
new_home current-command-repair
run_cli --now || fail "current command-repair fixture sets up" "$(cat "$test_tmp/output")"
rm "$test_home/.local/bin/hermes"
run_cli --check && fail "--check calls a current runtime installed without its command"
: >"$test_tmp/events"
run_cli --now || fail "a current runtime's missing command is restored" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == products ]] || fail "a current runtime's command is restored without bootstrapping again" "$(cat "$test_tmp/events")"
own_command .hermes/bin || fail "the current runtime's own command is back"
run_cli --check || fail "--check follows the current runtime's restored command"
printf '%s\n' "#!/bin/bash" "exec /usr/local/bin/somebody-elses-hermes \"\$@\"" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
: >"$test_tmp/events"
run_cli --now || fail "a foreign command beside a current runtime is replaced" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == products ]] || fail "a foreign command beside a current runtime is replaced without bootstrapping again" "$(cat "$test_tmp/events")"
grep -lF somebody-elses-hermes "$test_home/.local/bin/".hermes-before-desktop.*/hermes >/dev/null 2>&1 || fail "the foreign command beside a current runtime is saved aside"
own_command .hermes/bin || fail "the current runtime's own command replaces the foreign one" "$(cat "$test_home/.local/bin/hermes")"
run_cli --check || fail "--check follows the current runtime's own command"
pass "a finished current runtime gets its own command back from its products stage"

# The names are freed before the products stage is asked for them, and that
# stage can fail, or succeed having written nothing when Hermes is set not to
# expose its commands. The run says which, and where what held the names went.
foreign_hermes="#!/bin/bash
exec /usr/local/bin/another-hermes \"\$@\""
unfinished="Hermes' installer did not finish."
unexposed='Hermes did not write its commands; its cli.expose_on_path setting can turn that off.'
for switch in OMARCHY_TEST_PRODUCTS_FAIL OMARCHY_TEST_EXPOSE_OFF; do
  if [[ $switch == OMARCHY_TEST_PRODUCTS_FAIL ]]; then said=$unfinished other=$unexposed; else said=$unexposed other=$unfinished; fi
  printf '%s\n' "$foreign_hermes" >"$test_home/.local/bin/hermes"
  : >"$test_tmp/events"
  export "$switch=1"
  run_cli --now && fail "a products stage that leaves the commands unsettled stops the run ($switch)"
  unset "$switch"
  [[ $(cat "$test_tmp/events") == products ]] || fail "the products stage is asked for the commands ($switch)" "$(cat "$test_tmp/events")"
  saved=$(grep -F -- "$said The commands that were there are saved in " "$test_tmp/output" || true)
  saved=${saved#"$said The commands that were there are saved in "}
  saved=${saved%.}
  [[ -n $saved && -d $saved ]] || fail "the run says what the products stage did and where the previous commands were saved ($switch)" "$(cat "$test_tmp/output")"
  ! grep -qF -- "$other" "$test_tmp/output" || fail "a failed stage and an unexposed command are told apart ($switch)" "$(cat "$test_tmp/output")"
  [[ $(cat "$saved/hermes") == "$foreign_hermes" ]] || fail "the foreign command is intact where the run says it is ($switch)"
  [[ $(cat "$test_home/.local/bin/hermes") == "$foreign_hermes" ]] || fail "the live foreign command is restored when publication does not finish ($switch)"
  assert_stopped "a products stage that leaves the commands unsettled prevents theme setup ($switch)"
done
pass "a products stage that fails, or succeeds without writing the commands, restores the previous commands and says where they are saved"

# A checkout that has lost its installer still gets its command back, from the
# copy the package ships.
rm -f "$runtime/scripts/install.sh" "$test_home/.local/bin/hermes"
: >"$test_tmp/events"
run_cli --now || fail "a runtime without its installer gets its command back" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == products ]] || fail "the packaged installer writes the commands of a runtime without its own" "$(cat "$test_tmp/events")"
own_command .hermes/bin || fail "the command of a runtime without its installer is its own" "$(cat "$test_home/.local/bin/hermes")"
run_cli --check || fail "--check follows a runtime restored by the packaged installer"
pass "a runtime whose checkout lost its installer gets its command back from the packaged one"

# The dependency lock moved to pnpm with the current release, and an edited one
# means the packaged app is no longer the build of those sources.
new_home current-dirty-lock
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
printf 'local dependency\n' >>"$runtime/pnpm-lock.yaml"
: >"$test_tmp/events"
run_installer && fail "an edited pnpm lock cannot be certified as the packaged build"
[[ ! -e $native ]] || fail "an edited pnpm lock receives no packaged app"
grep -q 'hermes desktop --build-only' "$test_tmp/output" || fail "an edited pnpm lock has build guidance" "$(cat "$test_tmp/output")"
assert_stopped "an edited pnpm lock prevents launch and theme setup"
pass "a current runtime with an edited pnpm lock is preserved without seeding"

# Other current build inputs (pnpm-workspace.yaml, pm/lock.json) also block
# seeding when edited, while a clean standalone current runtime is adopted and
# seeded without bootstrapping again.
for build_input in pnpm-workspace.yaml pm/lock.json; do
  new_home "current-dirty-${build_input//\//-}"
  HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
  printf '# edited\n' >>"$runtime/$build_input"
  : >"$test_tmp/events"
  run_installer && fail "an edited $build_input cannot be certified as the packaged build"
  [[ ! -e $native ]] || fail "an edited $build_input receives no packaged app"
done
new_home current-standalone-adopt
touch "$test_tmp/package-installed"
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
: >"$test_tmp/events"
run_cli --now || fail "a clean standalone current runtime is adopted and seeded" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == $'theme-stop\ntheme-start' ]] || fail "adopting a clean standalone runtime does not re-bootstrap" "$(cat "$test_tmp/events")"
[[ -f $native/resources/app.asar ]] || fail "adopting a clean standalone runtime seeds the packaged app"
run_cli --check || fail "--check passes after adopting a standalone current runtime"
pass "a clean standalone current runtime is adopted and seeded, while edited workspace or pm locks refuse seeding"

# A wrapper that merely mentions HERMES_HOME in a comment, mentions the CLI in
# an inline comment, or execs a sibling binary like hermes-dev is not ours.
for spoof in \
  "$(printf '#!/bin/bash\n# Reads %s/config.yaml\nexec /usr/local/bin/unrelated-hermes "$@"' "$hermes_home")" \
  "$(printf '#!/bin/bash\nexec /usr/local/bin/unrelated-hermes "$@" # %s/.hermes/bin/hermes' "$runtime")" \
  "$(printf '#!/bin/bash\nexec %s/.hermes/bin/hermes-dev "$@"' "$runtime")"; do
  printf '%s\n' "$spoof" >"$test_home/.local/bin/hermes"
  chmod +x "$test_home/.local/bin/hermes"
  run_cli --check && fail "a spoofed wrapper must not pass --check" "$spoof"
done
: >"$test_tmp/events"
run_cli --now || fail "a spoofed wrapper is superseded" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == products ]] || fail "superseding a spoofed wrapper runs products" "$(cat "$test_tmp/events")"
own_command .hermes/bin || fail "the spoofed wrapper is replaced by the runtime's own" "$(cat "$test_home/.local/bin/hermes")"
pass "wrappers that mention HERMES_HOME or a sibling binary are not mistaken for the runtime's own"

# A stale legacy venv launcher beside a current runtime must not satisfy --check
# or bypass command repair, even when the legacy entrypoint actually answers
# --version and chat --help.
mkdir -p "$runtime/venv/bin"
cp -a "$runtime/.hermes/bin/hermes" "$runtime/venv/bin/hermes"
ln -sf /usr/bin/python3 "$runtime/venv/bin/python"
cat >"$runtime/hermes" <<'PY'
import sys
if "--version" in sys.argv:
    print("hermes-agent 2026.9.7")
elif "chat" in sys.argv and "--help" in sys.argv:
    print("usage: hermes chat [--tui] [-q QUERY | --query QUERY]")
PY
printf '#!/usr/bin/env bash\nexec "%s/venv/bin/python" "%s/hermes" "$@"\n' "$runtime" "$runtime" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
"$test_home/.local/bin/hermes" --version >/dev/null || fail "stale legacy launcher fixture answers --version"
run_cli --check && fail "a stale legacy launcher beside a current runtime must not pass --check"
: >"$test_tmp/events"
run_cli --now || fail "a stale legacy launcher beside a current runtime is upgraded via products" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == products ]] || fail "upgrading a stale legacy launcher runs products" "$(cat "$test_tmp/events")"
own_command .hermes/bin || fail "the stale legacy launcher is replaced by the current runtime's own" "$(cat "$test_home/.local/bin/hermes")"
rm -rf "$runtime/venv" "$runtime/hermes"
pass "a stale legacy venv launcher beside a current runtime is replaced rather than accepted"

# Interrupting products with SIGTERM kills descendant processes too and restores
# the pre-existing launcher instead of leaving ~/.local/bin/hermes deleted, and
# rollback never clobbers a foreign launcher that arrived while products ran.
printf '%s\n' "$foreign_hermes" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
cat >"$runtime/scripts/install.sh" <<'SLOW'
#!/bin/bash
bash -c 'echo $$ >"$OMARCHY_TEST_ROOT/descendant-pid"; touch "$OMARCHY_TEST_ROOT/products-started"; sleep 30' &
wait
SLOW
chmod +x "$runtime/scripts/install.sh"
rm -f "$test_tmp/products-started" "$test_tmp/descendant-pid"
HOME="$test_home" HERMES_HOME="$hermes_home" PATH="$test_tmp/bin:$test_home/.local/bin:$PATH" \
  OMARCHY_TEST_ROOT="$test_tmp" OMARCHY_TEST_RELEASE_COMMIT="$release_commit" \
  bash "$test_tmp/bin/omarchy-install-hermes-cli" --now >"$test_tmp/sigterm-output" 2>&1 &
sig_pid=$!
for (( i = 0; i < 100; i++ )); do
  [[ -e $test_tmp/products-started ]] && break
  sleep 0.05
done
[[ -e $test_tmp/products-started ]] || fail "slow products hook started before SIGTERM"
descendant_pid=$(cat "$test_tmp/descendant-pid")
kill -TERM "$sig_pid"
wait "$sig_pid" && fail "SIGTERM must stop omarchy-install-hermes-cli"
! pid_running "$descendant_pid" || fail "SIGTERM rollback stops products descendant processes too"
[[ $(cat "$test_home/.local/bin/hermes") == "$foreign_hermes" ]] || fail "SIGTERM mid-products restores the previous launcher"
[[ -z $(find "$test_home/.local/bin" -maxdepth 1 -type d -name '.hermes-publish.*' -print) ]] || fail "SIGTERM rollback cleans up its staging dir"

# A non-zero exit from products while a background descendant is still alive
# must also kill that process group before rolling back, and a concurrent
# invocation (both command repair and fresh bootstrap) is refused while the
# install lock is held.
cat >"$runtime/scripts/install.sh" <<'ORPHAN'
#!/bin/bash
bash -c 'echo $$ >"$OMARCHY_TEST_ROOT/orphan-pid"; sleep 30' &
for (( i = 0; i < 100; i++ )); do
  [[ -s $OMARCHY_TEST_ROOT/orphan-pid ]] && break
  sleep 0.02
done
exit 6
ORPHAN
chmod +x "$runtime/scripts/install.sh"
rm -f "$test_tmp/orphan-pid"
run_cli --now && fail "failed products with surviving descendant stops"
orphan_pid=$(cat "$test_tmp/orphan-pid")
! pid_running "$orphan_pid" || fail "failed-wait rollback stops surviving products descendants"
[[ $(cat "$test_home/.local/bin/hermes") == "$foreign_hermes" ]] || fail "failed-wait rollback restores the previous launcher"

# If rollback cannot move a staged launcher back into ~/.local/bin after swap
# fails validation, keep the staging directory and report it rather than
# deleting the remaining copy.
cat >"$runtime/scripts/install.sh" <<RESTORE_FAIL
#!/bin/bash
for cmd in hermes hermes-agent hermes-acp; do
  printf '#!/bin/sh\nexec "%s/.hermes/bin/%s" "\$@"\n' "$runtime" "\$cmd" >"\$HOME/.local/bin/\$cmd"
  chmod +x "\$HOME/.local/bin/\$cmd"
done
chmod -x "$runtime/.hermes/bin/hermes"
exit 0
RESTORE_FAIL
chmod +x "$runtime/scripts/install.sh"
OMARCHY_TEST_RESTORE_FAIL=1 run_cli --now && { chmod +x "$runtime/.hermes/bin/hermes"; fail "failed post-swap validation with failed rollback restore stops"; }
chmod +x "$runtime/.hermes/bin/hermes"
grep -q 'remaining copies were kept in' "$test_tmp/output" || fail "failed rollback restore reports the preserved staging directory" "$(cat "$test_tmp/output")"
kept_stage=$(find "$test_home/.local/bin" -maxdepth 1 -type d -name '.hermes-publish.*' -print | head -n 1)
[[ -n $kept_stage && $(cat "$kept_stage/hermes") == "$foreign_hermes" ]] || fail "failed rollback restore preserves the staged launcher copy" "$(cat "$test_tmp/output")"
mv "$kept_stage/hermes" "$test_home/.local/bin/hermes"
rm -rf -- "$kept_stage"

exec {lock_hold_fd}>"$test_home/.local/bin/.hermes-install.lock"
flock -x "$lock_hold_fd"
run_cli --now && fail "a second command-repair run stops while the install lock is held"
grep -q 'already running' "$test_tmp/output" || fail "lock contention reports the concurrent setup" "$(cat "$test_tmp/output")"
exec {lock_hold_fd}>&-

new_home current-fresh-lock
mkdir -p "$test_home/.local/bin"
exec {lock_hold_fd}>"$test_home/.local/bin/.hermes-install.lock"
flock -x "$lock_hold_fd"
run_cli --now && fail "a concurrent fresh install stops while the install lock is held"
grep -q 'already running' "$test_tmp/output" || fail "fresh-install lock contention reports the concurrent setup" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -s $test_tmp/events ]] || fail "fresh-install lock contention touches neither runtime nor package"
exec {lock_hold_fd}>&-

# Even when the launchers already look ready, both --check and --now refuse to
# report ready while another setup still holds the install lock, and --check
# holds its shared lock across the probe so a writer cannot enter mid-check.
run_cli --now || fail "lock-during-ready fixture sets up" "$(cat "$test_tmp/output")"
run_cli --check || fail "lock-during-ready fixture passes --check once idle"
exec {lock_hold_fd}>"$test_home/.local/bin/.hermes-install.lock"
flock -x "$lock_hold_fd"
run_cli --check && fail "--check must not report ready while the install lock is held"
run_cli --now && fail "--now must not take the installed fast path while the install lock is held"
grep -q 'already running' "$test_tmp/output" || fail "fast-path lock contention reports the concurrent setup" "$(cat "$test_tmp/output")"
run_cli --retire-mise && fail "--retire-mise must stop while the install lock is held"
grep -q 'already running' "$test_tmp/output" || fail "--retire-mise lock contention reports the concurrent setup" "$(cat "$test_tmp/output")"
run_remove && fail "omarchy-remove-ai-hermes must stop while the install lock is held"
grep -q 'already running' "$test_tmp/output" || fail "removal lock contention reports the concurrent setup" "$(cat "$test_tmp/output")"
exec {lock_hold_fd}>&-

cp "$runtime/.hermes/bin/hermes" "$test_tmp/saved-cli"
cat >"$runtime/.hermes/bin/hermes" <<'SLOWCHK'
#!/bin/bash
if [[ ${1:-} == "--version" ]]; then
  touch "$OMARCHY_TEST_ROOT/check-probe-active"
  for (( i = 0; i < 100; i++ )); do
    [[ -e $OMARCHY_TEST_ROOT/release-check-probe ]] && break
    sleep 0.02
  done
  echo "hermes-agent 0.0.0-test"
elif [[ ${1:-} == "chat" && ${2:-} == "--help" ]]; then
  echo "[-q QUERY, --query QUERY] [--tui]"
fi
SLOWCHK
chmod +x "$runtime/.hermes/bin/hermes"
rm -f "$test_tmp/check-probe-active" "$test_tmp/release-check-probe"
HOME="$test_home" HERMES_HOME="$hermes_home" PATH="$test_tmp/bin:$test_home/.local/bin:$PATH" \
  OMARCHY_TEST_ROOT="$test_tmp" bash "$test_tmp/bin/omarchy-install-hermes-cli" --check >"$test_tmp/check-mid-output" 2>&1 &
check_pid=$!
for (( i = 0; i < 100; i++ )); do
  [[ -e $test_tmp/check-probe-active ]] && break
  sleep 0.02
done
[[ -e $test_tmp/check-probe-active ]] || { touch "$test_tmp/release-check-probe"; wait "$check_pid" || true; fail "slow --check probe did not start"; }
run_cli --now && { touch "$test_tmp/release-check-probe"; wait "$check_pid" || true; fail "--now must not acquire the exclusive lock mid---check"; }
touch "$test_tmp/release-check-probe"
wait "$check_pid" || fail "slow --check completes once released"

# Even when .hermes-install.lock does not yet exist (e.g. an install predating
# locking), --check creates/opens it append-only and holds the shared lock
# before starting its probe so --now and removal cannot race the first --check.
cat >"$runtime/.hermes/bin/hermes" <<'SLOWCHAT'
#!/bin/bash
if [[ ${1:-} == "--version" ]]; then
  echo "hermes-agent 0.0.0-test"
elif [[ ${1:-} == "chat" && ${2:-} == "--help" ]]; then
  touch "$OMARCHY_TEST_ROOT/check-probe-active"
  for (( i = 0; i < 100; i++ )); do
    [[ -e $OMARCHY_TEST_ROOT/release-check-probe ]] && break
    sleep 0.02
  done
  echo "[-q QUERY, --query QUERY] [--tui]"
fi
SLOWCHAT
chmod +x "$runtime/.hermes/bin/hermes"
rm -f "$test_home/.local/bin/.hermes-install.lock" "$test_tmp/check-probe-active" "$test_tmp/release-check-probe"
HOME="$test_home" HERMES_HOME="$hermes_home" PATH="$test_tmp/bin:$test_home/.local/bin:$PATH" \
  OMARCHY_TEST_ROOT="$test_tmp" bash "$test_tmp/bin/omarchy-install-hermes-cli" --check >"$test_tmp/check-stale-output" 2>&1 &
check_pid=$!
for (( i = 0; i < 100; i++ )); do
  [[ -e $test_tmp/check-probe-active ]] && break
  sleep 0.02
done
[[ -e $test_tmp/check-probe-active ]] || { touch "$test_tmp/release-check-probe"; wait "$check_pid" || true; fail "first --check probe did not start"; }
run_cli --now && { touch "$test_tmp/release-check-probe"; wait "$check_pid" || true; fail "--now must not acquire exclusive lock during first --check"; }
run_remove && { touch "$test_tmp/release-check-probe"; wait "$check_pid" || true; fail "removal must not acquire exclusive lock during first --check"; }
touch "$test_tmp/release-check-probe"
wait "$check_pid" || { mv "$test_tmp/saved-cli" "$runtime/.hermes/bin/hermes"; fail "first --check succeeds once released"; }
mv "$test_tmp/saved-cli" "$runtime/.hermes/bin/hermes"

# Verify removal cleans up launchers for linked runtimes, apostrophe homes, and
# 0.23 installs/tools directories, stops running store-interpreter Hermes
# processes and an open Desktop app in an owned linked runtime, and preserves
# both comment-only foreign wrappers and custom user-maintained wrappers that
# set HERMES_HOME before exec.
new_home remove-linked-runtime
git clone -q "$test_tmp/seed" "$test_home/elsewhere"
git -C "$test_home/elsewhere" checkout -q --detach "$release_commit"
own_install_id=$(printf '%s' "$(realpath -- "$test_home/elsewhere")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/venv" "$hermes_home/tools/python/abc/bin" "$test_home/.config/Hermes"
ln -s "$test_home/elsewhere" "$runtime"
ln -s "$(command -v python3)" "$hermes_home/tools/python/abc/bin/python3"
# Simulate an Omarchy-owned checkout that was later moved to another path and symlinked back.
: >"$test_home/elsewhere/.git/omarchy-desktop-managed"
run_cli --now || fail "remove-linked-runtime fixture sets up" "$(cat "$test_tmp/output")"
printf '%s\n' "#!/bin/bash" "# Former checkout: $test_home/elsewhere/.hermes/bin/hermes-acp" "exec /usr/local/bin/foreign-acp \"\$@\"" >"$test_home/.local/bin/hermes-acp"
chmod +x "$test_home/.local/bin/hermes-acp"
printf '%s\n' "#!/bin/bash" "export HERMES_HOME=$test_home/custom-hermes" "exec $test_home/elsewhere/.hermes/bin/hermes-agent \"\$@\"" >"$test_home/.local/bin/hermes-agent"
chmod +x "$test_home/.local/bin/hermes-agent"
# Simulate a live Hermes 0.23 venv-symlinked store-interpreter `-m hermes_cli.gateway`
# process loading hermes_cli from inside this checkout's venv and holding
# ~/.hermes/state.db open, plus an open Desktop binary inside the owned linked
# checkout holding ~/.config/Hermes/Preferences.
mkdir -p "$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/hermes_cli" "$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/pkg.dist-info" "$hermes_home/installs/$own_install_id/venv/bin"
ln -sf "$hermes_home/tools/python/abc/bin/python3" "$hermes_home/installs/$own_install_id/venv/bin/python"
printf '' >"$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/hermes_cli/__init__.py"
printf 'import os, sys, time\nf = open(sys.argv[1], "w")\nopen(sys.argv[2], "w").write(str(os.getpid()))\ntime.sleep(120)\n' >"$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/hermes_cli/gateway.py"
python3 - "$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
rows = []
for rel in ('hermes_cli/__init__.py', 'hermes_cli/gateway.py'):
    data = (sp / rel).read_bytes()
    digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
    rows.append(f'{rel},sha256={digest},{len(data)}\n')
(sp / 'pkg.dist-info/RECORD').write_text(''.join(rows))
PY
snapshot_test_venv_records "$runtime" "$hermes_home"
rm -f "$test_tmp/store-py-pid" "$test_tmp/linked-app-pid"
PYTHONPATH="$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages" "$hermes_home/installs/$own_install_id/venv/bin/python" -P -m hermes_cli.gateway "$hermes_home/state.db" "$test_tmp/store-py-pid" &
store_py_job=$!
(exec "$test_home/elsewhere/apps/desktop/release/linux-unpacked/Hermes" --sleep 120 >"$test_home/.config/Hermes/Preferences") &
linked_app_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/store-py-pid ]] && break
  sleep 0.02
done
store_py_pid=$(cat "$test_tmp/store-py-pid")
run_remove || { kill -KILL "$store_py_pid" "$linked_app_job" 2>/dev/null || true; wait "$store_py_job" "$linked_app_job" 2>/dev/null || true; fail "omarchy-remove-ai-hermes unlinks linked checkout while preserving external runtime and its install slot" "$(cat "$test_tmp/output")"; }
pid_running "$store_py_pid" || { kill -KILL "$linked_app_job" 2>/dev/null || true; wait "$store_py_job" "$linked_app_job" 2>/dev/null || true; fail "unlinking a symlinked checkout must preserve live processes using its preserved external installs/<id> slot"; }
pid_running "$linked_app_job" || { kill -TERM "$store_py_pid" 2>/dev/null || true; wait "$store_py_job" "$linked_app_job" 2>/dev/null || true; fail "removal preserves Desktop app running directly out of a preserved symlink target"; }
kill -TERM "$store_py_pid" "$linked_app_job" 2>/dev/null || true
wait "$store_py_job" "$linked_app_job" 2>/dev/null || true
[[ ! -e $runtime && ! -L $runtime ]] || fail "removal unlinks the linked runtime"
[[ -d $hermes_home/installs/$own_install_id && -d $hermes_home/tools ]] || fail "unlinking a linked runtime preserves its 0.23 installs/<id> slot and shared tools"
[[ -d $test_home/elsewhere ]] || fail "removal does not delete the external target directory of a linked runtime"
[[ -f $test_home/.local/bin/hermes ]] && grep -qF "$test_home/elsewhere/.hermes/bin/hermes" "$test_home/.local/bin/hermes" ||
  fail "removal preserves upstream launcher pointing directly at a preserved external linked runtime target"
grep -qF foreign-acp "$test_home/.local/bin/hermes-acp" || fail "removal keeps a foreign launcher that only mentions the linked runtime in a comment"
grep -qF custom-hermes "$test_home/.local/bin/hermes-agent" || fail "removal keeps a user-maintained wrapper that sets HERMES_HOME before exec"

new_home "remove-apostrophe's-home"
run_cli --now || fail "remove-apostrophe fixture sets up" "$(cat "$test_tmp/output")"
# On a real (non-symlinked) checkout, removal stops a live 0.23 store-interpreter
# running from installs/<id> and cleans up installs/<id> while leaving shared tools.
real_install_id=$(printf '%s' "$(realpath -m -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$real_install_id/venv/bin" \
  "$hermes_home/installs/$real_install_id/venv/lib/python3.12/site-packages/hermes_cli" \
  "$hermes_home/installs/$real_install_id/venv/lib/python3.12/site-packages/pkg.dist-info"
printf 'home = /usr/bin\n' >"$hermes_home/installs/$real_install_id/venv/pyvenv.cfg"
ln -sf "$(command -v python3)" "$hermes_home/installs/$real_install_id/venv/bin/python"
printf '' >"$hermes_home/installs/$real_install_id/venv/lib/python3.12/site-packages/hermes_cli/__init__.py"
cat >"$hermes_home/installs/$real_install_id/venv/lib/python3.12/site-packages/hermes_cli/gateway.py" <<'PY'
import os, sys, time
f = open(sys.argv[1], 'w')
open(sys.argv[2], 'w').write(str(os.getpid()))
time.sleep(60)
PY
python3 - "$hermes_home/installs/$real_install_id/venv/lib/python3.12/site-packages" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
rows = []
for rel in ('hermes_cli/__init__.py', 'hermes_cli/gateway.py'):
    data = (sp / rel).read_bytes()
    digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
    rows.append(f'{rel},sha256={digest},{len(data)}\n')
(sp / 'pkg.dist-info/RECORD').write_text(''.join(rows))
PY
snapshot_test_venv_records "$runtime" "$hermes_home"
rm -f "$test_tmp/real-store-py-pid"
PYTHONPATH="$hermes_home/installs/$real_install_id/venv/lib/python3.12/site-packages" "$hermes_home/installs/$real_install_id/venv/bin/python" -P -m hermes_cli.gateway "$hermes_home/state.db" "$test_tmp/real-store-py-pid" &
real_store_py_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/real-store-py-pid ]] && break
  sleep 0.02
done
real_store_py_pid=$(cat "$test_tmp/real-store-py-pid")
# A symlinked ~/.hermes/tools pointing at a shared directory must not cause
# removal to kill unrelated jobs running from either the shared directory or
# through the ~/.hermes/tools symlink itself.
mkdir -p "$test_home/shared-tools/bin"
ln -s "$(command -v python3)" "$test_home/shared-tools/bin/python3"
ln -s "$test_home/shared-tools" "$hermes_home/tools"
rm -f "$test_tmp/shared-job-pid" "$test_tmp/symlink-job-pid"
"$test_home/shared-tools/bin/python3" -c 'import os, sys, time; open(sys.argv[1], "w").write(str(os.getpid())); time.sleep(30)' "$test_tmp/shared-job-pid" &
shared_job=$!
"$hermes_home/tools/bin/python3" -c 'import os, sys, time; open(sys.argv[1], "w").write(str(os.getpid())); time.sleep(30)' "$test_tmp/symlink-job-pid" &
symlink_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/shared-job-pid && -s $test_tmp/symlink-job-pid ]] && break
  sleep 0.02
done
shared_job_pid=$(cat "$test_tmp/shared-job-pid")
symlink_job_pid=$(cat "$test_tmp/symlink-job-pid")
run_remove || { kill -KILL "$real_store_py_pid" "$shared_job_pid" "$symlink_job_pid" 2>/dev/null || true; wait "$real_store_py_job" "$shared_job" "$symlink_job" 2>/dev/null || true; fail "omarchy-remove-ai-hermes succeeds under an apostrophe home" "$(cat "$test_tmp/output")"; }
! pid_running "$real_store_py_pid" || { kill -KILL "$real_store_py_pid" "$shared_job_pid" "$symlink_job_pid" 2>/dev/null || true; wait "$real_store_py_job" "$shared_job" "$symlink_job" 2>/dev/null || true; fail "removal stops live 0.23 store-interpreter Hermes process for a real checkout"; }
pid_running "$shared_job_pid" || { kill -TERM "$symlink_job_pid" 2>/dev/null || true; wait "$real_store_py_job" "$shared_job" "$symlink_job" 2>/dev/null || true; fail "removal must not kill an unrelated job using a symlinked shared tools directory"; }
pid_running "$symlink_job_pid" || { kill -TERM "$shared_job_pid" 2>/dev/null || true; wait "$real_store_py_job" "$shared_job" "$symlink_job" 2>/dev/null || true; fail "removal must not kill an unrelated job launched through a symlinked tools path"; }
kill -TERM "$shared_job_pid" "$symlink_job_pid" 2>/dev/null || true
wait "$real_store_py_job" "$shared_job" "$symlink_job" 2>/dev/null || true
[[ ! -e $hermes_home/installs && -L $hermes_home/tools && -d $test_home/shared-tools ]] || fail "removal cleans up 0.23 installs/<id> for a real checkout while preserving symlinked tools and its shared directory"
[[ ! -e $test_home/.local/bin/hermes && ! -e $test_home/.local/bin/hermes-agent && ! -e $test_home/.local/bin/hermes-acp ]] || fail "removal deletes shlex-quoted launchers under an apostrophe home"

# A nested symlink inside ~/.hermes/tools pointing at a shared directory must
# not cause removal to signal unrelated jobs running a script through that
# symlink or a standalone `-m hermes_cli.main` launched through it outside ~/.hermes.
new_home remove-nested-symlink-and-standalone
run_cli --now || fail "remove-nested-symlink fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/shared-py/bin" "$test_home/shared-py/jobs" "$hermes_home/tools" "$test_home/standalone-pkg/hermes_cli"
ln -s "$(command -v python3)" "$test_home/shared-py/bin/python3"
ln -s "$test_home/shared-py" "$hermes_home/tools/python"
printf 'import os, sys, time\nopen(sys.argv[1], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/shared-py/jobs/backup.py"
printf 'import os, sys, time\nopen(sys.argv[1], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/standalone-pkg/hermes_cli/main.py"
rm -f "$test_tmp/nested-script-pid" "$test_tmp/nested-mod-pid"
python3 "$hermes_home/tools/python/jobs/backup.py" "$test_tmp/nested-script-pid" &
nested_script_job=$!
(cd "$test_home/standalone-pkg" && exec "$hermes_home/tools/python/bin/python3" -B -u -m hermes_cli.main "$test_tmp/nested-mod-pid") &
nested_mod_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/nested-script-pid && -s $test_tmp/nested-mod-pid ]] && break
  sleep 0.02
done
nested_script_pid=$(cat "$test_tmp/nested-script-pid")
nested_mod_pid=$(cat "$test_tmp/nested-mod-pid")
run_remove || { kill -KILL "$nested_script_pid" "$nested_mod_pid" 2>/dev/null || true; wait "$nested_script_job" "$nested_mod_job" 2>/dev/null || true; fail "omarchy-remove-ai-hermes succeeds beside nested symlink jobs" "$(cat "$test_tmp/output")"; }
pid_running "$nested_script_pid" || { kill -TERM "$nested_mod_pid" 2>/dev/null || true; wait "$nested_script_job" "$nested_mod_job" 2>/dev/null || true; fail "removal must not kill an unrelated script launched through a nested tools/python symlink"; }
pid_running "$nested_mod_pid" || { kill -TERM "$nested_script_pid" 2>/dev/null || true; wait "$nested_script_job" "$nested_mod_job" 2>/dev/null || true; fail "removal must not kill a standalone -m hermes_cli.main launched through a nested tools/python symlink"; }
kill -TERM "$nested_script_pid" "$nested_mod_pid" 2>/dev/null || true
wait "$nested_script_job" "$nested_mod_job" 2>/dev/null || true

# An external backup script launched through a nested tools/python symlink that
# holds ~/.hermes/state.db open must be refused as a stranger rather than killed.
new_home remove-nested-symlink-open-db
run_cli --now || fail "remove-nested-symlink-open-db fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/shared-py/bin" "$hermes_home/tools"
ln -s "$(command -v python3)" "$test_home/shared-py/bin/python3"
ln -s "$test_home/shared-py" "$hermes_home/tools/python"
printf 'import os, sys, time\nf = open(sys.argv[1], "w")\nopen(sys.argv[2], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/backup.py"
rm -f "$test_tmp/backup-pid"
"$hermes_home/tools/python/bin/python3" "$test_home/backup.py" "$hermes_home/state.db" "$test_tmp/backup-pid" &
backup_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/backup-pid ]] && break
  sleep 0.02
done
backup_pid=$(cat "$test_tmp/backup-pid")
run_remove && { kill -TERM "$backup_pid" 2>/dev/null || true; wait "$backup_job" 2>/dev/null || true; fail "removal must refuse when an external script via nested symlink holds state.db open"; }
pid_running "$backup_pid" || { wait "$backup_job" 2>/dev/null || true; fail "removal must refuse without killing an external backup script via nested symlink"; }
grep -q 'Something other than Hermes' "$test_tmp/output" || fail "stranger refusal reports the external backup script" "$(cat "$test_tmp/output")"
kill -TERM "$backup_pid" 2>/dev/null || true
wait "$backup_job" 2>/dev/null || true

# An independent upstream 0.23+ install (even with --include-desktop and a live
# gateway holding state.db) lacks Omarchy's marker; removing hermes-desktop must
# leave the live gateway running and preserve its runtime, installs/tools,
# launchers, and gateway unit.
new_home remove-standalone-023-cli
touch "$test_tmp/package-installed"
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
mkdir -p "$hermes_home/installs/abc" "$hermes_home/tools/python/bin" "$runtime/apps/desktop/release/linux-unpacked" "$test_home/.config/systemd/user"
printf '#!/bin/bash\nexit 0\n' >"$runtime/apps/desktop/release/linux-unpacked/Hermes"
chmod +x "$runtime/apps/desktop/release/linux-unpacked/Hermes"
ln -s "$(command -v python3)" "$hermes_home/tools/python/bin/python3"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$(realpath -- "$runtime")" >"$test_home/.config/systemd/user/hermes-gateway-ext.service"
rm -f "$test_tmp/standalone-gw-pid"
"$hermes_home/tools/python/bin/python3" -I -c 'import os, sys, time; f = open(sys.argv[1], "w"); open(sys.argv[2], "w").write(str(os.getpid())); time.sleep(30)' "$hermes_home/state.db" "$test_tmp/standalone-gw-pid" &
standalone_gw_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/standalone-gw-pid ]] && break
  sleep 0.02
done
standalone_gw_pid=$(cat "$test_tmp/standalone-gw-pid")
run_remove || { kill -KILL "$standalone_gw_pid" 2>/dev/null || true; wait "$standalone_gw_job" 2>/dev/null || true; fail "omarchy-remove-ai-hermes succeeds beside a live independent 0.23 install" "$(cat "$test_tmp/output")"; }
pid_running "$standalone_gw_pid" || { wait "$standalone_gw_job" 2>/dev/null || true; fail "removal must not terminate a live standalone Hermes gateway"; }
kill -TERM "$standalone_gw_pid" 2>/dev/null || true
wait "$standalone_gw_job" 2>/dev/null || true
[[ -f $runtime/.hermes/bin/hermes && -d $hermes_home/installs && -d $hermes_home/tools && -f $test_home/.local/bin/hermes && -f $test_home/.config/systemd/user/hermes-gateway-ext.service ]] ||
  fail "removal preserves an independent 0.23 install (including --include-desktop) and its gateway unit"

# Replacing an Omarchy-managed checkout with a fresh independent upstream clone
# must not inherit stale ownership from ~/.hermes.
new_home remove-replaced-checkout
run_cli --now || fail "remove-replaced-checkout fixture sets up" "$(cat "$test_tmp/output")"
mv "$runtime" "$hermes_home/hermes-agent.broken"
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
run_remove || fail "omarchy-remove-ai-hermes succeeds beside a replacement upstream checkout" "$(cat "$test_tmp/output")"
[[ -f $runtime/.hermes/bin/hermes && -f $test_home/.local/bin/hermes ]] ||
  fail "removal does not inherit stale ownership onto a replacement upstream checkout"

# An exported GIT_DIR pointing at another repo must not redirect the ownership
# marker during setup or removal, and a checkout replaced while omarchy-pkg-drop
# is running (e.g. waiting for sudo) must not be deleted on a stale ownership check.
new_home remove-git-dir-and-drop-race
git -C "$test_home/other-repo" init -q 2>/dev/null || { mkdir -p "$test_home/other-repo"; git -C "$test_home/other-repo" init -q; }
GIT_DIR="$test_home/other-repo/.git" run_cli --now || fail "setup ignores exported GIT_DIR for ownership marker" "$(cat "$test_tmp/output")"
[[ ! -e $test_home/other-repo/.git/omarchy-desktop-managed && -f $runtime/.git/omarchy-desktop-managed ]] ||
  fail "ownership marker is written inside the runtime's own .git even when GIT_DIR is exported"
cat >"$test_tmp/drop-replace.sh" <<DROP
#!/bin/bash
mv "$runtime" "$hermes_home/hermes-agent.old"
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
DROP
chmod +x "$test_tmp/drop-replace.sh"
OMARCHY_TEST_DROP_HOOK="$test_tmp/drop-replace.sh" GIT_DIR="$test_home/other-repo/.git" run_remove ||
  fail "removal succeeds when a checkout is replaced during omarchy-pkg-drop" "$(cat "$test_tmp/output")"
[[ -f $runtime/.hermes/bin/hermes && -f $test_home/.local/bin/hermes ]] ||
  fail "removal re-checks ownership after omarchy-pkg-drop and keeps the replacement checkout"

# A pre-existing independent 0.23+ install (even with Desktop already built and
# after running omarchy-install-hermes-cli --now to install the package or on
# the installed fast path) must not be claimed or deleted by removal.
new_home remove-independent-023-after-now
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
mkdir -p "$native/resources"
printf '#!/bin/bash\nexit 0\n' >"$native/Hermes"
chmod +x "$native/Hermes"
printf 'self-built app\n' >"$native/resources/app.asar"
printf '{"branch":"main","commit":"%s"}\n' "$release_commit" >"$native/resources/install-stamp.json"
printf 'local edit\n' >"$runtime/local-work.txt"
run_cli --now || fail "setup accepts pre-existing independent 0.23 Desktop install" "$(cat "$test_tmp/output")"
run_cli --now || fail "repeat setup fast path accepts pre-existing independent 0.23 Desktop install" "$(cat "$test_tmp/output")"
[[ ! -e $runtime/.git/omarchy-desktop-managed ]] || fail "setup must not claim ownership of a pre-existing independent checkout"
run_remove || fail "removal succeeds beside an independent 0.23 checkout after --now" "$(cat "$test_tmp/output")"
[[ -f $runtime/local-work.txt && -f $test_home/.local/bin/hermes ]] ||
  fail "removal preserves an independent 0.23 checkout even after --now installed the package"

# Repairing a clean pre-existing standalone checkout whose CLI probe failed
# enters bootstrap, but must still not claim Omarchy ownership of it.
new_home remove-repaired-independent-checkout
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
git -C "$runtime" branch local-experiment HEAD
chmod -x "$runtime/.hermes/bin/hermes"
run_cli --now || fail "repairing a clean pre-existing checkout with a broken CLI succeeds" "$(cat "$test_tmp/output")"
[[ ! -e $runtime/.git/omarchy-desktop-managed ]] || fail "repairing a pre-existing checkout must not write Omarchy's ownership marker"
run_remove || fail "removal succeeds beside a repaired independent checkout" "$(cat "$test_tmp/output")"
[[ -d $runtime && -n $(git -C "$runtime" rev-parse --verify refs/heads/local-experiment 2>/dev/null) ]] ||
  fail "removal preserves a repaired independent checkout and its local branches"

# An unrelated external script (including via `--`) or unrelated `-m` module
# launched via the bundled interpreter under ~/.hermes/tools must be refused as
# a stranger rather than signaled.
new_home remove-external-script-on-bundled-python
run_cli --now || fail "external-script-on-bundled-python fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/tools/python/bin" "$hermes_home/installs/$own_install_id/venv/bin" "$test_home/backups"
cp -L "$(command -v python3)" "$hermes_home/tools/python/bin/python3"
ln -sf "$hermes_home/tools/python/bin/python3" "$hermes_home/installs/$own_install_id/venv/bin/python"
printf 'import os, sys, time\nopen(sys.argv[1], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/backups/archive.py"
for mode in direct dashdash module module-prefix-hermes-cli-backup inline inline-comment-hermes-cli stdin venv-stdin system-hermes-home bare-stdin-in-runtime dashdash-stdin-in-runtime bundled-Ic-in-runtime bundled-Im-in-runtime bash-extglob-in-runtime bash-plusO-in-runtime bash-s-arg-in-runtime relative-chdir-into-runtime relative-chdir-same-basename; do
  rm -f "$test_tmp/archive-pid"
  case "$mode" in
    direct) (cd "$test_home/backups" && exec "$hermes_home/tools/python/bin/python3" "$test_home/backups/archive.py" "$test_tmp/archive-pid") & ;;
    dashdash) (cd "$test_home/backups" && exec "$hermes_home/tools/python/bin/python3" -- "$test_home/backups/archive.py" "$test_tmp/archive-pid") & ;;
    module) (cd "$test_home/backups" && exec "$hermes_home/tools/python/bin/python3" -m archive "$test_tmp/archive-pid") & ;;
    module-prefix-hermes-cli-backup)
      printf 'import os, sys, time\nf = open(sys.argv[1], "w")\nopen(sys.argv[2], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/backups/hermes_cli_backup.py"
      (cd "$test_home/backups" && exec "$hermes_home/tools/python/bin/python3" -m hermes_cli_backup "$hermes_home/state.db" "$test_tmp/archive-pid") &
      ;;
    inline) (cd "$test_home/backups" && exec "$hermes_home/tools/python/bin/python3" -I -c 'import os, sys, time; open(sys.argv[1], "w").write(str(os.getpid())); time.sleep(30)' "$test_tmp/archive-pid") & ;;
    inline-comment-hermes-cli)
      (cd "$test_home/backups" && exec "$hermes_home/tools/python/bin/python3" -I -c '# hermes_cli backup
import os, sys, time
f = open(sys.argv[1], "w")
open(sys.argv[2], "w").write(str(os.getpid()))
time.sleep(30)' "$hermes_home/state.db" "$test_tmp/archive-pid") &
      ;;
    stdin) (cd "$test_home/backups" && exec "$hermes_home/tools/python/bin/python3" - "$test_tmp/archive-pid" <"$test_home/backups/archive.py") & ;;
    venv-stdin) (cd "$test_home/backups" && exec "$hermes_home/installs/$own_install_id/venv/bin/python" - "$test_tmp/archive-pid" <"$test_home/backups/archive.py") & ;;
    system-hermes-home) (cd "$test_home/backups" && HERMES_HOME="$hermes_home" exec python3 -c 'import os, sys, time; f = open(os.environ["HERMES_HOME"] + "/state.db", "w"); open(sys.argv[1], "w").write(str(os.getpid())); time.sleep(30)' "$test_tmp/archive-pid") & ;;
    bare-stdin-in-runtime) (cd "$runtime" && exec python3 < <(printf 'import os, time\nopen("%s", "w").write(str(os.getpid()))\ntime.sleep(30)\n' "$test_tmp/archive-pid")) & ;;
    dashdash-stdin-in-runtime) (cd "$runtime" && exec python3 -- - "$test_tmp/archive-pid" <"$test_home/backups/archive.py") & ;;
    bundled-Ic-in-runtime) (cd "$runtime" && exec python3 -Ic 'import os, sys, time; open(sys.argv[1], "w").write(str(os.getpid())); time.sleep(30)' "$test_tmp/archive-pid") & ;;
    bundled-Im-in-runtime) (cd "$runtime" && PYTHONPATH="$test_home/backups" exec python3 -Bm archive "$test_tmp/archive-pid") & ;;
    bash-extglob-in-runtime) (cd "$runtime" && exec bash -O extglob < <(printf 'echo $$ >"%s"; sleep 30\n' "$test_tmp/archive-pid")) & ;;
    bash-plusO-in-runtime) (cd "$runtime" && exec bash +O extglob < <(printf 'echo $$ >"%s"; sleep 30\n' "$test_tmp/archive-pid")) & ;;
    bash-s-arg-in-runtime) (cd "$runtime" && exec bash -s extarg < <(printf 'echo $$ >"%s"; sleep 30\n' "$test_tmp/archive-pid")) & ;;
    relative-chdir-into-runtime)
      printf 'import os, sys, time\nos.chdir(sys.argv[1])\nopen(sys.argv[2], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/backups/chdir_job.py"
      (cd "$test_home/backups" && exec python3 chdir_job.py "$runtime" "$test_tmp/archive-pid") &
      ;;
    relative-chdir-same-basename)
      printf 'import os, sys, time\nos.chdir(sys.argv[1])\nopen(sys.argv[2], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/backups/main.py"
      (cd "$test_home/backups" && exec python3 main.py "$runtime/hermes_cli" "$test_tmp/archive-pid") &
      ;;
  esac
  archive_job=$!
  for (( i = 0; i < 100; i++ )); do
    [[ -s $test_tmp/archive-pid ]] && break
    sleep 0.02
  done
  archive_pid=$(cat "$test_tmp/archive-pid")
  run_remove && { kill -TERM "$archive_pid" 2>/dev/null || true; wait "$archive_job" 2>/dev/null || true; fail "removal must refuse when an unrelated $mode job uses the bundled interpreter"; }
  pid_running "$archive_pid" || { wait "$archive_job" 2>/dev/null || true; fail "removal must not signal an unrelated $mode job run by the bundled interpreter"; }
  grep -q 'Something other than Hermes' "$test_tmp/output" || fail "stranger refusal reports the unrelated bundled-interpreter $mode job" "$(cat "$test_tmp/output")"
  kill -TERM "$archive_pid" 2>/dev/null || true
  wait "$archive_job" 2>/dev/null || true
done

# Confirming interactive data deletion of an unowned install must check for
# strangers before touching the gateway unit, disable and remove the gateway
# unit when ~/.hermes is a real directory, and keep an external-path gateway
# unit when ~/.hermes itself is a symlink whose target survives rm -rf.
run_confirm_remove() {
  local answer_mode="${1:-all}"
  if [[ $answer_mode != "keep-gum" ]]; then
    cat >"$test_tmp/bin/gum" <<MOCK
#!/bin/bash
prompt="\${*: -1}"
case "$answer_mode" in
  all) exit 0 ;;
  runtime-only) [[ \$prompt == *"Hermes runtime"* ]] ;;
  data-only) [[ \$prompt == *"hermes.deleteData"* || \$prompt == *"Hermes settings"* || \$prompt == *"Hermes data"* ]] ;;
  *) exit 1 ;;
esac
MOCK
  fi
  cat >"$test_tmp/bin/omarchy-i18n" <<'MOCK'
#!/bin/bash
printf '%s\n' "$*"
MOCK
  chmod +x "$test_tmp/bin/gum" "$test_tmp/bin/omarchy-i18n"
  local rc=0 hh_override=""
  if [[ -n ${OMARCHY_TEST_HOME:-} ]]; then
    hh_override=$(resolve_test_hermes_home)
  fi
  python3 - "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$test_tmp/bin:$test_home/.local/bin:$PATH" "$test_tmp/output" "$hh_override" <<'PY' || rc=$?
import os, pty, select, subprocess, sys
script, home, path, out_path, hermes_home_override = sys.argv[1:6]
master, slave = pty.openpty()
env = {k: v for k, v in os.environ.items() if k not in ("HERMES_HOME", "HERMES_DESKTOP_USER_DATA_DIR", "HERMES_DATA_DIR_SUFFIX")}
env.update({"HOME": home, "XDG_CONFIG_HOME": f"{home}/.config", "PATH": path})
if hermes_home_override:
    env["HERMES_HOME"] = hermes_home_override
proc = subprocess.Popen(["bash", script], stdin=slave, stdout=slave, stderr=slave, env=env, close_fds=True)
os.close(slave)
chunks = []
while True:
    r, _, _ = select.select([master], [], [], 1.0)
    if r:
        try:
            data = os.read(master, 4096)
        except OSError:
            break
        if not data:
            break
        chunks.append(data)
    elif proc.poll() is not None:
        break
os.close(master)
with open(out_path, "wb") as f:
    f.write(b"".join(chunks))
sys.exit(proc.wait())
PY
  rm -f "$test_tmp/bin/gum" "$test_tmp/bin/omarchy-i18n"
  return "$rc"
}

# Interactive removal of an unmarked pre-PR install offers to remove the runtime
# and gateway while keeping user chats, memories, and settings.
new_home remove-confirm-unmarked-runtime-only
touch "$test_tmp/package-installed"
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
mkdir -p "$hermes_home/memories" "$test_home/.config/Hermes" "$test_home/.config/systemd/user"
printf 'keep me\n' >"$hermes_home/memories/notes.md"
printf '{"theme":"tokyo"}\n' >"$test_home/.config/Hermes/settings.json"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway.service"
rm -f "$test_tmp/viewer-pid"
python3 -c 'import os, sys, time; f = open(sys.argv[1], "w"); open(sys.argv[2], "w").write(str(os.getpid())); time.sleep(30)' "$hermes_home/state.db" "$test_tmp/viewer-pid" &
viewer_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/viewer-pid ]] && break
  sleep 0.02
done
viewer_pid=$(cat "$test_tmp/viewer-pid")
run_confirm_remove runtime-only && { kill -TERM "$viewer_pid" 2>/dev/null || true; wait "$viewer_job" 2>/dev/null || true; fail "confirmed unmarked runtime removal must refuse when a stranger holds state.db open"; }
[[ -f $test_home/.config/systemd/user/hermes-gateway.service && -d $runtime ]] || { kill -TERM "$viewer_pid" 2>/dev/null || true; wait "$viewer_job" 2>/dev/null || true; fail "refused unmarked runtime removal must keep the gateway unit and runtime intact"; }
kill -TERM "$viewer_pid" 2>/dev/null || true
wait "$viewer_job" 2>/dev/null || true
touch "$test_tmp/package-installed"
run_confirm_remove runtime-only || fail "confirmed unmarked runtime removal succeeds once the stranger closes" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $test_home/.local/bin/hermes && ! -e $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  fail "confirmed unmarked runtime removal removes the runtime, launcher, and gateway unit"
[[ -f $hermes_home/memories/notes.md && -f $test_home/.config/Hermes/settings.json ]] ||
  fail "confirmed unmarked runtime removal keeps user memories and settings when data deletion is declined"

new_home remove-confirm-data-gateway
touch "$test_tmp/package-installed"
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
mkdir -p "$test_home/.config/systemd/user"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway.service"
# Declining removal of an unmarked runtime keeps ~/.hermes out of the later
# data prompt so the runtime the user chose to keep cannot be recursively erased.
run_confirm_remove data-only || fail "declining unmarked runtime removal completes cleanly" "$(cat "$test_tmp/output")"
[[ -d $runtime && -f $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  fail "declining unmarked runtime removal must keep ~/.hermes and its runtime intact"
# A stranger holding state.db open must abort confirmed deletion before the gateway unit is removed.
touch "$test_tmp/package-installed"
rm -f "$test_tmp/viewer-pid"
python3 -c 'import os, sys, time; f = open(sys.argv[1], "w"); open(sys.argv[2], "w").write(str(os.getpid())); time.sleep(30)' "$hermes_home/state.db" "$test_tmp/viewer-pid" &
viewer_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/viewer-pid ]] && break
  sleep 0.02
done
viewer_pid=$(cat "$test_tmp/viewer-pid")
run_confirm_remove all && { kill -TERM "$viewer_pid" 2>/dev/null || true; wait "$viewer_job" 2>/dev/null || true; fail "confirmed data deletion must refuse when a stranger holds state.db open"; }
[[ -f $test_home/.config/systemd/user/hermes-gateway.service ]] || { kill -TERM "$viewer_pid" 2>/dev/null || true; wait "$viewer_job" 2>/dev/null || true; fail "refused data deletion must keep the gateway unit intact"; }
kill -TERM "$viewer_pid" 2>/dev/null || true
wait "$viewer_job" 2>/dev/null || true
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "confirmed interactive removal succeeds once the stranger closes" "$(cat "$test_tmp/output")"
[[ ! -e $test_home/.config/systemd/user/hermes-gateway.service && ! -e $hermes_home && ! -e $test_home/.local/bin/hermes ]] ||
  fail "confirmed removal deletes the gateway unit, ~/.hermes, and generated launchers"

new_home remove-confirm-linked-home-gateway
touch "$test_tmp/package-installed"
mkdir -p "$test_home/external-home" "$test_home/.config/systemd/user"
ln -s "$test_home/external-home" "$hermes_home"
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
printf '[Service]\nExecStart="%s/external-home/hermes-agent/.hermes/bin/hermes" gateway run\n' "$test_home" >"$test_home/.config/systemd/user/hermes-gateway.service"
# A live standalone gateway inside the symlink target must keep running and the
# report must state that the target of ~/.hermes was kept.
rm -f "$test_tmp/ext-gw-pid"
mkdir -p "$test_home/ext-gw-pkg/hermes_cli"
printf '' >"$test_home/ext-gw-pkg/hermes_cli/__init__.py"
printf 'import os, sys, time\nf = open(sys.argv[1], "w")\nopen(sys.argv[2], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/ext-gw-pkg/hermes_cli/gateway.py"
PYTHONPATH="$test_home/ext-gw-pkg" python3 -m hermes_cli.gateway "$test_home/external-home/state.db" "$test_tmp/ext-gw-pid" &
ext_gw_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/ext-gw-pid ]] && break
  sleep 0.02
done
ext_gw_pid=$(cat "$test_tmp/ext-gw-pid")
run_confirm_remove || { kill -TERM "$ext_gw_pid" 2>/dev/null || true; wait "$ext_gw_job" 2>/dev/null || true; fail "confirmed interactive removal succeeds with symlinked ~/.hermes" "$(cat "$test_tmp/output")"; }
pid_running "$ext_gw_pid" || { wait "$ext_gw_job" 2>/dev/null || true; fail "confirmed deletion of a symlinked ~/.hermes must not stop a live gateway in its target"; }
kill -TERM "$ext_gw_pid" 2>/dev/null || true
wait "$ext_gw_job" 2>/dev/null || true
[[ ! -L $hermes_home && -d $test_home/external-home/hermes-agent && -f $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  fail "confirmed deletion of a symlinked ~/.hermes keeps an external-path gateway unit whose checkout survived"
grep -q 'target of ~/.hermes was kept' "$test_tmp/output" ||
  fail "confirmed deletion of a symlinked ~/.hermes reports that its target was kept" "$(cat "$test_tmp/output")"

# A stranger opening state.db during omarchy-pkg-drop (e.g. while waiting for
# sudo) must abort runtime deletion before the checkout is removed.
new_home remove-late-holder-during-pkg-drop
run_cli --now || fail "late-holder-during-pkg-drop fixture sets up" "$(cat "$test_tmp/output")"
rm -f "$test_tmp/late-holder-pid"
cat >"$test_tmp/drop-late-holder.sh" <<HOOK
#!/bin/bash
python3 -c 'import os, sys, time; f = open(sys.argv[1], "w"); open(sys.argv[2], "w").write(str(os.getpid())); time.sleep(30)' "$hermes_home/state.db" "$test_tmp/late-holder-pid" </dev/null >/dev/null 2>&1 &
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/late-holder-pid ]] && break
  sleep 0.02
done
HOOK
chmod +x "$test_tmp/drop-late-holder.sh"
OMARCHY_TEST_DROP_HOOK="$test_tmp/drop-late-holder.sh" run_remove && {
  [[ -s $test_tmp/late-holder-pid ]] && kill -TERM "$(cat "$test_tmp/late-holder-pid")" 2>/dev/null || true
  fail "removal must re-check holders after omarchy-pkg-drop before deleting the runtime"
}
[[ -d $runtime && -f $runtime/.git/omarchy-desktop-managed ]] || {
  [[ -s $test_tmp/late-holder-pid ]] && kill -TERM "$(cat "$test_tmp/late-holder-pid")" 2>/dev/null || true
  fail "late holder during omarchy-pkg-drop must preserve the runtime and ownership marker"
}
if [[ -s $test_tmp/late-holder-pid ]]; then
  late_pid=$(cat "$test_tmp/late-holder-pid")
  kill -TERM "$late_pid" 2>/dev/null || true
  for (( i = 0; i < 50; i++ )); do
    pid_running "$late_pid" || break
    sleep 0.02
  done
fi
# After package drop already removed /usr/share/hermes-desktop/runtime.patch,
# retrying removal once the holder closes still recognizes Omarchy's patch via
# .git/omarchy-desktop-runtime.patch and cleans up the runtime.
mv "$test_tmp/share/runtime.patch" "$test_tmp/share/runtime.patch.saved"
run_remove || { mv "$test_tmp/share/runtime.patch.saved" "$test_tmp/share/runtime.patch"; fail "retry after post-drop abort succeeds without package runtime.patch" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/share/runtime.patch.saved" "$test_tmp/share/runtime.patch"
[[ ! -e $runtime && ! -e $test_home/.local/bin/hermes ]] ||
  fail "retry after post-drop abort deletes the managed runtime without needing package runtime.patch"

# An independent gateway running `-m hermes_cli.gateway` from another checkout
# (either with its own venv or via external PYTHONPATH on the managed venv's
# Python) must be refused as a stranger rather than signaled; a gateway unit
# referencing this checkout's installs/<id> must be removed, while units only
# mentioning the path as an argument or overridden by a drop-in must be kept.
new_home remove-independent-legacy-gw-and-install-unit
run_cli --now || fail "independent-legacy-gw fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$test_home/other-hermes/venv/bin" "$test_home/other-hermes/hermes_cli" "$hermes_home/installs/$own_install_id/venv/bin" "$test_home/.config/systemd/user/hermes-gateway-dropin.service.d" "$test_home/.config/systemd/user/hermes-gateway-prefix-.service.d" "$test_home/.config/systemd/user/hermes-gateway-lex.service.d" "$test_home/.config/systemd/user/service.d"
printf 'home = /usr/bin\n' >"$test_home/other-hermes/venv/pyvenv.cfg"
printf 'home = /usr/bin\n' >"$hermes_home/installs/$own_install_id/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$test_home/other-hermes/venv/bin/python"
ln -sf "$(command -v python3)" "$hermes_home/installs/$own_install_id/venv/bin/python"
printf '' >"$test_home/other-hermes/hermes_cli/__init__.py"
printf 'import os, sys, time\nf = open(sys.argv[1], "w")\nopen(sys.argv[2], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/other-hermes/hermes_cli/gateway.py"
printf '[Service]\nExecStart="%s/installs/%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$hermes_home" "$own_install_id" >"$test_home/.config/systemd/user/hermes-gateway.service"
printf '[Service]\nExecStart=/usr/bin/env python3 /usr/local/bin/watcher --watch "%s/foo"\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-watcher.service"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-dropin.service"
printf '[Service]\nExecStart=\nExecStart=/usr/local/bin/custom-gateway\n' >"$test_home/.config/systemd/user/hermes-gateway-dropin.service.d/override.conf"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-prefix-alt.service"
printf '[Service]\nExecStart=\nExecStart=/usr/local/bin/custom-prefix-gateway\n' >"$test_home/.config/systemd/user/hermes-gateway-prefix-.service.d/override.conf"
printf '[Service]\nExecStart=/usr/local/bin/initial\n' >"$test_home/.config/systemd/user/hermes-gateway-lex.service"
printf '[Service]\nExecStart=\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-lex.service.d/10-gateway.conf"
printf '[Service]\nExecStart=\nExecStart=/usr/local/bin/final-override\n' >"$test_home/.config/systemd/user/service.d/99-override.conf"
# Also check that an isolated-mode `-Im hermes_cli.gateway` launched from $runtime
# cwd via an external venv (loading hermes_cli from that venv's site-packages,
# even with PYTHONPATH pointing at $runtime) is refused as a stranger.
py_ver=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
mkdir -p "$test_home/other-hermes/venv/lib/python${py_ver}/site-packages/hermes_cli"
printf '' >"$test_home/other-hermes/venv/lib/python${py_ver}/site-packages/hermes_cli/__init__.py"
printf 'import os, sys, time\nf = open(sys.argv[1], "w")\nopen(sys.argv[2], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/other-hermes/venv/lib/python${py_ver}/site-packages/hermes_cli/gateway.py"
rm -f "$test_tmp/indep-gw-pid"
(cd "$runtime" && PYTHONPATH="$runtime" exec "$test_home/other-hermes/venv/bin/python" -Im hermes_cli.gateway "$hermes_home/state.db" "$test_tmp/indep-gw-pid") &
indep_iso_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/indep-gw-pid ]] && break
  sleep 0.02
done
indep_iso_pid=$(cat "$test_tmp/indep-gw-pid")
run_remove && { kill -TERM "$indep_iso_pid" 2>/dev/null || true; wait "$indep_iso_job" 2>/dev/null || true; fail "removal must refuse an isolated external venv -Im hermes_cli gateway running from runtime cwd"; }
pid_running "$indep_iso_pid" || { wait "$indep_iso_job" 2>/dev/null || true; fail "removal must not signal an isolated external venv -Im hermes_cli gateway running from runtime cwd"; }
kill -TERM "$indep_iso_pid" 2>/dev/null || true
wait "$indep_iso_job" 2>/dev/null || true
# And a managed venv Python running `-m hermes_cli.gateway` from an external
# checkout cwd containing hermes_cli/ (which shadows PYTHONPATH and site-packages)
# must also be refused as a stranger.
rm -f "$test_tmp/indep-gw-pid"
(cd "$test_home/other-hermes" && PYTHONPATH="$runtime" exec "$hermes_home/installs/$own_install_id/venv/bin/python" -m hermes_cli.gateway "$hermes_home/state.db" "$test_tmp/indep-gw-pid") &
indep_cwd_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/indep-gw-pid ]] && break
  sleep 0.02
done
indep_cwd_pid=$(cat "$test_tmp/indep-gw-pid")
run_remove && { kill -TERM "$indep_cwd_pid" 2>/dev/null || true; wait "$indep_cwd_job" 2>/dev/null || true; fail "removal must refuse -m hermes_cli when external cwd shadows PYTHONPATH"; }
pid_running "$indep_cwd_pid" || { wait "$indep_cwd_job" 2>/dev/null || true; fail "removal must not signal -m hermes_cli when external cwd shadows PYTHONPATH"; }
kill -TERM "$indep_cwd_pid" 2>/dev/null || true
wait "$indep_cwd_job" 2>/dev/null || true
for gw_py in "$test_home/other-hermes/venv/bin/python" "$hermes_home/installs/$own_install_id/venv/bin/python"; do
  rm -f "$test_tmp/indep-gw-pid"
  PYTHONPATH="$test_home/other-hermes" "$gw_py" -m hermes_cli.gateway "$hermes_home/state.db" "$test_tmp/indep-gw-pid" &
  indep_gw_job=$!
  for (( i = 0; i < 100; i++ )); do
    [[ -s $test_tmp/indep-gw-pid ]] && break
    sleep 0.02
  done
  indep_gw_pid=$(cat "$test_tmp/indep-gw-pid")
  run_remove && { kill -TERM "$indep_gw_pid" 2>/dev/null || true; wait "$indep_gw_job" 2>/dev/null || true; fail "removal must refuse an external -m hermes_cli gateway ($gw_py)"; }
  pid_running "$indep_gw_pid" || { wait "$indep_gw_job" 2>/dev/null || true; fail "removal must not signal an external -m hermes_cli gateway ($gw_py)"; }
  kill -TERM "$indep_gw_pid" 2>/dev/null || true
  wait "$indep_gw_job" 2>/dev/null || true
done
run_remove || fail "removal succeeds once independent gateways stop" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway-lex.service ]] ||
  fail "removal honors lexicographic cross-directory drop-in order (99-override.conf overrides 10-gateway.conf)"
# Clean up service.d/99-override.conf and verify exact installs/<id> unit is removed when not overridden.
rm -rf "$test_home/.config/systemd/user/service.d"
new_home remove-install-unit-exact
run_cli --now || fail "remove-install-unit-exact fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$test_home/.config/systemd/user/hermes-gateway-dropin.service.d" "$test_home/.config/systemd/user/hermes-gateway-prefix-.service.d"
printf '[Service]\nExecStart="%s/installs/%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$hermes_home" "$own_install_id" >"$test_home/.config/systemd/user/hermes-gateway.service"
printf '[Service]\nExecStart=/usr/bin/env python3 /usr/local/bin/watcher --watch "%s/foo"\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-watcher.service"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-dropin.service"
printf '[Service]\nExecStart=\nExecStart=/usr/local/bin/custom-gateway\n' >"$test_home/.config/systemd/user/hermes-gateway-dropin.service.d/override.conf"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-prefix-alt.service"
printf '[Service]\nExecStart=\nExecStart=/usr/local/bin/custom-prefix-gateway\n' >"$test_home/.config/systemd/user/hermes-gateway-prefix-.service.d/override.conf"
printf '[Service]\nExecStart="%s/installs/%s/venv/bin/python" /usr/local/bin/external-script.py\n' "$hermes_home" "$own_install_id" >"$test_home/.config/systemd/user/hermes-gateway-ext-script.service"
printf '[Service]\nEnvironment="PYTHONPATH=%s/other-hermes"\nExecStart="%s/installs/%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$test_home" "$hermes_home" "$own_install_id" >"$test_home/.config/systemd/user/hermes-gateway-ext-env.service"
run_remove || fail "removal succeeds on exact installs/<id> unit fixture" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  fail "removal deletes a gateway unit targeting this checkout's installs/<id> environment"
[[ -f $test_home/.config/systemd/user/hermes-gateway-watcher.service && -f $test_home/.config/systemd/user/hermes-gateway-dropin.service && -f $test_home/.config/systemd/user/hermes-gateway-prefix-alt.service && -f $test_home/.config/systemd/user/hermes-gateway-ext-script.service && -f $test_home/.config/systemd/user/hermes-gateway-ext-env.service ]] ||
  fail "removal keeps units that pass the runtime path as an argument, run an external script or external PYTHONPATH with the venv Python, or override ExecStart via exact or prefix drop-in"

# Contending on .hermes-install.lock must never truncate an existing file, and
# a symlink at .hermes-install.lock must be refused without truncating its target.
new_home lock-no-truncate
mkdir -p "$test_home/.local/bin"
printf 'keep-lock-bytes\n' >"$test_home/.local/bin/.hermes-install.lock"
python3 -c 'import fcntl, sys, time; f = open(sys.argv[1], "r+"); fcntl.flock(f, fcntl.LOCK_EX); open(sys.argv[2], "w").write("1"); time.sleep(30)' "$test_home/.local/bin/.hermes-install.lock" "$test_tmp/lock-held" &
lock_holder=$!
rm -f "$test_tmp/lock-held"
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/lock-held ]] && break
  sleep 0.02
done
run_cli --now && { kill -TERM "$lock_holder" 2>/dev/null || true; wait "$lock_holder" 2>/dev/null || true; fail "--now must fail when lock is held"; }
run_cli --retire-mise && { kill -TERM "$lock_holder" 2>/dev/null || true; wait "$lock_holder" 2>/dev/null || true; fail "--retire-mise must fail when lock is held"; }
run_remove && { kill -TERM "$lock_holder" 2>/dev/null || true; wait "$lock_holder" 2>/dev/null || true; fail "removal must fail when lock is held"; }
kill -TERM "$lock_holder" 2>/dev/null || true
wait "$lock_holder" 2>/dev/null || true
[[ $(cat "$test_home/.local/bin/.hermes-install.lock") == "keep-lock-bytes" ]] ||
  fail "contending on .hermes-install.lock must not truncate its contents"
rm -f "$test_home/.local/bin/.hermes-install.lock"
printf 'sensitive-target\n' >"$test_home/target-file"
ln -s "$test_home/target-file" "$test_home/.local/bin/.hermes-install.lock"
run_cli --now && fail "--now must refuse a symlinked lock file"
run_cli --retire-mise && fail "--retire-mise must refuse a symlinked lock file"
run_remove && fail "removal must refuse a symlinked lock file"
[[ $(cat "$test_home/target-file") == "sensitive-target" ]] ||
  fail "refusing a symlinked lock file must not truncate its target"

# Automatic removal must preserve local git work (tracked edits beyond
# runtime.patch, untracked files, or local commits) in an Omarchy-managed
# checkout unless explicitly confirmed interactively.
new_home remove-preserves-local-git-work
run_cli --now || fail "local-git-work fixture sets up" "$(cat "$test_tmp/output")"
printf 'user untracked note\n' >"$runtime/my-local-note.txt"
run_remove || fail "non-interactive removal succeeds while preserving local git work" "$(cat "$test_tmp/output")"
[[ -f $runtime/my-local-note.txt && -f $runtime/.git/omarchy-desktop-managed ]] ||
  fail "non-interactive removal preserves an owned checkout with untracked local files"
grep -q 'local git changes and was kept' "$test_tmp/output" ||
  fail "non-interactive removal reports that local git changes were kept" "$(cat "$test_tmp/output")"
rm -f "$runtime/my-local-note.txt"
printf 'local tracked edit\n' >>"$runtime/runtime.txt"
touch "$test_tmp/package-installed"
run_remove || fail "non-interactive removal preserves tracked edits beyond runtime.patch" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "non-interactive removal keeps an owned checkout with tracked edits beyond runtime.patch"
git -C "$runtime" checkout -q -- runtime.txt
git -C "$runtime" apply "$test_tmp/share/runtime.patch"
git -C "$runtime" -c user.name=Test -c user.email=test@example.invalid -c commit.gpgSign=false commit -q --allow-empty -m "local commit"
git -C "$runtime" -c tag.gpgSign=false -c tag.forceSignAnnotated=false tag my-private-checkpoint
touch "$test_tmp/package-installed"
run_remove || fail "non-interactive removal preserves privately tagged local commits" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "non-interactive removal keeps an owned checkout with a privately tagged local commit"
# Even after resetting back to HEAD~1 (so the local commit exists only in
# reflogs), or hiding tracked edits behind assume-unchanged / skip-worktree,
# non-interactive removal still preserves the checkout.
git -C "$runtime" tag -d my-private-checkpoint >/dev/null
git -C "$runtime" reset -q --hard HEAD~1
touch "$test_tmp/package-installed"
run_remove || fail "non-interactive removal preserves reflog-only local commits" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "non-interactive removal keeps an owned checkout with a reflog-only local commit"
# Declining the dirty-checkout prompt must not be overridden by confirming the
# subsequent data-deletion prompt.
mkdir -p "$test_home/.config/Hermes"
printf '{}' >"$test_home/.config/Hermes/settings.json"
touch "$test_tmp/package-installed"
run_confirm_remove data-only || fail "declining dirty runtime removal then confirming data keeps the checkout" "$(cat "$test_tmp/output")"
[[ -d $runtime && ! -e $test_home/.config/Hermes ]] ||
  fail "declining dirty checkout removal preserves ~/.hermes even when ~/.config/Hermes is deleted"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "interactive confirmation can still remove a dirty owned checkout" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] || fail "interactive confirmation removes the dirty checkout when asked"

# assume-unchanged and skip-worktree hidden edits are also preserved by
# automatic removal.
new_home remove-preserves-index-hidden-edits
run_cli --now || fail "index-hidden-edits fixture sets up" "$(cat "$test_tmp/output")"
git -C "$runtime" update-index --assume-unchanged runtime.txt
printf 'hidden edit\n' >>"$runtime/runtime.txt"
run_remove || fail "non-interactive removal preserves assume-unchanged edits" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "non-interactive removal keeps an owned checkout with assume-unchanged entries"
git -C "$runtime" update-index --no-assume-unchanged runtime.txt
git -C "$runtime" update-index --skip-worktree runtime.txt
touch "$test_tmp/package-installed"
run_remove || fail "non-interactive removal preserves skip-worktree edits" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "non-interactive removal keeps an owned checkout with skip-worktree entries"
git -C "$runtime" update-index --no-skip-worktree runtime.txt
git -C "$runtime" checkout -q -- runtime.txt
git -C "$runtime" apply "$test_tmp/share/runtime.patch"
# Per-checkout .git/info/exclude rules hiding a local file also prevent
# automatic deletion.
mkdir -p "$runtime/.git/info"
printf 'fix.patch\n' >>"$runtime/.git/info/exclude"
printf 'my local patch\n' >"$runtime/fix.patch"
touch "$test_tmp/package-installed"
run_remove || fail "non-interactive removal preserves files hidden via .git/info/exclude" "$(cat "$test_tmp/output")"
[[ -f $runtime/fix.patch ]] || fail "non-interactive removal keeps an owned checkout with .git/info/exclude rules"
rm -f "$runtime/fix.patch"
: >"$runtime/.git/info/exclude"
# A private annotated tag pointing at an upstream commit is also preserved.
git -C "$runtime" -c user.name=Test -c user.email=test@example.invalid tag -a my-annotated-note -m "keep my note" HEAD
touch "$test_tmp/package-installed"
run_remove || fail "non-interactive removal preserves private annotated tags on upstream commits" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "non-interactive removal keeps an owned checkout with a private annotated tag on an upstream commit"
git -C "$runtime" tag -d my-annotated-note >/dev/null
# A linked git worktree attached to the checkout's .git prevents BOTH automatic
# and interactive removal so its shared object database and index are never erased.
git -C "$runtime" worktree add -q --detach "$test_home/linked-wt" HEAD
touch "$test_tmp/package-installed"
run_remove || fail "non-interactive removal preserves a checkout with an attached linked worktree" "$(cat "$test_tmp/output")"
[[ -d $runtime && -d $test_home/linked-wt ]] || fail "non-interactive removal keeps an owned checkout when a linked worktree exists"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "interactive removal also preserves a checkout with an attached linked worktree" "$(cat "$test_tmp/output")"
[[ -d $runtime && -d $test_home/linked-wt ]] || fail "interactive removal must not delete a checkout when a linked worktree exists"
git -C "$runtime" worktree remove -f "$test_home/linked-wt"

# A custom HERMES_HOME containing only generic directories/files (config.yaml,
# workspace/, backups/) with no Hermes evidence must not be recursively deleted,
# and when HERMES_HOME sits beneath ~/.config/Hermes with local git work,
# declining runtime deletion must not let settings deletion erase ~/.config/Hermes.
new_home remove-custom-home-guards
mkdir -p "$test_home/generic-dir/workspace" "$test_home/generic-dir/backups" "$test_home/.config/Hermes"
printf 'key: value\n' >"$test_home/generic-dir/config.yaml"
printf 'keep me\n' >"$test_home/generic-dir/workspace/work.txt"
printf '{}' >"$test_home/.config/Hermes/settings.json"
touch "$test_tmp/package-installed"
OMARCHY_TEST_HOME="$test_home/generic-dir" run_confirm_remove all ||
  fail "interactive removal preserves a generic directory with no Hermes evidence" "$(cat "$test_tmp/output")"
[[ -f $test_home/generic-dir/workspace/work.txt && -f $test_home/generic-dir/config.yaml ]] ||
  fail "interactive removal must not delete a custom HERMES_HOME that has only generic config.yaml/workspace/backups without Hermes evidence"

mkdir -p "$test_home/.config/Hermes/sub"
OMARCHY_TEST_HOME="$test_home/.config/Hermes/sub" run_cli --now ||
  fail "HERMES_HOME beneath ~/.config/Hermes setup succeeds" "$(cat "$test_tmp/output")"
printf 'keep edit\n' >"$test_home/.config/Hermes/sub/hermes-agent/my-edit.txt"
touch "$test_tmp/package-installed"
OMARCHY_TEST_HOME="$test_home/.config/Hermes/sub" run_confirm_remove data-only ||
  fail "interactive removal with dirty HERMES_HOME beneath ~/.config/Hermes succeeds safely" "$(cat "$test_tmp/output")"
[[ -f $test_home/.config/Hermes/sub/hermes-agent/my-edit.txt ]] ||
  fail "settings-only deletion must not delete ~/.config/Hermes when a kept HERMES_HOME lives beneath it"

# When ~/.hermes is a symlink pointing inside ~/.config/Hermes, confirming data
# deletion must unlink ~/.hermes without deleting ~/.config/Hermes (its target).
new_home remove-symlinked-home-inside-config
mkdir -p "$test_home/.config/Hermes/runtime"
printf 'keep target\n' >"$test_home/.config/Hermes/runtime/data.txt"
ln -s "$test_home/.config/Hermes/runtime" "$hermes_home"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "interactive removal succeeds when ~/.hermes links beneath ~/.config/Hermes" "$(cat "$test_tmp/output")"
[[ ! -L $hermes_home && -f $test_home/.config/Hermes/runtime/data.txt ]] ||
  fail "unlinking ~/.hermes must not delete ~/.config/Hermes when the symlink target lives inside it"

# An unrelated external binary invoked through a symlink inside the checkout
# (with /proc/$pid/exe outside runtime) must be refused as a stranger.
new_home remove-symlinked-external-binary
run_cli --now || fail "symlinked-external-binary fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/bin" "$runtime/venv/lib/python3.12/site-packages/pkg.dist-info"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
printf '../../../bin/my-tool,,\n' >"$runtime/venv/lib/python3.12/site-packages/pkg.dist-info/RECORD"
ln -s "$(command -v sleep)" "$runtime/venv/bin/my-tool"
(exec "$runtime/venv/bin/my-tool" 30 >"$hermes_home/state.db") &
ext_tool_pid=$!
sleep 0.05
touch "$test_tmp/package-installed"
run_confirm_remove all && { kill -TERM "$ext_tool_pid" 2>/dev/null || true; wait "$ext_tool_pid" 2>/dev/null || true; fail "removal must refuse an external binary invoked via a symlink inside runtime"; }
pid_running "$ext_tool_pid" || { wait "$ext_tool_pid" 2>/dev/null || true; fail "removal must not signal an external binary invoked via a symlink inside runtime"; }
[[ -d $runtime ]] || fail "refused removal must keep runtime intact when external binary holds state.db"
kill -TERM "$ext_tool_pid" 2>/dev/null || true
wait "$ext_tool_pid" 2>/dev/null || true

# Setting HERMES_HOME to a shared directory like ~/.local must never delete
# sibling directories such as ~/.local/bin during automatic runtime removal.
new_home remove-shared-dot-local-home
mkdir -p "$test_home/.local/bin"
printf 'keep me\n' >"$test_home/.local/bin/unrelated-tool"
OMARCHY_TEST_HOME="$test_home/.local" run_cli --now ||
  fail "shared ~/.local HERMES_HOME setup succeeds" "$(cat "$test_tmp/output")"
OMARCHY_TEST_HOME="$test_home/.local" run_remove ||
  fail "removal with shared ~/.local HERMES_HOME succeeds" "$(cat "$test_tmp/output")"
[[ ! -e $test_home/.local/hermes-agent && ! -e $test_home/.local/bin/hermes && -f $test_home/.local/bin/unrelated-tool ]] ||
  fail "automatic removal with HERMES_HOME=~/.local deletes hermes-agent and launchers without touching ~/.local/bin"

# Removal honors HERMES_HOME (including profile paths normalized to the root,
# with Omarchy's own skins/ and active_profile present), leaves an unrelated
# default ~/.hermes untouched, and refuses to recursively delete a shared custom
# HERMES_HOME containing ordinary user files.
new_home remove-custom-hermes-home
mkdir -p "$test_home/.hermes/hermes-agent"
printf 'keep default\n' >"$test_home/.hermes/keep.txt"
OMARCHY_TEST_HOME="$test_home/custom-hermes/profiles/work" run_cli --now ||
  fail "custom HERMES_HOME setup succeeds" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/custom-hermes/skins"
printf 'theme: omarchy\n' >"$test_home/custom-hermes/skins/omarchy.yaml"
printf 'work\n' >"$test_home/custom-hermes/active_profile"
own_custom_id=$(printf '%s' "$(realpath -- "$test_home/custom-hermes/hermes-agent")" | sha256sum | cut -c1-16)
mkdir -p "$test_home/custom-hermes/installs/$own_custom_id/venv"
[[ -f $test_home/custom-hermes/hermes-agent/.git/omarchy-desktop-managed ]] ||
  fail "custom HERMES_HOME profile setup installs at the shared root"
OMARCHY_TEST_HOME="$test_home/custom-hermes/profiles/work" run_remove ||
  fail "removal with custom HERMES_HOME profile succeeds" "$(cat "$test_tmp/output")"
[[ ! -e $test_home/custom-hermes/hermes-agent && ! -e $test_home/custom-hermes/installs && ! -e $test_home/.local/bin/hermes && -f $test_home/.hermes/keep.txt ]] ||
  fail "removal cleans up the custom HERMES_HOME root, installs/<id>, and launchers (even with skins/ and active_profile) while keeping default ~/.hermes"
mkdir -p "$test_home/shared-dir" "$test_home/.config/Hermes"
printf 'important user doc\n' >"$test_home/shared-dir/important.txt"
printf '{}' >"$test_home/.config/Hermes/settings.json"
touch "$test_tmp/package-installed"
OMARCHY_TEST_HOME="$test_home/shared-dir" run_confirm_remove all ||
  fail "interactive removal with a shared custom HERMES_HOME succeeds safely" "$(cat "$test_tmp/output")"
[[ -f $test_home/shared-dir/important.txt && ! -e $test_home/.config/Hermes ]] ||
  fail "interactive removal keeps a shared custom HERMES_HOME containing non-Hermes files while removing ~/.config/Hermes"

# A release cut on a release/* branch (not reachable from main) is installed
# using the branch recorded in install-stamp.json.
git -C "$test_tmp/seed" checkout -q -b release/0.24.0 "$current_release"
printf 'release branch marker\n' >"$test_tmp/seed/release-branch.txt"
git -C "$test_tmp/seed" add release-branch.txt
git -C "$test_tmp/seed" -c user.name=Test -c user.email=test@example.invalid commit -qm release-0.24.0
release_branch_commit=$(git -C "$test_tmp/seed" rev-parse HEAD)
git -C "$test_tmp/seed" checkout -q main
use_package "$release_branch_commit" "release/0.24.0"
new_home current-release-branch
run_cli --now || fail "setup installs a packaged release cut on a release/* branch" "$(cat "$test_tmp/output")"
[[ $(git -C "$runtime" rev-parse HEAD) == "$release_branch_commit" && -f $runtime/release-branch.txt ]] ||
  fail "release/* branch bootstrap checks out the packaged release branch commit"
use_package "$current_release"

# If install.sh exits non-zero even after writing .hermes-bootstrap-complete
# (e.g. honoring a pending TERM/HUP), setup must fail without seeding Desktop
# or claiming ownership, while recording a pending marker so a successful retry
# promotes ownership and subsequent removal cleans it up.
new_home bootstrap-nonzero-after-marker
cp "$test_tmp/share/install.sh" "$test_tmp/share/install.sh.exit-orig"
python3 - "$test_tmp/share/install.sh" <<'PY'
from pathlib import Path
import sys
path = Path(sys.argv[1])
text = path.read_text()
path.write_text(text.replace('.hermes-bootstrap-complete"\n', '.hermes-bootstrap-complete"\nexit 143\n', 1))
PY
run_cli --now && { mv "$test_tmp/share/install.sh.exit-orig" "$test_tmp/share/install.sh"; fail "non-zero install.sh exit after marker write must stop setup"; }
mv "$test_tmp/share/install.sh.exit-orig" "$test_tmp/share/install.sh"
[[ ! -e $native && ! -e $runtime/.git/omarchy-desktop-managed && -f $runtime/.git/omarchy-desktop-pending && ! -e $test_home/.local/bin/hermes ]] ||
  fail "non-zero install.sh exit records pending ownership, rolls back newly published launchers, and does not seed Desktop or mark managed"
run_cli --now || fail "retry succeeds after non-zero install.sh exit" "$(cat "$test_tmp/output")"
[[ -f $runtime/.git/omarchy-desktop-managed && ! -e $runtime/.git/omarchy-desktop-pending ]] ||
  fail "successful retry promotes pending ownership to managed"
run_remove || fail "removal cleans up checkout after retry from non-zero bootstrap" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $test_home/.local/bin/hermes ]] ||
  fail "removal deletes checkout promoted on retry"

# Removing an Omarchy-owned checkout must remove only its own installs/<id>
# directory, keep another checkout's installs/<other-id> and shared tools/, and
# never signal a live gateway running from that second checkout.
new_home remove-shared-hermes-home-multi-checkout
run_cli --now || fail "multi-checkout fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/venv" "$hermes_home/installs/0123456789abcdef/venv" "$hermes_home/tools/python/bin"
cp -L "$(command -v python3)" "$hermes_home/tools/python/bin/python3"
rm -f "$test_tmp/second-gw-pid"
"$hermes_home/tools/python/bin/python3" -I -c "
# $hermes_home/hermes-agent-dev hermes_cli gateway
import os, sys, time
f = open(sys.argv[1], 'w')
open(sys.argv[2], 'w').write(str(os.getpid()))
time.sleep(30)
" "$hermes_home/state.db" "$test_tmp/second-gw-pid" &
second_gw_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/second-gw-pid ]] && break
  sleep 0.02
done
second_gw_pid=$(cat "$test_tmp/second-gw-pid")
run_remove && { kill -TERM "$second_gw_pid" 2>/dev/null || true; wait "$second_gw_job" 2>/dev/null || true; fail "removal must refuse rather than signal a second checkout's live gateway"; }
pid_running "$second_gw_pid" || { wait "$second_gw_job" 2>/dev/null || true; fail "removal must not signal a second checkout's live gateway"; }
kill -TERM "$second_gw_pid" 2>/dev/null || true
wait "$second_gw_job" 2>/dev/null || true
run_remove || fail "removal succeeds when another checkout shares ~/.hermes/installs" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $hermes_home/installs/$own_install_id && -d $hermes_home/installs/0123456789abcdef && -d $hermes_home/tools ]] ||
  fail "removal deletes only its own installs/<id> and preserves another checkout's install and shared tools"

# Fresh setup with an empty custom init.templateDir (omitting .git/description)
# must still record Omarchy ownership and clean up on removal.
new_home bootstrap-custom-git-template
mkdir -p "$test_tmp/empty-git-tpl"
GIT_CONFIG_PARAMETERS="'init.templateDir=$test_tmp/empty-git-tpl'" run_cli --now ||
  fail "fresh setup succeeds with an empty custom init.templateDir" "$(cat "$test_tmp/output")"
[[ ! -e $runtime/.git/description && -f $runtime/.git/omarchy-desktop-managed ]] ||
  fail "fresh setup records ownership even when init.templateDir omits .git/description"
run_remove || fail "removal cleans up checkout initialized with custom init.templateDir" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $test_home/.local/bin/hermes ]] ||
  fail "removal deletes checkout initialized with custom init.templateDir"

# If a competing installer populates $HERMES_HOME/hermes-agent while Omarchy's
# repository stage is cloning into its private sibling staging dir, atomic
# renameat2(RENAME_NOREPLACE) refuses cleanly without deleting, nesting into,
# or marking the competing checkout as Omarchy-owned.
new_home bootstrap-concurrent-checkout-not-claimed
git clone -q "$test_tmp/seed" "$test_home/preexisting"
git -C "$test_home/preexisting" checkout -q --detach "$release_commit"
printf 'competing-sentinel\n' >"$test_home/preexisting/competing.txt"
cp "$test_tmp/share/install.sh" "$test_tmp/share/install.sh.race-orig"
python3 - "$test_tmp/share/install.sh" "$test_home/preexisting" "$runtime" <<'PY'
from pathlib import Path
import sys
path, preexisting, live_rt = Path(sys.argv[1]), sys.argv[2], sys.argv[3]
text = path.read_text()
inject = f'mkdir -p "$(dirname {live_rt!r})"; mv {preexisting!r} {live_rt!r}\n'
path.write_text(text.replace('printf \'repository\\n\' >>"$OMARCHY_TEST_ROOT/stage-events"\n',
                             'printf \'repository\\n\' >>"$OMARCHY_TEST_ROOT/stage-events"\n' + inject, 1))
PY
run_cli --now && { mv "$test_tmp/share/install.sh.race-orig" "$test_tmp/share/install.sh"; fail "setup must stop when a competing checkout appears during repository staging"; }
mv "$test_tmp/share/install.sh.race-orig" "$test_tmp/share/install.sh"
grep -q 'Hermes appeared at' "$test_tmp/output" || fail "competing checkout refusal names the path" "$(cat "$test_tmp/output")"
[[ -f $runtime/competing.txt && ! -e $runtime/tree && ! -e $runtime/.git/omarchy-desktop-managed && ! -e $runtime/.git/omarchy-desktop-pending ]] ||
  fail "competing checkout is left intact, unnested, and unowned"
[[ -z $(find "$hermes_home" -maxdepth 1 -name '.hermes-clone-stage.*' -print) ]] ||
  fail "failed atomic publish cleans up clone staging dir"

# If the parent receives SIGTERM during foreground bootstrap after the checkout
# is created, its signal trap still records pending ownership; and if the retry
# seeds Desktop before hitting a PATH shadow, clearing the shadow promotes
# pending ownership even through the installed fast path.
new_home bootstrap-parent-sigterm-and-fast-path-promote
cp "$test_tmp/share/install.sh" "$test_tmp/share/install.sh.term-orig"
python3 - "$test_tmp/share/install.sh" <<'PY'
from pathlib import Path
import sys
path = Path(sys.argv[1])
text = path.read_text()
inject = 'touch "$OMARCHY_TEST_ROOT/bootstrap-cloned"; for (( i = 0; i < 100; i++ )); do [[ -e $OMARCHY_TEST_ROOT/release-bootstrap ]] && break; sleep 0.02; done; exit 143\n'
path.write_text(text.replace('.hermes-bootstrap-complete"\n', '.hermes-bootstrap-complete"\n' + inject, 1))
PY
rm -f "$test_tmp/bootstrap-cloned" "$test_tmp/release-bootstrap"
HOME="$test_home" HERMES_HOME="$hermes_home" PATH="$test_tmp/bin:$test_home/.local/bin:$PATH" \
  OMARCHY_TEST_ROOT="$test_tmp" OMARCHY_TEST_RELEASE_COMMIT="$release_commit" \
  bash "$test_tmp/bin/omarchy-install-hermes-cli" --now >"$test_tmp/output" 2>&1 &
boot_sig_pid=$!
for (( i = 0; i < 100; i++ )); do
  [[ -e $test_tmp/bootstrap-cloned ]] && break
  sleep 0.02
done
[[ -e $test_tmp/bootstrap-cloned ]] || { touch "$test_tmp/release-bootstrap"; wait "$boot_sig_pid" || true; mv "$test_tmp/share/install.sh.term-orig" "$test_tmp/share/install.sh"; fail "bootstrap hook did not reach post-clone pause"; }
kill -TERM "$boot_sig_pid"
wait "$boot_sig_pid" && { mv "$test_tmp/share/install.sh.term-orig" "$test_tmp/share/install.sh"; fail "parent SIGTERM during bootstrap must fail"; }
mv "$test_tmp/share/install.sh.term-orig" "$test_tmp/share/install.sh"
[[ -f $runtime/.git/omarchy-desktop-pending && ! -e $runtime/.git/omarchy-desktop-managed ]] ||
  fail "parent SIGTERM trap records pending ownership without marking managed"
printf '#!/bin/bash\necho shadow\n' >"$test_tmp/bin/hermes"
chmod +x "$test_tmp/bin/hermes"
run_cli --now && { rm -f "$test_tmp/bin/hermes"; fail "retry with shadowing hermes on PATH stops at settle_path"; }
rm -f "$test_tmp/bin/hermes"
[[ -f $native/Hermes && -f $runtime/.git/omarchy-desktop-pending && ! -e $runtime/.git/omarchy-desktop-managed ]] ||
  fail "retry stopped at PATH shadow keeps pending ownership until finalized"
run_cli --now || fail "fast path completes after clearing PATH shadow" "$(cat "$test_tmp/output")"
[[ -f $runtime/.git/omarchy-desktop-managed && ! -e $runtime/.git/omarchy-desktop-pending ]] ||
  fail "installed fast path promotes pending ownership to managed"
run_remove || fail "removal cleans up checkout promoted on installed fast path" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $test_home/.local/bin/hermes ]] ||
  fail "removal deletes checkout promoted through the installed fast path"

# If fresh bootstrap creates the checkout but the immediate runtime_ready probe
# fails, ownership is still recorded so a retry and later removal own it.
new_home remove-after-bootstrap-retry
cp "$test_tmp/share/install.sh" "$test_tmp/share/install.sh.retry-orig"
python3 - "$test_tmp/share/install.sh" <<'PY'
from pathlib import Path
import sys
path = Path(sys.argv[1])
text = path.read_text()
# On first bootstrap only (when flag absent), leave .hermes/bin/hermes non-executable so runtime_ready fails.
inject = 'if [[ ! -e $OMARCHY_TEST_ROOT/retry-once ]]; then touch "$OMARCHY_TEST_ROOT/retry-once"; chmod -x "$runtime/.hermes/bin/hermes"; fi\n'
path.write_text(text.replace('.hermes-bootstrap-complete"\n', '.hermes-bootstrap-complete"\n' + inject, 1))
PY
rm -f "$test_tmp/retry-once"
run_cli --now && { mv "$test_tmp/share/install.sh.retry-orig" "$test_tmp/share/install.sh"; fail "first run stops when runtime_ready fails right after bootstrap"; }
mv "$test_tmp/share/install.sh.retry-orig" "$test_tmp/share/install.sh"
[[ -f $runtime/.git/omarchy-desktop-managed ]] || fail "fresh bootstrap records ownership even when immediate runtime_ready probe fails"
chmod +x "$runtime/.hermes/bin/hermes"
run_cli --now || fail "retry completes setup after transient runtime_ready failure" "$(cat "$test_tmp/output")"
run_remove || fail "removal cleans up checkout after retry" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $test_home/.local/bin/hermes ]] || fail "removal deletes checkout created before a transient runtime_ready retry"

# A legacy (<0.23) install — whether CLI-only or self-built Desktop with
# apps/desktop/release/linux-unpacked/Hermes and a stale build stamp — lacks
# Omarchy's marker and must be preserved by removal.
new_home remove-standalone-legacy-cli
use_package "$legacy_release"
touch "$test_tmp/package-installed"
HOME="$test_home" HERMES_HOME="$hermes_home" bash "$test_tmp/share/install.sh" --dir "$runtime" --hermes-home "$hermes_home"
mkdir -p "$native/resources"
printf '#!/bin/bash\nexit 0\n' >"$native/Hermes"
chmod +x "$native/Hermes"
printf 'self-built legacy app\n' >"$native/resources/app.asar"
printf 'stale build stamp\n' >"$hermes_home/desktop-build-stamp.json"
run_remove || fail "removal succeeds beside a standalone legacy install" "$(cat "$test_tmp/output")"
[[ -f $runtime/venv/bin/hermes && -f $native/Hermes && -f $test_home/.local/bin/hermes ]] ||
  fail "removal preserves a standalone legacy install (even with self-built Desktop and a stale build stamp)"
use_package "$current_release"

# A fresh --now that installs the runtime and seeds Desktop before failing on a
# shadowing hermes earlier on PATH still owns that runtime so removal cleans it up.
new_home remove-after-path-conflict
printf '#!/bin/bash\necho shadow\n' >"$test_tmp/bin/hermes"
chmod +x "$test_tmp/bin/hermes"
run_cli --now && { rm -f "$test_tmp/bin/hermes"; fail "fresh setup with shadowing hermes on PATH stops at settle_path"; }
rm -f "$test_tmp/bin/hermes"
[[ -f $runtime/.hermes-bootstrap-complete && -f $test_home/.local/bin/hermes ]] || fail "fresh setup wrote runtime and launcher before PATH refusal"
run_remove || fail "omarchy-remove-ai-hermes cleans up after a PATH-conflicted fresh setup" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $test_home/.local/bin/hermes ]] || fail "removal cleans up the runtime and launcher created before a PATH conflict"

# A standalone checkout without a bootstrap marker is not owned by Hermes
# Desktop, whether ~/.hermes/hermes-agent or ~/.hermes itself is a symlink, so
# removal must keep its gateway unit.
new_home remove-standalone-gateway
mkdir -p "$test_home/standalone-checkout/venv/bin" "$hermes_home" "$test_home/.config/systemd/user"
ln -s "$test_home/standalone-checkout" "$runtime"
printf '[Service]\nExecStart="%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$test_home/standalone-checkout" >"$test_home/.config/systemd/user/hermes-gateway.service"
run_remove || fail "omarchy-remove-ai-hermes succeeds beside an unowned linked checkout" "$(cat "$test_tmp/output")"
[[ -f $test_home/.config/systemd/user/hermes-gateway.service ]] || fail "removal keeps a standalone gateway unit for an unowned linked checkout"

new_home remove-standalone-linked-home-gateway
mkdir -p "$test_home/standalone-home/hermes-agent/venv/bin" "$test_home/.config/systemd/user"
ln -s "$test_home/standalone-home" "$hermes_home"
printf '[Service]\nExecStart="%s/standalone-home/hermes-agent/venv/bin/python" -m hermes_cli.main gateway run\n' "$test_home" >"$test_home/.config/systemd/user/hermes-gateway.service"
run_remove || fail "omarchy-remove-ai-hermes succeeds beside an unowned linked ~/.hermes" "$(cat "$test_tmp/output")"
[[ -f $test_home/.config/systemd/user/hermes-gateway.service ]] || fail "removal keeps a standalone gateway unit when ~/.hermes is symlinked without a bootstrap marker"
pass "removal cleans up linked-runtime and apostrophe-home launchers while keeping foreign ones, shared-tool jobs, and standalone installs"

# A foreign launcher that changes between the initial backup and publish_commands
# is saved into its own backup dir before being replaced.
new_home current-late-foreign
mkdir -p "$test_home/.local/bin"
initial_foreign="#!/bin/bash
exec /usr/local/bin/initial-hermes \"\$@\""
late_foreign="#!/bin/bash
exec /usr/local/bin/late-hermes \"\$@\""
printf '%s\n' "$initial_foreign" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
cp "$test_tmp/share/install.sh" "$test_tmp/share/install.sh.orig"
python3 - "$test_tmp/share/install.sh" "$late_foreign" "$test_home/.local/bin/hermes" <<'PY'
from pathlib import Path
import shlex
import sys
path, late, live_target = Path(sys.argv[1]), sys.argv[2], sys.argv[3]
text = path.read_text()
inject = f'printf "%s\\n" {shlex.quote(late)} >{shlex.quote(live_target)}\nchmod +x {shlex.quote(live_target)}\n'
path.write_text(text.replace('printf \'bootstrap\\n\' >>"$OMARCHY_TEST_ROOT/events"\n',
                             'printf \'bootstrap\\n\' >>"$OMARCHY_TEST_ROOT/events"\n' + inject, 1))
PY
run_cli --now || fail "late foreign launcher during bootstrap is superseded cleanly" "$(cat "$test_tmp/output")"
mv "$test_tmp/share/install.sh.orig" "$test_tmp/share/install.sh"
grep -lF initial-hermes "$test_home/.local/bin/".hermes-before-desktop.*/hermes >/dev/null 2>&1 || fail "initial foreign launcher is kept in backup"
grep -lF late-hermes "$test_home/.local/bin/".hermes-before-desktop.*/hermes >/dev/null 2>&1 || fail "late-changing foreign launcher is also saved in backup"
own_command .hermes/bin || fail "current runtime command supersedes late foreign launcher"

mid_foreign="#!/bin/bash
exec /usr/local/bin/mid-products-hermes \"\$@\""
cat >"$runtime/scripts/install.sh" <<MID
#!/bin/bash
printf '%s\n' $(printf '%q' "$mid_foreign") >$(printf '%q' "$test_home/.local/bin/hermes")
chmod +x $(printf '%q' "$test_home/.local/bin/hermes")
exit 6
MID
chmod +x "$runtime/scripts/install.sh"
printf '%s\n' "$foreign_hermes" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
run_cli --now && fail "failed products with mid-run foreign launcher stops"
[[ $(cat "$test_home/.local/bin/hermes") == "$mid_foreign" ]] || fail "rollback does not clobber a foreign launcher that arrived during products"
git -C "$runtime" checkout -q -- scripts/install.sh

# Legacy path publication also stages existing commands and rolls them back on
# failure without clobbering a concurrent foreign launcher.
use_package "$legacy_release"
new_home legacy-publish-rollback
run_cli --now || fail "legacy-publish-rollback fixture sets up" "$(cat "$test_tmp/output")"
printf '%s\n' "$foreign_hermes" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
cat >"$runtime/scripts/install.sh" <<'FAIL_PATH'
#!/bin/bash
# --force-commit (legacy contract marker)
exit 6
FAIL_PATH
chmod +x "$runtime/scripts/install.sh"
run_cli --now && fail "failed legacy path stage stops"
[[ $(cat "$test_home/.local/bin/hermes") == "$foreign_hermes" ]] || fail "failed legacy path stage restores the pre-existing foreign launcher"
cat >"$runtime/scripts/install.sh" <<MID_LEGACY
#!/bin/bash
# --force-commit (legacy contract marker)
printf '%s\n' $(printf '%q' "$mid_foreign") >$(printf '%q' "$test_home/.local/bin/hermes")
chmod +x $(printf '%q' "$test_home/.local/bin/hermes")
exit 6
MID_LEGACY
chmod +x "$runtime/scripts/install.sh"
run_cli --now && fail "failed legacy path stage with mid-run foreign launcher stops"
[[ $(cat "$test_home/.local/bin/hermes") == "$mid_foreign" ]] || fail "legacy path rollback does not clobber a mid-run foreign launcher"
git -C "$runtime" checkout -q -- scripts/install.sh
use_package "$current_release"
pass "interrupted or failed publication stops descendants, saves late launchers, and preserves concurrent foreign ones"

# A runtime keeps the contract of the release it is at, whatever the package
# has moved to: one set up by the installer before, under the current package,
# gets its command back from its own path stage, which the package's lacks.
use_package "$legacy_release"
new_home legacy-runtime
run_cli --now || fail "legacy runtime fixture sets up" "$(cat "$test_tmp/output")"
use_package "$current_release"
rm "$test_home/.local/bin/hermes"
: >"$test_tmp/events"
run_cli --now || fail "an earlier runtime's command is restored under the current package" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == path ]] || fail "an earlier runtime's command comes from its own path stage" "$(cat "$test_tmp/events")"
own_command venv/bin || fail "the earlier runtime's own command is back" "$(cat "$test_home/.local/bin/hermes")"
run_cli --check || fail "--check follows the earlier runtime under the current package"
pass "a runtime from the installer before gets its command back from its own installer under the current package"

# And the other way: a runtime that has moved on to the current layout, past a
# package still at the release before, is finished rather than half set up.
new_home current-runtime
run_cli --now || fail "current runtime fixture sets up" "$(cat "$test_tmp/output")"
use_package "$legacy_release"
: >"$test_tmp/events"
run_cli --now || fail "a current runtime past an earlier package is accepted" "$(cat "$test_tmp/output")"
[[ ! -s $test_tmp/events ]] || fail "a current runtime past an earlier package is set up again" "$(cat "$test_tmp/events")"
# With its command there --now never looks at the runtime; without it, the
# runtime has to count as finished for its own products stage to be asked.
rm "$test_home/.local/bin/hermes"
run_cli --now || fail "a current runtime past an earlier package gets its command back" "$(cat "$test_tmp/output")"
! grep -q 'Hermes setup is incomplete' "$test_tmp/output" || fail "a current runtime is not called incomplete for having no venv"
[[ $(cat "$test_tmp/events") == products ]] || fail "a current runtime's command comes from its own products stage under an earlier package" "$(cat "$test_tmp/events")"
own_command .hermes/bin || fail "the current runtime's own command is back under an earlier package" "$(cat "$test_home/.local/bin/hermes")"
[[ $(git -C "$runtime" rev-parse HEAD) == "$current_release" ]] || fail "a current runtime past an earlier package is not moved"
pass "a current runtime past an earlier package is accepted, and repaired by its own installer"

# A checkout that has lost its installer is taken to follow the package's in
# everything decided after setup, not only for its commands: here the seeded
# app is gone too, so the stamp that goes with seeding is the package's call.
new_home legacy-lost-installer
run_cli --now || fail "legacy lost-installer fixture sets up" "$(cat "$test_tmp/output")"
rm -rf "$native"
rm "$runtime/scripts/install.sh" "$test_home/.local/bin/hermes"
: >"$test_tmp/events"
run_cli --now || fail "an earlier runtime without its installer or its app is repaired" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == $'path\nbuild-stamp\ntheme-stop\ntheme-start' ]] ||
  fail "the packaged installer's path stage and the build stamp follow the package's contract" "$(cat "$test_tmp/events")"
own_command venv/bin || fail "the command of an earlier runtime without its installer is its own" "$(cat "$test_home/.local/bin/hermes")"
[[ -f $native/resources/app.asar ]] || fail "the app is seeded again beside a runtime without its installer"
[[ $(git -C "$runtime" symbolic-ref --short HEAD) == main && $(git -C "$runtime" rev-parse main) == "$release_commit" ]] || fail "main stays at the release beside a runtime without its installer"
run_cli --check || fail "--check follows an earlier runtime repaired by the packaged installer"
pass "an earlier runtime that lost its installer and its app is repaired by the package's contract, build stamp included"

# The installer before writes the path as it is, between double quotes, so an
# apostrophe in the Hermes home reaches its launcher without being respelled.
new_home legacy-apostrophe
hermes_home="$test_home/Hermes's/.hermes"
runtime="$hermes_home/hermes-agent"
run_cli --now || fail "the installer before sets up a home with an apostrophe in its path" "$(cat "$test_tmp/output")"
grep -qF "\"$runtime/venv/bin/hermes\"" "$test_home/.local/bin/hermes" || fail "the earlier launcher carries the apostrophe as it is" "$(cat "$test_home/.local/bin/hermes")"
run_cli --check || fail "--check follows an earlier launcher with an apostrophe in the home"
: >"$test_tmp/events"
run_cli --now || fail "a finished earlier install under a home with an apostrophe is accepted" "$(cat "$test_tmp/output")"
[[ ! -s $test_tmp/events ]] || fail "an earlier launcher with an apostrophe in the home is written again" "$(cat "$test_tmp/events")"
pass "an earlier launcher that carries an apostrophe in the Hermes home as it is, is the runtime's own"

# Real 2026.9.7 installs launch through "$runtime/venv/bin/python" "$runtime/hermes"
# rather than venv/bin/hermes directly; both legacy forms count as ours.
new_home legacy-real-2026-9-7-launcher
run_cli --now || fail "real 2026.9.7 launcher fixture sets up" "$(cat "$test_tmp/output")"
cat >"$runtime/hermes" <<'PY'
import sys
if "--version" in sys.argv:
    print("hermes-agent 2026.9.7")
elif "chat" in sys.argv and "--help" in sys.argv:
    print("usage: hermes chat [--tui] [-q QUERY | --query QUERY]")
PY
cat >"$test_home/.local/bin/hermes" <<SH
#!/usr/bin/env bash
unset PYTHONPATH
unset PYTHONHOME
exec "$runtime/venv/bin/python" "$runtime/hermes" "\$@"
SH
chmod +x "$test_home/.local/bin/hermes"
run_cli --check || fail "real 2026.9.7 python-entrypoint launcher passes --check"
: >"$test_tmp/events"
run_cli --now || fail "real 2026.9.7 python-entrypoint launcher is accepted as finished" "$(cat "$test_tmp/output")"
[[ ! -s $test_tmp/events ]] || fail "real 2026.9.7 python-entrypoint launcher is not rewritten" "$(cat "$test_tmp/events")"
pass "real 2026.9.7 venv/bin/python + runtime/hermes launchers pass ownership checks"

# Mixed-contract recovery: a runtime whose scripts/install.sh is missing refuses
# cleanly without deleting existing commands when the installed package speaks
# the other contract, and runtime_ready follows the runtime's contract rather
# than letting a stale file from the other layout mask or fake readiness.
use_package "$legacy_release"
new_home mixed-legacy-missing-installer
run_cli --now || fail "mixed legacy fixture sets up" "$(cat "$test_tmp/output")"
# A stale non-executable .hermes/bin/hermes beside a working legacy venv does
# not mask the legacy runtime under the current package.
use_package "$current_release"
mkdir -p "$runtime/.hermes/bin"
printf 'stale\n' >"$runtime/.hermes/bin/hermes"
rm "$test_home/.local/bin/hermes"
: >"$test_tmp/events"
run_cli --now || fail "a stale non-executable .hermes launcher does not mask a working legacy runtime" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == path ]] || fail "the legacy runtime still repairs via its own path stage" "$(cat "$test_tmp/events")"
# Even with an executable stale .hermes/bin/hermes still present and
# scripts/install.sh missing, HEAD:scripts/install.sh still resolves the legacy
# contract so the current package's products stage is refused.
chmod +x "$runtime/.hermes/bin/hermes"
rm "$runtime/scripts/install.sh"
printf '%s\n' "$foreign_hermes" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
: >"$test_tmp/events"
run_cli --now && fail "a legacy runtime missing scripts/install.sh refuses the current package installer"
grep -q 'missing scripts/install.sh' "$test_tmp/output" || fail "missing-installer contract mismatch is explained" "$(cat "$test_tmp/output")"
[[ $(cat "$test_home/.local/bin/hermes") == "$foreign_hermes" ]] || fail "a contract mismatch refusal leaves the live command untouched"
[[ ! -s $test_tmp/events ]] || fail "a contract mismatch refusal runs no installer stage" "$(cat "$test_tmp/events")"

# And in reverse: a current runtime with a leftover venv/ and missing
# .hermes/bin/hermes is not treated as ready, and a current runtime missing
# scripts/install.sh refuses the legacy package installer.
new_home mixed-current-missing-installer
run_cli --now || fail "mixed current fixture sets up" "$(cat "$test_tmp/output")"
use_package "$legacy_release"
rm "$runtime/scripts/install.sh"
printf '%s\n' "$foreign_hermes" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
: >"$test_tmp/events"
run_cli --now && fail "a current runtime missing scripts/install.sh refuses the legacy package installer"
grep -q 'missing scripts/install.sh' "$test_tmp/output" || fail "reverse missing-installer contract mismatch is explained" "$(cat "$test_tmp/output")"
[[ $(cat "$test_home/.local/bin/hermes") == "$foreign_hermes" ]] || fail "reverse contract mismatch refusal leaves the live command untouched"
[[ ! -s $test_tmp/events ]] || fail "reverse contract mismatch refusal runs no installer stage" "$(cat "$test_tmp/events")"
use_package "$current_release"
git -C "$runtime" checkout -q -- scripts/install.sh
rm "$runtime/.hermes/bin/hermes"
mkdir -p "$runtime/venv/bin"
ln -s /usr/bin/python3 "$runtime/venv/bin/python"
printf '#!/bin/bash\necho "hermes 0.0.0"\n' >"$runtime/venv/bin/hermes"
chmod +x "$runtime/venv/bin/hermes"
printf 'local edit\n' >"$runtime/README-dirty"
run_cli --now && fail "a leftover venv does not mask a missing .hermes/bin/hermes on a current runtime"
grep -q 'Hermes setup is incomplete' "$test_tmp/output" || fail "a current runtime missing .hermes/bin/hermes is reported incomplete" "$(cat "$test_tmp/output")"
pass "mixed-contract recovery rejects incompatible fallback installers and probes only the runtime's own layout"

# Round 35 safety & edge-case regressions:
# 1. Git-ignored user files (.env, data/, .hermes/plans/) and release-shaped
#    private annotated tags (v9.9.9) prevent automatic runtime deletion.
use_package "$current_release"
new_home remove-gitignored-user-data-and-release-tag
run_cli --now || fail "gitignored user data fixture sets up" "$(cat "$test_tmp/output")"
printf 'SECRET=1\n' >"$runtime/.env"
run_remove || fail "removal runs with gitignored .env" "$(cat "$test_tmp/output")"
[[ -d $runtime && -f $runtime/.env ]] || fail "automatic removal preserves gitignored .env inside checkout"
rm -f "$runtime/.env"
mkdir -p "$runtime/.hermes/plans"
printf 'my plan\n' >"$runtime/.hermes/plans/plan.md"
run_remove || fail "removal runs with .hermes/plans/" "$(cat "$test_tmp/output")"
[[ -d $runtime && -f $runtime/.hermes/plans/plan.md ]] || fail "automatic removal preserves .hermes/plans/ inside checkout"
rm -rf "$runtime/.hermes/plans"
git -C "$runtime" -c user.name=Test -c user.email=test@example.invalid tag -a v9.9.9 -m "private local note" HEAD
run_remove || fail "removal runs with release-shaped private annotated tag" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "automatic removal preserves release-shaped private annotated tag added after setup"
git -C "$runtime" tag -d v9.9.9 >/dev/null
run_remove || fail "removal deletes clean checkout once private data/tag are gone" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] || fail "clean checkout is deleted once gitignored user data and local tag are cleared"

# 2. Sibling installs under ~/.hermes/installs/ preserve ~/.hermes/node,
#    ~/.hermes/bootstrap-cache, ~/.hermes/tools, and ~/.local/bin/node, and
#    non-Hermes user files in ~/.hermes/bin are never deleted automatically.
new_home remove-sibling-preserves-shared-dirs-and-user-bin
run_cli --now || fail "sibling shared dirs fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id" "$hermes_home/installs/abcdef0123456789" \
  "$hermes_home/node/bin" "$hermes_home/bootstrap-cache" "$hermes_home/tools" "$hermes_home/bin"
printf 'keep-node\n' >"$hermes_home/node/bin/node"
printf 'keep-cache\n' >"$hermes_home/bootstrap-cache/file"
printf '#!/bin/sh\necho user-tool\n' >"$hermes_home/bin/my-user-tool"
ln -s "$hermes_home/node/bin/node" "$test_home/.local/bin/node"
run_remove || fail "removal succeeds with sibling install and user file in ~/.hermes/bin" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $hermes_home/installs/$own_install_id ]] || fail "own checkout and install id are removed"
[[ -f $hermes_home/node/bin/node && -f $hermes_home/bootstrap-cache/file && -d $hermes_home/tools && -L $test_home/.local/bin/node && -f $hermes_home/bin/my-user-tool ]] ||
  fail "sibling install preserves shared node/bootstrap-cache/tools/node-link and user files in ~/.hermes/bin"

# 3. Custom HERMES_HOME containing generic non-Hermes dirs (downloads/, or
#    config.yaml in a non-Hermes-named workspace) is never deleted on confirm.
new_home remove-custom-home-generic-names-kept
shared_ws="$test_home/project-workspace"
mkdir -p "$shared_ws/downloads"
printf 'important\n' >"$shared_ws/downloads/report.pdf"
OMARCHY_TEST_HOME="$shared_ws" run_cli --now || fail "custom workspace fixture sets up" "$(cat "$test_tmp/output")"
printf 'app: mine\n' >"$shared_ws/config.yaml"
mkdir -p "$test_home/.config/Hermes"
printf 'creds\n' >"$test_home/.config/Hermes/settings.json"
OMARCHY_TEST_HOME="$shared_ws" run_confirm_remove all || fail "interactive removal runs on custom workspace" "$(cat "$test_tmp/output")"
[[ ! -e $shared_ws/hermes-agent && -f $shared_ws/downloads/report.pdf && -f $shared_ws/config.yaml && ! -e $test_home/.config/Hermes ]] ||
  fail "custom workspace keeps unrelated downloads and config.yaml while removing settings"

# 4. Symlinked hermes-agent pointing beneath ~/.config/Hermes unlinked by
#    runtime cleanup still blocks ~/.config/Hermes deletion at settings prompt.
new_home remove-unlinked-rt-symlink-under-config
run_cli --now || fail "linked checkout under config fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/Hermes"
mv "$runtime" "$test_home/.config/Hermes/moved-checkout"
ln -s "$test_home/.config/Hermes/moved-checkout" "$runtime"
run_confirm_remove all || fail "interactive removal runs with linked checkout under ~/.config/Hermes" "$(cat "$test_tmp/output")"
[[ -d $test_home/.config/Hermes/moved-checkout && ! -e $hermes_home ]] ||
  fail "settings cleanup preserves ~/.config/Hermes when runtime cleanup unlinked a checkout pointing beneath it"

# 5. Replacing ~/.hermes (no checkout in either) or ~/.config/Hermes while
#    gum confirm is open is caught by (dev, ino) and preserved.
new_home remove-swapped-empty-home-and-config-during-prompt
run_cli --now || fail "swapped empty home fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/Hermes"
printf 'orig\n' >"$test_home/.config/Hermes/orig.txt"
cat >"$test_tmp/bin/gum" <<GUM
#!/bin/bash
if [[ \$* == *"delete"* || \$* == *"Also delete"* || \$* == *"hermes.deleteData"* ]]; then
  rm -rf "$hermes_home" "$test_home/.config/Hermes"
  mkdir -p "$hermes_home" "$test_home/.config/Hermes"
  printf 'replacement-home\n' >"$hermes_home/new.txt"
  printf 'replacement-cfg\n' >"$test_home/.config/Hermes/new.txt"
  exit 0
fi
exit 1
GUM
chmod +x "$test_tmp/bin/gum"
run_confirm_remove keep-gum || fail "removal with swapped home/config during prompt completes cleanly" "$(cat "$test_tmp/output")"
[[ -f $hermes_home/new.txt && -f $test_home/.config/Hermes/new.txt ]] ||
  fail "replacement ~/.hermes and ~/.config/Hermes created during gum confirm must be preserved"

# 6. XDG_DATA_HOME systemd user drop-ins override ExecStart (preserving a
#    standalone gateway), %h specifiers match this runtime, and failed
#    omarchy-pkg-drop leaves the managed gateway unit intact.
new_home remove-xdg-data-dropin-percent-h-and-pkg-drop-fail
run_cli --now || fail "xdg data dropin fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user" "$test_home/.local/share/systemd/user/hermes-gateway-overridden.service.d"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-overridden.service"
printf '[Service]\nExecStart=\nExecStart=/usr/local/bin/standalone-gateway\n' >"$test_home/.local/share/systemd/user/hermes-gateway-overridden.service.d/override.conf"
printf '[Service]\nExecStart="%%h/.hermes/hermes-agent/.hermes/bin/hermes" gateway run\n' >"$test_home/.config/systemd/user/hermes-gateway-percenth.service"
OMARCHY_TEST_DROP_FAIL=1 XDG_DATA_HOME="$test_home/.local/share" run_remove && fail "failed omarchy-pkg-drop must stop removal"
[[ -f $test_home/.config/systemd/user/hermes-gateway-percenth.service && -f $test_home/.config/systemd/user/hermes-gateway-overridden.service ]] ||
  fail "failed omarchy-pkg-drop must leave managed gateway units intact on disk"
XDG_DATA_HOME="$test_home/.local/share" run_remove || fail "removal succeeds after package drop recovers" "$(cat "$test_tmp/output")"
[[ ! -e $test_home/.config/systemd/user/hermes-gateway-percenth.service && -f $test_home/.config/systemd/user/hermes-gateway-overridden.service ]] ||
  fail "%%h gateway unit is removed while XDG_DATA_HOME drop-in preserves overridden standalone gateway"

# 7. Restoring a missing CLI launcher beside a healthy unpacked Desktop app
#    uses source_completion.py without --desktop (never runs --stage products
#    desktop rebuild), and retrying an incomplete current setup skips repository.
new_home repair-cli-without-desktop-rebuild-and-skip-repo
run_cli --now || fail "cli repair without desktop rebuild fixture sets up" "$(cat "$test_tmp/output")"
cat >"$runtime/hermes_cli/source_completion.py" <<'PY'
import os, shlex, sys
from pathlib import Path
assert "--source" in sys.argv, sys.argv
assert "--desktop" not in sys.argv, f"unexpected --desktop rebuild: {sys.argv}"
rt = Path(sys.argv[sys.argv.index("--source") + 1]).resolve()
bin_dir = Path.home() / ".local" / "bin"
bin_dir.mkdir(parents=True, exist_ok=True)
for name in ("hermes", "hermes-agent", "hermes-acp"):
    p = bin_dir / name
    if name == "hermes-agent":
        p.write_text(f"#!/bin/sh\nexec {shlex.quote(str(rt / '.hermes/bin/hermes'))} --run-module run_agent \"$@\"\n")
    else:
        p.write_text(f"#!/bin/sh\nexec {shlex.quote(str(rt / '.hermes/bin' / name))} \"$@\"\n")
    p.chmod(0o755)
(Path(os.environ["OMARCHY_TEST_ROOT"]) / "events").open("a").write("source-completion-no-desktop\n")
PY
rm -f "$test_home/.local/bin/hermes"
: >"$test_tmp/events"
OMARCHY_TEST_PRODUCTS_FAIL=1 run_cli --now || fail "missing CLI launcher restores via source_completion.py without --desktop" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == "source-completion-no-desktop" ]] || fail "CLI repair ran without --stage products desktop rebuild" "$(cat "$test_tmp/events")"

# Incomplete current setup retry skips repository stage so a local branch is untouched.
new_home retry-incomplete-current-skips-repo
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q -b user-branch "$release_commit"
git -C "$runtime" checkout -q --detach "$release_commit"
rm -f "$test_tmp/stage-events"
run_cli --now || fail "retry of incomplete current checkout succeeds" "$(cat "$test_tmp/output")"
[[ ! -e $test_tmp/stage-events ]] && [[ $(git -C "$runtime" rev-parse user-branch) == "$release_commit" ]] ||
  fail "retry of incomplete current checkout skips repository stage and keeps local branches untouched"

# 8. A 0-byte or truncated partial legacy launcher left by a failing write is
#    replaced by rollback so the previous launcher is restored automatically.
use_package "$legacy_release"
new_home legacy-partial-launcher-rollback
run_cli --now || fail "partial legacy launcher fixture sets up" "$(cat "$test_tmp/output")"
prev_foreign="#!/bin/bash
exec /usr/local/bin/prev-foreign-hermes \"\$@\""
printf '%s\n' "$prev_foreign" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
cat >"$runtime/scripts/install.sh" <<'PARTIAL'
#!/bin/bash
# --force-commit
printf '#!/bin/bash\nunset PYTHONPATH\nexec "' >"$HOME/.local/bin/hermes"
exit 9
PARTIAL
chmod +x "$runtime/scripts/install.sh"
run_cli --now && fail "partial legacy write failure must fail"
[[ $(cat "$test_home/.local/bin/hermes") == "$prev_foreign" ]] ||
  fail "truncated partial legacy launcher is rolled back to previous launcher" "$(cat "$test_home/.local/bin/hermes")"

# 9. Manually started gateway via bare `python "$runtime/venv/bin/hermes"` inside an
#    activated legacy venv is recognized as Hermes (stopped, not refused).
new_home remove-activated-venv-bare-python-gateway
run_cli --now || fail "activated venv gateway fixture sets up" "$(cat "$test_tmp/output")"
rm -f "$test_tmp/act-gw-pid"
(
  cd "$runtime"
  VIRTUAL_ENV="$runtime/venv" PATH="$runtime/venv/bin:$PATH" exec -a python python3 "$runtime/venv/bin/hermes" --test-sleep "$test_tmp/act-gw-pid"
) &
act_gw_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/act-gw-pid ]] && break
  sleep 0.02
done
act_gw_pid=$(cat "$test_tmp/act-gw-pid")
run_remove || { kill -TERM "$act_gw_pid" 2>/dev/null || true; wait "$act_gw_job" 2>/dev/null || true; fail "removal stops manually started bare-python gateway in activated venv" "$(cat "$test_tmp/output")"; }
wait "$act_gw_job" 2>/dev/null || true
[[ ! -e $runtime ]] || fail "checkout removed after stopping bare-python gateway in activated venv"
use_package "$current_release"
pass "Round 35 safety regressions (staged clone race, gitignored data, shared dirs, custom home, prompt swap, linked checkout under config, systemd XDG_DATA_HOME/%h, partial rollback, activated venv)"

# Round 36 safety & coverage regressions:
# 1. Direct current-package launcher repair exercises pm.environments +
#    UpdateLock + publish_launchers without invoking source_completion or
#    --stage products.
new_home repair-cli-direct-publish-launchers
run_cli --now || fail "direct publish_launchers fixture sets up" "$(cat "$test_tmp/output")"
cat >"$runtime/pm/environments.py" <<'PY'
import os, sys
from pathlib import Path
def project_python(root):
    return Path(sys.executable)
def activation_environment(root):
    return dict(os.environ)
def activate_dependencies(root):
    pass
PY
cat >"$runtime/hermes_cli/update_lock.py" <<'PY'
class UpdateLock:
    def __init__(self, install_root):
        self.install_root = install_root
    def acquire(self):
        return True
    def release(self):
        pass
PY
cat >"$runtime/hermes_cli/venv_sync.py" <<'PY'
import os, shlex
from pathlib import Path
def publish_launchers(root):
    rt = Path(root).resolve()
    bin_dir = Path.home() / ".local" / "bin"
    bin_dir.mkdir(parents=True, exist_ok=True)
    for name in ("hermes", "hermes-agent", "hermes-acp"):
        p = bin_dir / name
        if name == "hermes-agent":
            p.write_text(f"#!/bin/sh\nexec {shlex.quote(str(rt / '.hermes/bin/hermes'))} --run-module run_agent \"$@\"\n")
        else:
            p.write_text(f"#!/bin/sh\nexec {shlex.quote(str(rt / '.hermes/bin' / name))} \"$@\"\n")
        p.chmod(0o755)
    (Path(os.environ["OMARCHY_TEST_ROOT"]) / "events").open("a").write("direct-publish-launchers\n")
PY
rm -f "$test_home/.local/bin/hermes"
: >"$test_tmp/events"
OMARCHY_TEST_PRODUCTS_FAIL=1 run_cli --now || fail "missing CLI launcher restores via direct publish_launchers" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/events") == "direct-publish-launchers" ]] || fail "direct publish_launchers path ran cleanly" "$(cat "$test_tmp/events")"

# 2. Previously patched runtime whose launcher/env broke still recovers cleanly.
new_home recover-patched-broken-runtime
run_cli --now || fail "patched broken runtime fixture sets up" "$(cat "$test_tmp/output")"
rm -f "$runtime/.hermes/bin/hermes" "$runtime/.hermes-bootstrap-complete"
run_cli --now || fail "retry recovers a previously patched broken runtime" "$(cat "$test_tmp/output")"
[[ -x $runtime/.hermes/bin/hermes && $(cat "$runtime/runtime.txt") == after ]] ||
  fail "recovered runtime keeps its patch and executable launcher"

# 3. Private tag created while setup is pending is never absorbed into
#    omarchy-desktop-tags on retry, and user files dropped into
#    apps/desktop/release/ or .cache/ block automatic deletion.
new_home pending-tag-and-generated-dir-user-files
cp "$test_tmp/share/install.sh" "$test_tmp/share/install.sh.pend-orig"
python3 - "$test_tmp/share/install.sh" <<'PY'
from pathlib import Path
import sys
p = Path(sys.argv[1])
p.write_text(p.read_text().replace('.hermes-bootstrap-complete"\n', '.hermes-bootstrap-complete"\nexit 143\n', 1))
PY
run_cli --now && { mv "$test_tmp/share/install.sh.pend-orig" "$test_tmp/share/install.sh"; fail "pending tag fixture first run must fail"; }
mv "$test_tmp/share/install.sh.pend-orig" "$test_tmp/share/install.sh"
git -C "$runtime" -c user.name=Test -c user.email=test@example.invalid tag -a v8.8.8 -m "added while pending" HEAD
run_cli --now || fail "retry promotes pending checkout without absorbing new tag" "$(cat "$test_tmp/output")"
run_remove || fail "removal runs with tag added while pending" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "private tag created while checkout was pending must not be auto-deleted"
git -C "$runtime" tag -d v8.8.8 >/dev/null
printf 'my backup\n' >"$runtime/apps/desktop/release/my-backup.tar.gz"
run_remove || fail "removal runs with user file in apps/desktop/release" "$(cat "$test_tmp/output")"
[[ -f $runtime/apps/desktop/release/my-backup.tar.gz ]] || fail "user file in apps/desktop/release/ must block auto-deletion"
rm -f "$runtime/apps/desktop/release/my-backup.tar.gz"
mkdir -p "$runtime/.cache"
printf 'user note\n' >"$runtime/.cache/notes.txt"
run_remove || fail "removal runs with user file in .cache/" "$(cat "$test_tmp/output")"
[[ -f $runtime/.cache/notes.txt ]] || fail "user file in .cache/ must block auto-deletion"
rm -rf "$runtime/.cache"
run_remove || fail "clean checkout deletes once user files and pending tag are removed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] || fail "clean checkout removed cleanly"

# 4. Systemd drop-in precedence ($XDG_CONFIG_HOME overrides $XDG_RUNTIME_DIR),
#    `env -C $runtime /usr/local/bin/other` is not treated as Hermes, and
#    failed omarchy-pkg-drop restarts an active paused gateway unit.
new_home remove-systemd-precedence-envc-and-restart
run_cli --now || fail "systemd precedence fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/hermes-gateway-prec.service.d" "$test_home/run/systemd/user/hermes-gateway-prec.service.d"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-prec.service"
printf '[Service]\nExecStart=\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/run/systemd/user/hermes-gateway-prec.service.d/10-override.conf"
printf '[Service]\nExecStart=\nExecStart=/usr/local/bin/standalone-wins\n' >"$test_home/.config/systemd/user/hermes-gateway-prec.service.d/10-override.conf"
printf '[Service]\nExecStart=/usr/bin/env -C "%s" /usr/local/bin/unrelated-worker\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-envc.service"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-active.service"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.orig"
rm -f "$test_tmp/r36-active-stopped"
cat >"$test_tmp/bin/systemctl" <<'MOCK'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$OMARCHY_TEST_ROOT/systemctl-log"
if [[ $2 == "is-active" && $3 == "hermes-gateway-active.service" ]]; then
  if [[ ! -e $OMARCHY_TEST_ROOT/r36-active-stopped ]]; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ $2 == "is-active" ]]; then
  echo "inactive"
  exit 3
fi
if [[ $2 == "stop" && $3 == "hermes-gateway-active.service" ]]; then
  touch "$OMARCHY_TEST_ROOT/r36-active-stopped"
  exit 0
fi
if [[ $2 == "start" && $3 == "hermes-gateway-active.service" ]]; then
  rm -f "$OMARCHY_TEST_ROOT/r36-active-stopped"
  exit 0
fi
if [[ $2 == "show" && " $* " == *" hermes-gateway-active.service"* ]]; then
  printf 'MainPID=0\nControlGroup=\n'
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
rm -f "$test_tmp/systemctl-log"
OMARCHY_TEST_DROP_FAIL=1 XDG_RUNTIME_DIR="$test_home/run" run_remove && { mv "$test_tmp/bin/systemctl.orig" "$test_tmp/bin/systemctl"; fail "failed drop stops removal"; }
grep -qx 'systemctl --user stop hermes-gateway-active.service' "$test_tmp/systemctl-log" &&
  grep -qx 'systemctl --user start hermes-gateway-active.service' "$test_tmp/systemctl-log" ||
  { mv "$test_tmp/bin/systemctl.orig" "$test_tmp/bin/systemctl"; fail "failed omarchy-pkg-drop pauses and restarts active managed gateway" "$(cat "$test_tmp/systemctl-log")"; }
mv "$test_tmp/bin/systemctl.orig" "$test_tmp/bin/systemctl"
XDG_RUNTIME_DIR="$test_home/run" run_remove || fail "removal succeeds with precedence and env -C units" "$(cat "$test_tmp/output")"
[[ -f $test_home/.config/systemd/user/hermes-gateway-prec.service && -f $test_home/.config/systemd/user/hermes-gateway-envc.service && ! -e $test_home/.config/systemd/user/hermes-gateway-active.service ]] ||
  fail "XDG_CONFIG_HOME overrides XDG_RUNTIME_DIR drop-in and env -C preserves unrelated service while active managed unit is removed"

# 5. Stale VIRTUAL_ENV when system Python is ahead on PATH does not kill an
#    unrelated standalone python -m hermes_cli process.
new_home remove-stale-virtual-env-safe
run_cli --now || fail "stale VIRTUAL_ENV fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/bin" "$test_home/standalone-pkg/hermes_cli"
ln -sf "$(command -v python3)" "$runtime/venv/bin/python"
printf '' >"$test_home/standalone-pkg/hermes_cli/__init__.py"
printf 'import os, sys, time\nopen(sys.argv[1], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/standalone-pkg/hermes_cli/__main__.py"
rm -f "$test_tmp/stale-venv-pid"
(
  cd "$test_home/standalone-pkg"
  VIRTUAL_ENV="$runtime/venv" PATH="/usr/bin:/bin:$runtime/venv/bin" exec -a python python3 -m hermes_cli "$test_tmp/stale-venv-pid"
) &
stale_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/stale-venv-pid ]] && break
  sleep 0.02
done
stale_pid=$(cat "$test_tmp/stale-venv-pid")
run_remove || { kill -TERM "$stale_pid" 2>/dev/null || true; wait "$stale_job" 2>/dev/null || true; fail "removal succeeds without killing unrelated stale-VIRTUAL_ENV process" "$(cat "$test_tmp/output")"; }
pid_running "$stale_pid" || { wait "$stale_job" 2>/dev/null || true; fail "stale VIRTUAL_ENV must not cause removal to signal unrelated system python -m hermes_cli"; }
kill -TERM "$stale_pid" 2>/dev/null || true
wait "$stale_job" 2>/dev/null || true

# 6. Symlinked hermes-agent pointing inside ~/.hermes itself (e.g.
#    ~/.hermes/moved-checkout) prevents ~/.hermes deletion at data prompt, and
#    hermes-migration/tools/deploy.sh + symlinked $HOME are never deletable.
new_home remove-preserved-symlink-inside-hermes-home
run_cli --now || fail "symlink inside hermes_home fixture sets up" "$(cat "$test_tmp/output")"
mv "$runtime" "$hermes_home/moved-checkout"
ln -s "$hermes_home/moved-checkout" "$runtime"
mkdir -p "$test_home/.config/Hermes"
printf 'settings\n' >"$test_home/.config/Hermes/settings.json"
run_confirm_remove all || fail "interactive removal runs with linked checkout inside ~/.hermes" "$(cat "$test_tmp/output")"
[[ -d $hermes_home/moved-checkout && ! -e $test_home/.config/Hermes ]] ||
  fail "data confirmation preserves ~/.hermes when runtime cleanup unlinked a checkout pointing inside ~/.hermes"

new_home remove-custom-hermes-project-tools-kept
proj_home="$test_home/hermes-migration"
mkdir -p "$proj_home/tools" "$test_home/.config/Hermes"
printf '#!/bin/sh\necho deploy\n' >"$proj_home/tools/deploy.sh"
printf 'settings\n' >"$test_home/.config/Hermes/settings.json"
OMARCHY_TEST_HOME="$proj_home" run_cli --now || fail "hermes-migration project fixture sets up" "$(cat "$test_tmp/output")"
OMARCHY_TEST_HOME="$proj_home" run_confirm_remove all || fail "interactive removal runs on hermes-migration project" "$(cat "$test_tmp/output")"
[[ -f $proj_home/tools/deploy.sh && ! -e $proj_home/hermes-agent ]] ||
  fail "custom home with arbitrary tools/deploy.sh is never recursively deleted"

pass "Round 36 safety regressions (direct publish_launchers, patched recovery, pending tag, release/cache user files, systemd precedence/env-C/restart, stale VIRTUAL_ENV, symlink-inside-home, tools/ guard)"

# Round 37 safety regressions:
# 1. Pre-existing project directory with hooks/deploy.sh + config.yaml is never
#    deleted on data confirm, while a brand-new custom HERMES_HOME created from
#    scratch by Omarchy (.omarchy-hermes-home) IS cleanly deleted when confirmed.
new_home remove-custom-home-hooks-vs-omarchy-created
proj_hooks="$test_home/hermes-migration-hooks"
mkdir -p "$proj_hooks/hooks" "$test_home/.config/Hermes"
printf '#!/bin/sh\necho deploy\n' >"$proj_hooks/hooks/deploy.sh"
printf 'app: project\n' >"$proj_hooks/config.yaml"
printf '{}' >"$test_home/.config/Hermes/settings.json"
OMARCHY_TEST_HOME="$proj_hooks" run_cli --now || fail "pre-existing hooks project sets up" "$(cat "$test_tmp/output")"
[[ ! -e $proj_hooks/.omarchy-hermes-home ]] || fail "pre-existing custom HERMES_HOME must not be stamped .omarchy-hermes-home"
OMARCHY_TEST_HOME="$proj_hooks" run_confirm_remove all || fail "interactive removal preserves pre-existing hooks project" "$(cat "$test_tmp/output")"
[[ -f $proj_hooks/hooks/deploy.sh && -f $proj_hooks/config.yaml && ! -e $proj_hooks/hermes-agent ]] ||
  fail "pre-existing hermes-migration-hooks project files are preserved"

fresh_custom="$test_home/my-agent-home"
OMARCHY_TEST_HOME="$fresh_custom" run_cli --now || fail "fresh custom HERMES_HOME sets up" "$(cat "$test_tmp/output")"
[[ -f $fresh_custom/.omarchy-hermes-home ]] || fail "brand-new custom HERMES_HOME receives .omarchy-hermes-home marker"
mkdir -p "$fresh_custom/sessions" "$test_home/.config/Hermes"
printf 'chat\n' >"$fresh_custom/sessions/s1"
printf '{}' >"$test_home/.config/Hermes/settings.json"
OMARCHY_TEST_HOME="$fresh_custom" run_confirm_remove all || fail "interactive removal deletes Omarchy-created custom HERMES_HOME" "$(cat "$test_tmp/output")"
[[ ! -e $fresh_custom && ! -e $test_home/.config/Hermes ]] || fail "Omarchy-created custom HERMES_HOME and settings are removed on confirm"

# 2. Same-length in-place modification of a seeded Desktop file (resources/app.asar)
#    blocks automatic deletion via SHA-256 verification.
new_home remove-modified-seeded-app-asar
run_cli --now || fail "modified app.asar fixture sets up" "$(cat "$test_tmp/output")"
printf 'tampered app\n' >"$native/resources/app.asar"
run_remove || fail "removal runs with modified app.asar" "$(cat "$test_tmp/output")"
[[ -d $runtime && $(cat "$native/resources/app.asar") == "tampered app" ]] ||
  fail "automatic removal preserves locally modified resources/app.asar"

# 3. Editing an existing untracked file while the runtime confirmation is open
#    rejects runtime deletion AND blocks the subsequent data prompt from erasing
#    that changed checkout.
new_home remove-in-place-untracked-edit-during-prompt
run_cli --now || fail "in-place untracked edit fixture sets up" "$(cat "$test_tmp/output")"
printf 'v1\n' >"$runtime/draft.txt"
mkdir -p "$test_home/.config/Hermes"
printf '{}' >"$test_home/.config/Hermes/settings.json"
cat >"$test_tmp/bin/gum" <<GUM
#!/bin/bash
prompt="\${*: -1}"
if [[ \$prompt == *"local git changes"* ]]; then
  sleep 0.05
  printf 'v2-important-edit\n' >"$runtime/draft.txt"
  exit 0
fi
exit 0
GUM
chmod +x "$test_tmp/bin/gum"
run_confirm_remove keep-gum || fail "removal handles in-place untracked edit during runtime confirm" "$(cat "$test_tmp/output")"
[[ -d $runtime && $(cat "$runtime/draft.txt") == "v2-important-edit" ]] ||
  fail "checkout edited in-place during runtime confirmation must not be deleted by runtime or data prompt"

# 4. An external `python3 hermes` script that chdir'd into the checkout is
#    refused as a stranger rather than killed as Hermes.
new_home remove-external-python-chdir-into-checkout
run_cli --now || fail "external python chdir fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/ext-app"
printf '#!/usr/bin/env python3\n' >"$runtime/hermes"
cat >"$test_home/ext-app/hermes" <<'PY'
import os, sys, time
os.chdir(sys.argv[1])
open(sys.argv[2], 'w').write(str(os.getpid()))
time.sleep(30)
PY
rm -f "$test_tmp/ext-chdir-pid"
(
  cd "$test_home/ext-app"
  exec python3 hermes "$runtime" "$test_tmp/ext-chdir-pid"
) &
ext_chdir_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/ext-chdir-pid ]] && break
  sleep 0.02
done
ext_chdir_pid=$(cat "$test_tmp/ext-chdir-pid")
rm -f "$runtime/hermes"
run_remove && { kill -TERM "$ext_chdir_pid" 2>/dev/null || true; wait "$ext_chdir_job" 2>/dev/null || true; fail "removal must refuse external python3 hermes that chdir'd into checkout"; }
pid_running "$ext_chdir_pid" || { wait "$ext_chdir_job" 2>/dev/null || true; fail "removal must not signal external python3 hermes that chdir'd into checkout"; }
kill -TERM "$ext_chdir_pid" 2>/dev/null || true
wait "$ext_chdir_job" 2>/dev/null || true

# 5. Systemd NeedDaemonReload=yes fails closed, alias symlink picks up canonical
#    unit drop-ins, and comment inside backslash-continued Environment= preserves
#    overridden standalone gateway.
new_home remove-systemd-reload-alias-and-comment-continuation
run_cli --now || fail "systemd reload/alias/continuation fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/hermes-gateway-canon.service.d" "$test_home/other-gw"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-canon.service"
ln -s hermes-gateway-canon.service "$test_home/.config/systemd/user/hermes-gateway-alias.service"
printf '[Service]\nExecStart=\nExecStart=/usr/local/bin/standalone-from-canon\n' >"$test_home/.config/systemd/user/hermes-gateway-canon.service.d/override.conf"
cat >"$test_home/.config/systemd/user/hermes-gateway-cont.service" <<UNIT
[Service]
Environment=FOO=1 \\
# intervening comment must not terminate continuation
  "PYTHONPATH=$test_home/other-gw"
ExecStart="$runtime/venv/bin/python" -m hermes_cli.main gateway run
UNIT
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-reload.service"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r37-orig"
cat >"$test_tmp/bin/systemctl" <<'MOCK'
#!/bin/bash
if [[ $2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ $2 == "show" ]]; then
  unit="${*: -1}"
  if [[ $unit == "hermes-gateway-reload.service" ]]; then
    echo "NeedDaemonReload=yes"
    exit 0
  fi
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
run_remove && { mv "$test_tmp/bin/systemctl.r37-orig" "$test_tmp/bin/systemctl"; fail "removal must abort when a matching gateway unit has NeedDaemonReload=yes"; }
mv "$test_tmp/bin/systemctl.r37-orig" "$test_tmp/bin/systemctl"
[[ -d $runtime && -L $test_home/.config/systemd/user/hermes-gateway-alias.service && -f $test_home/.config/systemd/user/hermes-gateway-cont.service && -f $test_home/.config/systemd/user/hermes-gateway-reload.service ]] ||
  fail "NeedDaemonReload=yes abort must preserve the runtime and all gateway units"
touch "$test_tmp/package-installed"
run_remove || fail "removal succeeds once NeedDaemonReload clears" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $test_home/.config/systemd/user/hermes-gateway-reload.service && -L $test_home/.config/systemd/user/hermes-gateway-alias.service && -f $test_home/.config/systemd/user/hermes-gateway-cont.service ]] ||
  fail "after daemon-reload, matching gateway unit is removed while alias drop-in and comment-continued Environment= units stay"

# 6. PYTHONPATH set in the user's shell does not break legacy --manifest parsing.
use_package "$legacy_release"
new_home legacy-manifest-with-pythonpath
PYTHONPATH=/tmp/external-py run_cli --now || fail "legacy bootstrap succeeds when PYTHONPATH is set" "$(cat "$test_tmp/output")"
[[ -x $test_home/.local/bin/hermes && -f $runtime/.git/omarchy-desktop-managed ]] ||
  fail "legacy bootstrap completes cleanly with PYTHONPATH exported"
use_package "$current_release"

pass "Round 37 safety regressions (omarchy-hermes-home marker, app.asar SHA-256, in-place untracked edit during confirm, external python chdir, systemd reload/alias/continuation, PYTHONPATH manifest)"

# Round 38 regressions:
# 1. Incomplete checkout guard never walks up to an enclosing git repository.
new_home enclosing-git-repo-guard
git clone -q "$test_tmp/seed" "$test_home/outer"
git -C "$test_home/outer" checkout -q --detach "$release_commit"
printf 'nested/\n' >>"$test_home/outer/.git/info/exclude"
mkdir -p "$test_home/outer/nested/hermes-agent/venv"
printf 'keep-me\n' >"$test_home/outer/nested/hermes-agent/venv/user.txt"
OMARCHY_TEST_HOME="$test_home/outer/nested" run_cli --now && fail "nested non-git hermes-agent inside an enclosing git repo must be refused"
[[ $(cat "$test_home/outer/nested/hermes-agent/venv/user.txt") == keep-me ]] ||
  fail "refusing nested non-git hermes-agent preserves its files"

# 2. Checkout cleanliness rejects arbitrary venv/ (without pyvenv.cfg) and
#    arbitrary node_modules/ (without tracked package.json); shared cleanup
#    preserves user files in ~/.hermes/tools/ and shell wrappers in ~/.hermes/bin/uv.
new_home remove-strict-artifacts-and-user-tools
run_cli --now || fail "strict artifacts fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv"
printf 'user-notes\n' >"$runtime/venv/notes.txt"
run_remove || fail "removal runs with arbitrary venv/notes.txt" "$(cat "$test_tmp/output")"
[[ -f $runtime/venv/notes.txt ]] || fail "arbitrary venv/ file without pyvenv.cfg must keep the checkout"
rm -rf "$runtime/venv"
mkdir -p "$runtime/notes/node_modules"
printf 'user-notes\n' >"$runtime/notes/node_modules/secret.txt"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with arbitrary notes/node_modules/" "$(cat "$test_tmp/output")"
[[ -f $runtime/notes/node_modules/secret.txt ]] || fail "node_modules without tracked package.json must keep the checkout"
rm -rf "$runtime/notes"
mkdir -p "$hermes_home/tools/python/3.12" "$hermes_home/bin"
printf 'keep-tool\n' >"$hermes_home/tools/my-script.sh"
printf 'keep-py-tool\n' >"$hermes_home/tools/python/user.txt"
printf '#!/bin/sh\necho custom-uv\n' >"$hermes_home/bin/uv"
chmod +x "$hermes_home/bin/uv"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with user file in tools/ and shell wrapper bin/uv" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $hermes_home/tools/python/user.txt && -f $hermes_home/tools/my-script.sh && -f $hermes_home/bin/uv ]] ||
  fail "removal leaves shared tools/ (including tools/python/) and shell wrapper bin/uv untouched on automatic removal"

# 3. Symlinked dirty hermes-agent -> ~/.hermes/moved-checkout and nested sibling
#    repo with linked worktree are never erased by confirming data deletion.
new_home remove-symlinked-dirty-moved-checkout
mkdir -p "$hermes_home"
git clone -q "$test_tmp/seed" "$hermes_home/moved-checkout"
printf 'uncommitted\n' >"$hermes_home/moved-checkout/user.txt"
ln -s "$hermes_home/moved-checkout" "$runtime"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "confirm removal runs with symlinked dirty moved-checkout" "$(cat "$test_tmp/output")"
[[ -f $hermes_home/moved-checkout/user.txt ]] ||
  fail "confirming data deletion must not erase a dirty checkout reached via hermes-agent symlink"

new_home remove-nested-sibling-worktree
run_cli --now || fail "nested sibling worktree fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/clones"
git clone -q "$test_tmp/seed" "$hermes_home/clones/other-agent"
git -C "$hermes_home/clones/other-agent" worktree add -q -b wt-branch "$test_home/ext-wt" HEAD
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "confirm removal runs with nested sibling worktree" "$(cat "$test_tmp/output")"
[[ -d $hermes_home/clones/other-agent ]] ||
  fail "confirming data deletion must preserve ~/.hermes when a nested sibling repo has a linked worktree"

# 4. In-flight edits to assume-unchanged files and nested workspace/tools/ files
#    while the confirmation prompt is open abort deletion cleanly.
new_home remove-assume-unchanged-and-workspace-tools
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" update-index --assume-unchanged runtime.txt
mkdir -p "$hermes_home/workspace/tools"
printf 'before\n' >"$hermes_home/workspace/tools/helper.sh"
cat >"$test_tmp/bin/gum" <<GUM
#!/bin/bash
printf 'edited-during-prompt\n' >"$runtime/runtime.txt"
exit 0
GUM
chmod +x "$test_tmp/bin/gum"
touch "$test_tmp/package-installed"
run_confirm_remove keep-gum || fail "removal handles assume-unchanged edit during confirm" "$(cat "$test_tmp/output")"
[[ $(cat "$runtime/runtime.txt") == edited-during-prompt ]] ||
  fail "assume-unchanged edit during runtime prompt must abort checkout deletion"

new_home remove-workspace-tools-edit-during-confirm
run_cli --now || fail "workspace/tools confirm fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/workspace/tools"
printf 'before\n' >"$hermes_home/workspace/tools/helper.sh"
cat >"$test_tmp/bin/gum" <<GUM
#!/bin/bash
printf 'after-during-prompt\n' >"$hermes_home/workspace/tools/helper.sh"
exit 0
GUM
chmod +x "$test_tmp/bin/gum"
touch "$test_tmp/package-installed"
run_confirm_remove keep-gum || fail "removal handles workspace/tools edit during confirm" "$(cat "$test_tmp/output")"
[[ $(cat "$hermes_home/workspace/tools/helper.sh") == after-during-prompt ]] ||
  fail "edit under ~/.hermes/workspace/tools/ during data prompt must abort ~/.hermes deletion"

# 5. ExecStart=@ argv[0] does not claim an unrelated service, while a relative
#    Python script under WorkingDirectory=$runtime does match.
new_home remove-execstart-at-and-relative-wd
run_cli --now || fail "ExecStart=@ fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
printf '[Service]\nExecStart=@/usr/bin/python3 "%s/.hermes/bin/hermes" /usr/local/bin/unrelated.py\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-at.service"
printf '[Service]\nWorkingDirectory=%s\nExecStart="%s/venv/bin/python" ./gateway.py\n' "$runtime" "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-rel.service"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with ExecStart=@ and relative WorkingDirectory units" "$(cat "$test_tmp/output")"
[[ -f $test_home/.config/systemd/user/hermes-gateway-at.service && ! -e $test_home/.config/systemd/user/hermes-gateway-rel.service ]] ||
  fail "ExecStart=@ argv0 must not match unrelated service while relative script under WorkingDirectory must match"

# 6. Active user script in ~/.hermes/bin/ is never signaled during removal.
new_home remove-user-bin-script-untouched
run_cli --now || fail "user-bin-script fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/bin"
cat >"$hermes_home/bin/user-sync.py" <<'PY'
import os, sys, time
open(sys.argv[1], 'w').write(str(os.getpid()))
time.sleep(30)
PY
rm -f "$test_tmp/user-sync-pid"
python3 "$hermes_home/bin/user-sync.py" "$test_tmp/user-sync-pid" &
user_sync_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/user-sync-pid ]] && break
  sleep 0.02
done
user_sync_pid=$(cat "$test_tmp/user-sync-pid")
touch "$test_tmp/package-installed"
run_remove || { kill -TERM "$user_sync_pid" 2>/dev/null || true; wait "$user_sync_job" 2>/dev/null || true; fail "removal succeeds while unrelated ~/.hermes/bin/user-sync.py runs" "$(cat "$test_tmp/output")"; }
pid_running "$user_sync_pid" || { wait "$user_sync_job" 2>/dev/null || true; fail "removal must not signal ~/.hermes/bin/user-sync.py"; }
kill -TERM "$user_sync_pid" 2>/dev/null || true
wait "$user_sync_job" 2>/dev/null || true
[[ ! -e $runtime && -f $hermes_home/bin/user-sync.py ]] ||
  fail "removal keeps ~/.hermes/bin/user-sync.py intact while deleting the managed runtime"

# 7. Secondary process group spawned inside publish setsid session is signaled
#    and killed when publish rollback runs.
new_home publish-rollback-secondary-pgid
run_cli --now || fail "secondary-pgid fixture sets up" "$(cat "$test_tmp/output")"
rm -f "$test_tmp/sec-pgid-pid" "$runtime/hermes_cli/venv_sync.py" "$runtime/hermes_cli/source_completion.py"
cat >"$runtime/scripts/install.sh" <<SEC
#!/bin/bash
python3 -c 'import os, sys, time; os.setpgrp(); open(sys.argv[1], "w").write(str(os.getpid())); time.sleep(30)' "$test_tmp/sec-pgid-pid" &
for (( i = 0; i < 100; i++ )); do [[ -s "$test_tmp/sec-pgid-pid" ]] && break; sleep 0.02; done
exit 7
SEC
chmod +x "$runtime/scripts/install.sh"
rm -f "$test_home/.local/bin/hermes"
run_cli --now && fail "failing publish with secondary pgid child must fail"
[[ -s $test_tmp/sec-pgid-pid ]] || fail "secondary pgid fixture actually launched child" "$(cat "$test_tmp/output")"
sec_pgid_pid=$(cat "$test_tmp/sec-pgid-pid")
! pid_running "$sec_pgid_pid" || { kill -KILL "$sec_pgid_pid" 2>/dev/null || true; fail "publish rollback must terminate descendants in secondary process groups within the session"; }

# 8. A checkout whose seeded Desktop bundle still matches its recorded SHA-256
#    manifest is removed automatically, whereas a modified app.asar (even with
#    a matching install-stamp.json) is preserved.
new_home remove-upstream-rebuilt-desktop
run_cli --now || fail "upstream-rebuilt-desktop fixture sets up" "$(cat "$test_tmp/output")"
new_head=$(git -C "$runtime" rev-parse HEAD)
cp -a "$native/resources/app.asar" "$test_tmp/orig-app.asar"
cp -a "$native/resources/install-stamp.json" "$test_tmp/orig-stamp.json"
printf 'rebuilt-or-edited-asar\n' >"$native/resources/app.asar"
printf '{"schemaVersion":1,"commit":"%s","dirty":false}\n' "$new_head" >"$native/resources/install-stamp.json"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with modified app.asar" "$(cat "$test_tmp/output")"
[[ -f $native/resources/app.asar ]] || fail "modified app.asar must not be deleted automatically"
mv -f "$test_tmp/orig-app.asar" "$native/resources/app.asar"
mv -f "$test_tmp/orig-stamp.json" "$native/resources/install-stamp.json"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs on checkout with unmodified seeded Desktop bundle" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] || fail "checkout with intact seeded Desktop bundle is removed automatically"

# 9. Fresh custom HERMES_HOME still gets .omarchy-hermes-home when legacy
#    prerequisites creates $HERMES_HOME/bin before the repository stage runs.
use_package "$legacy_release"
new_home legacy-fresh-custom-home-marker
OMARCHY_TEST_HOME="$test_home/legacy-fresh" run_cli --now || fail "legacy fresh custom HERMES_HOME sets up" "$(cat "$test_tmp/output")"
[[ -f $test_home/legacy-fresh/.omarchy-hermes-home ]] ||
  fail "fresh custom HERMES_HOME receives .omarchy-hermes-home even when legacy prerequisites creates bin/"
use_package "$current_release"

pass "Round 38 safety regressions (enclosing-repo guard, strict venv/node_modules/tools/uv, symlinked dirty & nested worktree data guard, assume-unchanged & workspace/tools confirm, ExecStart=@ & relative WD, user-bin script, secondary pgid rollback, upstream-rebuilt Desktop, legacy custom-home marker)"

# Round 39 regressions:
# 1. User file inside an upstream-rebuilt Desktop bundle still blocks automatic removal.
new_home remove-rebuilt-desktop-with-user-file
run_cli --now || fail "rebuilt-desktop user-file fixture sets up" "$(cat "$test_tmp/output")"
git -C "$runtime" fetch -q origin release/0.24.0
git -C "$runtime" checkout -q origin/release/0.24.0
new_head=$(git -C "$runtime" rev-parse HEAD)
git -C "$runtime" -c user.name="Hermes Release Automation" -c user.email="release-bot@users.noreply.github.com" tag -f -a -m "{\"version\":\"0.24.0\",\"commit\":\"$new_head\"}" v0.24.0 "$new_head"
printf 'rebuilt-upstream-asar\n' >"$native/resources/app.asar"
printf '{"schemaVersion":1,"commit":"%s","dirty":false}\n' "$new_head" >"$native/resources/install-stamp.json"
printf 'keep-my-backup\n' >"$native/my-backup.txt"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with user file inside rebuilt Desktop bundle" "$(cat "$test_tmp/output")"
[[ -f $native/my-backup.txt ]] || fail "user file inside a rebuilt Desktop bundle must block automatic removal"

# 2. Legacy incomplete repair refuses when $runtime/venv already exists.
use_package "$legacy_release"
new_home legacy-repair-refuses-existing-venv
run_cli --now || fail "legacy existing-venv fixture sets up" "$(cat "$test_tmp/output")"
printf 'keep-user-venv-file\n' >"$runtime/venv/user-file.txt"
rm -f "$runtime/.hermes-bootstrap-complete"
run_cli --now && fail "legacy incomplete repair must refuse when venv/ already exists"
[[ $(cat "$runtime/venv/user-file.txt") == keep-user-venv-file ]] ||
  fail "refusing legacy repair with existing venv/ keeps its contents intact"
use_package "$current_release"

# 3. Reverse alias drop-in protects the canonical unit, symlink inside
#    installs/<id> pointing outside does not match, and EnvironmentFile= is
#    parsed (credentials match; external PYTHONPATH does not).
new_home remove-reverse-alias-symlink-and-envfile
run_cli --now || fail "reverse-alias/symlink/envfile fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/venv/bin" \
  "$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/pkg.dist-info" \
  "$test_home/.config/systemd/user/hermes-gateway-revalias.service.d"
printf 'home = /usr/bin\n' >"$hermes_home/installs/$own_install_id/venv/pyvenv.cfg"
printf '../../../bin/evil-link,,\n' >"$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/pkg.dist-info/RECORD"
ln -sf "$(command -v python3)" "$hermes_home/installs/$own_install_id/venv/bin/python"
ln -s /usr/local/bin/unrelated-tool "$hermes_home/installs/$own_install_id/venv/bin/evil-link"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-revcanon.service"
ln -s hermes-gateway-revcanon.service "$test_home/.config/systemd/user/hermes-gateway-revalias.service"
printf '[Service]\nExecStart=\nExecStart=/usr/local/bin/standalone-via-alias\n' >"$test_home/.config/systemd/user/hermes-gateway-revalias.service.d/override.conf"
printf '[Service]\nExecStart="%s/installs/%s/venv/bin/evil-link" gateway run\n' "$hermes_home" "$own_install_id" >"$test_home/.config/systemd/user/hermes-gateway-symlink-escape.service"
printf 'OPENAI_API_KEY=sk-test\n' >"$hermes_home/.env"
printf 'PYTHONPATH=%s/other-standalone\n' "$test_home" >"$test_home/foreign.env"
printf '[Service]\nEnvironmentFile=-%s/.env\nExecStart="%s/installs/%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$hermes_home" "$hermes_home" "$own_install_id" >"$test_home/.config/systemd/user/hermes-gateway-envcreds.service"
printf '[Service]\nEnvironmentFile=%s/foreign.env\nExecStart="%s/installs/%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$test_home" "$hermes_home" "$own_install_id" >"$test_home/.config/systemd/user/hermes-gateway-envforeign.service"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "removal runs with reverse-alias, symlink-escape, and EnvironmentFile units" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway-revcanon.service && -L $test_home/.config/systemd/user/hermes-gateway-revalias.service && -f $test_home/.config/systemd/user/hermes-gateway-symlink-escape.service && -f $test_home/.config/systemd/user/hermes-gateway-envforeign.service && ! -e $test_home/.config/systemd/user/hermes-gateway-envcreds.service ]] ||
  fail "reverse-alias override, symlink escape, and foreign EnvironmentFile stay while credential-only EnvironmentFile unit is removed"

# 4. Checkout switched to a different commit during pre-repo stage aborts repair.
new_home repair-aborts-on-head-change-during-prereqs
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$release_commit"
git -C "$runtime" fetch -q origin release/0.24.0
cp "$test_tmp/share/install.sh" "$test_tmp/share/install.sh.r39-orig"
cat >"$test_tmp/share/install.sh" <<'HOOK'
#!/bin/bash
for (( i = 1; i <= $#; i++ )); do
  arg="${!i}"
  if [[ $arg == "--manifest" ]]; then
    echo '{"protocol_version":1,"stages":[{"name":"prerequisites","needs_user_input":false},{"name":"repository","needs_user_input":false},{"name":"complete","needs_user_input":false}]}'
    exit 0
  fi
  if [[ $arg == "--stage" ]]; then
    j=$(( i + 1 )); stage="${!j}"
  elif [[ $arg == "--dir" ]]; then
    j=$(( i + 1 )); rt="${!j}"
  fi
done
if [[ $stage == "prerequisites" ]]; then
  git -C "$rt" checkout -q origin/release/0.24.0
  exit 0
fi
exit 0
HOOK
chmod +x "$test_tmp/share/install.sh"
run_cli --now && { mv "$test_tmp/share/install.sh.r39-orig" "$test_tmp/share/install.sh"; fail "repair must abort if checkout HEAD moves during prerequisites"; }
mv "$test_tmp/share/install.sh.r39-orig" "$test_tmp/share/install.sh"
[[ ! -e $runtime/.hermes-bootstrap-complete ]] ||
  fail "aborted repair after HEAD change during prerequisites must not write bootstrap completion"

pass "Round 39 safety regressions (rebuilt Desktop user-file guard, legacy existing-venv refusal, reverse-alias drop-in, installs symlink escape, EnvironmentFile parsing, HEAD change during prerequisites)"

# Round 40 regressions:
# 1. Shadowed unit (higher-priority generator.early / FragmentPath mismatch),
#    symlinked installs/<id>, wildcard EnvironmentFile=-/*.env, and default
#    WorkingDirectory=$HOME shadowing hermes_cli are all preserved.
new_home remove-shadowed-symlink-install-glob-and-home-wd
run_cli --now || fail "round-40 systemd fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$test_home/ext-env/venv/bin" "$hermes_home/installs" "$test_home/glob-env" \
  "$test_home/hermes_cli" "$test_home/.config/systemd/user" "$test_home/runtime-dir/systemd/generator.early"
printf 'home = /usr/bin\n' >"$test_home/ext-env/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$test_home/ext-env/venv/bin/python"
rm -rf "$hermes_home/installs/$own_install_id"
ln -s "$test_home/ext-env" "$hermes_home/installs/$own_install_id"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-shadow.service"
printf '[Service]\nExecStart=/usr/local/bin/unrelated-shadow\n' >"$test_home/runtime-dir/systemd/generator.early/hermes-gateway-shadow.service"
printf '[Service]\nExecStart="%s/installs/%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$hermes_home" "$own_install_id" >"$test_home/.config/systemd/user/hermes-gateway-linkslot.service"
printf 'PYTHONPATH=%s/other-standalone\n' "$test_home" >"$test_home/glob-env/10-override.env"
mkdir -p "$runtime/venv/bin"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf '[Service]\nEnvironmentFile=-%s/glob-env/*.env\nExecStart="%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$test_home" "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-glob.service"
printf '[Service]\nExecStart="%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-homewd.service"
touch "$test_tmp/package-installed"
XDG_RUNTIME_DIR="$test_home/runtime-dir" run_remove || fail "removal runs with shadowed, symlinked-slot, glob envfile, and home-wd units" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -L $hermes_home/installs/$own_install_id && -f $test_home/.config/systemd/user/hermes-gateway-shadow.service && -f $test_home/.config/systemd/user/hermes-gateway-linkslot.service && -f $test_home/.config/systemd/user/hermes-gateway-glob.service && -f $test_home/.config/systemd/user/hermes-gateway-homewd.service ]] ||
  fail "shadowed unit, symlinked installs/<id> (and its unit), wildcard EnvironmentFile override, and HOME hermes_cli shadow must all be preserved"

# 2. User-maintained ~/.local/bin/hermes forwarding to an independent command
#    at $HERMES_HOME/bin/hermes in a shared custom HERMES_HOME is preserved.
new_home remove-shared-home-bin-wrapper-preserved
mkdir -p "$test_home/shared-custom/bin"
printf '#!/bin/sh\necho user-tool\n' >"$test_home/shared-custom/bin/hermes"
chmod +x "$test_home/shared-custom/bin/hermes"
OMARCHY_TEST_HOME="$test_home/shared-custom" run_cli --now || fail "shared-custom fixture sets up" "$(cat "$test_tmp/output")"
printf '#!/bin/sh\nexec "%s/shared-custom/bin/hermes" "$@"\n' "$test_home" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
touch "$test_tmp/package-installed"
OMARCHY_TEST_HOME="$test_home/shared-custom" run_remove || fail "removal runs in shared custom HERMES_HOME with user bin wrapper" "$(cat "$test_tmp/output")"
[[ ! -e $test_home/shared-custom/hermes-agent && -f $test_home/.local/bin/hermes && -f $test_home/shared-custom/bin/hermes ]] ||
  fail "removal must preserve user-maintained wrapper forwarding to independent $HERMES_HOME/bin/hermes"

# 3. Interrupted pending legacy setup with venv/ already created can retry cleanly.
use_package "$legacy_release"
new_home legacy-pending-retry-with-venv
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$release_commit"
: >"$runtime/.git/omarchy-desktop-pending"
mkdir -p "$runtime/venv/bin"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
run_cli --now || fail "interrupted pending legacy setup with venv/ must be able to retry" "$(cat "$test_tmp/output")"
[[ -f $runtime/.hermes-bootstrap-complete && -f $runtime/.git/omarchy-desktop-managed ]] ||
  fail "retried pending legacy setup completes and promotes ownership"
use_package "$current_release"

# 4. Truncated write during current launcher repair leaves live ~/.local/bin/hermes untouched.
new_home current-partial-launcher-rollback
run_cli --now || fail "current partial launcher fixture sets up" "$(cat "$test_tmp/output")"
prev_cur="#!/bin/bash
exec /usr/local/bin/prev-current-hermes \"\$@\""
printf '%s\n' "$prev_cur" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
rm -f "$runtime/hermes_cli/venv_sync.py" "$runtime/hermes_cli/source_completion.py"
cat >"$runtime/scripts/install.sh" <<'TRUNC'
#!/bin/bash
printf '#!/bin/sh\nexec "' >"$HOME/.local/bin/hermes"
exit 9
TRUNC
chmod +x "$runtime/scripts/install.sh"
run_cli --now && fail "truncated current launcher write must fail"
[[ $(cat "$test_home/.local/bin/hermes") == "$prev_cur" ]] ||
  fail "truncated current launcher write must never touch live ~/.local/bin/hermes"

pass "Round 40 safety regressions (shadowed unit, symlinked installs slot, glob EnvironmentFile, HOME WorkingDirectory, shared custom home bin wrapper, pending legacy venv retry, current staged launcher rollback)"

# Round 41 regressions:
# 1. ExecStart ${VAR} pointing outside the managed checkout is expanded and
#    preserved, and a drop-in added under XDG_DATA_HOME/systemd/user during
#    shutdown invalidates the saved unit fingerprint so the unit is not deleted.
new_home remove-var-expansion-and-xdg-data-dropin-race
run_cli --now || fail "round-41 var/dropin fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/bin" "$test_home/.config/systemd/user" "$test_home/standalone"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf '[Service]\nWorkingDirectory=%s\nEnvironment=ENTRYPOINT=../standalone/gateway.py\nExecStart="%s/venv/bin/python" ${ENTRYPOINT}\n' "$runtime" "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-var.service"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-race.service"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r41-orig"
rm -f "$test_tmp/r41-race-stopped"
cat >"$test_tmp/bin/systemctl" <<RACEMOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway-race.service" ]]; then
  if [[ ! -e "$test_tmp/r41-race-stopped" ]]; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway-race.service"* ]]; then
  echo "InvocationID=r41inv1"
  echo "MainPID=0"
  echo "ControlGroup="
  echo "Id=hermes-gateway-race.service"
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway-race.service" ]]; then
  touch "$test_tmp/r41-race-stopped"
  mkdir -p "$test_home/.local/share/systemd/user/hermes-gateway-race.service.d"
  printf '[Service]\nExecStart=\nExecStart=/usr/local/bin/repurposed\n' >"$test_home/.local/share/systemd/user/hermes-gateway-race.service.d/override.conf"
fi
exit 0
RACEMOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
XDG_DATA_HOME="$test_home/.local/share" run_remove || { mv "$test_tmp/bin/systemctl.r41-orig" "$test_tmp/bin/systemctl"; fail "removal runs with ExecStart var expansion and XDG_DATA_HOME drop-in race" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r41-orig" "$test_tmp/bin/systemctl"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway-var.service && -f $test_home/.config/systemd/user/hermes-gateway-race.service ]] ||
  fail "ExecStart var outside checkout and unit modified via XDG_DATA_HOME drop-in during shutdown must both be preserved"

# 2. Failed current bootstrap writing a truncated launcher never touches live
#    ~/.local/bin/hermes.
new_home current-bootstrap-truncated-launcher
mkdir -p "$test_home/.local/bin"
prev_boot="#!/bin/bash
exec /usr/local/bin/prev-boot-hermes \"\$@\""
printf '%s\n' "$prev_boot" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
cp "$test_tmp/share/install.sh" "$test_tmp/share/install.sh.r41-orig"
python3 - "$test_tmp/share/install.sh" <<'PY'
from pathlib import Path
import sys
p = Path(sys.argv[1])
text = p.read_text()
old = 'printf \'{"commit":"%s"}\\n\' "$commit" >"$runtime/.hermes-bootstrap-complete"'
new = 'printf \'#!/bin/sh\\nexec "\' >"$HOME/.local/bin/hermes"\nexit 9'
assert old in text
p.write_text(text.replace(old, new, 1))
PY
run_cli --now && { mv "$test_tmp/share/install.sh.r41-orig" "$test_tmp/share/install.sh"; fail "truncated current bootstrap launcher write must fail"; }
mv "$test_tmp/share/install.sh.r41-orig" "$test_tmp/share/install.sh"
[[ $(cat "$test_home/.local/bin/hermes") == "$prev_boot" ]] ||
  fail "failed current bootstrap writing a truncated launcher must leave live ~/.local/bin/hermes untouched"

pass "Round 41 safety regressions (ExecStart variable expansion, XDG_DATA_HOME drop-in shutdown race, preserved installs symlink, staged current bootstrap truncation rollback)"

# Round 42 regressions:
# 1. Unrelated user script inside legacy venv/bin/ is neither signaled nor
#    deleted automatically.
use_package "$legacy_release"
new_home remove-user-script-in-venv-bin
run_cli --now || fail "user-script-in-venv-bin fixture sets up" "$(cat "$test_tmp/output")"
cat >"$runtime/venv/bin/user-maintenance.py" <<'PY'
import os, sys, time
open(sys.argv[1], 'w').write(str(os.getpid()))
time.sleep(30)
PY
rm -f "$test_tmp/maint-pid"
(
  cd "$runtime"
  VIRTUAL_ENV="$runtime/venv" PATH="$runtime/venv/bin:$PATH" exec -a python python3 ./venv/bin/user-maintenance.py "$test_tmp/maint-pid"
) &
maint_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/maint-pid ]] && break
  sleep 0.02
done
maint_pid=$(cat "$test_tmp/maint-pid")
touch "$test_tmp/package-installed"
run_remove || { kill -TERM "$maint_pid" 2>/dev/null || true; wait "$maint_job" 2>/dev/null || true; fail "removal keeps checkout with user script in venv/bin/" "$(cat "$test_tmp/output")"; }
pid_running "$maint_pid" || { wait "$maint_job" 2>/dev/null || true; fail "removal must not signal unrelated python ./venv/bin/user-maintenance.py"; }
kill -TERM "$maint_pid" 2>/dev/null || true
wait "$maint_job" 2>/dev/null || true
[[ -f $runtime/venv/bin/user-maintenance.py ]] ||
  fail "unrecorded user script in venv/bin/ must block automatic checkout deletion"
use_package "$current_release"

# 2. Systemd template drop-in (hermes-gateway@.service.d/) and symlinked unit
#    target edited during shutdown both protect the service from deletion.
new_home remove-template-dropin-and-symlink-unit-race
run_cli --now || fail "template-dropin fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/hermes-gateway@.service.d" "$test_home/unit-targets"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway@work.service"
printf '[Service]\nExecStart=\nExecStart=/usr/bin/sleep infinity\n' >"$test_home/.config/systemd/user/hermes-gateway@.service.d/10-override.conf"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/unit-targets/gw.service"
ln -s "$test_home/unit-targets/gw.service" "$test_home/.config/systemd/user/hermes-gateway-sym.service"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r42-orig"
rm -f "$test_tmp/r42-sym-stopped"
cat >"$test_tmp/bin/systemctl" <<SYMMOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway-sym.service" ]]; then
  if [[ ! -e "$test_tmp/r42-sym-stopped" ]]; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway-sym.service"* ]]; then
  echo "InvocationID=r42inv1"
  echo "MainPID=0"
  echo "ControlGroup="
  echo "Id=hermes-gateway-sym.service"
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway-sym.service" ]]; then
  touch "$test_tmp/r42-sym-stopped"
  printf '[Service]\nExecStart=/usr/local/bin/repurposed-target\n' >"$test_home/unit-targets/gw.service"
fi
exit 0
SYMMOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
run_remove || { mv "$test_tmp/bin/systemctl.r42-orig" "$test_tmp/bin/systemctl"; fail "removal runs with template drop-in and symlinked unit target edit" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r42-orig" "$test_tmp/bin/systemctl"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway@work.service && -L $test_home/.config/systemd/user/hermes-gateway-sym.service ]] ||
  fail "template drop-in override and symlinked unit whose target changed during shutdown must both be preserved"

# 3. Failed repair that only emitted `hermes` does not delete existing untouched
#    `hermes-agent` / `hermes-acp` launchers on rollback.
new_home repair-rollback-keeps-untouched-side-launchers
run_cli --now || fail "side-launchers rollback fixture sets up" "$(cat "$test_tmp/output")"
rm -f "$test_home/.local/bin/hermes" "$runtime/hermes_cli/venv_sync.py" "$runtime/hermes_cli/source_completion.py"
cat >"$runtime/scripts/install.sh" <<SIDEONLY
#!/bin/bash
printf '#!/bin/sh\nexec "%s/.hermes/bin/hermes" "\$@"\n' "$runtime" >"\$HOME/.local/bin/hermes"
chmod +x "\$HOME/.local/bin/hermes"
chmod -x "$runtime/.hermes/bin/hermes"
exit 0
SIDEONLY
chmod +x "$runtime/scripts/install.sh"
run_cli --now && { chmod +x "$runtime/.hermes/bin/hermes"; fail "broken repair must fail"; }
chmod +x "$runtime/.hermes/bin/hermes"
[[ -f $test_home/.local/bin/hermes-agent && -f $test_home/.local/bin/hermes-acp ]] ||
  fail "failed repair that only emitted hermes must not delete untouched hermes-agent and hermes-acp"

# 4. Unwritable systemd unit directory aborts removal and restores the runtime
#    instead of swallowing rm failure under `if remove_runtime`.
new_home remove-unwritable-unit-dir-aborts
run_cli --now || fail "unwritable-unit-dir fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway.service"
chmod 555 "$test_home/.config/systemd/user"
touch "$test_tmp/package-installed"
run_remove && { chmod 755 "$test_home/.config/systemd/user"; fail "unwritable unit directory must abort removal"; }
chmod 755 "$test_home/.config/systemd/user"
[[ -d $runtime && -f $test_home/.config/systemd/user/hermes-gateway.service && -f $test_home/.local/bin/hermes && -f $test_home/.local/bin/hermes-agent && -f $test_home/.local/bin/hermes-acp ]] ||
  fail "failed gateway unit deletion must abort and restore the runtime and launchers intact"

pass "Round 42 safety regressions (venv/bin user script, template drop-in, symlinked unit target race, untouched side launchers on rollback, unwritable unit dir abort)"

# Round 43 regressions:
# 1. Absolute-path user script inside installs/<id>/venv/bin/ is refused as a
#    stranger rather than signaled when running, and blocks automatic deletion
#    even when idle if not recorded in dist-info/RECORD.
new_home remove-abs-user-script-in-install-venv-bin
run_cli --now || fail "abs-user-script fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/venv/bin" \
  "$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/pkg.dist-info"
printf 'home = /usr/bin\n' >"$hermes_home/installs/$own_install_id/venv/pyvenv.cfg"
cat >"$hermes_home/installs/$own_install_id/venv/bin/user-job.py" <<'PY'
import os, sys, time
f = open(__file__)
open(sys.argv[1], 'w').write(str(os.getpid()))
time.sleep(30)
PY
uj_b64=$(python3 -c 'import base64, hashlib, sys; print(base64.urlsafe_b64encode(hashlib.sha256(open(sys.argv[1], "rb").read()).digest()).rstrip(b"=").decode())' "$hermes_home/installs/$own_install_id/venv/bin/user-job.py")
uj_sz=$(stat -c '%s' "$hermes_home/installs/$own_install_id/venv/bin/user-job.py")
printf '../../../bin/user-job.py,sha256=%s,%s\n' "$uj_b64" "$uj_sz" >"$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/pkg.dist-info/RECORD"
snapshot_test_venv_records "$runtime" "$hermes_home"
rm -f "$test_tmp/abs-job-pid"
python3 "$hermes_home/installs/$own_install_id/venv/bin/user-job.py" "$test_tmp/abs-job-pid" &
abs_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/abs-job-pid ]] && break
  sleep 0.02
done
abs_job_pid=$(cat "$test_tmp/abs-job-pid")
touch "$test_tmp/package-installed"
run_remove && { kill -TERM "$abs_job_pid" 2>/dev/null || true; wait "$abs_job" 2>/dev/null || true; fail "removal must refuse unrelated absolute user script in installs/<id>/venv/bin"; }
pid_running "$abs_job_pid" || { wait "$abs_job" 2>/dev/null || true; fail "removal must not signal unrelated absolute user script in installs/<id>/venv/bin"; }
kill -TERM "$abs_job_pid" 2>/dev/null || true
wait "$abs_job" 2>/dev/null || true
# Unrecorded idle user script in installs/<id>/venv/bin/ blocks automatic deletion.
rm -rf "$hermes_home/installs/$own_install_id/venv/lib"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with idle unrecorded user script in installs/<id>/venv/bin" "$(cat "$test_tmp/output")"
[[ -f $hermes_home/installs/$own_install_id/venv/bin/user-job.py && -d $runtime ]] ||
  fail "idle unrecorded user script in installs/<id>/venv/bin must block automatic removal"

# 2. Editing an EnvironmentFile during shutdown preserves the repurposed unit,
#    and an installs/<id> directory created during systemctl disable is not deleted.
new_home remove-envfile-race-and-late-install-slot
run_cli --now || fail "envfile-race fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$test_home/.config/systemd/user"
printf 'ENTRYPOINT=%s/.hermes/bin/hermes\n' "$runtime" >"$test_home/gw.env"
printf '[Service]\nEnvironmentFile=%s/gw.env\nExecStart=/usr/bin/python3 ${ENTRYPOINT}\n' "$test_home" >"$test_home/.config/systemd/user/hermes-gateway-envrace.service"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-lateinst.service"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r43-orig"
rm -f "$test_tmp/r43-envrace-stopped"
cat >"$test_tmp/bin/systemctl" <<R43MOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway-envrace.service" ]]; then
  if [[ ! -e "$test_tmp/r43-envrace-stopped" ]]; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway-envrace.service"* ]]; then
  echo "InvocationID=r43inv1"
  echo "MainPID=0"
  echo "ControlGroup="
  echo "Id=hermes-gateway-envrace.service"
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway-envrace.service" ]]; then
  touch "$test_tmp/r43-envrace-stopped"
  printf 'ENTRYPOINT=/usr/local/bin/unrelated.py\n' >"$test_home/gw.env"
elif [[ \$2 == "daemon-reload" ]]; then
  mkdir -p "$hermes_home/installs/$own_install_id"
  printf 'late-install-data\n' >"$hermes_home/installs/$own_install_id/keep.txt"
fi
exit 0
R43MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
run_remove || { mv "$test_tmp/bin/systemctl.r43-orig" "$test_tmp/bin/systemctl"; fail "removal runs with envfile race and late installs slot" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r43-orig" "$test_tmp/bin/systemctl"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway-envrace.service && -f $hermes_home/installs/$own_install_id/keep.txt ]] ||
  fail "EnvironmentFile edit during shutdown must preserve unit and unquarantined late installs/<id> must not be deleted"

# 3. Pre-existing desktop-build-stamp.json in a shared custom HERMES_HOME is
#    preserved on 0.23 removal, and setup wires ~/.local/bin into ~/.bashrc when
#    ~/.local/bin is absent from PATH.
new_home custom-home-stamp-and-shell-path
mkdir -p "$test_home/project-home"
printf 'project-stamp\n' >"$test_home/project-home/desktop-build-stamp.json"
HOME="$test_home" HERMES_HOME="$test_home/project-home" SHELL=/bin/bash PATH="$test_tmp/bin:/usr/bin:/bin" npm_config_yes= \
  bash "$test_tmp/bin/omarchy-install-hermes-cli" --now >"$test_tmp/output" 2>&1 ||
  fail "setup succeeds when ~/.local/bin is absent from PATH" "$(cat "$test_tmp/output")"
grep -q '\.local/bin' "$test_home/.bashrc" ||
  fail "setup wires ~/.local/bin into real ~/.bashrc when absent from PATH"
touch "$test_tmp/package-installed"
OMARCHY_TEST_HOME="$test_home/project-home" run_remove || fail "removal runs in custom home with pre-existing desktop-build-stamp.json" "$(cat "$test_tmp/output")"
[[ ! -e $test_home/project-home/hermes-agent && $(cat "$test_home/project-home/desktop-build-stamp.json") == project-stamp ]] ||
  fail "removal must preserve pre-existing desktop-build-stamp.json in a shared custom HERMES_HOME"

pass "Round 43 safety regressions (absolute installs venv/bin user script, EnvironmentFile shutdown race, unquarantined late installs/<id>, shared-home desktop-build-stamp.json, real-HOME shell PATH wiring)"

# Round 44 regressions:
# 1. UnsetEnvironment=PYTHONSAFEPATH restores cwd shadowing so an independent
#    gateway unit is preserved, and an unverified ELF ~/.hermes/bin/uvx (plus
#    shared ~/.hermes/node and ~/.hermes/bootstrap-cache) is never signaled or
#    auto-deleted during removal.
new_home remove-unset-env-and-legacy-uvx
run_cli --now || fail "unset-env/uvx fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/bin" "$test_home/other-checkout/hermes_cli" "$test_home/.config/systemd/user" "$hermes_home/bin" "$hermes_home/node/bin" "$hermes_home/bootstrap-cache"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf '[Service]\nWorkingDirectory=%s/other-checkout\nEnvironment=PYTHONSAFEPATH=1\nUnsetEnvironment=PYTHONSAFEPATH\nExecStart="%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$test_home" "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-unset.service"
printf 'user-node\n' >"$hermes_home/node/bin/node"
printf 'user-cache\n' >"$hermes_home/bootstrap-cache/data"
cp -L "$(command -v sleep)" "$hermes_home/bin/uvx"
chmod +x "$hermes_home/bin/uvx"
"$hermes_home/bin/uvx" 30 &
uvx_pid=$!
sleep 0.05
touch "$test_tmp/package-installed"
run_remove && { kill -TERM "$uvx_pid" 2>/dev/null || true; wait "$uvx_pid" 2>/dev/null || true; fail "running unverified ELF ~/.hermes/bin/uvx must refuse rather than be signaled"; }
pid_running "$uvx_pid" || { wait "$uvx_pid" 2>/dev/null || true; fail "removal must not signal unverified ELF ~/.hermes/bin/uvx"; }
kill -TERM "$uvx_pid" 2>/dev/null || true
wait "$uvx_pid" 2>/dev/null || true
touch "$test_tmp/package-installed"
run_remove || fail "removal runs cleanly once unverified ELF uvx stops" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $hermes_home/bin/uvx && -f $hermes_home/node/bin/node && -f $hermes_home/bootstrap-cache/data && -f $test_home/.config/systemd/user/hermes-gateway-unset.service ]] ||
  fail "UnsetEnvironment=PYTHONSAFEPATH preserves standalone gateway while unverified uvx, node, and bootstrap-cache stay intact"

# 2. Symlinked .git/omarchy-desktop-runtime.patch is replaced atomically on
#    repair without clobbering its target file, and launcher-only repair wires
#    ~/.local/bin into ~/.bashrc when absent from PATH.
new_home repair-patch-symlink-and-path-wiring
run_cli --now || fail "patch-symlink/path-wiring fixture sets up" "$(cat "$test_tmp/output")"
printf 'keep-victim\n' >"$test_home/victim.txt"
ln -sf "$test_home/victim.txt" "$runtime/.git/omarchy-desktop-runtime.patch"
rm -f "$test_home/.local/bin/hermes" "$test_home/.bashrc"
HOME="$test_home" HERMES_HOME="$hermes_home" SHELL=/bin/bash PATH="$test_tmp/bin:/usr/bin:/bin" npm_config_yes= \
  bash "$test_tmp/bin/omarchy-install-hermes-cli" --now >"$test_tmp/output" 2>&1 ||
  fail "launcher-only repair succeeds with symlinked runtime.patch and no ~/.local/bin on PATH" "$(cat "$test_tmp/output")"
[[ $(cat "$test_home/victim.txt") == keep-victim && ! -L $runtime/.git/omarchy-desktop-runtime.patch ]] ||
  fail "repair replaces symlinked omarchy-desktop-runtime.patch atomically without overwriting its target"
grep -q '\.local/bin' "$test_home/.bashrc" ||
  fail "launcher-only repair wires ~/.local/bin into ~/.bashrc when absent from PATH"

# 3. Unwritable ~/.local/bin (with writable lock file) aborts removal BEFORE
#    deleting the gateway unit, leaving runtime and gateway intact.
new_home remove-unwritable-local-bin-keeps-gateway
run_cli --now || fail "unwritable-local-bin fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway.service"
chmod 555 "$test_home/.local/bin"
touch "$test_tmp/package-installed"
run_remove && { chmod 755 "$test_home/.local/bin"; fail "unwritable ~/.local/bin must abort removal"; }
chmod 755 "$test_home/.local/bin"
[[ -d $runtime && -f $test_home/.config/systemd/user/hermes-gateway.service && -f $test_home/.local/bin/hermes ]] ||
  fail "unwritable ~/.local/bin must abort before deleting gateway registration and preserve runtime and launchers"

pass "Round 44 safety regressions (idle installs/<id> cleanliness, UnsetEnvironment=PYTHONSAFEPATH, legacy ELF uvx holder, atomic patch symlink replacement, repair PATH wiring, unwritable ~/.local/bin keeps gateway)"

# Round 45 regressions:
# 1. Symlinked ~/.hermes/bin/hermes into runtime does not trigger NameError in
#    hermes_holders, and empty PYTHONPATH entry with -P in a standalone checkout
#    is refused rather than killed.
new_home remove-home-bin-symlink-and-empty-pythonpath
run_cli --now || fail "home-bin-symlink fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/bin" "$runtime/venv/bin" "$test_home/standalone-pp/hermes_cli"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
ln -s "$runtime/.hermes/bin/hermes" "$hermes_home/bin/hermes"
printf '' >"$test_home/standalone-pp/hermes_cli/__init__.py"
printf 'import os, sys, time\nf = open(sys.argv[1], "w")\nopen(sys.argv[2], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/standalone-pp/hermes_cli/main.py"
rm -f "$test_tmp/empty-pp-pid"
(
  cd "$test_home/standalone-pp"
  PYTHONPATH=":$runtime" exec "$runtime/venv/bin/python" -P -m hermes_cli.main "$hermes_home/state.db" "$test_tmp/empty-pp-pid"
) &
empty_pp_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/empty-pp-pid ]] && break
  sleep 0.02
done
empty_pp_pid=$(cat "$test_tmp/empty-pp-pid")
touch "$test_tmp/package-installed"
run_remove && { kill -TERM "$empty_pp_pid" 2>/dev/null || true; wait "$empty_pp_job" 2>/dev/null || true; fail "empty PYTHONPATH segment with -P in standalone checkout must be refused"; }
pid_running "$empty_pp_pid" || { wait "$empty_pp_job" 2>/dev/null || true; fail "empty PYTHONPATH segment with -P must not be killed as Hermes"; }
kill -TERM "$empty_pp_pid" 2>/dev/null || true
wait "$empty_pp_job" 2>/dev/null || true
touch "$test_tmp/package-installed"
run_remove || fail "removal succeeds cleanly with ~/.hermes/bin/hermes symlinked to runtime" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $hermes_home/bin/hermes ]] ||
  fail "removal deletes runtime and its symlinked ~/.hermes/bin/hermes"

# 2. File added under installs/<id> while the runtime confirmation prompt is
#    open aborts confirmed runtime deletion.
new_home remove-confirm-install-slot-added-during-prompt
run_cli --now || fail "confirm-install-slot fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/venv"
printf 'local-edit\n' >"$runtime/local.txt"
cat >"$test_tmp/bin/gum" <<GUM
#!/bin/bash
printf 'added-during-prompt\n' >"$hermes_home/installs/$own_install_id/new-note.txt"
exit 0
GUM
chmod +x "$test_tmp/bin/gum"
touch "$test_tmp/package-installed"
run_confirm_remove keep-gum || fail "removal runs when file added to installs/<id> during prompt" "$(cat "$test_tmp/output")"
[[ -d $runtime && $(cat "$hermes_home/installs/$own_install_id/new-note.txt") == added-during-prompt ]] ||
  fail "file added under installs/<id> during runtime confirmation must abort deletion"

# 3. Unit replaced during `systemctl disable --now` is restored rather than
#    unlinked, and PYTHONPATH inherited from `systemctl --user show-environment`
#    prevents claiming a standalone Python gateway.
new_home remove-disable-race-and-manager-pythonpath
run_cli --now || fail "disable-race/mgr-pp fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/bin" "$test_home/.config/systemd/user"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-disrace.service"
printf '[Service]\nExecStart="%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-mgrpp.service"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r45-orig"
rm -f "$test_tmp/r45-disrace-stopped"
cat >"$test_tmp/bin/systemctl" <<R45MOCK
#!/bin/bash
if [[ \$2 == "show-environment" ]]; then
  echo "PYTHONPATH=$test_home/external-standalone"
  exit 0
elif [[ \$2 == "is-active" && \$3 == "hermes-gateway-disrace.service" ]]; then
  if [[ ! -e "$test_tmp/r45-disrace-stopped" ]]; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway-disrace.service"* ]]; then
  echo "InvocationID=r45inv1"
  echo "MainPID=0"
  echo "ControlGroup="
  echo "Id=hermes-gateway-disrace.service"
  exit 0
elif [[ \$2 == "disable" ]]; then
  echo "unexpected systemctl disable call (follows [Install] Also=)" >&2
  exit 9
elif [[ \$2 == "stop" && \$3 == "hermes-gateway-disrace.service" ]]; then
  touch "$test_tmp/r45-disrace-stopped"
  printf '[Service]\nExecStart=/usr/local/bin/replaced-during-stop\n' >"$test_home/.config/systemd/user/hermes-gateway-disrace.service"
fi
exit 0
R45MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
run_remove || { mv "$test_tmp/bin/systemctl.r45-orig" "$test_tmp/bin/systemctl"; fail "removal runs with stop race and manager PYTHONPATH" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r45-orig" "$test_tmp/bin/systemctl"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway-disrace.service && -f $test_home/.config/systemd/user/hermes-gateway-mgrpp.service ]] ||
  fail "unit replaced during shutdown and unit inheriting external manager PYTHONPATH must both be preserved"
grep -q 'replaced-during-stop' "$test_home/.config/systemd/user/hermes-gateway-disrace.service" ||
  fail "replacement unit written during shutdown keeps its contents"

# 4. Unwritable ~/.hermes/bin with an owned symlink aborts BEFORE deleting the
#    gateway unit, and confirmed deletion of a custom HERMES_HOME nested inside
#    ~/.config/Hermes cleanly removes both directories.
new_home remove-unwritable-home-bin-keeps-gateway
run_cli --now || fail "unwritable-home-bin fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/bin" "$test_home/.config/systemd/user"
ln -s "$runtime/.hermes/bin/hermes" "$hermes_home/bin/hermes"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway.service"
chmod 555 "$hermes_home/bin"
touch "$test_tmp/package-installed"
run_remove && { chmod 755 "$hermes_home/bin"; fail "unwritable ~/.hermes/bin must abort removal"; }
chmod 755 "$hermes_home/bin"
[[ -d $runtime && -f $test_home/.config/systemd/user/hermes-gateway.service && -L $hermes_home/bin/hermes ]] ||
  fail "unwritable ~/.hermes/bin must abort before deleting gateway registration and restore runtime"

new_home remove-nested-custom-home-under-config
mkdir -p "$test_home/.config/Hermes"
printf 'settings\n' >"$test_home/.config/Hermes/settings.json"
OMARCHY_TEST_HOME="$test_home/.config/Hermes/agent-data" run_cli --now || fail "nested custom home sets up" "$(cat "$test_tmp/output")"
touch "$test_tmp/package-installed"
OMARCHY_TEST_HOME="$test_home/.config/Hermes/agent-data" run_confirm_remove all || fail "confirmed deletion of custom HERMES_HOME nested under ~/.config/Hermes succeeds" "$(cat "$test_tmp/output")"
[[ ! -e $test_home/.config/Hermes/agent-data && ! -e $test_home/.config/Hermes ]] ||
  fail "confirmed deletion of nested custom HERMES_HOME removes both agent-data and ~/.config/Hermes"

pass "Round 45 safety regressions (under() order, empty PYTHONPATH with -P, installs/<id> prompt edit, disable-race unit restore, manager PYTHONPATH, unwritable ~/.hermes/bin keeps gateway, nested custom home under ~/.config/Hermes)"

# Round 46 regressions:
# 1. `env -C relative` resolves against WorkingDirectory, unrecorded file in
#    installs/<id>/venv/lib/.../site-packages/ blocks automatic removal, and
#    `PYTHONPATH=.` inside the managed checkout is stopped as Hermes.
new_home remove-env-c-rel-sitepkg-and-dot-pythonpath
run_cli --now || fail "round-46 fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages" \
  "$runtime/venv/bin" "$test_home/gateways/standalone/hermes_cli" "$test_home/.config/systemd/user"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf 'private-tool\n' >"$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/my_private_tool.py"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with unrecorded site-packages user file" "$(cat "$test_tmp/output")"
[[ -f $hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/my_private_tool.py && -d $runtime ]] ||
  fail "unrecorded user file in installs/<id>/venv/lib/.../site-packages/ must block automatic deletion"
rm -f "$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/my_private_tool.py"
printf '[Service]\nWorkingDirectory=%s/gateways\nExecStart=/usr/bin/env -C standalone "%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$test_home" "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-envcrel.service"
mkdir -p "$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/hermes_cli" \
  "$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/pkg.dist-info"
printf '' >"$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/hermes_cli/__init__.py"
cat >"$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages/hermes_cli/dot_gw.py" <<'PY'
import os, sys, time
open(sys.argv[1], 'w').write(str(os.getpid()))
time.sleep(30)
PY
python3 - "$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
rows = []
for rel in ('hermes_cli/__init__.py', 'hermes_cli/dot_gw.py'):
    data = (sp / rel).read_bytes()
    digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
    rows.append(f'{rel},sha256={digest},{len(data)}\n')
(sp / 'pkg.dist-info/RECORD').write_text(''.join(rows))
PY
snapshot_test_venv_records "$runtime" "$hermes_home"
rm -f "$test_tmp/dot-pp-pid" "$test_tmp/safe-pp-pid"
(
  cd "$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages"
  PYTHONPATH=. exec "$runtime/venv/bin/python" -m hermes_cli.dot_gw "$test_tmp/dot-pp-pid"
) &
dot_pp_job=$!
PYTHONPATH="$hermes_home/installs/$own_install_id/venv/lib/python3.12/site-packages" "$runtime/venv/bin/python" -P -m hermes_cli.dot_gw "$test_tmp/safe-pp-pid" &
safe_pp_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/dot-pp-pid && -s $test_tmp/safe-pp-pid ]] && break
  sleep 0.02
done
dot_pp_pid=$(cat "$test_tmp/dot-pp-pid")
safe_pp_pid=$(cat "$test_tmp/safe-pp-pid")
touch "$test_tmp/package-installed"
run_remove && { kill -TERM "$dot_pp_pid" "$safe_pp_pid" 2>/dev/null || true; wait "$dot_pp_job" "$safe_pp_job" 2>/dev/null || true; fail "mutable PYTHONPATH=. process holding installs dir open must block removal without being killed"; }
pid_running "$dot_pp_pid" && [[ -d $runtime ]] ||
  { kill -TERM "$dot_pp_pid" "$safe_pp_pid" 2>/dev/null || true; wait "$dot_pp_job" "$safe_pp_job" 2>/dev/null || true; fail "mutable PYTHONPATH=. process must be spared and runtime preserved"; }
kill -TERM "$dot_pp_pid" 2>/dev/null || true
wait "$dot_pp_job" 2>/dev/null || true
run_remove || { kill -TERM "$safe_pp_pid" 2>/dev/null || true; wait "$safe_pp_job" 2>/dev/null || true; fail "removal stops -P managed gateway after mutable PYTHONPATH=. holder exits" "$(cat "$test_tmp/output")"; }
wait "$safe_pp_job" 2>/dev/null || true
! pid_running "$safe_pp_pid" ||
  { kill -TERM "$safe_pp_pid" 2>/dev/null || true; wait "$safe_pp_job" 2>/dev/null || true; fail "-P managed gateway must be stopped"; }
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway-envcrel.service ]] ||
  fail "env -C relative standalone gateway stays while -P managed gateway is stopped and cleaned up"

# 2. Custom HERMES_HOME/bin/uvx ELF binary is never signaled during removal,
#    and Fish setup with symlinked config.fish writes conf.d/omarchy-hermes-path.fish.
new_home remove-custom-home-uvx-and-fish-symlink
mkdir -p "$test_home/dotfiles" "$test_home/.config/fish"
printf '# dotfiles fish\n' >"$test_home/dotfiles/config.fish"
ln -s "$test_home/dotfiles/config.fish" "$test_home/.config/fish/config.fish"
HOME="$test_home" HERMES_HOME="$test_home/custom-fish-home" XDG_CONFIG_HOME="$test_home/.config" SHELL=/usr/bin/fish PATH="$test_tmp/bin:/usr/bin:/bin" npm_config_yes= \
  bash "$test_tmp/bin/omarchy-install-hermes-cli" --now >"$test_tmp/output" 2>&1 ||
  fail "Fish setup with symlinked config.fish succeeds" "$(cat "$test_tmp/output")"
[[ $(cat "$test_home/dotfiles/config.fish") == '# dotfiles fish' ]] &&
  grep -q '\.local/bin' "$test_home/.config/fish/conf.d/omarchy-hermes-path.fish" ||
  fail "Fish setup with symlinked config.fish writes conf.d drop-in without editing symlink target"
mkdir -p "$test_home/custom-fish-home/bin"
cp -L "$(command -v sleep)" "$test_home/custom-fish-home/bin/uvx"
chmod +x "$test_home/custom-fish-home/bin/uvx"
"$test_home/custom-fish-home/bin/uvx" 30 &
custom_uvx_pid=$!
sleep 0.05
touch "$test_tmp/package-installed"
OMARCHY_TEST_HOME="$test_home/custom-fish-home" run_remove && { kill -TERM "$custom_uvx_pid" 2>/dev/null || true; wait "$custom_uvx_pid" 2>/dev/null || true; fail "custom HERMES_HOME/bin/uvx must be treated as unrelated, not signaled as Hermes"; }
pid_running "$custom_uvx_pid" || { wait "$custom_uvx_pid" 2>/dev/null || true; fail "removal must not signal custom HERMES_HOME/bin/uvx"; }
kill -TERM "$custom_uvx_pid" 2>/dev/null || true
wait "$custom_uvx_pid" 2>/dev/null || true

pass "Round 46 safety regressions (env -C relative WorkingDirectory, site-packages RECORD check, PYTHONPATH=. managed gateway, custom home bin/uvx untouched, Fish symlinked config.fish conf.d)"

# Real 0.23.5 layout regressions:
# - hermes-agent wrapper invoking `.hermes/bin/hermes --run-module run_agent "$@"`
#   is recognized as ours during launcher repair (no spurious backup dir) and
#   deleted cleanly on removal.
# - `ui-tui/dist/`, snapshotted upstream tags pointing to commits outside
#   `origin/*`, and the 0.23.5 PM `installs/<id>/` layout (`bootstrap/`,
#   `locks/`, `leases/`, `inputs/`, `pm-runtime/generations/<hex>/`,
#   `environments/<hex>/{.lease-managed,venv/,workspace/}`) auto-remove cleanly
#   when unmodified, while user files dropped into `workspace/` or symlinked
#   dirs inside `venv/lib/.../site-packages/` block automatic removal.
new_home real-0235-layout
run_cli --now || fail "real-0235-layout fixture sets up" "$(cat "$test_tmp/output")"
quoted_hermes=$(python3 -c 'import shlex, sys; print(shlex.quote(sys.argv[1]))' "$runtime/.hermes/bin/hermes")
cat >"$test_home/.local/bin/hermes-agent" <<SH
#!/bin/sh
exec $quoted_hermes --run-module run_agent "\$@"
SH
chmod +x "$test_home/.local/bin/hermes-agent"
rm -f "$test_home/.local/bin/hermes"
run_cli --now || fail "launcher repair succeeds beside real 0.23.5 hermes-agent wrapper" "$(cat "$test_tmp/output")"
[[ -z $(find "$test_home/.local/bin" -maxdepth 1 -name '.hermes-before-desktop.*' -print) ]] ||
  fail "launcher repair beside Hermes-owned hermes-agent creates no spurious backup directory"
# Unverified ui-tui/dist/ files block automatic removal (prompting instead of
# deleting files that could have been written concurrently during setup).
mkdir -p "$runtime/ui-tui/dist"
printf 'body { color: red; }\n' >"$runtime/ui-tui/dist/local.css"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with ui-tui/dist/local.css" "$(cat "$test_tmp/output")"
[[ -f $runtime/ui-tui/dist/local.css ]] ||
  fail "unverified ui-tui/dist/ files must block automatic removal"
rm -rf "$runtime/ui-tui/dist"
abandoned_commit=$(git -C "$runtime" -c user.name=Test -c user.email=test@example.com commit-tree -m "abandoned upstream rc" "$(git -C "$runtime" rev-parse 'HEAD^{tree}')")
git -C "$runtime" tag -f "abandoned-rc.6-v0.21.5" "$abandoned_commit"
git -C "$runtime" for-each-ref --format='%(objectname) %(refname)' refs/tags >"$runtime/.git/omarchy-desktop-tags"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
slot="$hermes_home/installs/$own_install_id"
env_hex="4e147b2038b143b0b7fab2bf42ea1c7b"
gen_hex="f2a4fc34827746c7b8abf152f47545cd"
mkdir -p \
  "$slot/bootstrap" \
  "$slot/locks" \
  "$slot/leases/environments/$env_hex" \
  "$slot/leases/pm-runtime/$gen_hex" \
  "$slot/inputs/pm" \
  "$slot/pm-runtime/generations" \
  "$slot/environments/$env_hex/workspace/hermes_agent.egg-info"
if command -v uv >/dev/null 2>&1; then
  uv venv -q --no-project --no-python-downloads "$slot/pm-runtime/generations/$gen_hex"
  uv venv -q --no-project --no-python-downloads "$slot/environments/$env_hex/venv"
else
  /usr/bin/python3 -m venv --without-pip "$slot/pm-runtime/generations/$gen_hex"
  /usr/bin/python3 -m venv --without-pip "$slot/environments/$env_hex/venv"
fi
mkdir -p "$slot/environments/$env_hex/venv/lib/python3.14/site-packages"
: >"$slot/.install.lock"
printf '{"schema":1}\n' >"$slot/facts.json"
printf '{"ok":true}\n' >"$slot/bootstrap/default.json"
: >"$slot/locks/install.lock"
: >"$slot/leases/environments/$env_hex/bce61ba3196a440eb53fd97f7171ac07"
: >"$slot/leases/pm-runtime/$gen_hex/a7a94098d15a4a1390e24eac7f106c92"
printf '%s\n' "$runtime" >"$slot/inputs/.project-root"
cp -- "$runtime/pm/lock.json" "$slot/inputs/pm/lock.json"
: >"$slot/pm-runtime/.prepare.lock"
printf '{"generation":"generations/%s"}\n' "$gen_hex" >"$slot/pm-runtime/selected.json"
: >"$slot/pm-runtime/generations/$gen_hex/.lock"
: >"$slot/pm-runtime/generations/$gen_hex/.lease-managed"
printf '{}\n' >"$slot/pm-runtime/generations/$gen_hex/pm-runtime.json"
: >"$slot/environments/$env_hex/.lease-managed"
: >"$slot/environments/$env_hex/venv/.lock"
tracked_sample=$(git -C "$runtime" ls-files | head -n1)
mkdir -p "$slot/environments/$env_hex/workspace/$(dirname -- "$tracked_sample")"
cp -- "$runtime/$tracked_sample" "$slot/environments/$env_hex/workspace/$tracked_sample"
mkdir -p "$slot/inputs"
: >"$slot/inputs/uv.lock"
: >"$slot/environments/$env_hex/workspace/hermes_agent.egg-info/PKG-INFO"
# Untracked user file in workspace blocks auto-removal.
printf 'user notes\n' >"$slot/environments/$env_hex/workspace/user-notes.txt"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with untracked file in PM workspace" "$(cat "$test_tmp/output")"
[[ -d $runtime && -f $slot/environments/$env_hex/workspace/user-notes.txt ]] ||
  fail "untracked user file in PM environments/*/workspace must block automatic removal"
rm -f "$slot/environments/$env_hex/workspace/user-notes.txt"
# Symlinked directory inside venv site-packages blocks auto-removal.
mkdir -p "$test_home/external-pkg"
ln -s "$test_home/external-pkg" "$slot/environments/$env_hex/venv/lib/python3.14/site-packages/my_pkg"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with symlinked dir in PM venv site-packages" "$(cat "$test_tmp/output")"
[[ -d $runtime && -L $slot/environments/$env_hex/venv/lib/python3.14/site-packages/my_pkg ]] ||
  fail "symlinked dir in PM venv site-packages must block automatic removal"
rm -f "$slot/environments/$env_hex/venv/lib/python3.14/site-packages/my_pkg"
# Direct edit to a tracked-name copy inside PM environments/*/workspace blocks auto-removal.
printf 'edited-by-user\n' >>"$slot/environments/$env_hex/workspace/$tracked_sample"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with edited tracked-name file in PM workspace" "$(cat "$test_tmp/output")"
[[ -d $runtime && -f $slot/environments/$env_hex/workspace/$tracked_sample ]] ||
  fail "direct edit to a tracked-name copy inside PM environments/*/workspace must block automatic removal"
cp -- "$runtime/$tracked_sample" "$slot/environments/$env_hex/workspace/$tracked_sample"
# Recreate the real 0.23.5 `--run-module run_agent` hermes-agent wrapper right
# before removal and assert its exact contents so removal exercises it directly.
cat >"$test_home/.local/bin/hermes-agent" <<SH
#!/bin/sh
exec $quoted_hermes --run-module run_agent "\$@"
SH
chmod +x "$test_home/.local/bin/hermes-agent"
grep -qxF "exec $quoted_hermes --run-module run_agent \"\$@\"" "$test_home/.local/bin/hermes-agent" ||
  fail "0.23.5 hermes-agent wrapper has expected --run-module run_agent line before removal"
# Once clean, full 0.23.5 layout + hermes-agent wrapper auto-removes cleanly.
touch "$test_tmp/package-installed"
run_remove || fail "clean 0.23.5 PM layout removes cleanly" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $slot && ! -e $test_home/.local/bin/hermes && ! -e $test_home/.local/bin/hermes-agent && ! -e $test_home/.local/bin/hermes-acp ]] ||
  fail "clean 0.23.5 PM layout, ui-tui/dist, snapshotted upstream RC tag, and hermes-agent wrapper must auto-remove cleanly"
pass "real 0.23.5 PM installs/<id> layout, ui-tui/dist, snapshotted upstream tags, and hermes-agent --run-module wrapper"

# Round 47 & 48 regressions:
# 1. Pending legacy venv retry moves existing venv to a backup outside the
#    checkout (never deleting user files inside venv/) and, when a later stage
#    fails after venv creation, cleans the partial replacement and restores the
#    original venv intact.
use_package "$legacy_release"
new_home legacy-pending-venv-preserved-on-retry
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$release_commit"
: >"$runtime/.git/omarchy-desktop-pending"
mkdir -p "$runtime/venv/bin"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
printf 'diagnostic script\n' >"$runtime/venv/my-diag.py"
OMARCHY_TEST_FAIL_STAGE=path run_cli --now && fail "failing legacy retry after venv stage must fail"
[[ -f $runtime/venv/my-diag.py ]] || fail "failed legacy retry after venv creation must remove partial replacement and restore original venv/ with user files"
run_cli --now || fail "successful legacy retry completes" "$(cat "$test_tmp/output")"
venv_backups=("$hermes_home"/.hermes-venv-before-retry.*)
[[ ${#venv_backups[@]} == 1 && -f ${venv_backups[0]}/my-diag.py ]] ||
  fail "successful legacy retry preserves previous incomplete venv outside the checkout"
# Unrecorded user file inside legacy venv/lib/python*/site-packages/ blocks auto-removal.
mkdir -p "$runtime/venv/lib/python3.11/site-packages"
printf 'local maintenance\n' >"$runtime/venv/lib/python3.11/site-packages/local-maintenance.py"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with user file in legacy venv site-packages" "$(cat "$test_tmp/output")"
[[ -d $runtime && -f $runtime/venv/lib/python3.11/site-packages/local-maintenance.py ]] ||
  fail "unrecorded user file inside legacy venv/lib/python*/site-packages/ must block automatic removal"
use_package "$current_release"

# 2. A directory named hermes-gateway.service.bak does not break removal, a
#    truncated/non-executable side launcher aborts publication before touching
#    live launchers, a user script inside PM venv/share/ is refused rather than
#    signaled, and a ~/.local/bin/node link through a symlinked installs/<id> is
#    preserved.
new_home remove-gateway-bak-dir-and-bad-side-launcher
run_cli --now || fail "round-47/48 fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/hermes-gateway.service.bak" "$test_home/.config/systemd/user/default.target.wants"
printf 'keep-bak-dir\n' >"$test_home/.config/systemd/user/hermes-gateway.service.bak/note.txt"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n[Install]\nAlso=unrelated.service\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway.service"
ln -s "../hermes-gateway.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway.service"
prev_side="#!/bin/sh
exec /usr/local/bin/working-hermes-agent \"\$@\""
printf '%s\n' "$prev_side" >"$test_home/.local/bin/hermes-agent"
chmod +x "$test_home/.local/bin/hermes-agent"
cp -- "$runtime/scripts/install.sh" "$test_home/orig-install.sh"
[[ -f $runtime/hermes_cli/venv_sync.py ]] && mv -- "$runtime/hermes_cli/venv_sync.py" "$test_home/orig-venv-sync.py"
[[ -f $runtime/hermes_cli/source_completion.py ]] && mv -- "$runtime/hermes_cli/source_completion.py" "$test_home/orig-source-completion.py"
rm -f "$test_home/.local/bin/hermes"
cat >"$runtime/scripts/install.sh" <<BADSIDE
#!/bin/bash
mkdir -p "\$HOME/.local/bin"
printf '#!/bin/sh\nexec "%s/.hermes/bin/hermes" "\$@"\n' "$runtime" >"\$HOME/.local/bin/hermes"
chmod +x "\$HOME/.local/bin/hermes"
printf '#!/bin/sh\nexec "' >"\$HOME/.local/bin/hermes-agent"
exit 0
BADSIDE
chmod +x "$runtime/scripts/install.sh"
run_cli --now && fail "truncated non-executable side launcher must fail publication"
[[ $(cat "$test_home/.local/bin/hermes-agent") == "$prev_side" && ! -e $test_home/.local/bin/hermes ]] ||
  fail "bad side launcher must abort before touching live launchers"
mv -f -- "$test_home/orig-install.sh" "$runtime/scripts/install.sh"
[[ -f $test_home/orig-venv-sync.py ]] && mv -f -- "$test_home/orig-venv-sync.py" "$runtime/hermes_cli/venv_sync.py"
[[ -f $test_home/orig-source-completion.py ]] && mv -f -- "$test_home/orig-source-completion.py" "$runtime/hermes_cli/source_completion.py"
run_cli --now || fail "clean repair restores launchers" "$(cat "$test_tmp/output")"
# Running user script under PM venv/share/ must refuse rather than be signaled.
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
env_hex="4e147b2038b143b0b7fab2bf42ea1c7b"
mkdir -p \
  "$hermes_home/installs/$own_install_id/environments/$env_hex/venv/share" \
  "$hermes_home/installs/$own_install_id/environments/$env_hex/venv/lib/python3.14/site-packages/pkg-1.0.dist-info"
printf 'home = /usr/bin\n' >"$hermes_home/installs/$own_install_id/environments/$env_hex/venv/pyvenv.cfg"
printf 'import time\nf = open(__file__)\ntime.sleep(30)\n' >"$hermes_home/installs/$own_install_id/environments/$env_hex/venv/share/backup.py"
python3 - "$hermes_home/installs/$own_install_id/environments/$env_hex/venv" <<'PY'
import base64, hashlib, sys
from pathlib import Path
vr = Path(sys.argv[1])
data = (vr / 'share/backup.py').read_bytes()
digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
(vr / 'lib/python3.14/site-packages/pkg-1.0.dist-info/RECORD').write_text(f'../../../share/backup.py,sha256={digest},{len(data)}\n')
PY
snapshot_test_venv_records "$runtime" "$hermes_home"
python3 "$hermes_home/installs/$own_install_id/environments/$env_hex/venv/share/backup.py" &
share_pid=$!
sleep 0.15
touch "$test_tmp/package-installed"
run_remove && { kill -TERM "$share_pid" 2>/dev/null || true; wait "$share_pid" 2>/dev/null || true; fail "user script in PM venv/share/ must refuse removal rather than be killed"; }
pid_running "$share_pid" || { wait "$share_pid" 2>/dev/null || true; fail "removal must not signal user script under PM venv/share/"; }
kill -TERM "$share_pid" 2>/dev/null || true
wait "$share_pid" 2>/dev/null || true
rm -rf "$hermes_home/installs/$own_install_id"
# Symlinked installs/<id> preserves ~/.local/bin/node pointing through it.
mkdir -p "$test_home/ext-env/bin"
printf '#!/bin/sh\necho ext-node\n' >"$test_home/ext-env/bin/node"
chmod +x "$test_home/ext-env/bin/node"
ln -s "$test_home/ext-env" "$hermes_home/installs/$own_install_id"
ln -s "$hermes_home/installs/$own_install_id/bin/node" "$test_home/.local/bin/node"
touch "$test_tmp/package-installed"
run_remove || fail "removal succeeds when hermes-gateway.service.bak is a directory and installs/<id> is symlinked" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $test_home/.config/systemd/user/hermes-gateway.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway.service && -f $test_home/.config/systemd/user/hermes-gateway.service.bak/note.txt && -L $test_home/.local/bin/node ]] ||
  fail "removal deletes managed gateway unit and wants link while preserving .bak directory and node link through symlinked installs/<id>"
pass "Round 47 & 48 safety regressions (legacy retry partial-venv cleanup/restore, legacy site-packages RECORD check, PM venv/share script refused, .bak dir & Also= safe, side-launcher validation, symlinked installs node link preserved)"

# Round 49 regressions:
# 1. Nested git repository inside node_modules/ blocks automatic removal;
#    relative gateway-unit symlink is removed cleanly; unrelated .bak unit is
#    preserved; symlinked ~/.config/Hermes target cwd does not block removal.
new_home round49-nested-git-rel-unit-bak-and-cfg-symlink
run_cli --now || fail "round-49 fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/apps/desktop/node_modules/my-fork"
git -C "$runtime/apps/desktop/node_modules/my-fork" init -q
printf 'unpushed\n' >"$runtime/apps/desktop/node_modules/my-fork/index.js"
git -C "$runtime/apps/desktop/node_modules/my-fork" add index.js
git -C "$runtime/apps/desktop/node_modules/my-fork" -c user.name=Test -c user.email=test@example.invalid commit -qm fork
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with nested git repo in node_modules" "$(cat "$test_tmp/output")"
[[ -d $runtime/apps/desktop/node_modules/my-fork/.git ]] ||
  fail "nested git repository inside node_modules/ must block automatic removal"
rm -rf "$runtime/apps/desktop/node_modules"
# Relative gateway-unit symlink + unrelated standalone .bak + symlinked ~/.config/Hermes.
mkdir -p "$test_home/.config/systemd/user" "$test_home/.config/systemd/linked-gw" "$test_home/shared-cfg"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/linked-gw/hermes-gateway-rel.service"
ln -s "../linked-gw/hermes-gateway-rel.service" "$test_home/.config/systemd/user/hermes-gateway-rel.service"
printf '[Service]\nExecStart=/usr/local/bin/standalone-hermes gateway run\n' >"$test_home/.config/systemd/user/hermes-gateway-rel.service.bak"
ln -s "$test_home/shared-cfg" "$test_home/.config/Hermes"
(cd "$test_home/shared-cfg" && sleep 30) &
cfg_cwd_pid=$!
sleep 0.05
touch "$test_tmp/package-installed"
run_remove || { kill -TERM "$cfg_cwd_pid" 2>/dev/null || true; wait "$cfg_cwd_pid" 2>/dev/null || true; fail "removal succeeds with relative gateway symlink and busy symlinked ~/.config/Hermes target" "$(cat "$test_tmp/output")"; }
kill -TERM "$cfg_cwd_pid" 2>/dev/null || true
wait "$cfg_cwd_pid" 2>/dev/null || true
[[ ! -e $runtime && ! -L $test_home/.config/systemd/user/hermes-gateway-rel.service && -f $test_home/.config/systemd/user/hermes-gateway-rel.service.bak && -L $test_home/.config/Hermes ]] ||
  fail "relative gateway symlink must be removed while unrelated .bak and symlinked ~/.config/Hermes survive"

# 2. Linked managed checkout preserves a gateway pointing directly at the real
#    checkout path.
new_home round49-linked-checkout-preserves-direct-gateway
run_cli --now || fail "round-49 linked fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/src" "$test_home/.config/systemd/user"
mv "$runtime" "$test_home/src/hermes-agent"
ln -s "$test_home/src/hermes-agent" "$runtime"
printf '[Service]\nExecStart="%s/src/hermes-agent/.hermes/bin/hermes" gateway run\n' "$test_home" >"$test_home/.config/systemd/user/hermes-gateway-direct.service"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs on linked checkout with direct gateway" "$(cat "$test_tmp/output")"
[[ ! -L $runtime && -d $test_home/src/hermes-agent && -f $test_home/.config/systemd/user/hermes-gateway-direct.service ]] ||
  fail "unlinking a symlinked checkout must preserve a gateway targeting the preserved real checkout"

# 3. Confirmed data removal succeeds on an unchanged 0.23.5 home carrying an
#    installs/<id> slot without a completion marker, and catches edits inside a
#    non-Git tarball runtime while the prompt is open.
new_home round49-confirm-install-slot-and-nongit
mkdir -p "$runtime" "$hermes_home/installs/$(printf '%s' "$(realpath -m -- "$runtime")" | sha256sum | cut -c1-16)/locks"
printf 'tarball-runtime\n' >"$runtime/cli.py"
: >"$hermes_home/installs/$(printf '%s' "$(realpath -m -- "$runtime")" | sha256sum | cut -c1-16)/locks/install.lock"
cat >"$test_tmp/bin/gum" <<GUM
#!/bin/bash
printf 'edited-during-prompt\n' >>"$runtime/cli.py"
exit 0
GUM
chmod +x "$test_tmp/bin/gum"
touch "$test_tmp/package-installed"
run_confirm_remove keep-gum || fail "removal runs when non-git runtime edited during confirm" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] && grep -q 'edited-during-prompt' "$runtime/cli.py" ||
  fail "edit inside non-Git runtime during confirmation must abort home deletion"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "confirmed deletion of unchanged 0.23.5 home with installs/<id> succeeds" "$(cat "$test_tmp/output")"
[[ ! -e $hermes_home ]] ||
  fail "confirmed deletion of unchanged 0.23.5 home with installs/<id> must remove home cleanly"
pass "Round 49 safety regressions (nested git repo in node_modules, relative unit symlink, unrelated .bak, symlinked ~/.config/Hermes, linked checkout direct gateway, non-Git confirm edit, 0.23.5 home confirm)"

# Round 50 regressions:
# 1. Unsnapshotted files under apps/desktop/node_modules/ and edited wheel
#    RECORD-digested files in PM venv/ block automatic removal, while matching
#    digests remove cleanly.
new_home round50-node-modules-and-record-digests
run_cli --now || fail "round50 digest fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/apps/desktop/node_modules/dep"
printf 'user notes\n' >"$runtime/apps/desktop/node_modules/dep/user-notes.md"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with unsnapshotted node_modules file" "$(cat "$test_tmp/output")"
[[ -f $runtime/apps/desktop/node_modules/dep/user-notes.md ]] ||
  fail "unsnapshotted file in apps/desktop/node_modules/ must block automatic removal"
rm -rf "$runtime/apps/desktop/node_modules"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
env_hex="4e147b2038b143b0b7fab2bf42ea1c7b"
pm_sp="$hermes_home/installs/$own_install_id/environments/$env_hex/venv/lib/python3.14/site-packages"
mkdir -p "$pm_sp/pkg" "$pm_sp/pkg-1.0.dist-info"
printf 'home = /usr/bin\n' >"$hermes_home/installs/$own_install_id/environments/$env_hex/venv/pyvenv.cfg"
printf 'VALUE = 1\n' >"$pm_sp/pkg/mod.py"
orig_b64=$(python3 -c 'import base64, hashlib, sys; print(base64.urlsafe_b64encode(hashlib.sha256(open(sys.argv[1], "rb").read()).digest()).rstrip(b"=").decode())' "$pm_sp/pkg/mod.py")
orig_sz=$(stat -c '%s' "$pm_sp/pkg/mod.py")
printf 'pkg/mod.py,sha256=%s,%s\n' "$orig_b64" "$orig_sz" >"$pm_sp/pkg-1.0.dist-info/RECORD"
snapshot_test_venv_records "$runtime" "$hermes_home"
printf 'VALUE = 2\n' >"$pm_sp/pkg/mod.py"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with edited RECORD-digested PM venv file" "$(cat "$test_tmp/output")"
[[ -d $runtime && -f $pm_sp/pkg/mod.py ]] ||
  fail "edited file whose wheel RECORD carries a sha256 digest must block automatic removal"
printf 'VALUE = 1\n' >"$pm_sp/pkg/mod.py"
touch "$test_tmp/package-installed"
run_remove || fail "removal succeeds when RECORD sha256 digest matches" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $hermes_home/installs/$own_install_id ]] ||
  fail "unmodified RECORD-digested PM venv file must auto-remove cleanly"

# 2. Legacy setup refuses a competing venv swapped before python-deps, resumes
#    through a symlinked legacy checkout, clears PYTHONHOME/PYTHONPATH during
#    legacy launcher repair, and checks legacy venv RECORD digests.
use_package "$legacy_release"
new_home round50-legacy-venv-swap-and-symlink
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$release_commit"
: >"$runtime/.git/omarchy-desktop-pending"
cat >"$test_tmp/swap-venv-hook" <<'HOOK'
#!/bin/bash
rt="$1"
mv "$rt/venv" "$rt/.old-reserved-venv"
mkdir -p "$rt/venv/bin"
printf 'home = /usr/bin\n' >"$rt/venv/pyvenv.cfg"
printf 'competing-user-venv\n' >"$rt/venv/user-marker"
HOOK
chmod +x "$test_tmp/swap-venv-hook"
: >"$test_tmp/stage-events"
OMARCHY_TEST_AFTER_VENV_HOOK="$test_tmp/swap-venv-hook" run_cli --now &&
  fail "swapping venv before python-deps must abort legacy setup"
! grep -qx 'python-deps' "$test_tmp/stage-events" ||
  fail "python-deps must not run against a competing replacement venv"
[[ -f $runtime/venv/user-marker ]] ||
  fail "competing replacement venv must stay intact on abort"

new_home round50-legacy-symlink-and-pythonhome
mkdir -p "$hermes_home"
git clone -q "$test_tmp/seed" "$test_home/moved-legacy-rt"
git -C "$test_home/moved-legacy-rt" checkout -q --detach "$release_commit"
ln -s "$test_home/moved-legacy-rt" "$runtime"
run_cli --now || fail "legacy setup resumes through a symlinked checkout" "$(cat "$test_tmp/output")"
[[ -L $runtime && -f $runtime/venv/pyvenv.cfg && -x $test_home/.local/bin/hermes ]] ||
  fail "symlinked legacy checkout must complete venv setup and publish launchers"
# Replace mock hermes with a Python-backed script and verify broken PYTHONHOME
# does not break legacy launcher repair.
cat >"$runtime/venv/bin/hermes" <<'PY'
#!/usr/bin/python3
import sys
if len(sys.argv) >= 3 and sys.argv[1] == 'chat' and sys.argv[2] == '--help':
    print('[-q QUERY, --query QUERY] [--tui]')
else:
    print('hermes-agent 0.0.0-test')
PY
chmod +x "$runtime/venv/bin/hermes"
rm -f "$test_home/.local/bin/hermes"
PYTHONHOME="/nonexistent-pythonhome" PYTHONPATH="/nonexistent-pythonpath" run_cli --now ||
  fail "inherited broken PYTHONHOME must not block legacy launcher repair" "$(cat "$test_tmp/output")"
[[ -x $test_home/.local/bin/hermes ]] || fail "legacy launcher repair restores hermes despite broken PYTHONHOME"
# Legacy venv RECORD digest mismatch blocks automatic removal.
leg_sp="$runtime/venv/lib/python3.14/site-packages"
mkdir -p "$leg_sp/dep" "$leg_sp/dep-1.0.dist-info"
printf 'OK = 1\n' >"$leg_sp/dep/a.py"
leg_b64=$(python3 -c 'import base64, hashlib, sys; print(base64.urlsafe_b64encode(hashlib.sha256(open(sys.argv[1], "rb").read()).digest()).rstrip(b"=").decode())' "$leg_sp/dep/a.py")
leg_sz=$(stat -c '%s' "$leg_sp/dep/a.py")
printf 'dep/a.py,sha256=%s,%s\n' "$leg_b64" "$leg_sz" >"$leg_sp/dep-1.0.dist-info/RECORD"
printf 'OK = 2\n' >"$leg_sp/dep/a.py"
: >"$test_home/moved-legacy-rt/.git/omarchy-desktop-managed"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with edited RECORD-digested legacy venv file" "$(cat "$test_tmp/output")"
[[ -L $runtime && -f $leg_sp/dep/a.py ]] ||
  fail "edited file whose legacy venv RECORD carries a sha256 digest must block automatic removal"
use_package "$current_release"

# 3. Reloaded active gateway with standalone MainPID is preserved; retargeted
#    external script symlink is not signaled; relative venv interpreter IS
#    detected and stopped.
new_home round50-gateway-mainpid-and-process-checks
run_cli --now || fail "round50 process fixture sets up" "$(cat "$test_tmp/output")"
python3 -c 'import time; time.sleep(30)' &
standalone_gw_pid=$!
mkdir -p "$test_home/.config/systemd/user"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-reloaded.service"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r50-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
printf 'systemctl %s\n' "\$*" >>"$test_tmp/systemctl-r50-log"
if [[ \$2 == "is-active" && \$3 == "hermes-gateway-reloaded.service" ]]; then
  echo "active"
  exit 0
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
fi
if [[ \$2 == "show" && " \$* " == *" hermes-gateway-reloaded.service"* ]]; then
  printf 'MainPID=%s\nControlGroup=\n' "$standalone_gw_pid"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
rm -f "$test_tmp/systemctl-r50-log"
# External symlink ~/bin/gateway.py started on standalone script, then retargeted
# to $runtime/run_agent.py must NOT be killed.
mkdir -p "$test_home/bin" "$test_home/standalone-scripts"
printf 'import time\ntime.sleep(30)\n' >"$test_home/standalone-scripts/gateway.py"
ln -s "$test_home/standalone-scripts/gateway.py" "$test_home/bin/gateway.py"
python3 "$test_home/bin/gateway.py" &
retargeted_pid=$!
sleep 0.15
printf '#!/usr/bin/env python3\n' >"$runtime/run_agent.py"
git -C "$runtime" add run_agent.py 2>/dev/null || true
git -C "$runtime" reset -q HEAD -- run_agent.py 2>/dev/null || true
rm -f "$runtime/run_agent.py"
ln -sf "$runtime/.hermes/bin/hermes" "$test_home/bin/gateway.py"
# Relative venv interpreter `.hermes/hermes-agent/venv/bin/python -m hermes_cli.main`
# launched from $HOME MUST be detected and stopped.
mkdir -p "$runtime/venv/bin" "$runtime/venv/lib/python3.14/site-packages/hermes_cli" "$runtime/venv/lib/python3.14/site-packages/pkg-1.0.dist-info"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf '' >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/__init__.py"
printf 'import os, sys, time\nopen(sys.argv[1], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/main.py"
python3 - "$runtime/venv/lib/python3.14/site-packages" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
rows = []
for rel in ('hermes_cli/__init__.py', 'hermes_cli/main.py'):
    data = (sp / rel).read_bytes()
    digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
    rows.append(f'{rel},sha256={digest},{len(data)}\n')
(sp / 'pkg-1.0.dist-info/RECORD').write_text(''.join(rows))
PY
snapshot_test_venv_records "$runtime" "$hermes_home"
rm -f "$test_tmp/rel-venv-pid"
(
  cd "$test_home"
  PYTHONPATH="$runtime/venv/lib/python3.14/site-packages" .hermes/hermes-agent/venv/bin/python -P -m hermes_cli.main "$test_tmp/rel-venv-pid" &
)
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/rel-venv-pid ]] && break
  sleep 0.02
done
rel_venv_pid=$(cat "$test_tmp/rel-venv-pid")
touch "$test_tmp/package-installed"
if run_remove; then
  mv "$test_tmp/bin/systemctl.r50-orig" "$test_tmp/bin/systemctl"
  kill -KILL "$standalone_gw_pid" "$retargeted_pid" "$rel_venv_pid" 2>/dev/null || true
  fail "removal must refuse while an active reloaded gateway running a standalone MainPID is configured to restart into this runtime"
fi
pid_running "$standalone_gw_pid" && [[ -f $test_home/.config/systemd/user/hermes-gateway-reloaded.service && -d $runtime ]] &&
  ! grep -qx 'systemctl --user stop hermes-gateway-reloaded.service' "$test_tmp/systemctl-r50-log" ||
  { mv "$test_tmp/bin/systemctl.r50-orig" "$test_tmp/bin/systemctl"; kill -KILL "$standalone_gw_pid" "$retargeted_pid" "$rel_venv_pid" 2>/dev/null || true; fail "reloaded gateway refusal must keep standalone MainPID, unit file, and runtime intact"; }
# After the user removes/repoints the reloaded service, removal completes without
# signaling the retargeted external alias while stopping the relative venv holder.
rm -f "$test_home/.config/systemd/user/hermes-gateway-reloaded.service"
touch "$test_tmp/package-installed"
run_remove || { mv "$test_tmp/bin/systemctl.r50-orig" "$test_tmp/bin/systemctl"; kill -KILL "$standalone_gw_pid" "$retargeted_pid" "$rel_venv_pid" 2>/dev/null || true; fail "removal succeeds with retargeted alias and relative venv gateway after reloaded service is cleared" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r50-orig" "$test_tmp/bin/systemctl"
pid_running "$retargeted_pid" ||
  { kill -KILL "$standalone_gw_pid" "$retargeted_pid" 2>/dev/null || true; fail "standalone process launched through a later-retargeted external symlink must not be signaled"; }
! pid_running "$rel_venv_pid" && [[ ! -e $runtime ]] ||
  { kill -KILL "$standalone_gw_pid" "$retargeted_pid" "$rel_venv_pid" 2>/dev/null || true; fail "relative venv interpreter launched from HOME must be stopped so runtime removes cleanly"; }
kill -TERM "$standalone_gw_pid" "$retargeted_pid" 2>/dev/null || true
wait "$standalone_gw_pid" "$retargeted_pid" 2>/dev/null || true

# 4. EnvironmentFile= inside checkout, canonical fragment sorting before alias
#    symlink, and read-only subdirectory pre-commit rollback.
new_home round50-envfile-alias-and-ro-rollback
run_cli --now || fail "round50 envfile/alias fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants"
printf 'FOO=bar\n' >"$runtime/.install_method"
printf '[Service]\nEnvironmentFile=%s/.install_method\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-a.service"
ln -s "hermes-gateway-a.service" "$test_home/.config/systemd/user/hermes-gateway-b.service"
ln -s "../hermes-gateway-a.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway-a.service"
ln -s "../hermes-gateway-b.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway-b.service"
chmod 555 "$runtime/apps/desktop/src"
touch "$test_tmp/package-installed"
run_remove && { chmod 755 "$runtime/apps/desktop/src"; fail "read-only subdir inside checkout must fail removal cleanly"; }
chmod 755 "$runtime/apps/desktop/src"
[[ -d $runtime && -x $test_home/.local/bin/hermes && -f $test_home/.config/systemd/user/hermes-gateway-a.service && -L $test_home/.config/systemd/user/hermes-gateway-b.service ]] ||
  fail "read-only subdir failure must abort pre-commit and restore runtime, launchers, and gateway units"
grep -q "could not be cleaned up yet" "$test_tmp/output" ||
  fail "read-only subdir failure must print recovery guidance" "$(cat "$test_tmp/output")"
touch "$test_tmp/package-installed"
run_remove || fail "removal succeeds once subdir is writable" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $test_home/.config/systemd/user/hermes-gateway-a.service && ! -L $test_home/.config/systemd/user/hermes-gateway-b.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway-a.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway-b.service ]] ||
  fail "EnvironmentFile inside checkout and canonical unit sorting before alias must remove both units and wants links cleanly"

# 5. Reflog-only commit created during runtime confirm blocks deletion;
#    confirmed data removal deletes a gateway unit targeting a surviving PM slot
#    even when hermes-agent is already gone.
new_home round50-reflog-confirm-and-slot-only-gateway
run_cli --now || fail "round50 reflog/slot fixture sets up" "$(cat "$test_tmp/output")"
printf 'dirty\n' >>"$runtime/runtime.txt"
cat >"$test_tmp/bin/gum" <<GUM
#!/bin/bash
printf 'reflog-only\n' >"$runtime/reflog.txt"
git -C "$runtime" add reflog.txt
git -C "$runtime" -c user.name=Test -c user.email=test@example.invalid commit -qm reflog-only
git -C "$runtime" reset -q --hard HEAD~1
printf 'dirty\n' >>"$runtime/runtime.txt"
exit 0
GUM
chmod +x "$test_tmp/bin/gum"
touch "$test_tmp/package-installed"
run_confirm_remove keep-gum || fail "removal runs when reflog-only commit appears during confirm" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] ||
  fail "reflog-only commit created while confirmation prompt is open must abort runtime removal"
# Now delete checkout and leave only installs/<id> + a gateway targeting it.
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
rm -rf "$runtime"
mkdir -p "$hermes_home/installs/$own_install_id/venv/bin" "$test_home/.config/systemd/user/default.target.wants"
printf '[Service]\nExecStart="%s/installs/%s/venv/bin/hermes" gateway run\n' "$hermes_home" "$own_install_id" >"$test_home/.config/systemd/user/hermes-gateway-slot.service"
ln -s "../hermes-gateway-slot.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway-slot.service"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "confirmed data removal cleans gateway targeting surviving PM slot" "$(cat "$test_tmp/output")"
[[ ! -e $hermes_home && ! -e $test_home/.config/systemd/user/hermes-gateway-slot.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway-slot.service ]] ||
  fail "confirmed data removal must delete gateway unit when only PM installs/<id> survives"
pass "Round 50 safety regressions (node_modules inventory, RECORD sha256 digests, legacy venv swap/symlink/PYTHONHOME, active reloaded MainPID, retargeted alias, relative venv python, EnvironmentFile+alias order, read-only rollback, reflog confirm, slot-only data gateway)"

# Round 51 regressions:
# 1. Repairing an incomplete managed checkout must not absorb pre-existing
#    ignored user files in apps/desktop/node_modules/ into the build-artifacts
#    manifest; custom Git hooks, unrecorded personal.pth, and a file/symlink
#    in installs/<id> all block automatic removal.
new_home round51-repair-baseline-hooks-pth-slot
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$release_commit"
: >"$runtime/.git/omarchy-desktop-pending"
mkdir -p "$runtime/apps/desktop/node_modules/dep"
printf 'keep-on-repair\n' >"$runtime/apps/desktop/node_modules/dep/user-notes.md"
! run_cli --now || fail "round51 pending checkout with pre-existing apps/desktop/node_modules must refuse recovery"
[[ -f $runtime/apps/desktop/node_modules/dep/user-notes.md ]] ||
  fail "refused pending recovery must preserve pre-existing user files inside apps/desktop/node_modules"
rm -rf "$runtime/apps/desktop/node_modules"
run_cli --now || fail "round51 repair of clean pending checkout succeeds" "$(cat "$test_tmp/output")"
# Custom Git hook blocks automatic removal.
printf '#!/bin/sh\nexit 0\n' >"$runtime/.git/hooks/pre-commit"
chmod +x "$runtime/.git/hooks/pre-commit"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with custom git hook" "$(cat "$test_tmp/output")"
[[ -f $runtime/.git/hooks/pre-commit ]] ||
  fail "custom .git/hooks/pre-commit must block automatic removal"
rm -f "$runtime/.git/hooks/pre-commit"
# Unrecorded personal.pth in PM venv site-packages blocks automatic removal.
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
env_hex="4e147b2038b143b0b7fab2bf42ea1c7b"
pm_sp="$hermes_home/installs/$own_install_id/environments/$env_hex/venv/lib/python3.14/site-packages"
mkdir -p "$pm_sp"
printf 'home = /usr/bin\n' >"$hermes_home/installs/$own_install_id/environments/$env_hex/venv/pyvenv.cfg"
printf '/opt/my-libs\n' >"$pm_sp/personal.pth"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with unrecorded personal.pth" "$(cat "$test_tmp/output")"
[[ -f $pm_sp/personal.pth ]] ||
  fail "unrecorded personal.pth in venv site-packages must block automatic removal"
rm -rf "$hermes_home/installs/$own_install_id"
# Regular file in installs/<id> is preserved untouched (never deleted).
printf 'user-file-in-slot\n' >"$hermes_home/installs/$own_install_id"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs when installs/<id> is a regular file" "$(cat "$test_tmp/output")"
[[ -f $hermes_home/installs/$own_install_id && ! -e $runtime ]] ||
  fail "regular file in installs/<id> must be preserved untouched while clean checkout removes"
rm -f "$hermes_home/installs/$own_install_id"

# 2. Retargeting an external venv alias does not kill a running standalone
#    gateway; a .service.bak pointing through an in-tree symlink to a
#    standalone gateway is preserved; and a manager PYTHONPATH change before
#    stage-disable preserves the gateway unit.
new_home round51-venv-alias-bak-symlink-and-mgrenv
run_cli --now || fail "round51 process/service fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/standalone-venv/bin" "$test_home/standalone-pkg/hermes_cli" "$runtime/venv/bin" "$test_home/.config/systemd/user"
ln -s "$(command -v python3)" "$test_home/standalone-venv/bin/python"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf 'home = /usr/bin\n' >"$test_home/standalone-venv/pyvenv.cfg"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
printf '' >"$test_home/standalone-pkg/hermes_cli/__init__.py"
printf 'import os, sys, time\nopen(sys.argv[1], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/standalone-pkg/hermes_cli/main.py"
ln -s "$test_home/standalone-venv" "$test_home/my-venv"
rm -f "$test_tmp/venv-alias-pid"
PYTHONPATH="$test_home/standalone-pkg" "$test_home/my-venv/bin/python" -m hermes_cli.main "$test_tmp/venv-alias-pid" &
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/venv-alias-pid ]] && break
  sleep 0.02
done
venv_alias_pid=$(cat "$test_tmp/venv-alias-pid")
# Retarget external ~/my-venv symlink to the managed venv while standalone runs.
ln -sfn "$runtime/venv" "$test_home/my-venv"
# Create a .service.bak pointing through an in-tree symlink to a standalone exe.
mkdir -p "$test_home/standalone-gw"
printf '#!/bin/sh\necho standalone\n' >"$test_home/standalone-gw/hermes"
chmod +x "$test_home/standalone-gw/hermes"
ln -s "$test_home/standalone-gw/hermes" "$runtime/gw-link"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway.service"
printf '[Service]\nExecStart="%s/gw-link" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway.service.bak"
# Confirmed runtime deletion quarantines the checkout before staging units;
# .service.bak pointing through an in-tree symlink to a standalone binary must
# still be preserved.
touch "$test_tmp/package-installed"
run_confirm_remove all || { kill -KILL "$venv_alias_pid" 2>/dev/null || true; fail "confirmed removal runs with retargeted venv alias and in-tree symlink .bak" "$(cat "$test_tmp/output")"; }
pid_running "$venv_alias_pid" ||
  { wait "$venv_alias_pid" 2>/dev/null || true; fail "standalone gateway launched via a later-retargeted external venv alias must not be signaled"; }
[[ -f $test_home/.config/systemd/user/hermes-gateway.service.bak && ! -e $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  { kill -KILL "$venv_alias_pid" 2>/dev/null || true; fail ".service.bak pointing through an in-tree symlink to a standalone binary must be preserved"; }
kill -TERM "$venv_alias_pid" 2>/dev/null || true
wait "$venv_alias_pid" 2>/dev/null || true
pass "Round 51 safety regressions (repair artifact baseline, custom git hooks, unrecorded .pth, non-dir installs/<id>, retargeted venv alias, pre-quarantine .service.bak symlink)"

# Round 52 regressions:
# 1. PYTHONISOLATED=1 does not suppress cwd imports in CPython, so neither the
#    process scanner nor the unit matcher may claim a standalone gateway using
#    Desktop's venv from its own checkout; systemd ExecStart=: suppresses
#    ${VAR} expansion so an inactive standalone unit with ENTRY=$runtime/... is
#    preserved.
new_home round52-pythonisolated-colon-exec-and-preflight
run_cli --now || fail "round52 fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/bin" "$test_home/standalone-gw/hermes_cli" "$test_home/.config/systemd/user"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
printf '' >"$test_home/standalone-gw/hermes_cli/__init__.py"
printf 'import os, sys, time\nopen(sys.argv[1], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/standalone-gw/hermes_cli/main.py"
rm -f "$test_tmp/pyiso-pid"
(
  cd "$test_home/standalone-gw"
  PYTHONISOLATED=1 "$runtime/venv/bin/python" -m hermes_cli.main "$test_tmp/pyiso-pid" &
)
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/pyiso-pid ]] && break
  sleep 0.02
done
pyiso_pid=$(cat "$test_tmp/pyiso-pid")
printf '[Service]\nEnvironment=PYTHONISOLATED=1\nWorkingDirectory=%s/standalone-gw\nExecStart="%s/venv/bin/python" -m hermes_cli.main gateway run\n' "$test_home" "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-pyiso.service"
printf '[Service]\nEnvironment=ENTRY=%s/.hermes/bin/hermes\nExecStart=:/usr/bin/python3 ${ENTRY}\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-colon.service"
# Writable-but-unreadable (chmod 300) subdir fails deletion preflight cleanly.
chmod 300 "$runtime/apps/desktop/src"
touch "$test_tmp/package-installed"
run_remove && { chmod 755 "$runtime/apps/desktop/src"; kill -KILL "$pyiso_pid" 2>/dev/null || true; fail "chmod 300 subdir inside checkout must fail deletion preflight cleanly"; }
chmod 755 "$runtime/apps/desktop/src"
pid_running "$pyiso_pid" && [[ -d $runtime && -f $test_home/.config/systemd/user/hermes-gateway-pyiso.service && -f $test_home/.config/systemd/user/hermes-gateway-colon.service ]] ||
  { kill -KILL "$pyiso_pid" 2>/dev/null || true; fail "chmod 300 preflight failure must roll back cleanly while preserving PYTHONISOLATED standalone gateway and ExecStart=: unit"; }
touch "$test_tmp/package-installed"
run_remove || { kill -KILL "$pyiso_pid" 2>/dev/null || true; fail "removal succeeds once subdir is readable" "$(cat "$test_tmp/output")"; }
pid_running "$pyiso_pid" && [[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway-pyiso.service && -f $test_home/.config/systemd/user/hermes-gateway-colon.service ]] ||
  { kill -KILL "$pyiso_pid" 2>/dev/null || true; fail "PYTHONISOLATED=1 standalone process/unit and ExecStart=: literal-var unit must all be preserved"; }
kill -TERM "$pyiso_pid" 2>/dev/null || true
wait "$pyiso_pid" 2>/dev/null || true

# 2. Same-length timestamp-preserving in-place edit during confirmation blocks
#    deletion; failed confirmed runtime removal rolls back cleanly BEFORE
#    settings deletion so deleting ~/.config/Hermes leaves the runtime intact.
new_home round52-ctime-confirm-and-runtime-rollback-before-config
run_cli --now || fail "round52 confirm fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/Hermes"
printf 'abcd\n' >"$test_home/.config/Hermes/settings.json"
touch -r "$test_home/.config/Hermes/settings.json" "$test_tmp/saved-mtime"
printf 'dirty\n' >>"$runtime/runtime.txt"
cat >"$test_tmp/bin/gum" <<GUM
#!/bin/bash
prompt="\${*: -1}"
if [[ \$prompt == *"settings"* || \$prompt == *"data"* ]]; then
  printf 'wxyz\n' >"$test_home/.config/Hermes/settings.json"
  touch -r "$test_tmp/saved-mtime" "$test_home/.config/Hermes/settings.json"
fi
exit 0
GUM
chmod +x "$test_tmp/bin/gum"
# Make a subdir non-writable so confirmed runtime removal fails pre-commit and
# rolls back BEFORE the settings prompt runs.
chmod 555 "$runtime/apps/desktop/src"
touch "$test_tmp/package-installed"
run_confirm_remove keep-gum || { chmod 755 "$runtime/apps/desktop/src"; fail "removal handles failed confirmed runtime rollback + same-length mtime-preserving config edit" "$(cat "$test_tmp/output")"; }
chmod 755 "$runtime/apps/desktop/src"
[[ -d $runtime && -x $test_home/.local/bin/hermes && $(cat "$test_home/.config/Hermes/settings.json") == "wxyz" ]] ||
  fail "failed confirmed runtime removal must roll back runtime+launchers before settings prompt, and same-length mtime-preserving edit must block settings deletion"
pass "Round 52 safety regressions (pending retry artifact baseline with tracked package.json, PYTHONISOLATED=1, ExecStart=: prefix, chmod 300 preflight, same-length mtime-preserving confirm, runtime rollback before config prompt)"

# Round 53 regressions:
# 1. Nested git repo with an external linked worktree blocks confirmed runtime
#    deletion; multi-ExecStart oneshot unit with an unrelated command is
#    preserved; managed unit with unset optional $EXTRA_ARGS and a non-glob
#    alias symlink (local-gateway.service) are both removed cleanly.
new_home round53-nested-worktree-oneshot-unsetvar-alias
run_cli --now || fail "round53 fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/nested-repo" "$test_home/.config/systemd/user"
git -C "$runtime/nested-repo" init -q -b main
printf 'hello\n' >"$runtime/nested-repo/a.txt"
git -C "$runtime/nested-repo" add a.txt
git -C "$runtime/nested-repo" -c user.name=Test -c user.email=test@example.invalid commit -qm init
git -C "$runtime/nested-repo" worktree add -q -b ext "$test_home/external-wt"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "removal runs with nested repo external worktree" "$(cat "$test_tmp/output")"
[[ -d $runtime/nested-repo/.git && -d $test_home/external-wt ]] ||
  fail "confirmed runtime removal must preserve a checkout containing a nested git repo with an external linked worktree"
git -C "$runtime/nested-repo" worktree remove --force "$test_home/external-wt"
rm -rf "$runtime/nested-repo"
printf '[Service]\nType=oneshot\nExecStart="%s/.hermes/bin/hermes" --version\nExecStart=/usr/local/bin/unrelated-backup\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-oneshot.service"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run $EXTRA_ARGS\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway-opt.service"
ln -s "hermes-gateway-opt.service" "$test_home/.config/systemd/user/local-gateway.service"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with oneshot, unset optional var, and non-glob alias" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway-oneshot.service && ! -e $test_home/.config/systemd/user/hermes-gateway-opt.service && ! -L $test_home/.config/systemd/user/local-gateway.service ]] ||
  fail "oneshot unit with unrelated ExecStart must be preserved while managed unit with unset $EXTRA_ARGS and non-glob alias are removed"

# 2. Legacy desktop-build-stamp.json replaced by another install is preserved;
#    adding .git/hooks/pre-commit during runtime confirmation or touching an
#    unreadable chmod-000 file during settings confirmation blocks deletion.
use_package "$legacy_release"
new_home round53-build-stamp-sha-and-confirm-hooks-unreadable
run_cli --now || fail "round53 legacy fixture sets up" "$(cat "$test_tmp/output")"
[[ -f $hermes_home/desktop-build-stamp.json && -f $runtime/.git/omarchy-desktop-build-stamp ]] ||
  fail "legacy setup records desktop-build-stamp.json and its SHA-256 marker"
# Create a sibling install so will_remove_shared=false and marker SHA governs.
mkdir -p "$hermes_home/installs/sibling-slot"
printf 'replaced by sibling install\n' >"$hermes_home/desktop-build-stamp.json"
touch "$test_tmp/package-installed"
run_remove || fail "legacy removal runs with replaced desktop-build-stamp.json" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && $(cat "$hermes_home/desktop-build-stamp.json") == "replaced by sibling install" ]] ||
  fail "replaced desktop-build-stamp.json must be preserved when its SHA-256 does not match omarchy-desktop-build-stamp"
use_package "$current_release"

new_home round53-confirm-hook-and-unreadable-file
run_cli --now || fail "round53 confirm hook fixture sets up" "$(cat "$test_tmp/output")"
printf 'dirty\n' >>"$runtime/runtime.txt"
mkdir -p "$test_home/.config/Hermes"
printf 'secret\n' >"$test_home/.config/Hermes/locked.dat"
chmod 000 "$test_home/.config/Hermes/locked.dat"
cat >"$test_tmp/bin/gum" <<GUM
#!/bin/bash
prompt="\${*: -1}"
if [[ \$prompt == *"local git changes"* ]]; then
  mkdir -p "$runtime/.git/hooks"
  printf '#!/bin/sh\nexit 0\n' >"$runtime/.git/hooks/pre-commit"
elif [[ \$prompt == *"settings"* || \$prompt == *"data"* ]]; then
  sleep 0.02
  chmod 600 "$test_home/.config/Hermes/locked.dat"
  printf 'edited\n' >"$test_home/.config/Hermes/locked.dat"
  chmod 000 "$test_home/.config/Hermes/locked.dat"
fi
exit 0
GUM
chmod +x "$test_tmp/bin/gum"
touch "$test_tmp/package-installed"
run_confirm_remove keep-gum || { chmod 600 "$test_home/.config/Hermes/locked.dat" 2>/dev/null || true; fail "confirm removal runs with hook and unreadable file edits" "$(cat "$test_tmp/output")"; }
chmod 600 "$test_home/.config/Hermes/locked.dat"
[[ -f $runtime/.git/hooks/pre-commit && $(cat "$test_home/.config/Hermes/locked.dat") == "edited" ]] ||
  fail "adding .git/hooks/pre-commit or editing an unreadable file during confirmation must block deletion"
pass "Round 53 safety regressions (nested repo linked worktree, oneshot all-ExecStart, unset optional var, non-glob alias, build-stamp SHA-256, hook & unreadable-file confirm fingerprints)"

# Round 54 regressions:
# 1. Nonexistent PYTHONPATH entry inside managed runtime does not claim a
#    standalone Python gateway; user backup bootstrap/default.backup.json
#    blocks automatic removal; multiline quoted EnvironmentFile value does not
#    trick the unit matcher.
new_home round54-pythonpath-bootstrap-and-multiline-envfile
run_cli --now || fail "round54 fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/standalone-pkg/hermes_cli" "$test_home/.config/systemd/user"
printf '' >"$test_home/standalone-pkg/hermes_cli/__init__.py"
printf 'import os, sys, time\nopen(sys.argv[1], "w").write(str(os.getpid()))\ntime.sleep(30)\n' >"$test_home/standalone-pkg/hermes_cli/main.py"
rm -f "$test_tmp/missing-pp-pid"
(
  cd "$test_home/standalone-pkg"
  PYTHONPATH="$runtime/missing-tools" python3 -m hermes_cli.main "$test_tmp/missing-pp-pid" &
)
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/missing-pp-pid ]] && break
  sleep 0.02
done
missing_pp_pid=$(cat "$test_tmp/missing-pp-pid")
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/bootstrap"
printf '{"backup":true}\n' >"$hermes_home/installs/$own_install_id/bootstrap/default.backup.json"
touch "$test_tmp/package-installed"
run_remove || { kill -KILL "$missing_pp_pid" 2>/dev/null || true; fail "removal runs with bootstrap backup json" "$(cat "$test_tmp/output")"; }
[[ -d $runtime && -f $hermes_home/installs/$own_install_id/bootstrap/default.backup.json ]] ||
  { kill -KILL "$missing_pp_pid" 2>/dev/null || true; fail "user backup installs/<id>/bootstrap/default.backup.json must block automatic removal"; }
rm -f "$hermes_home/installs/$own_install_id/bootstrap/default.backup.json"
printf '{"schema":1}\n' >"$hermes_home/installs/$own_install_id/bootstrap/default.json"
cat >"$test_home/multiline.env" <<ENVF
ENTRY=/usr/local/bin/standalone-gw
NOTE="line one
ENTRY=$runtime/.hermes/bin/hermes"
ENVF
printf '[Service]\nEnvironmentFile=%s/multiline.env\nExecStart=/usr/bin/python3 ${ENTRY}\n' "$test_home" >"$test_home/.config/systemd/user/hermes-gateway-ml.service"
touch "$test_tmp/package-installed"
run_remove || { kill -KILL "$missing_pp_pid" 2>/dev/null || true; fail "removal succeeds once bootstrap backup removed" "$(cat "$test_tmp/output")"; }
pid_running "$missing_pp_pid" && [[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway-ml.service ]] ||
  { kill -KILL "$missing_pp_pid" 2>/dev/null || true; fail "nonexistent managed PYTHONPATH must not kill standalone gateway and multiline quoted EnvironmentFile must preserve standalone unit"; }
kill -TERM "$missing_pp_pid" 2>/dev/null || true
wait "$missing_pp_pid" 2>/dev/null || true

# 2. In-place edit inside an untracked nested git repo during confirmation
#    blocks runtime deletion; package stamp mismatch during seeding aborts
#    before publishing; legacy retry that displaced an existing venv restores
#    the original venv if Desktop copy fails after runtime_ready.
new_home round54-nested-repo-confirm-edit
run_cli --now || fail "round54 nested repo confirm fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/nested-work"
git -C "$runtime/nested-work" init -q -b main
printf 'v1\n' >"$runtime/nested-work/note.txt"
git -C "$runtime/nested-work" add note.txt
git -C "$runtime/nested-work" -c user.name=Test -c user.email=test@example.invalid commit -qm init
cat >"$test_tmp/bin/gum" <<GUM
#!/bin/bash
prompt="\${*: -1}"
if [[ \$prompt == *"local git changes"* ]]; then
  printf 'v2\n' >"$runtime/nested-work/note.txt"
fi
exit 0
GUM
chmod +x "$test_tmp/bin/gum"
touch "$test_tmp/package-installed"
run_confirm_remove keep-gum || fail "removal handles nested-repo edit during confirm" "$(cat "$test_tmp/output")"
[[ -d $runtime && $(cat "$runtime/nested-work/note.txt") == "v2" ]] ||
  fail "in-place edit inside an untracked nested git repo during confirmation must abort runtime deletion"

use_package "$legacy_release"
new_home round54-legacy-retry-venv-rollback-on-copy-fail
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$release_commit"
: >"$runtime/.git/omarchy-desktop-pending"
mkdir -p "$runtime/venv/bin"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
printf 'original-venv-file\n' >"$runtime/venv/keep-me.py"
OMARCHY_TEST_COPY_FAIL=1 run_cli --now && fail "copy failure after legacy retry must fail"
[[ -f $runtime/venv/keep-me.py && -f $runtime/.git/omarchy-desktop-pending ]] ||
  fail "failed Desktop copy after legacy retry must roll back replacement venv, restore original venv, and keep pending marker"
run_cli --now || fail "retrying legacy setup after copy failure must succeed" "$(cat "$test_tmp/output")"
[[ -f $runtime/.git/omarchy-desktop-managed && ! -e $runtime/.git/omarchy-desktop-pending ]] ||
  fail "successful retry after copy failure must promote pending ownership to managed"
use_package "$current_release"
pass "Round 54 safety regressions (nonexistent PYTHONPATH, bootstrap/default.backup.json, multiline quoted EnvironmentFile, nested-repo confirm edit, legacy retry post-ready venv rollback)"

# Round 55 safety & correctness regressions:
# 1. System `python3 -m hermes_cli.main` that chdir'd into $runtime is refused
#    as a stranger rather than killed.
new_home round55-system-python-chdir-module
run_cli --now || fail "round55 chdir module fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/ext-cli/hermes_cli"
cat >"$test_home/ext-cli/hermes_cli/main.py" <<'PY'
import os, sys, time
os.chdir(sys.argv[1])
open(sys.argv[2], "w").write(str(os.getpid()))
time.sleep(30)
PY
rm -f "$test_tmp/r55-chdir-pid"
(cd "$test_home/ext-cli" && exec /usr/bin/python3 -m hermes_cli.main "$runtime" "$test_tmp/r55-chdir-pid") &
r55_chdir_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r55-chdir-pid ]] && break
  sleep 0.02
done
r55_chdir_pid=$(cat "$test_tmp/r55-chdir-pid")
touch "$test_tmp/package-installed"
run_remove && { kill -TERM "$r55_chdir_pid" 2>/dev/null || true; wait "$r55_chdir_job" 2>/dev/null || true; fail "standalone system python3 -m hermes_cli.main that chdir'd into runtime must block removal"; }
pid_running "$r55_chdir_pid" || { wait "$r55_chdir_job" 2>/dev/null || true; fail "removal must not signal standalone system python3 -m hermes_cli.main that chdir'd into runtime"; }
kill -TERM "$r55_chdir_pid" 2>/dev/null || true
wait "$r55_chdir_job" 2>/dev/null || true

# 2. Local edits to .hermes/bin/hermes and legacy/PM venv/bin/activate block
#    automatic removal, while unmodified stdlib venv/bin/activate still removes.
new_home round55-edited-generated-scripts
run_cli --now || fail "round55 edited scripts fixture sets up" "$(cat "$test_tmp/output")"
printf '# custom edit\n' >>"$runtime/.hermes/bin/hermes"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with edited .hermes/bin/hermes" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "edited .hermes/bin/hermes must block automatic runtime removal"

new_home round55-edited-pm-activate
run_cli --now || fail "round55 pm activate fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
/usr/bin/python3 -m venv --without-pip "$hermes_home/installs/$own_install_id/venv"
printf '\n# local tweak\n' >>"$hermes_home/installs/$own_install_id/venv/bin/activate"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with edited PM venv/bin/activate" "$(cat "$test_tmp/output")"
[[ -d $runtime && -d $hermes_home/installs/$own_install_id ]] ||
  fail "edited PM venv/bin/activate must block automatic removal"

new_home round55-clean-pm-activate
run_cli --now || fail "round55 clean pm activate fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
/usr/bin/python3 -m venv --without-pip "$hermes_home/installs/$own_install_id/venv"
touch "$test_tmp/package-installed"
run_remove || fail "removal succeeds with unmodified stdlib PM venv/bin/activate" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $hermes_home/installs/$own_install_id ]] ||
  fail "unmodified stdlib PM venv/bin/activate must still auto-remove cleanly"

use_package "$legacy_release"
new_home round55-edited-legacy-activate
run_cli --now || fail "round55 legacy activate fixture sets up" "$(cat "$test_tmp/output")"
printf '#!/bin/sh\necho custom\n' >"$runtime/venv/bin/activate"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with edited legacy venv/bin/activate" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "edited legacy venv/bin/activate must block automatic removal"
use_package "$current_release"

# 3. Systemd 262 NeedDaemonReload=yes transition after quarantining a loaded
#    gateway fragment does not falsely roll back the unit removal.
new_home round55-systemd262-postmove-reload
run_cli --now || fail "round55 systemd 262 fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants"
gw_unit="$test_home/.config/systemd/user/hermes-gateway.service"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$gw_unit"
ln -s "$gw_unit" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway.service"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r55-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$* == *"show "* && \$* == *"hermes-gateway.service"* ]]; then
  if [[ -f "$gw_unit" ]]; then
    echo "NeedDaemonReload=no"
    echo "FragmentPath=$gw_unit"
  else
    echo "NeedDaemonReload=yes"
    echo "FragmentPath=$gw_unit"
  fi
  echo "Id=hermes-gateway.service"
  echo "Names=hermes-gateway.service"
  echo "DropInPaths="
  exit 0
fi
if [[ \$* == *"is-active"* ]]; then
  echo "inactive"
  exit 3
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
run_remove || { mv "$test_tmp/bin/systemctl.r55-orig" "$test_tmp/bin/systemctl"; fail "removal handles systemd 262 post-move NeedDaemonReload=yes" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r55-orig" "$test_tmp/bin/systemctl"
[[ ! -e $gw_unit && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway.service ]] ||
  fail "systemd 262 post-move NeedDaemonReload=yes must not restore removed gateway unit or its wants link"

# 4. Memory-mapped file inside $runtime whose fd was closed blocks removal.
new_home round55-mmap-holder
run_cli --now || fail "round55 mmap holder fixture sets up" "$(cat "$test_tmp/output")"
rm -f "$test_tmp/r55-mmap-pid"
/usr/bin/python3 - "$runtime/runtime.txt" "$test_tmp/r55-mmap-pid" <<'PY' &
import mmap, os, sys, time
fd = os.open(sys.argv[1], os.O_RDONLY)
mm = mmap.mmap(fd, 0, access=mmap.ACCESS_READ)
os.close(fd)
open(sys.argv[2], "w").write(str(os.getpid()))
time.sleep(30)
mm.close()
PY
r55_mmap_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r55-mmap-pid ]] && break
  sleep 0.02
done
r55_mmap_pid=$(cat "$test_tmp/r55-mmap-pid")
touch "$test_tmp/package-installed"
run_remove && { kill -TERM "$r55_mmap_pid" 2>/dev/null || true; wait "$r55_mmap_job" 2>/dev/null || true; fail "process with live mmap inside runtime must block removal"; }
pid_running "$r55_mmap_pid" || { wait "$r55_mmap_job" 2>/dev/null || true; fail "removal must not signal mmap holder"; }
kill -TERM "$r55_mmap_pid" 2>/dev/null || true
wait "$r55_mmap_job" 2>/dev/null || true

# 5. Unrecorded desktop-build-stamp.json is preserved (no legacy pyvenv fallback),
#    and double-quoted wrappers with literal $VAR in custom HERMES_HOME are not
#    accepted as ours.
use_package "$legacy_release"
new_home round55-unrecorded-stamp-and-dollar-path
run_cli --now || fail "round55 unrecorded stamp fixture sets up" "$(cat "$test_tmp/output")"
rm -f "$runtime/.git/omarchy-desktop-build-stamp"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with unrecorded desktop-build-stamp.json" "$(cat "$test_tmp/output")"
[[ -f $hermes_home/desktop-build-stamp.json ]] ||
  fail "unrecorded desktop-build-stamp.json without omarchy-desktop-build-stamp must be preserved"
use_package "$current_release"

new_home round55-dollar-var-wrapper
dollar_home="$test_home/hermes-\$OTHER"
mkdir -p "$dollar_home"
OMARCHY_TEST_HOME="$dollar_home" run_cli --now || fail "round55 dollar path fixture sets up" "$(cat "$test_tmp/output")"
printf '#!/bin/sh\nexec "%s/hermes-agent/.hermes/bin/hermes" "$@"\n' "$dollar_home" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
OMARCHY_TEST_HOME="$dollar_home" run_cli --check &&
  fail "unquoted/double-quoted \$VAR path wrapper must not pass command ownership check"
touch "$test_tmp/package-installed"
OMARCHY_TEST_HOME="$dollar_home" run_remove || fail "removal runs with dollar-var double-quoted wrapper" "$(cat "$test_tmp/output")"
[[ -f $test_home/.local/bin/hermes ]] ||
  fail "removal must preserve double-quoted wrapper whose path contains literal \$VAR"
pass "Round 55 safety regressions (chdir system python -m, edited generated scripts, systemd 262 post-move reload, mmap holder, unrecorded stamp, \$VAR wrapper quoting)"

# Round 56 safety & correctness regressions:
# 1. Relative PATH entry ahead of managed venv prevents attributing bare
#    `python -m hermes_cli.main` to our venv; `export KEY=...` in an
#    EnvironmentFile is ignored (matching systemd 262), preserving the external
#    unit; and stale PYTHONHOME does not break 0.23.5 bootstrap.
new_home round56-relpath-exportenv-pythonhome
PYTHONHOME="/nonexistent-pythonhome" PYTHONPATH="/nonexistent-pythonpath" run_cli --now ||
  fail "0.23.5 bootstrap must clear stale PYTHONHOME/PYTHONPATH before stages" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/ext-rel/bin" "$test_home/ext-rel/hermes_cli" "$test_home/.config/systemd/user"
ln -s /usr/bin/python3 "$test_home/ext-rel/bin/python"
cat >"$test_home/ext-rel/hermes_cli/main.py" <<'PY'
import os, sys, time
f = open(sys.argv[1], "w")
open(sys.argv[2], "w").write(str(os.getpid()))
time.sleep(30)
PY
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/venv/bin"
printf 'home = /usr/bin\n' >"$hermes_home/installs/$own_install_id/venv/pyvenv.cfg"
ln -sf /usr/bin/python3 "$hermes_home/installs/$own_install_id/venv/bin/python"
rm -f "$test_tmp/r56-relpath-pid"
(
  cd "$test_home/ext-rel"
  PATH="bin:$hermes_home/installs/$own_install_id/venv/bin:$PATH" exec -a python /usr/bin/python3 -m hermes_cli.main "$hermes_home/state.db" "$test_tmp/r56-relpath-pid"
) &
r56_relpath_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r56-relpath-pid ]] && break
  sleep 0.02
done
r56_relpath_pid=$(cat "$test_tmp/r56-relpath-pid")
touch "$test_tmp/package-installed"
run_remove && { kill -TERM "$r56_relpath_pid" 2>/dev/null || true; wait "$r56_relpath_job" 2>/dev/null || true; fail "relative PATH entry ahead of managed venv must refuse removal"; }
pid_running "$r56_relpath_pid" || { wait "$r56_relpath_job" 2>/dev/null || true; fail "removal must not signal python launched via relative PATH ahead of managed venv"; }
kill -TERM "$r56_relpath_pid" 2>/dev/null || true
wait "$r56_relpath_job" 2>/dev/null || true

printf 'ENTRY=/outside/gateway.py\nexport ENTRY=%s/.hermes/bin/hermes\n' "$runtime" >"$test_home/r56-export.env"
printf '[Service]\nEnvironmentFile=%s/r56-export.env\nExecStart=${ENTRY} gateway run\n' "$test_home" >"$test_home/.config/systemd/user/hermes-gateway-r56-export.service"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with export-prefixed EnvironmentFile unit" "$(cat "$test_tmp/output")"
[[ -f $test_home/.config/systemd/user/hermes-gateway-r56-export.service ]] ||
  fail "export-prefixed assignment in EnvironmentFile must not override external ENTRY"

# 2. Legacy rollback removes the new .hermes-bootstrap-complete when restoring
#    a previous venv that already answers --version, so the next retry still
#    re-runs dependency setup.
use_package "$legacy_release"
new_home round56-legacy-rollback-clears-complete
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$release_commit"
: >"$runtime/.git/omarchy-desktop-pending"
pyver=$(/usr/bin/python3 -c 'import sys; print(f"python{sys.version_info.major}.{sys.version_info.minor}")')
mkdir -p "$runtime/venv/bin" "$runtime/venv/lib/$pyver/site-packages"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -sf /usr/bin/python3 "$runtime/venv/bin/python"
printf '%s\n' "$runtime" >"$runtime/venv/lib/$pyver/site-packages/hermes_agent.pth"
printf '#!/bin/sh\nif [ "${1:-}" = "chat" ] && [ "${2:-}" = "--help" ]; then echo "[-q QUERY, --query QUERY] [--tui]"; else echo "old-incomplete-venv"; fi\n' >"$runtime/venv/bin/hermes"
chmod +x "$runtime/venv/bin/hermes"
printf 'old-marker\n' >"$runtime/venv/old-incomplete"
OMARCHY_TEST_COPY_FAIL=1 run_cli --now && fail "copy failure after legacy retry must fail"
[[ -f $runtime/venv/old-incomplete && ! -e $runtime/.hermes-bootstrap-complete ]] ||
  fail "legacy venv rollback must restore old venv and remove newly created .hermes-bootstrap-complete"
: >"$test_tmp/stage-events"
run_cli --now || fail "second legacy retry succeeds after rollback" "$(cat "$test_tmp/output")"
grep -qx python-deps "$test_tmp/stage-events" && [[ ! -e $runtime/venv/old-incomplete ]] ||
  fail "second legacy retry must re-run dependency setup rather than adopting restored incomplete venv"
use_package "$current_release"

# 3. Retry after fixing an unwritable ~/.bashrc still wires PATH instead of
#    exiting early via installed().
new_home round56-unwritable-bashrc-retry
: >"$test_home/.bashrc"
chmod 0444 "$test_home/.bashrc"
HOME="$test_home" SHELL=/bin/bash PATH="$test_tmp/bin:/usr/bin:/bin" \
  OMARCHY_TEST_ROOT="$test_tmp" OMARCHY_TEST_RELEASE_COMMIT="$release_commit" \
  bash "$test_tmp/bin/omarchy-install-hermes-cli" --now >"$test_tmp/output" 2>&1 &&
  { chmod 0644 "$test_home/.bashrc"; fail "unwritable .bashrc must fail when ~/.local/bin is not on PATH"; }
chmod 0644 "$test_home/.bashrc"
HOME="$test_home" SHELL=/bin/bash PATH="$test_tmp/bin:/usr/bin:/bin" \
  OMARCHY_TEST_ROOT="$test_tmp" OMARCHY_TEST_RELEASE_COMMIT="$release_commit" \
  bash "$test_tmp/bin/omarchy-install-hermes-cli" --now >"$test_tmp/output" 2>&1 ||
  fail "retry after fixing .bashrc permissions must succeed" "$(cat "$test_tmp/output")"
grep -q '\.local/bin' "$test_home/.bashrc" ||
  fail "retry after fixing .bashrc permissions must wire ~/.local/bin into .bashrc"

# 4. Confirmed removal refuses when installs/<id> contains a nested git repo
#    with an external linked worktree; swapping runtime during failed pkg-drop
#    prevents rollback from starting the paused gateway against the replacement;
#    chained systemd aliases and slot-only ~/.local/bin/hermes wrappers clean up.
new_home round56-install-slot-linked-worktree
run_cli --now || fail "round56 install slot worktree fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/nested-repo"
git -C "$hermes_home/installs/$own_install_id/nested-repo" init -q -b main
printf 'work\n' >"$hermes_home/installs/$own_install_id/nested-repo/a.txt"
git -C "$hermes_home/installs/$own_install_id/nested-repo" add a.txt
git -C "$hermes_home/installs/$own_install_id/nested-repo" -c user.name=Test -c user.email=test@example.invalid commit -qm init
git -C "$hermes_home/installs/$own_install_id/nested-repo" worktree add -q -b ext "$test_home/ext-slot-wt"
printf 'dirty\n' >"$runtime/local.txt"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "removal runs with external worktree in installs/<id>" "$(cat "$test_tmp/output")"
[[ -d $hermes_home/installs/$own_install_id/nested-repo && -d $test_home/ext-slot-wt ]] ||
  fail "confirmed removal must preserve installs/<id> when it contains a repo with an external linked worktree"

new_home round56-chained-aliases-and-slot-wrapper
run_cli --now || fail "round56 chained aliases fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants"
canon_u="$test_home/.config/systemd/user/hermes-gateway.service"
mid_u="$test_home/.config/systemd/user/mid-alias.service"
outer_u="$test_home/.config/systemd/user/outer-alias.service"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$canon_u"
ln -s hermes-gateway.service "$mid_u"
ln -s mid-alias.service "$outer_u"
ln -s "$outer_u" "$test_home/.config/systemd/user/default.target.wants/outer-alias.service"
touch "$test_tmp/package-installed"
run_remove || fail "removal succeeds with chained systemd aliases" "$(cat "$test_tmp/output")"
[[ ! -e $canon_u && ! -L $mid_u && ! -L $outer_u && ! -L $test_home/.config/systemd/user/default.target.wants/outer-alias.service ]] ||
  fail "removal must clean up chained systemd aliases and their wants links"

new_home round56-slot-only-wrapper-cleanup
run_cli --now || fail "round56 slot-only wrapper fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/venv/bin" "$hermes_home/bin"
ln -s "$hermes_home/installs/$own_install_id/venv/bin/hermes" "$hermes_home/bin/hermes"
printf '#!/bin/sh\nexec "%s/bin/hermes" "$@"\n' "$hermes_home" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
rm -rf "$runtime"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "slot-only data deletion runs cleanly" "$(cat "$test_tmp/output")"
[[ ! -e $hermes_home && ! -e $test_home/.local/bin/hermes ]] ||
  fail "slot-only data deletion must also remove ~/.local/bin/hermes pointing through ~/.hermes/bin/hermes"

new_home round56-drop-fail-swapped-runtime-no-restart
run_cli --now || fail "round56 swapped runtime rollback fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
gw_r56="$test_home/.config/systemd/user/hermes-gateway.service"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$gw_r56"
rm -f "$test_tmp/r56-gw-started" "$test_tmp/r56-gw-stopped"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r56-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$* == *"is-active"* && \$* == *"hermes-gateway.service"* ]]; then
  if [[ ! -e "$test_tmp/r56-gw-stopped" ]]; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$* == *"is-active"* ]]; then
  echo "inactive"
  exit 3
fi
if [[ \$* == *"stop "* && \$* == *"hermes-gateway.service"* ]]; then
  touch "$test_tmp/r56-gw-stopped"
  exit 0
fi
if [[ \$* == *"show "* && \$* == *"hermes-gateway.service"* ]]; then
  echo "MainPID=0"
  echo "ControlGroup="
  echo "Id=hermes-gateway.service"
  echo "Names=hermes-gateway.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$gw_r56"
  echo "DropInPaths="
  exit 0
fi
if [[ \$* == *"start "* && \$* == *"hermes-gateway.service"* ]]; then
  touch "$test_tmp/r56-gw-started"
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
cat >"$test_tmp/r56-swap-hook.sh" <<HOOK
#!/bin/bash
mv "$runtime" "$test_home/old-rt"
mkdir -p "$runtime"
HOOK
chmod +x "$test_tmp/r56-swap-hook.sh"
touch "$test_tmp/package-installed"
OMARCHY_TEST_DROP_HOOK="$test_tmp/r56-swap-hook.sh" OMARCHY_TEST_DROP_FAIL=1 run_remove &&
  { mv "$test_tmp/bin/systemctl.r56-orig" "$test_tmp/bin/systemctl"; fail "failed pkg-drop must exit non-zero"; }
mv "$test_tmp/bin/systemctl.r56-orig" "$test_tmp/bin/systemctl"
[[ ! -e $test_tmp/r56-gw-started ]] ||
  fail "rollback must not restart paused gateway unit after runtime checkout was replaced during pkg-drop"
pass "Round 56 safety regressions (relative PATH, export EnvironmentFile, PYTHONHOME bootstrap, legacy complete rollback, unwritable bashrc retry, install-slot linked worktree, chained aliases, slot-only wrapper, swapped-checkout rollback)"

# Round 57 safety & correctness regressions:
# 1. Forged Hermes Release Automation annotated tag pointing to an unpublished
#    local commit (not reachable from origin/*) must block automatic removal.
new_home round57-forged-release-tag-unpublished-commit
run_cli --now || fail "round57 forged tag fixture sets up" "$(cat "$test_tmp/output")"
prev_head=$(git -C "$runtime" rev-parse HEAD)
printf 'local fork work\n' >"$runtime/fork-only.txt"
git -C "$runtime" add fork-only.txt
git -C "$runtime" -c user.name=Test -c user.email=test@example.invalid commit -qm fork-only
fork_commit=$(git -C "$runtime" rev-parse HEAD)
git -C "$runtime" \
  -c user.name="Hermes Release Automation" \
  -c user.email="release-bot@users.noreply.github.com" \
  tag -a v9.9.9 -m "{\"version\":\"9.9.9\",\"commit\":\"$fork_commit\"}"
git -C "$runtime" checkout -q --detach "$prev_head"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with forged local release tag on unpublished commit" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] && git -C "$runtime" rev-parse -q --verify "$fork_commit" >/dev/null ||
  fail "forged local release tag on unpublished commit must preserve checkout"

# 2. Running 0.23.5 gateway launched through .hermes/bin/hermes (-I -c
#    _launcher_script) is recognized as ours, stopped, and removed cleanly.
new_home round57-running-0235-inline-launcher
run_cli --now || fail "round57 inline launcher fixture sets up" "$(cat "$test_tmp/output")"
rm -f "$test_tmp/r57-inline-pid"
"$runtime/.hermes/bin/hermes" --test-sleep "$test_tmp/r57-inline-pid" &
r57_inline_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r57-inline-pid ]] && break
  sleep 0.02
done
r57_inline_pid=$(cat "$test_tmp/r57-inline-pid")
touch "$test_tmp/package-installed"
run_remove || { kill -TERM "$r57_inline_pid" 2>/dev/null || true; wait "$r57_inline_job" 2>/dev/null || true; fail "removal must stop running 0.23.5 inline-launcher gateway" "$(cat "$test_tmp/output")"; }
wait "$r57_inline_job" 2>/dev/null || true
[[ ! -e $runtime ]] || fail "checkout removed after stopping running 0.23.5 inline-launcher gateway"

# 3. Unquoted backslash in EnvironmentFile= is unescaped per systemd.exec(5);
#    edited installs/<id>/inputs/pm/lock.json blocks auto-removal; bare git
#    repo with external linked worktree blocks confirmed data deletion; and
#    hermes-gateway.service alias to a differently named canonical fragment
#    removes both the alias and canonical fragment.
new_home round57-envfile-backslash-inputs-alias
run_cli --now || fail "round57 envfile/inputs/alias fixture sets up" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/inputs/pm"
printf '{"edited":true}\n' >"$hermes_home/installs/$own_install_id/inputs/pm/lock.json"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with edited PM inputs/pm/lock.json" "$(cat "$test_tmp/output")"
[[ -d $runtime && -f $hermes_home/installs/$own_install_id/inputs/pm/lock.json ]] ||
  fail "edited installs/<id>/inputs/pm/lock.json must block automatic removal"
cp -- "$runtime/pm/lock.json" "$hermes_home/installs/$own_install_id/inputs/pm/lock.json"

mkdir -p "$test_home/.config/systemd/user/default.target.wants"
printf 'ENTRY=%s/\\../outside/gateway\n' "$runtime" >"$test_home/r57-bs.env"
printf '[Service]\nEnvironmentFile=%s/r57-bs.env\nExecStart=${ENTRY} gateway run\n' "$test_home" >"$test_home/.config/systemd/user/hermes-gateway-bs.service"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/custom-hermes-gw.service"
ln -s custom-hermes-gw.service "$test_home/.config/systemd/user/hermes-gateway.service"
ln -s "$test_home/.config/systemd/user/custom-hermes-gw.service" "$test_home/.config/systemd/user/default.target.wants/custom-hermes-gw.service"
touch "$test_tmp/package-installed"
run_remove || fail "removal succeeds with backslash EnvironmentFile and alias-to-canonical unit" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway-bs.service && ! -L $test_home/.config/systemd/user/hermes-gateway.service && ! -e $test_home/.config/systemd/user/custom-hermes-gw.service && ! -L $test_home/.config/systemd/user/default.target.wants/custom-hermes-gw.service ]] ||
  fail "backslash EnvironmentFile must keep unrelated unit while hermes-gateway.service alias must also remove its differently named canonical fragment"

new_home round57-bare-repo-external-worktree
run_cli --now || fail "round57 bare repo fixture sets up" "$(cat "$test_tmp/output")"
git init -q --bare "$hermes_home/shared-bare.git"
mkdir -p "$test_home/bare-seed"
git -C "$test_home/bare-seed" init -q -b main
printf 'hello\n' >"$test_home/bare-seed/f.txt"
git -C "$test_home/bare-seed" add f.txt
git -C "$test_home/bare-seed" -c user.name=Test -c user.email=test@example.invalid commit -qm init
git -C "$test_home/bare-seed" push -q "$hermes_home/shared-bare.git" main
git --git-dir="$hermes_home/shared-bare.git" worktree add -q "$test_home/ext-bare-wt" main
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "confirmed removal runs with bare repo external worktree" "$(cat "$test_tmp/output")"
[[ -d $hermes_home/shared-bare.git && -d $test_home/ext-bare-wt ]] ||
  fail "confirmed data deletion must preserve bare git repo backing an external linked worktree"

# 4. Active gateway whose InvocationID changes between verification and stop
#    aborts instead of stopping an unchecked invocation.
new_home round57-invocation-id-change-aborts
run_cli --now || fail "round57 invocation id fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
gw_inv="$test_home/.config/systemd/user/hermes-gateway.service"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$gw_inv"
rm -f "$test_tmp/r57-inv-count" "$test_tmp/r57-inv-stopped"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r57-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  echo "active"
  exit 0
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"InvocationID"* ]]; then
  if [[ ! -e "$test_tmp/r57-inv-count" ]]; then
    touch "$test_tmp/r57-inv-count"
    echo "InvocationID=inv-before"
  else
    echo "InvocationID=inv-after"
  fi
  echo "MainPID=0"
  echo "ControlGroup="
  echo "Id=hermes-gateway.service"
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway.service" ]]; then
  touch "$test_tmp/r57-inv-stopped"
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
run_remove && { mv "$test_tmp/bin/systemctl.r57-orig" "$test_tmp/bin/systemctl"; fail "changed InvocationID before stop must abort removal"; }
mv "$test_tmp/bin/systemctl.r57-orig" "$test_tmp/bin/systemctl"
[[ ! -e $test_tmp/r57-inv-stopped && -d $runtime ]] ||
  fail "changed InvocationID must abort before issuing systemctl stop"
pass "Round 57 safety regressions (forged release tag on unpublished commit, running 0.23.5 inline launcher, EnvironmentFile backslash, PM inputs content check, alias-to-canonical unit, bare repo worktree, InvocationID check)"

# Round 58 regressions:
# 1. Managed venv `python -m hermes_cli.main` without -I/-P started from a
#    standalone checkout and chdir'd to /tmp is spared (not signaled).
new_home round58-unisolated-chdir
run_cli --now || fail "round58 unisolated chdir fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/bin" "$test_home/other-gw/hermes_cli"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf '' >"$test_home/other-gw/hermes_cli/__init__.py"
cat >"$test_home/other-gw/hermes_cli/main.py" <<'PY'
import os, sys, time
os.chdir('/tmp')
open(sys.argv[1], 'w').write(str(os.getpid()))
time.sleep(30)
PY
rm -f "$test_tmp/r58-chdir-pid"
(
  cd "$test_home/other-gw"
  exec "$runtime/venv/bin/python" -m hermes_cli.main "$test_tmp/r58-chdir-pid"
) &
r58_chdir_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r58-chdir-pid ]] && break
  sleep 0.02
done
r58_chdir_pid=$(cat "$test_tmp/r58-chdir-pid")
touch "$test_tmp/package-installed"
run_remove || { kill -TERM "$r58_chdir_pid" 2>/dev/null || true; wait "$r58_chdir_job" 2>/dev/null || true; fail "removal succeeds while sparing unisolated chdir standalone process" "$(cat "$test_tmp/output")"; }
pid_running "$r58_chdir_pid" ||
  { wait "$r58_chdir_job" 2>/dev/null || true; fail "unisolated python -m hermes_cli started from standalone dir and chdir'd to /tmp must not be signaled"; }
kill -TERM "$r58_chdir_pid" 2>/dev/null || true
wait "$r58_chdir_job" 2>/dev/null || true

# 2. Unavailable user systemd manager (empty is-active) fails closed and
#    preserves both runtime and gateway unit.
new_home round58-systemd-unavailable
run_cli --now || fail "round58 systemd unavailable fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway.service"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r58a-orig"
cat >"$test_tmp/bin/systemctl" <<'MOCK'
#!/bin/bash
if [[ $2 == "is-active" ]]; then
  exit 1
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
run_remove && { mv "$test_tmp/bin/systemctl.r58a-orig" "$test_tmp/bin/systemctl"; fail "unavailable systemd user manager must fail closed"; }
mv "$test_tmp/bin/systemctl.r58a-orig" "$test_tmp/bin/systemctl"
[[ -d $runtime && -f $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  fail "unavailable systemd user manager must preserve runtime and gateway unit"

# 3. Active gateway unit with ConsistsOf=dependent.service aborts before stop.
new_home round58-consistsof
run_cli --now || fail "round58 consistsof fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway.service"
rm -f "$test_tmp/r58-consistsof-stopped"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r58b-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  echo "active"
  exit 0
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" ]]; then
  echo "InvocationID=r58inv"
  echo "MainPID=0"
  echo "ControlGroup="
  echo "ConsistsOf=dependent.service"
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "Id=hermes-gateway.service"
  exit 0
elif [[ \$2 == "stop" ]]; then
  touch "$test_tmp/r58-consistsof-stopped"
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
run_remove && { mv "$test_tmp/bin/systemctl.r58b-orig" "$test_tmp/bin/systemctl"; fail "gateway unit with ConsistsOf must abort removal"; }
mv "$test_tmp/bin/systemctl.r58b-orig" "$test_tmp/bin/systemctl"
[[ ! -e $test_tmp/r58-consistsof-stopped && -d $runtime ]] ||
  fail "gateway unit with ConsistsOf must abort before calling systemctl stop"

# 4. Template unit hermes-gateway@.service stops active instances and cleans
#    enabled instance symlinks.
new_home round58-template-instance
run_cli --now || fail "round58 template instance fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway@.service"
ln -s "../hermes-gateway@.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway@work.service"
rm -f "$test_tmp/r58-tmpl-log" "$test_tmp/r58-tmpl-stopped"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r58c-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
printf 'systemctl %s\n' "\$*" >>"$test_tmp/r58-tmpl-log"
if [[ \$2 == "list-units" ]]; then
  echo "hermes-gateway@work.service loaded active running Hermes Gateway"
  exit 0
elif [[ \$2 == "is-active" && \$3 == "hermes-gateway@work.service" ]]; then
  if [[ ! -e "$test_tmp/r58-tmpl-stopped" ]]; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "stop" && \$3 == "hermes-gateway@work.service" ]]; then
  touch "$test_tmp/r58-tmpl-stopped"
  exit 0
elif [[ \$2 == "show" && \$* == *"hermes-gateway@work.service"* ]]; then
  echo "InvocationID=r58tmpl1"
  echo "MainPID=0"
  echo "ControlGroup="
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "Id=hermes-gateway@work.service"
  echo "Names=hermes-gateway@work.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway@.service"
  echo "DropInPaths="
  exit 0
elif [[ \$2 == "show" && \$* == *"hermes-gateway@.service"* ]]; then
  echo "Id=hermes-gateway@.service"
  echo "Names=hermes-gateway@.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway@.service"
  echo "DropInPaths="
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
run_remove || { mv "$test_tmp/bin/systemctl.r58c-orig" "$test_tmp/bin/systemctl"; fail "removal handles template gateway unit with active instance" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r58c-orig" "$test_tmp/bin/systemctl"
grep -qx 'systemctl --user stop hermes-gateway@work.service' "$test_tmp/r58-tmpl-log" &&
  [[ ! -e $test_home/.config/systemd/user/hermes-gateway@.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway@work.service ]] ||
  fail "template gateway unit must stop active instance and clean up template plus enabled instance symlink"

# 5. Mid-bootstrap package upgrade aborts seeding, leaves checkout pending and
#    uncompleted, and retry advances to the new package commit.
use_package "$legacy_release"
new_home round58-mid-bootstrap-upgrade
cat >"$test_tmp/r58-upgrade-hook.sh" <<HOOK
#!/bin/bash
printf '{"branch":"main","commit":"%s"}\n' "$current_release" >"$test_tmp/package/resources/install-stamp.json"
HOOK
chmod +x "$test_tmp/r58-upgrade-hook.sh"
OMARCHY_TEST_AFTER_VENV_HOOK="$test_tmp/r58-upgrade-hook.sh" run_cli --now &&
  { use_package "$current_release"; fail "mid-bootstrap package upgrade must abort seeding"; }
[[ -f $runtime/.git/omarchy-desktop-pending && ! -e $runtime/.git/omarchy-desktop-managed && ! -e $runtime/.hermes-bootstrap-complete ]] ||
  { use_package "$current_release"; fail "mid-bootstrap upgrade abort must leave checkout pending and uncompleted"; }
use_package "$current_release"
run_cli --now || { use_package "$current_release"; fail "retry after mid-bootstrap package upgrade advances to new commit and succeeds" "$(cat "$test_tmp/output")"; }
upgraded_head=$(git -C "$runtime" rev-parse HEAD)
[[ $upgraded_head == "$current_release" && -f $runtime/.git/omarchy-desktop-managed && -f $runtime/.hermes-bootstrap-complete ]] ||
  fail "retry after mid-bootstrap upgrade must advance HEAD to $current_release and complete install" "got $upgraded_head"
pass "Round 58 safety regressions (unisolated chdir, unavailable systemd, ConsistsOf, template instance cleanup, mid-bootstrap package upgrade recovery)"

# Round 59 regressions:
# 1. Pending repin uses --no-overwrite-ignore (refusing to clobber a locally
#    ignored file tracked by the incoming commit) and preserves the original
#    clone tag snapshot so private tags on unpublished commits are never
#    absorbed as trusted.
use_package "$legacy_release"
new_home round59-repin-ignore-and-tags
mkdir -p "$test_home/r59-origin"
git clone -q "$test_tmp/seed" "$test_home/r59-origin"
git -C "$test_home/r59-origin" checkout -q -B main "$legacy_release"
printf 'incoming-tracked\n' >"$test_home/r59-origin/r59-new-file.txt"
git -C "$test_home/r59-origin" add r59-new-file.txt
git -C "$test_home/r59-origin" -c user.name=Test -c user.email=test@example.invalid commit -qm "add r59-new-file"
r59_new_commit=$(git -C "$test_home/r59-origin" rev-parse HEAD)
git clone -q "file://$test_home/r59-origin" "$runtime"
git -C "$runtime" checkout -q --detach "$legacy_release"
: >"$runtime/.git/omarchy-desktop-pending"
printf '%s\n' "$legacy_release" >"$runtime/.git/omarchy-desktop-pin"
git -C "$runtime" for-each-ref --format='%(objectname) %(refname)' refs/tags >"$runtime/.git/omarchy-desktop-tags"
printf 'r59-new-file.txt\n' >>"$runtime/.git/info/exclude"
printf 'my-ignored-notes\n' >"$runtime/r59-new-file.txt"
printf '{"branch":"main","commit":"%s"}\n' "$r59_new_commit" >"$test_tmp/package/resources/install-stamp.json"
run_cli --now && { use_package "$current_release"; fail "pending repin must refuse to overwrite locally ignored file tracked by incoming commit"; }
[[ $(cat "$runtime/r59-new-file.txt") == 'my-ignored-notes' ]] ||
  { use_package "$current_release"; fail "pending repin must preserve locally ignored file contents"; }
# Now remove the colliding ignored file & exclude rule, add a private tag on an
# unpublished commit while pending, repin cleanly, and verify automatic removal
# STILL preserves the checkout because the original clone tag snapshot was kept.
rm -f "$runtime/r59-new-file.txt"
: >"$runtime/.git/info/exclude"
git -C "$runtime" checkout -q -b r59-priv
printf 'private-work\n' >"$runtime/private.txt"
git -C "$runtime" add private.txt
git -C "$runtime" -c user.name=Test -c user.email=test@example.invalid commit -qm "private unpublished"
git -C "$runtime" tag v-private-pending HEAD
git -C "$runtime" checkout -q --detach "$legacy_release"
git -C "$runtime" branch -D -q r59-priv
run_cli --now || { use_package "$current_release"; fail "pending repin succeeds after removing colliding ignored file" "$(cat "$test_tmp/output")"; }
[[ $(git -C "$runtime" rev-parse HEAD) == "$r59_new_commit" ]] ||
  { use_package "$current_release"; fail "pending repin must detach to new commit"; }
! grep -q 'v-private-pending' "$runtime/.git/omarchy-desktop-tags" ||
  { use_package "$current_release"; fail "pending repin must not absorb private tags into omarchy-desktop-tags"; }
touch "$test_tmp/package-installed"
run_remove || { use_package "$current_release"; fail "removal runs cleanly with private tag on unpublished commit" "$(cat "$test_tmp/output")"; }
[[ -d $runtime ]] || { use_package "$current_release"; fail "unpublished commit reachable only from pending-era private tag must preserve checkout"; }
use_package "$current_release"

# 2. Live upstream v2026.9.7 gateway running python -m hermes_cli.main from
#    HERMES_HOME without -I/-P passes holder preflight when verified via its
#    active systemd unit and stops cleanly.
new_home round59-v2026-gateway-preflight
run_cli --now || fail "round59 gateway preflight fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/bin" "$runtime/venv/lib/python3.14/site-packages/hermes_cli" "$runtime/venv/lib/python3.14/site-packages/pkg-1.0.dist-info" "$test_home/.config/systemd/user"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf '' >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/__init__.py"
cat >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/main.py" <<'PY'
import os, sys, time
f = open(sys.argv[1], 'w')
open(sys.argv[2], 'w').write(str(os.getpid()))
time.sleep(60)
PY
python3 - "$runtime/venv/lib/python3.14/site-packages" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
rows = []
for rel in ('hermes_cli/__init__.py', 'hermes_cli/main.py'):
    data = (sp / rel).read_bytes()
    digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
    rows.append(f'{rel},sha256={digest},{len(data)}\n')
(sp / 'pkg-1.0.dist-info/RECORD').write_text(''.join(rows))
PY
snapshot_test_venv_records "$runtime" "$hermes_home"
rm -f "$test_tmp/r59-gw-pid" "$test_tmp/r59-gw-log"
(
  cd "$hermes_home"
  PYTHONPATH="$runtime/venv/lib/python3.14/site-packages" exec "$runtime/venv/bin/python" -m hermes_cli.main "$hermes_home/state.db" "$test_tmp/r59-gw-pid"
) &
r59_gw_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r59-gw-pid ]] && break
  sleep 0.02
done
r59_gw_pid=$(cat "$test_tmp/r59-gw-pid")
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
WorkingDirectory="$hermes_home"
ExecStart="$runtime/venv/bin/python" -m hermes_cli.main gateway run
UNIT
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r59a-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
printf 'systemctl %s\n' "\$*" >>"$test_tmp/r59-gw-log"
if [[ \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  if kill -0 "$r59_gw_pid" 2>/dev/null; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway.service"* ]]; then
  echo "InvocationID=r59gw1"
  echo "MainPID=$r59_gw_pid"
  echo "ControlGroup="
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy="
  echo "Id=hermes-gateway.service"
  echo "Names=hermes-gateway.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway.service"
  echo "DropInPaths="
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway.service" ]]; then
  kill -TERM "$r59_gw_pid" 2>/dev/null || true
  for (( k = 0; k < 50; k++ )); do
    kill -0 "$r59_gw_pid" 2>/dev/null || break
    sleep 0.02
  done
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
run_remove || { mv "$test_tmp/bin/systemctl.r59a-orig" "$test_tmp/bin/systemctl"; kill -KILL "$r59_gw_pid" 2>/dev/null || true; wait "$r59_gw_job" 2>/dev/null || true; fail "verified active v2026.9.7 gateway must pass preflight and stop cleanly" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r59a-orig" "$test_tmp/bin/systemctl"
wait "$r59_gw_job" 2>/dev/null || true
! pid_running "$r59_gw_pid" && [[ ! -e $runtime && ! -e $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  fail "verified v2026.9.7 gateway must be stopped and cleaned up"

# 3. Template rollback restarts active template instance on pkg-drop failure,
#    AND template with an inactive enabled standalone instance (via drop-in)
#    preserves the shared template + standalone link while cleaning the owned
#    instance link.
new_home round59-template-rollback-and-foreign
run_cli --now || fail "round59 template fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants" \
  "$test_home/.config/systemd/user/hermes-gateway@standalone.service.d"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway@.service"
ln -s "../hermes-gateway@.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway@work.service"
ln -s "../hermes-gateway@.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway@standalone.service"
printf '[Service]\nExecStart=\nExecStart=/usr/local/bin/other-hermes gateway run\n' >"$test_home/.config/systemd/user/hermes-gateway@standalone.service.d/override.conf"
rm -f "$test_tmp/r59-tmpl-log" "$test_tmp/r59-tmpl-stopped"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r59b-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
printf 'systemctl %s\n' "\$*" >>"$test_tmp/r59-tmpl-log"
if [[ \$2 == "list-units" ]]; then
  echo "hermes-gateway@work.service loaded active running Hermes Gateway"
  exit 0
elif [[ \$2 == "is-active" && \$3 == "hermes-gateway@work.service" ]]; then
  if [[ ! -e "$test_tmp/r59-tmpl-stopped" ]]; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "stop" && \$3 == "hermes-gateway@work.service" ]]; then
  touch "$test_tmp/r59-tmpl-stopped"
  exit 0
elif [[ \$2 == "start" && \$3 == "hermes-gateway@work.service" ]]; then
  rm -f "$test_tmp/r59-tmpl-stopped"
  exit 0
elif [[ \$2 == "show" && \$* == *"hermes-gateway@work.service"* ]]; then
  echo "InvocationID=r59tmpl1"
  echo "MainPID=0"
  echo "ControlGroup="
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy="
  echo "Id=hermes-gateway@work.service"
  echo "Names=hermes-gateway@work.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway@.service"
  echo "DropInPaths="
  exit 0
elif [[ \$2 == "show" && \$* == *"hermes-gateway@standalone.service"* ]]; then
  echo "Id=hermes-gateway@standalone.service"
  echo "Names=hermes-gateway@standalone.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway@.service"
  echo "DropInPaths=$test_home/.config/systemd/user/hermes-gateway@standalone.service.d/override.conf"
  exit 0
elif [[ \$2 == "show" && \$* == *"hermes-gateway@.service"* ]]; then
  echo "Id=hermes-gateway@.service"
  echo "Names=hermes-gateway@.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway@.service"
  echo "DropInPaths="
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
OMARCHY_TEST_DROP_FAIL=1 run_remove && { mv "$test_tmp/bin/systemctl.r59b-orig" "$test_tmp/bin/systemctl"; fail "failed pkg-drop must exit non-zero"; }
grep -qx 'systemctl --user stop hermes-gateway@work.service' "$test_tmp/r59-tmpl-log" &&
  grep -qx 'systemctl --user start hermes-gateway@work.service' "$test_tmp/r59-tmpl-log" ||
  { mv "$test_tmp/bin/systemctl.r59b-orig" "$test_tmp/bin/systemctl"; fail "failed pkg-drop must restart paused template instance" "$(cat "$test_tmp/r59-tmpl-log")"; }
run_remove || { mv "$test_tmp/bin/systemctl.r59b-orig" "$test_tmp/bin/systemctl"; fail "removal succeeds on shared template with standalone instance" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r59b-orig" "$test_tmp/bin/systemctl"
[[ -f $test_home/.config/systemd/user/hermes-gateway@.service && -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway@standalone.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway@work.service ]] ||
  fail "shared template and inactive standalone instance link must stay while owned instance link is removed"

# 4. Active gateway unit with RequiredBy=bridge.service aborts before stop.
new_home round59-requiredby
run_cli --now || fail "round59 requiredby fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway.service"
rm -f "$test_tmp/r59-reqby-stopped"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r59c-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  echo "active"
  exit 0
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" ]]; then
  echo "InvocationID=r59req"
  echo "MainPID=0"
  echo "ControlGroup="
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy=bridge.service"
  echo "Id=hermes-gateway.service"
  exit 0
elif [[ \$2 == "stop" ]]; then
  touch "$test_tmp/r59-reqby-stopped"
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
run_remove && { mv "$test_tmp/bin/systemctl.r59c-orig" "$test_tmp/bin/systemctl"; fail "gateway unit with RequiredBy must abort removal"; }
mv "$test_tmp/bin/systemctl.r59c-orig" "$test_tmp/bin/systemctl"
[[ ! -e $test_tmp/r59-reqby-stopped && -d $runtime ]] ||
  fail "gateway unit with RequiredBy must abort before calling systemctl stop"

# 5. Cleanliness checks catch user [tool.uv.sources] edit in PM workspace
#    pyproject.toml AND edited .git/hooks/*.sample draft; apps/shared edit
#    blocks Desktop seeding; confirmed ~/.config/Hermes deletion preserves a
#    repo with an external linked worktree.
new_home round59-cleanliness-shared-config-wt
run_cli --now || fail "round59 cleanliness fixture sets up" "$(cat "$test_tmp/output")"
# Edited .git/hooks/pre-commit.sample must block auto-removal.
mkdir -p "$runtime/.git/hooks"
printf '#!/bin/sh\n# user hook draft\n' >"$runtime/.git/hooks/pre-commit.sample"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with edited hook sample" "$(cat "$test_tmp/output")"
[[ -d $runtime && -f $runtime/.git/hooks/pre-commit.sample ]] ||
  fail "modified .git/hooks/*.sample draft must preserve checkout"
rm -f "$runtime/.git/hooks/pre-commit.sample"
# PM workspace pyproject.toml: user [tool.uv.sources] override blocks auto-removal
# even when pyproject.toml is tracked, while upstream's exclude-newer drop passes.
new_home round59-workspace-pyproject
mkdir -p "$test_home/r59-ws-origin"
git clone -q "$test_tmp/seed" "$test_home/r59-ws-origin"
git -C "$test_home/r59-ws-origin" checkout -q -B main "$current_release"
cat >"$test_home/r59-ws-origin/pyproject.toml" <<'TOML'
[project]
name = "hermes-agent"

[tool.uv]
exclude-newer = "2026-01-01T00:00:00Z"
TOML
git -C "$test_home/r59-ws-origin" add pyproject.toml
git -C "$test_home/r59-ws-origin" -c user.name=Test -c user.email=test@example.invalid commit -qm "add pyproject"
git clone -q "file://$test_home/r59-ws-origin" "$runtime"
: >"$runtime/.hermes-bootstrap-complete"
: >"$runtime/.git/omarchy-desktop-managed"
git -C "$runtime" for-each-ref --format='%(objectname) %(refname)' refs/tags >"$runtime/.git/omarchy-desktop-tags"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/environments/0123456789abcdef/workspace"
cat >"$hermes_home/installs/$own_install_id/environments/0123456789abcdef/workspace/pyproject.toml" <<'TOML'
[project]
name = "hermes-agent"

[tool.uv.sources]
custom-dep = { path = "/tmp/my-fork" }
TOML
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with modified tracked workspace pyproject.toml" "$(cat "$test_tmp/output")"
[[ -d $runtime && -f $hermes_home/installs/$own_install_id/environments/0123456789abcdef/workspace/pyproject.toml ]] ||
  fail "user [tool.uv.sources] edit in PM workspace pyproject.toml must block automatic deletion"
cat >"$hermes_home/installs/$own_install_id/environments/0123456789abcdef/workspace/pyproject.toml" <<'TOML'
[project]
name = "hermes-agent"

[tool.uv]
TOML
touch "$test_tmp/package-installed"
run_remove || fail "removal succeeds when workspace pyproject.toml only drops exclude-newer" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $hermes_home/installs/$own_install_id ]] ||
  fail "workspace pyproject.toml with only upstream exclude-newer removal must auto-clean"

# Editing apps/shared blocks Desktop seeding; confirmed ~/.config/Hermes deletion
# preserves a repo with an external linked worktree.
new_home round59-shared-and-config-wt
run_cli --now || fail "round59 shared & config wt fixture sets up" "$(cat "$test_tmp/output")"
rm -rf "$runtime/apps/desktop/release"
mkdir -p "$runtime/apps/shared"
printf 'local translucency edit\n' >"$runtime/apps/shared/translucency.ts"
run_cli --now && fail "local edit under apps/shared must refuse Desktop seeding"
rm -rf "$runtime/apps/shared"
mkdir -p "$test_home/.config/Hermes/cfg-repo"
git init -q "$test_home/.config/Hermes/cfg-repo"
printf 'cfg\n' >"$test_home/.config/Hermes/cfg-repo/a.txt"
git -C "$test_home/.config/Hermes/cfg-repo" add a.txt
git -C "$test_home/.config/Hermes/cfg-repo" -c user.name=Test -c user.email=test@example.invalid commit -qm init
git -C "$test_home/.config/Hermes/cfg-repo" worktree add -q "$test_home/ext-cfg-wt" -b ext-cfg
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "interactive removal runs with config linked worktree" "$(cat "$test_tmp/output")"
[[ -d $test_home/.config/Hermes/cfg-repo && -d $test_home/ext-cfg-wt ]] ||
  fail "confirmed ~/.config/Hermes deletion must preserve repository backing an external linked worktree"
pass "Round 59 safety regressions (repin --no-overwrite-ignore & tag snapshot, v2026.9.7 gateway preflight, template rollback & foreign instance, RequiredBy, workspace pyproject & hook sample, apps/shared, config linked worktree)"

# Round 60 regressions:
# 1. Template instance switched to standalone during omarchy-pkg-drop is
#    preserved (second stop-only pass resets _matched_gateway_keep_file and
#    _matched_gateway_owned_instances).
new_home round60-template-switch-during-drop
run_cli --now || fail "round60 template switch fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants"
printf '[Service]\nExecStart="%s/.hermes/bin/hermes" gateway run\n' "$runtime" >"$test_home/.config/systemd/user/hermes-gateway@.service"
ln -s "../hermes-gateway@.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway@work.service"
cat >"$test_tmp/r60-switch-drop-hook.sh" <<HOOK
#!/bin/bash
mkdir -p "$test_home/.config/systemd/user/hermes-gateway@work.service.d"
printf '[Service]\nExecStart=\nExecStart=/usr/local/bin/standalone-hermes gateway run\n' >"$test_home/.config/systemd/user/hermes-gateway@work.service.d/override.conf"
HOOK
chmod +x "$test_tmp/r60-switch-drop-hook.sh"
touch "$test_tmp/package-installed"
OMARCHY_TEST_DROP_HOOK="$test_tmp/r60-switch-drop-hook.sh" run_remove ||
  fail "removal runs when template instance switches to standalone during pkg-drop" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway@.service && -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway@work.service ]] ||
  fail "template fragment and enablement link switched to standalone during pkg-drop must be preserved"

# 2. Running v2026.9.7 Desktop parent spawning `python -m hermes_cli.main serve`
#    without -I/-P passes preflight and stops cleanly alongside its parent.
new_home round60-desktop-parent-backend
run_cli --now || fail "round60 desktop backend fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/bin" "$runtime/venv/lib/python3.14/site-packages/hermes_cli" "$runtime/venv/lib/python3.14/site-packages/pkg-1.0.dist-info"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf '' >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/__init__.py"
cat >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/main.py" <<'PY'
import os, sys, time
f = open(sys.argv[1], 'w')
open(sys.argv[2], 'w').write(str(os.getpid()))
time.sleep(60)
PY
python3 - "$runtime/venv/lib/python3.14/site-packages" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
rows = []
for rel in ('hermes_cli/__init__.py', 'hermes_cli/main.py'):
    data = (sp / rel).read_bytes()
    digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
    rows.append(f'{rel},sha256={digest},{len(data)}\n')
(sp / 'pkg-1.0.dist-info/RECORD').write_text(''.join(rows))
PY
snapshot_test_venv_records "$runtime" "$hermes_home"
# Use a real ELF binary copy at $native/Hermes so /proc/<parent>/exe resolves
# inside $runtime/apps/desktop/release/ (bash script exe resolves to /usr/bin/bash).
cp "$(command -v python3)" "$native/Hermes-parent"
chmod +x "$native/Hermes-parent"
# Record Hermes-parent in omarchy-desktop-app-files so auto_remove_runtime_ready stays true.
python3 - "$native/Hermes-parent" "$runtime/.git/omarchy-desktop-app-files" <<'PY'
import hashlib, sys
from pathlib import Path
p = Path(sys.argv[1])
h = hashlib.sha256(p.read_bytes()).hexdigest()
m = Path(sys.argv[2])
m.write_text(m.read_text() + f'F\t{h}\tHermes-parent\n')
PY
rm -f "$test_tmp/r60-backend-pid"
"$native/Hermes-parent" -c '
import os, subprocess, sys, time
env = dict(os.environ)
env["PYTHONPATH"] = sys.argv[2]
p = subprocess.Popen([sys.argv[1], "-m", "hermes_cli.main", sys.argv[3], sys.argv[4]], env=env, cwd=sys.argv[5])
time.sleep(60)
' "$runtime/venv/bin/python" "$runtime/venv/lib/python3.14/site-packages" "$hermes_home/state.db" "$test_tmp/r60-backend-pid" "$hermes_home" &
r60_desktop_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r60-backend-pid ]] && break
  sleep 0.02
done
r60_backend_pid=$(cat "$test_tmp/r60-backend-pid")
touch "$test_tmp/package-installed"
run_remove || { kill -KILL "$r60_desktop_job" "$r60_backend_pid" 2>/dev/null || true; wait "$r60_desktop_job" 2>/dev/null || true; fail "running Desktop parent + unisolated backend child must stop cleanly" "$(cat "$test_tmp/output")"; }
wait "$r60_desktop_job" 2>/dev/null || true
! pid_running "$r60_backend_pid" && [[ ! -e $runtime ]] ||
  { kill -KILL "$r60_backend_pid" 2>/dev/null || true; fail "Desktop backend child must be stopped and runtime removed"; }

# 3. Stock tools/mcp_death_supervisor.py spawned by a verified gateway passes
#    holder preflight and verify-pids, while an unrelated parent's invocation
#    is still refused.
new_home round60-mcp-death-supervisor
run_cli --now || fail "round60 mcp supervisor fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/bin" "$runtime/venv/lib/python3.14/site-packages/hermes_cli" "$runtime/venv/lib/python3.14/site-packages/pkg-1.0.dist-info" "$runtime/tools" "$test_home/.config/systemd/user"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf '' >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/__init__.py"
cat >"$runtime/tools/mcp_death_supervisor.py" <<'PY'
import os, sys, time
open(sys.argv[-1], 'w').write(str(os.getpid()))
time.sleep(60)
PY
cat >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/main.py" <<'PY'
import os, subprocess, sys, time
sup = subprocess.Popen(
    [sys.executable, sys.argv[1], '--parent-pgid', str(os.getpgid(0)), sys.argv[2]],
    start_new_session=True,
)
open(sys.argv[3], 'w').write(str(os.getpid()))
time.sleep(60)
PY
python3 - "$runtime/venv/lib/python3.14/site-packages" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
rows = []
for rel in ('hermes_cli/__init__.py', 'hermes_cli/main.py'):
    data = (sp / rel).read_bytes()
    digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
    rows.append(f'{rel},sha256={digest},{len(data)}\n')
(sp / 'pkg-1.0.dist-info/RECORD').write_text(''.join(rows))
PY
snapshot_test_venv_records "$runtime" "$hermes_home"
# Unrelated shell parent spawning tools/mcp_death_supervisor.py must be refused.
rm -f "$test_tmp/r60-stranger-sup-pid"
"$runtime/venv/bin/python" "$runtime/tools/mcp_death_supervisor.py" --parent-pgid 1 "$test_tmp/r60-stranger-sup-pid" >"$hermes_home/state.db" &
r60_stranger_sup_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r60-stranger-sup-pid ]] && break
  sleep 0.02
done
r60_stranger_sup_pid=$(cat "$test_tmp/r60-stranger-sup-pid")
touch "$test_tmp/package-installed"
run_confirm_remove all && { kill -KILL "$r60_stranger_sup_pid" 2>/dev/null || true; wait "$r60_stranger_sup_job" 2>/dev/null || true; fail "tools/mcp_death_supervisor.py without a Hermes parent must be refused"; }
pid_running "$r60_stranger_sup_pid" || fail "stranger mcp_death_supervisor must not be killed"
kill -TERM "$r60_stranger_sup_pid" 2>/dev/null || true
wait "$r60_stranger_sup_job" 2>/dev/null || true
# Now spawn via a verified gateway parent (with -P) and confirm removal stops both.
rm -f "$test_tmp/r60-gw-sup-pid" "$test_tmp/r60-gw-main-pid"
PYTHONPATH="$runtime/venv/lib/python3.14/site-packages" "$runtime/venv/bin/python" -P -m hermes_cli.main "$runtime/tools/mcp_death_supervisor.py" "$test_tmp/r60-gw-sup-pid" "$test_tmp/r60-gw-main-pid" &
r60_gw_sup_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r60-gw-sup-pid && -s $test_tmp/r60-gw-main-pid ]] && break
  sleep 0.02
done
r60_gw_sup_pid=$(cat "$test_tmp/r60-gw-sup-pid")
r60_gw_main_pid=$(cat "$test_tmp/r60-gw-main-pid")
touch "$test_tmp/package-installed"
run_confirm_remove all || { kill -KILL "$r60_gw_sup_pid" "$r60_gw_main_pid" 2>/dev/null || true; wait "$r60_gw_sup_job" 2>/dev/null || true; fail "gateway-parented tools/mcp_death_supervisor.py must pass preflight and stop cleanly" "$(cat "$test_tmp/output")"; }
wait "$r60_gw_sup_job" 2>/dev/null || true
! pid_running "$r60_gw_sup_pid" && ! pid_running "$r60_gw_main_pid" ||
  { kill -KILL "$r60_gw_sup_pid" "$r60_gw_main_pid" 2>/dev/null || true; fail "both gateway and its mcp_death_supervisor child must stop"; }

# 4. First install copy failure + package upgrade -> retry repins cleanly,
#    AND broken /opt/hermes-desktop missing app.asar fails before publishing,
#    AND local edit under scripts/build/ refuses Desktop seeding.
use_package "$legacy_release"
new_home round60-copyfail-upgrade-and-broken-asar
OMARCHY_TEST_COPY_FAIL=1 run_cli --now && { use_package "$current_release"; fail "copy failure must abort first install"; }
[[ -f $runtime/.hermes-bootstrap-complete && ! -e $native ]] ||
  { use_package "$current_release"; fail "copy failure leaves completed unseeded runtime"; }
use_package "$current_release"
run_cli --now || fail "retry after copy failure + package upgrade must repin and succeed" "$(cat "$test_tmp/output")"
[[ $(git -C "$runtime" rev-parse HEAD) == "$current_release" && -f $native/resources/app.asar ]] ||
  fail "retry after copy failure + package upgrade must advance to $current_release and seed Desktop"
# Broken package missing resources/app.asar fails before publishing $native_app.
new_home round60-missing-asar
mv "$test_tmp/package/resources/app.asar" "$test_tmp/package/resources/app.asar.bak"
run_cli --now && { mv "$test_tmp/package/resources/app.asar.bak" "$test_tmp/package/resources/app.asar"; fail "package missing app.asar must fail"; }
mv "$test_tmp/package/resources/app.asar.bak" "$test_tmp/package/resources/app.asar"
[[ ! -e $native ]] || fail "incomplete Desktop bundle must not be published into $native"
# Local edit under scripts/build/ refuses Desktop seeding.
mkdir -p "$runtime/scripts/build"
printf 'local build edit\n' >"$runtime/scripts/build/electron-runtime.mjs"
run_cli --now && fail "local edit under scripts/build/ must refuse Desktop seeding"
rm -rf "$runtime/scripts/build"

# 5. PM lockfiles (workspace/uv.lock, workspace/core-uv.lock, inputs/uv.lock)
#    reject user edits and auto-clean when matching tracked uv.lock or 0-byte stamp.
new_home round60-pm-lockfiles
mkdir -p "$test_home/r60-lock-origin"
git clone -q "$test_tmp/seed" "$test_home/r60-lock-origin"
git -C "$test_home/r60-lock-origin" checkout -q -B main "$current_release"
printf 'version = 1\n' >"$test_home/r60-lock-origin/uv.lock"
git -C "$test_home/r60-lock-origin" add uv.lock
git -C "$test_home/r60-lock-origin" -c user.name=Test -c user.email=test@example.invalid commit -qm "add uv.lock"
git clone -q "file://$test_home/r60-lock-origin" "$runtime"
: >"$runtime/.hermes-bootstrap-complete"
: >"$runtime/.git/omarchy-desktop-managed"
git -C "$runtime" for-each-ref --format='%(objectname) %(refname)' refs/tags >"$runtime/.git/omarchy-desktop-tags"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/environments/0123456789abcdef/workspace" "$hermes_home/installs/$own_install_id/inputs"
printf 'user-edited-pin = true\n' >"$hermes_home/installs/$own_install_id/environments/0123456789abcdef/workspace/uv.lock"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with edited workspace uv.lock" "$(cat "$test_tmp/output")"
[[ -d $runtime && -f $hermes_home/installs/$own_install_id/environments/0123456789abcdef/workspace/uv.lock ]] ||
  fail "edited workspace/uv.lock must block automatic deletion"
cp "$runtime/uv.lock" "$hermes_home/installs/$own_install_id/environments/0123456789abcdef/workspace/uv.lock"
printf 'edited-input-lock\n' >"$hermes_home/installs/$own_install_id/inputs/uv.lock"
touch "$test_tmp/package-installed"
run_remove || fail "removal runs with edited inputs/uv.lock" "$(cat "$test_tmp/output")"
[[ -d $runtime && -f $hermes_home/installs/$own_install_id/inputs/uv.lock ]] ||
  fail "edited non-empty inputs/uv.lock must block automatic deletion"
: >"$hermes_home/installs/$own_install_id/inputs/uv.lock"
touch "$test_tmp/package-installed"
run_remove || fail "removal succeeds when workspace/uv.lock matches tracked and inputs/uv.lock is 0-byte stamp" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $hermes_home/installs/$own_install_id ]] ||
  fail "matching workspace/uv.lock and 0-byte inputs/uv.lock must auto-clean"

# 6. Regular file at $hermes_home/hermes-agent replaced during data confirmation
#    prompt is detected and preserved.
new_home round60-regular-file-hermes-agent-confirm
mkdir -p "$hermes_home"
printf 'before-prompt\n' >"$hermes_home/hermes-agent"
cat >"$test_tmp/bin/gum" <<GUM
#!/bin/bash
printf 'replaced-during-prompt\n' >"$hermes_home/hermes-agent"
exit 0
GUM
chmod +x "$test_tmp/bin/gum"
touch "$test_tmp/package-installed"
run_confirm_remove keep-gum ||
  fail "interactive removal runs when regular file at hermes-agent changes during prompt" "$(cat "$test_tmp/output")"
[[ $(cat "$hermes_home/hermes-agent") == 'replaced-during-prompt' ]] ||
  fail "regular file at hermes-agent edited during data confirmation prompt must be preserved"
pass "Round 60 safety regressions (template switch during drop, Desktop backend parent, mcp_death_supervisor, copy-fail upgrade repin, missing app.asar, scripts/build, PM lockfiles, regular-file hermes-agent confirm)"

# Round 61 regressions:
# 1. Untagged local commit at detached HEAD after a failed first setup is
#    refused on retry even when the package advances (never stranded in reflog),
#    while an orphaned omarchy-desktop-app-files + .pending still allows repin.
use_package "$legacy_release"
new_home round61-detached-commit-and-orphan-manifest
OMARCHY_TEST_COPY_FAIL=1 run_cli --now && { use_package "$current_release"; fail "copy failure must abort first install"; }
printf 'detached-user-work\n' >"$runtime/detached.txt"
git -C "$runtime" add detached.txt
git -C "$runtime" -c user.name=Test -c user.email=test@example.invalid commit -qm "user detached commit"
detached_sha=$(git -C "$runtime" rev-parse HEAD)
use_package "$current_release"
run_cli --now && fail "retry after package upgrade must refuse to strand a user's detached commit"
[[ $(git -C "$runtime" rev-parse HEAD) == "$detached_sha" ]] ||
  fail "user's detached commit must stay at HEAD after refusal"
# Now reset back to the recorded pin and simulate an orphaned manifest left by
# an interruption between writing omarchy-desktop-app-files and publishing app.
git -C "$runtime" checkout -q --detach "$legacy_release"
printf '#commit:%s\n' "$legacy_release" >"$runtime/.git/omarchy-desktop-app-files"
: >"$runtime/.git/omarchy-desktop-app-files.pending"
run_cli --now || fail "orphaned manifest with .pending marker must still allow guarded repin" "$(cat "$test_tmp/output")"
[[ $(git -C "$runtime" rev-parse HEAD) == "$current_release" && -f $native/resources/app.asar && ! -e $runtime/.git/omarchy-desktop-app-files.pending ]] ||
  fail "guarded repin after orphaned manifest must advance to $current_release and clear .pending"

# 2. Mid-copy package mutation changing app.asar while leaving install-stamp.json
#    intact aborts seeding and never publishes or certifies a mixed bundle.
new_home round61-mid-copy-mixed-bundle
cp "$test_tmp/bin/cp" "$test_tmp/bin/cp.r61-orig"
cat >"$test_tmp/bin/cp" <<MOCK
#!/bin/bash
if [[ \$* == *"$test_tmp/package/"* ]]; then
  /usr/bin/cp "\$@"
  rc=\$?
  printf 'mutated-during-copy\n' >"$test_tmp/package/resources/app.asar"
  exit \$rc
fi
exec /usr/bin/cp "\$@"
MOCK
chmod +x "$test_tmp/bin/cp"
cp "$test_tmp/package/resources/app.asar" "$test_tmp/r61-asar-backup"
run_cli --now && { mv "$test_tmp/bin/cp.r61-orig" "$test_tmp/bin/cp"; mv "$test_tmp/r61-asar-backup" "$test_tmp/package/resources/app.asar"; fail "mid-copy package payload mutation must abort seeding"; }
mv "$test_tmp/bin/cp.r61-orig" "$test_tmp/bin/cp"
mv "$test_tmp/r61-asar-backup" "$test_tmp/package/resources/app.asar"
[[ ! -e $native && ! -e $runtime/.git/omarchy-desktop-app-files ]] ||
  fail "mid-copy mixed bundle must never be published or certified"

# 3. Managed gateway with a stdio MCP child subprocess holding ~/.hermes/logs
#    passes preflight and stops cleanly via systemctl stop; crash-looping
#    gateway in SubState=auto-restart with MainPID=0 also reaches systemctl stop.
new_home round61-gateway-mcp-child-and-autorestart
run_cli --now || fail "round61 gateway mcp child fixture sets up" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/bin" "$runtime/venv/lib/python3.14/site-packages/hermes_cli" "$runtime/venv/lib/python3.14/site-packages/pkg-1.0.dist-info" "$hermes_home/logs" "$test_home/.config/systemd/user"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
printf '' >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/__init__.py"
cat >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/main.py" <<'PY'
import os, subprocess, sys, time
log_f = open(sys.argv[1], 'w')
child = subprocess.Popen(['sleep', '60'], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=log_f)
open(sys.argv[2], 'w').write(str(os.getpid()))
open(sys.argv[3], 'w').write(str(child.pid))
time.sleep(60)
PY
python3 - "$runtime/venv/lib/python3.14/site-packages" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
rows = []
for rel in ('hermes_cli/__init__.py', 'hermes_cli/main.py'):
    data = (sp / rel).read_bytes()
    digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
    rows.append(f'{rel},sha256={digest},{len(data)}\n')
(sp / 'pkg-1.0.dist-info/RECORD').write_text(''.join(rows))
PY
snapshot_test_venv_records "$runtime" "$hermes_home"
rm -f "$test_tmp/r61-gw-pid" "$test_tmp/r61-mcp-pid" "$test_tmp/r61-gw-log"
(
  cd "$hermes_home"
  PYTHONPATH="$runtime/venv/lib/python3.14/site-packages" exec "$runtime/venv/bin/python" -m hermes_cli.main "$hermes_home/logs/mcp.log" "$test_tmp/r61-gw-pid" "$test_tmp/r61-mcp-pid"
) &
r61_gw_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r61-gw-pid && -s $test_tmp/r61-mcp-pid ]] && break
  sleep 0.02
done
r61_gw_pid=$(cat "$test_tmp/r61-gw-pid")
r61_mcp_pid=$(cat "$test_tmp/r61-mcp-pid")
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
WorkingDirectory="$hermes_home"
ExecStart="$runtime/venv/bin/python" -m hermes_cli.main gateway run
UNIT
cat >"$test_home/.config/systemd/user/hermes-gateway-crash.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r61-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
printf 'systemctl %s\n' "\$*" >>"$test_tmp/r61-gw-log"
if [[ \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  if kill -0 "$r61_gw_pid" 2>/dev/null; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" && \$3 == "hermes-gateway-crash.service" ]]; then
  if [[ ! -e "$test_tmp/r61-crash-stopped" ]]; then
    echo "activating"
    exit 3
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway.service"* ]]; then
  echo "InvocationID=r61gw1"
  echo "MainPID=$r61_gw_pid"
  echo "ControlGroup="
  echo "SubState=running"
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy="
  echo "Id=hermes-gateway.service"
  echo "Names=hermes-gateway.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway.service"
  echo "DropInPaths="
  exit 0
elif [[ \$2 == "show" && \$* == *"hermes-gateway-crash.service"* ]]; then
  echo "InvocationID=r61crash1"
  echo "MainPID=0"
  echo "ControlGroup="
  echo "SubState=auto-restart"
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy="
  echo "Id=hermes-gateway-crash.service"
  echo "Names=hermes-gateway-crash.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway-crash.service"
  echo "DropInPaths="
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway.service" ]]; then
  kill -TERM "$r61_gw_pid" "$r61_mcp_pid" 2>/dev/null || true
  for (( k = 0; k < 50; k++ )); do
    kill -0 "$r61_gw_pid" 2>/dev/null || kill -0 "$r61_mcp_pid" 2>/dev/null || break
    sleep 0.02
  done
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway-crash.service" ]]; then
  touch "$test_tmp/r61-crash-stopped"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
rm -f "$test_tmp/r61-crash-stopped"
touch "$test_tmp/package-installed"
run_remove || { mv "$test_tmp/bin/systemctl.r61-orig" "$test_tmp/bin/systemctl"; kill -KILL "$r61_gw_pid" "$r61_mcp_pid" 2>/dev/null || true; wait "$r61_gw_job" 2>/dev/null || true; fail "gateway with stdio MCP child and auto-restart gateway must both stop cleanly" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r61-orig" "$test_tmp/bin/systemctl"
wait "$r61_gw_job" 2>/dev/null || true
! pid_running "$r61_gw_pid" && ! pid_running "$r61_mcp_pid" &&
  grep -qx 'systemctl --user stop hermes-gateway-crash.service' "$test_tmp/r61-gw-log" &&
  [[ ! -e $runtime && ! -e $test_home/.config/systemd/user/hermes-gateway.service && ! -e $test_home/.config/systemd/user/hermes-gateway-crash.service ]] ||
  fail "verified gateway + stdio MCP child and auto-restart gateway must be stopped and removed"

# 4. Pinned dir_fd quarantine deletion refuses to delete a replacement directory
#    swapped into the quarantine path after inode verification.
new_home round61-pinned-quarantine-swap
mkdir -p "$test_home/q-orig" "$test_home/q-replacement"
printf 'orig\n' >"$test_home/q-orig/a.txt"
printf 'replacement-user-data\n' >"$test_home/q-replacement/keep.txt"
orig_q_id=$(stat -c '%d:%i' -- "$test_home/q-orig")
mv -T "$test_home/q-orig" "$test_home/q-moved-aside"
mv -T "$test_home/q-replacement" "$test_home/q-orig"
bash -c '
  source <(sed -n "/^safe_rm_tree_pinned()/,/^}/p" "'"$test_tmp/bin/omarchy-remove-ai-hermes"'")
  safe_rm_tree_pinned "$1" "$2"
' _ "$test_home/q-orig" "$orig_q_id" &&
  fail "safe_rm_tree_pinned must refuse when quarantine path was replaced with a different inode"
[[ -f $test_home/q-orig/keep.txt && -f $test_home/q-moved-aside/a.txt ]] ||
  fail "safe_rm_tree_pinned must preserve both the replacement directory and the moved-aside original"
pass "Round 61 safety regressions (detached-HEAD pin guard, orphaned manifest repin, mid-copy mixed bundle, gateway stdio MCP child, auto-restart gateway, dir_fd-pinned quarantine deletion)"

# Round 62 regressions:
# 1. End-to-end runtime removal pins checkout and install-slot quarantines by
#    inode (no pathname rm -rf), refusing to erase a replacement directory
#    swapped into the quarantine path before deletion.
! grep -vE '^[[:space:]]*#' "$test_tmp/bin/omarchy-remove-ai-hermes" | grep -q 'rm -rf' ||
  fail "bin/omarchy-remove-ai-hermes must not use raw rm -rf on any path"
new_home round62-runtime-quarantine-swap
use_package "$current_release"
run_cli --now || fail "setup for runtime quarantine swap test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Unit]
Description=Hermes Gateway

[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r62-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway.service"* ]]; then
  # During stage-disable (after remove_runtime quarantined hermes-agent), swap
  # the quarantined checkout with an identical clean copy (different inode) so
  # only the pinned dev:ino guard can catch the replacement.
  for qd in "$test_home/.hermes"/.hermes-agent-removing.*; do
    if [[ -d \$qd && ! -e "$test_tmp/r62-swapped" ]]; then
      cp -a "\$qd" "$test_home/r62-replacement"
      stat -c '%d:%i' -- "$test_home/r62-replacement" >"$test_tmp/r62-repl-id"
      mv -T "\$qd" "$test_home/r62-orig-aside"
      mv -T "$test_home/r62-replacement" "\$qd"
      touch "$test_tmp/r62-swapped"
    fi
  done
  echo "Id=hermes-gateway.service"
  echo "Names=hermes-gateway.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway.service"
  echo "DropInPaths="
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
rm -f "$test_tmp/r62-swapped" "$test_tmp/r62-repl-id"
touch "$test_tmp/package-installed"
run_remove && { mv "$test_tmp/bin/systemctl.r62-orig" "$test_tmp/bin/systemctl"; fail "remove_runtime must refuse when quarantined checkout is replaced with a different inode"; }
mv "$test_tmp/bin/systemctl.r62-orig" "$test_tmp/bin/systemctl"
[[ -e $test_tmp/r62-swapped && -s $test_tmp/r62-repl-id ]] || fail "r62 swap hook did not fire"
r62_repl_id=$(cat "$test_tmp/r62-repl-id")
r62_kept=false
for qd in "$test_home/.hermes"/.hermes-agent-removing.*; do
  [[ -d $qd && $(stat -c '%d:%i' -- "$qd" 2>/dev/null || true) == "$r62_repl_id" ]] && r62_kept=true
done
[[ $r62_kept == true && ! -e $test_home/.hermes/hermes-agent ]] ||
  fail "replacement directory swapped into checkout quarantine must stay in place rather than being erased or moved to hermes-agent"

# 2. Incomplete pending checkout refuses package downgrade AND refuses to
#    detach if a concurrent commit lands on detached HEAD during git fetch.
new_home round62-incomplete-downgrade-and-fetch-race
use_package "$current_release"
mkdir -p "$test_home/.hermes"
git clone --quiet "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout --quiet --detach "$current_release"
: >"$runtime/.git/omarchy-desktop-pending"
printf '%s\n' "$current_release" >"$runtime/.git/omarchy-desktop-pin"
use_package "$legacy_release"
run_cli --now && fail "incomplete pending checkout must refuse package rollback downgrade"
[[ $(git -C "$runtime" rev-parse HEAD) == "$current_release" ]] ||
  fail "downgrade refusal must leave HEAD at current_release"
# Now test upgrade from legacy_release -> current_release where a concurrent
# commit lands on detached HEAD during git fetch.
new_home round62-repin-concurrent-commit
use_package "$legacy_release"
mkdir -p "$test_home/.hermes"
git clone --quiet "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout --quiet --detach "$legacy_release"
: >"$runtime/.git/omarchy-desktop-pending"
printf '%s\n' "$legacy_release" >"$runtime/.git/omarchy-desktop-pin"
use_package "$current_release"
real_git_r62=$(command -v git)
cat >"$test_tmp/bin/git" <<MOCK
#!/bin/bash
"$real_git_r62" "\$@"
rc=\$?
if (( rc == 0 )) && [[ " \$* " == *" fetch "* && ! -e "$test_tmp/r62-fetched" ]]; then
  touch "$test_tmp/r62-fetched"
  printf 'user work during fetch\n' >"$runtime/user-during-fetch.txt"
  "$real_git_r62" -C "$runtime" add user-during-fetch.txt
  "$real_git_r62" -C "$runtime" -c user.name=Test -c user.email=test@example.com commit --quiet -m "concurrent detached commit"
fi
exit \$rc
MOCK
chmod +x "$test_tmp/bin/git"
rm -f "$test_tmp/r62-fetched"
run_cli --now && { rm -f "$test_tmp/bin/git"; fail "repin must refuse if a concurrent commit lands on detached HEAD during fetch"; }
rm -f "$test_tmp/bin/git"
[[ -f $runtime/user-during-fetch.txt ]] &&
  [[ $(git -C "$runtime" log -1 --pretty=%s) == "concurrent detached commit" ]] ||
  fail "concurrent detached commit made during fetch must not be stranded"

# 3. Standalone checkout aborts on staged-vs-package SHA-256 mismatch instead
#    of publishing a corrupted bundle (hash_rc must not be swallowed by '!').
new_home round62-standalone-hash-mismatch
use_package "$current_release"
run_cli --now || fail "seed for standalone hash mismatch test failed" "$(cat "$test_tmp/output")"
rm -rf "$runtime/apps/desktop/release/linux-unpacked" "$runtime/.git/omarchy-desktop-managed" "$runtime/.git/omarchy-desktop-pending" "$runtime/.git/omarchy-desktop-app-files" "$runtime/.git/omarchy-desktop-pin"
cp "$test_tmp/bin/cp" "$test_tmp/bin/cp.r62-orig"
cat >"$test_tmp/bin/cp" <<MOCK
#!/bin/bash
"$test_tmp/bin/cp.r62-orig" "\$@"
rc=\$?
if (( rc == 0 )); then
  for arg in "\$@"; do
    if [[ \$arg == *".linux-unpacked."* && -f \$arg/resources/app.asar ]]; then
      printf 'corrupted-staged-asar\n' >"\$arg/resources/app.asar"
    fi
  done
fi
exit \$rc
MOCK
chmod +x "$test_tmp/bin/cp"
run_cli --now && { mv "$test_tmp/bin/cp.r62-orig" "$test_tmp/bin/cp"; fail "standalone checkout must abort when staged bundle SHA-256 differs from package"; }
mv "$test_tmp/bin/cp.r62-orig" "$test_tmp/bin/cp"
grep -q "changed during setup" "$test_tmp/output" || fail "standalone SHA-256 mismatch must report mid-install package change" "$(cat "$test_tmp/output")"
[[ ! -e $runtime/apps/desktop/release/linux-unpacked ]] || fail "standalone SHA-256 mismatch must not publish linux-unpacked"

# 4. Template instance whose drop-in switches to a standalone runtime after
#    stop-only preserves BOTH the shared template and its enablement link.
new_home round62-template-dropin-race
use_package "$current_release"
run_cli --now || fail "setup for template drop-in race test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants" \
  "$test_home/.config/systemd/user/hermes-gateway@alpha.service.d"
cat >"$test_home/.config/systemd/user/hermes-gateway@.service" <<UNIT
[Unit]
Description=Hermes Gateway %i

[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cat >"$test_home/.config/systemd/user/hermes-gateway@alpha.service.d/override.conf" <<'CONF'
[Service]
Environment=HERMES_PROFILE=alpha
CONF
ln -s "../hermes-gateway@.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway@alpha.service"
cp "$test_tmp/bin/omarchy-pkg-drop" "$test_tmp/bin/omarchy-pkg-drop.r62-orig"
cat >"$test_tmp/bin/omarchy-pkg-drop" <<MOCK
#!/bin/bash
cat >"$test_home/.config/systemd/user/hermes-gateway@alpha.service.d/override.conf" <<'CONF'
[Service]
ExecStart=
ExecStart=/opt/standalone-hermes/bin/hermes gateway run
CONF
exec "$test_tmp/bin/omarchy-pkg-drop.r62-orig" "\$@"
MOCK
chmod +x "$test_tmp/bin/omarchy-pkg-drop"
touch "$test_tmp/package-installed"
run_remove || { mv "$test_tmp/bin/omarchy-pkg-drop.r62-orig" "$test_tmp/bin/omarchy-pkg-drop"; fail "removal should succeed while preserving retargeted template instance" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/omarchy-pkg-drop.r62-orig" "$test_tmp/bin/omarchy-pkg-drop"
[[ -f $test_home/.config/systemd/user/hermes-gateway@.service && -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway@alpha.service ]] ||
  fail "template fragment and enablement link must be preserved when instance drop-in switches after stop-only"

# 5. Template with foreign base ExecStart still cleans up an inactive, enabled
#    instance whose drop-in targets the managed runtime, while keeping the
#    shared foreign-base template fragment intact.
new_home round62-foreign-base-template-override
use_package "$current_release"
run_cli --now || fail "setup for foreign-base template override test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants" \
  "$test_home/.config/systemd/user/hermes-gateway@managed.service.d"
cat >"$test_home/.config/systemd/user/hermes-gateway@.service" <<'UNIT'
[Unit]
Description=Shared Foreign Gateway Template %i

[Service]
ExecStart=/opt/standalone-hermes/bin/hermes gateway run
UNIT
cat >"$test_home/.config/systemd/user/hermes-gateway@managed.service.d/override.conf" <<UNIT
[Service]
ExecStart=
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
ln -s "../hermes-gateway@.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway@managed.service"
touch "$test_tmp/package-installed"
run_remove || fail "removal with foreign-base template + managed instance override failed" "$(cat "$test_tmp/output")"
[[ -f $test_home/.config/systemd/user/hermes-gateway@.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway@managed.service ]] ||
  fail "managed instance enablement link must be removed while foreign-base template fragment stays intact"

# 6. Retargeting a gateway launcher in place while omarchy-pkg-drop fails
#    prevents rollback from starting the replaced executable.
new_home round62-rollback-retargeted-launcher
use_package "$legacy_release"
run_cli --now || fail "setup for rollback retargeted launcher test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user" \
  "$runtime/venv/lib/python3.14/site-packages/hermes_cli" \
  "$runtime/venv/lib/python3.14/site-packages/pkg-1.0.dist-info"
rm -f "$runtime/venv/bin/python"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
: >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/__init__.py"
cat >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/main.py" <<'PY'
import os, sys, time
open(sys.argv[1], 'w').write(str(os.getpid()))
time.sleep(60)
PY
python3 - "$runtime/venv/lib/python3.14/site-packages" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
rows = []
for rel in ('hermes_cli/__init__.py', 'hermes_cli/main.py'):
    data = (sp / rel).read_bytes()
    digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
    rows.append(f'{rel},sha256={digest},{len(data)}\n')
(sp / 'pkg-1.0.dist-info/RECORD').write_text(''.join(rows))
PY
snapshot_test_venv_records "$runtime" "$hermes_home"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Unit]
Description=Hermes Gateway

[Service]
ExecStart="$runtime/venv/bin/hermes" gateway run
UNIT
rm -f "$test_tmp/r62-rb-pid"
(
  cd "$test_home/.hermes" || exit 1
  PYTHONPATH="$runtime/venv/lib/python3.14/site-packages" exec "$runtime/venv/bin/python" -m hermes_cli.main "$test_tmp/r62-rb-pid"
) &
r62_gw_job=$!
for (( k = 0; k < 100; k++ )); do
  [[ -s $test_tmp/r62-rb-pid ]] && break
  sleep 0.02
done
r62_gw_pid=$(cat "$test_tmp/r62-rb-pid")
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r62-rb"
cp "$test_tmp/bin/omarchy-pkg-drop" "$test_tmp/bin/omarchy-pkg-drop.r62-rb"
: >"$test_tmp/r62-rb-log"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
printf 'systemctl %s\n' "\$*" >>"$test_tmp/r62-rb-log"
if [[ \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  if kill -0 "$r62_gw_pid" 2>/dev/null; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway.service"* ]]; then
  echo "InvocationID=r62rb1"
  echo "MainPID=$r62_gw_pid"
  echo "ControlGroup="
  echo "SubState=running"
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy="
  echo "Id=hermes-gateway.service"
  echo "Names=hermes-gateway.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway.service"
  echo "DropInPaths="
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway.service" ]]; then
  kill -TERM "$r62_gw_pid" 2>/dev/null || true
  for (( k = 0; k < 50; k++ )); do
    kill -0 "$r62_gw_pid" 2>/dev/null || break
    sleep 0.02
  done
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
cat >"$test_tmp/bin/omarchy-pkg-drop" <<MOCK
#!/bin/bash
cat >"$runtime/venv/bin/hermes" <<'SH'
#!/bin/bash
exec /usr/bin/true "replaced-executable"
SH
chmod +x "$runtime/venv/bin/hermes"
exit 1
MOCK
chmod +x "$test_tmp/bin/omarchy-pkg-drop"
touch "$test_tmp/package-installed"
run_remove && { mv "$test_tmp/bin/systemctl.r62-rb" "$test_tmp/bin/systemctl"; mv "$test_tmp/bin/omarchy-pkg-drop.r62-rb" "$test_tmp/bin/omarchy-pkg-drop"; kill -KILL "$r62_gw_pid" 2>/dev/null || true; fail "removal must fail when omarchy-pkg-drop fails"; }
mv "$test_tmp/bin/systemctl.r62-rb" "$test_tmp/bin/systemctl"
mv "$test_tmp/bin/omarchy-pkg-drop.r62-rb" "$test_tmp/bin/omarchy-pkg-drop"
kill -KILL "$r62_gw_pid" 2>/dev/null || true
wait "$r62_gw_job" 2>/dev/null || true
grep -qx 'systemctl --user stop hermes-gateway.service' "$test_tmp/r62-rb-log" ||
  fail "active gateway should have been stopped before omarchy-pkg-drop" "$(cat "$test_tmp/r62-rb-log")"
! grep -qx 'systemctl --user start hermes-gateway.service' "$test_tmp/r62-rb-log" ||
  fail "rollback must not restart gateway after launcher was replaced in place" "$(cat "$test_tmp/r62-rb-log")"

# 7. Production cgroup enumeration exercises real /sys/fs/cgroup (rejecting
#    mixed-process cgroups when not on root '/') AND isolated sub-cgroup walking
#    with a verified gateway + stdio MCP child.
r62_real_cg=$(awk -F: 'NR==1{print $3}' /proc/$$/cgroup 2>/dev/null || true)
new_home round62-cgroup-enumeration
use_package "$legacy_release"
run_cli --now || fail "setup for cgroup enumeration test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user" "$test_home/.hermes/logs" \
  "$runtime/venv/lib/python3.14/site-packages/hermes_cli" \
  "$runtime/venv/lib/python3.14/site-packages/pkg-1.0.dist-info"
rm -f "$runtime/venv/bin/python"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
: >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/__init__.py"
cat >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/main.py" <<'PY'
import os, subprocess, sys, time
log_f = open(sys.argv[1], 'w')
child = subprocess.Popen(['sleep', '60'], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=log_f)
open(sys.argv[2], 'w').write(f'{os.getpid()} {child.pid}\n')
try:
    time.sleep(60)
finally:
    child.terminate()
    try:
        child.wait(timeout=2)
    except Exception:
        child.kill()
PY
python3 - "$runtime/venv/lib/python3.14/site-packages" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
rows = []
for rel in ('hermes_cli/__init__.py', 'hermes_cli/main.py'):
    data = (sp / rel).read_bytes()
    digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
    rows.append(f'{rel},sha256={digest},{len(data)}\n')
(sp / 'pkg-1.0.dist-info/RECORD').write_text(''.join(rows))
PY
snapshot_test_venv_records "$runtime" "$hermes_home"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Unit]
Description=Hermes Gateway

[Service]
WorkingDirectory="$test_home/.hermes"
ExecStart="$runtime/venv/bin/python" -m hermes_cli.main gateway run
UNIT
rm -f "$test_tmp/r62-cg-pids"
(
  cd "$test_home/.hermes" || exit 1
  PYTHONPATH="$runtime/venv/lib/python3.14/site-packages" exec "$runtime/venv/bin/python" -m hermes_cli.main "$test_home/.hermes/logs/mcp.log" "$test_tmp/r62-cg-pids"
) &
r62_cg_job=$!
for (( k = 0; k < 100; k++ )); do
  [[ -s $test_tmp/r62-cg-pids ]] && break
  sleep 0.02
done
read -r r62_cg_gw r62_cg_mcp <"$test_tmp/r62-cg-pids"
r62_gw_cg=$(awk -F: 'NR==1{print $3}' "/proc/$r62_cg_gw/cgroup" 2>/dev/null || true)
r62_synth_cg="$r62_gw_cg"
if [[ -z $r62_synth_cg || $r62_synth_cg != /* || $r62_synth_cg == "/" ]]; then
  r62_synth_cg="/user.slice/r62-test"
fi
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r62-cg"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  if kill -0 "$r62_cg_gw" 2>/dev/null; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway.service"* ]]; then
  echo "InvocationID=r62cg1"
  echo "MainPID=$r62_cg_gw"
  echo "ControlGroup=$r62_synth_cg"
  echo "SubState=running"
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy="
  echo "Id=hermes-gateway.service"
  echo "Names=hermes-gateway.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway.service"
  echo "DropInPaths="
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway.service" ]]; then
  kill -TERM "$r62_cg_gw" "$r62_cg_mcp" 2>/dev/null || true
  for (( k = 0; k < 50; k++ )); do
    kill -0 "$r62_cg_gw" 2>/dev/null || kill -0 "$r62_cg_mcp" 2>/dev/null || break
    sleep 0.02
  done
  [[ ! -f "$test_tmp/r62-fake-cg${r62_gw_cg}/cgroup.procs" ]] || : >"$test_tmp/r62-fake-cg${r62_gw_cg}/cgroup.procs"
  [[ ! -f "$test_tmp/r62-fake-cg${r62_gw_cg}/mcp-sub/cgroup.procs" ]] || : >"$test_tmp/r62-fake-cg${r62_gw_cg}/mcp-sub/cgroup.procs"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
if [[ -n $r62_real_cg && $r62_real_cg == /* && $r62_real_cg != "/" && -r /sys/fs/cgroup${r62_real_cg}/cgroup.procs ]]; then
  # Real /sys/fs/cgroup contains both our gateway and the test harness shell ->
  # production cgroup enumeration must reject mixed processes without stopping.
  run_remove && { mv "$test_tmp/bin/systemctl.r62-cg" "$test_tmp/bin/systemctl"; kill -KILL "$r62_cg_gw" "$r62_cg_mcp" 2>/dev/null || true; wait "$r62_cg_job" 2>/dev/null || true; fail "mixed-process real cgroup must refuse removal"; }
  grep -q "contains both Hermes and another process" "$test_tmp/output" || { mv "$test_tmp/bin/systemctl.r62-cg" "$test_tmp/bin/systemctl"; kill -KILL "$r62_cg_gw" "$r62_cg_mcp" 2>/dev/null || true; wait "$r62_cg_job" 2>/dev/null || true; fail "mixed-process real cgroup must report mixed processes" "$(cat "$test_tmp/output")"; }
  pid_running "$r62_cg_gw" || { mv "$test_tmp/bin/systemctl.r62-cg" "$test_tmp/bin/systemctl"; fail "mixed-process refusal must not stop the gateway"; }
fi
if [[ -n $r62_gw_cg && $r62_gw_cg == /* && $r62_gw_cg != "/" ]]; then
  # Now exercise the exact same production cgroup-walk + sub-cgroup + verified
  # gateway/MCP child path on a clean isolated cgroup root containing only the
  # gateway (root) and its stdio MCP child (nested sub-cgroup).
  mkdir -p "$test_tmp/r62-fake-cg${r62_gw_cg}/mcp-sub"
  printf '%s\n' "$r62_cg_gw" >"$test_tmp/r62-fake-cg${r62_gw_cg}/cgroup.procs"
  printf '%s\n' "$r62_cg_mcp" >"$test_tmp/r62-fake-cg${r62_gw_cg}/mcp-sub/cgroup.procs"
  cp "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_tmp/bin/omarchy-remove-ai-hermes.r62-cg"
  python3 - "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_tmp/r62-fake-cg" <<'PY'
import sys
p, root = sys.argv[1], sys.argv[2]
with open(p, 'r', encoding='utf-8') as f:
    src = f.read()
with open(p, 'w', encoding='utf-8') as f:
    f.write(src.replace('/sys/fs/cgroup', root))
PY
  chmod +x "$test_tmp/bin/omarchy-remove-ai-hermes"
  run_remove || { mv "$test_tmp/bin/omarchy-remove-ai-hermes.r62-cg" "$test_tmp/bin/omarchy-remove-ai-hermes"; mv "$test_tmp/bin/systemctl.r62-cg" "$test_tmp/bin/systemctl"; kill -KILL "$r62_cg_gw" "$r62_cg_mcp" 2>/dev/null || true; wait "$r62_cg_job" 2>/dev/null || true; fail "clean cgroup tree with verified gateway + MCP child in sub-cgroup must stop and remove cleanly" "$(cat "$test_tmp/output")"; }
  mv "$test_tmp/bin/omarchy-remove-ai-hermes.r62-cg" "$test_tmp/bin/omarchy-remove-ai-hermes"
  mv "$test_tmp/bin/systemctl.r62-cg" "$test_tmp/bin/systemctl"
  wait "$r62_cg_job" 2>/dev/null || true
  ! pid_running "$r62_cg_gw" && ! pid_running "$r62_cg_mcp" && [[ ! -e $runtime ]] ||
    fail "clean cgroup tree must stop gateway + MCP child and remove runtime"
else
  # On root '/' cgroup namespaces, verify production rejects ControlGroup='/'
  # as unverifiable rather than trusting all host PIDs.
  sed -i 's|ControlGroup=.*|ControlGroup=/|' "$test_tmp/bin/systemctl"
  run_remove && { mv "$test_tmp/bin/systemctl.r62-cg" "$test_tmp/bin/systemctl"; kill -KILL "$r62_cg_gw" "$r62_cg_mcp" 2>/dev/null || true; wait "$r62_cg_job" 2>/dev/null || true; fail "root '/' cgroup must be refused"; }
  grep -q "unverifiable cgroup processes" "$test_tmp/output" || { mv "$test_tmp/bin/systemctl.r62-cg" "$test_tmp/bin/systemctl"; kill -KILL "$r62_cg_gw" "$r62_cg_mcp" 2>/dev/null || true; wait "$r62_cg_job" 2>/dev/null || true; fail "root '/' cgroup must report unverifiable cgroup processes" "$(cat "$test_tmp/output")"; }
  mv "$test_tmp/bin/systemctl.r62-cg" "$test_tmp/bin/systemctl"
  kill -KILL "$r62_cg_gw" "$r62_cg_mcp" 2>/dev/null || true
  wait "$r62_cg_job" 2>/dev/null || true
fi
pass "Round 62 safety regressions (pinned checkout/slot removal, incomplete downgrade & fetch-race guards, standalone hash mismatch, template drop-in race, foreign-base template override, retargeted launcher rollback guard, cgroup enumeration)"

# Round 63 regressions:
# 1. Digest-less RECORD entries (blank hash, with or without size) must refuse
#    automatic removal in both legacy and PM venvs so local edits are never erased.
new_home round63-digestless-record-legacy
use_package "$legacy_release"
run_cli --now || fail "setup for legacy digest-less RECORD test failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/lib/python3.14/site-packages/mypkg" \
  "$runtime/venv/lib/python3.14/site-packages/mypkg-1.0.dist-info"
printf 'USER_EDIT=1\n' >"$runtime/venv/lib/python3.14/site-packages/mypkg/mod.py"
printf 'mypkg/mod.py,,12\n' >"$runtime/venv/lib/python3.14/site-packages/mypkg-1.0.dist-info/RECORD"
touch "$test_tmp/package-installed"
run_remove || fail "removal with legacy digest-less RECORD runs" "$(cat "$test_tmp/output")"
[[ -f $runtime/venv/lib/python3.14/site-packages/mypkg/mod.py ]] ||
  fail "legacy venv file with digest-less RECORD must not be auto-deleted"

new_home round63-digestless-record-pm
use_package "$current_release"
run_cli --now || fail "setup for PM digest-less RECORD test failed" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id/venv/lib/python3.14/site-packages/mypkg" \
  "$hermes_home/installs/$own_install_id/venv/lib/python3.14/site-packages/mypkg-1.0.dist-info"
printf 'home = /usr/bin\n' >"$hermes_home/installs/$own_install_id/venv/pyvenv.cfg"
printf 'USER_EDIT=1\n' >"$hermes_home/installs/$own_install_id/venv/lib/python3.14/site-packages/mypkg/mod.py"
printf 'mypkg/mod.py,,\n' >"$hermes_home/installs/$own_install_id/venv/lib/python3.14/site-packages/mypkg-1.0.dist-info/RECORD"
touch "$test_tmp/package-installed"
run_remove || fail "removal with PM digest-less RECORD runs" "$(cat "$test_tmp/output")"
[[ -f $hermes_home/installs/$own_install_id/venv/lib/python3.14/site-packages/mypkg/mod.py ]] ||
  fail "PM venv file with digest-less RECORD must not be auto-deleted"

# 2. Mid-install change to /usr/share/hermes-desktop (while /opt/hermes-desktop
#    stays identical) aborts seeding cleanly.
new_home round63-share-change-mid-setup
use_package "$current_release"
run_cli --now || fail "seed for share-change test failed" "$(cat "$test_tmp/output")"
rm -rf "$runtime/apps/desktop/release/linux-unpacked" "$runtime/.git/omarchy-desktop-app-files"
cp "$test_tmp/bin/cp" "$test_tmp/bin/cp.r63-orig"
cp "$test_tmp/share/runtime.patch" "$test_tmp/share/runtime.patch.r63-orig"
cat >"$test_tmp/bin/cp" <<MOCK
#!/bin/bash
"$test_tmp/bin/cp.r63-orig" "\$@"
rc=\$?
if (( rc == 0 )); then
  for arg in "\$@"; do
    if [[ \$arg == *".linux-unpacked."* ]]; then
      printf '\n# mid-install share upgrade\n' >>"$test_tmp/share/runtime.patch"
    fi
  done
fi
exit \$rc
MOCK
chmod +x "$test_tmp/bin/cp"
run_cli --now && { mv "$test_tmp/bin/cp.r63-orig" "$test_tmp/bin/cp"; mv "$test_tmp/share/runtime.patch.r63-orig" "$test_tmp/share/runtime.patch"; fail "mid-install /usr/share/hermes-desktop change must abort seeding"; }
mv "$test_tmp/bin/cp.r63-orig" "$test_tmp/bin/cp"
mv "$test_tmp/share/runtime.patch.r63-orig" "$test_tmp/share/runtime.patch"
grep -q "changed during setup" "$test_tmp/output" || fail "mid-install share change must report package change" "$(cat "$test_tmp/output")"
[[ ! -e $runtime/apps/desktop/release/linux-unpacked ]] || fail "mid-install share change must not publish linux-unpacked"

# 3. Divergent older release branch refuses repinning and preserves HEAD.
new_home round63-divergent-branch-repin
mkdir -p "$test_home/r63-origin"
git clone -q "$test_tmp/seed" "$test_home/r63-origin"
git -C "$test_home/r63-origin" checkout -q -b release/0.23.4 "$legacy_release"
printf 'older-branch-fix\n' >"$test_home/r63-origin/older-branch.txt"
git -C "$test_home/r63-origin" add older-branch.txt
git -C "$test_home/r63-origin" -c user.name=Test -c user.email=test@example.invalid commit -qm "release 0.23.4 patch"
r63_div_commit=$(git -C "$test_home/r63-origin" rev-parse HEAD)
mkdir -p "$test_home/.hermes"
git clone -q "file://$test_home/r63-origin" "$runtime"
git -C "$runtime" checkout -q --detach "$current_release"
: >"$runtime/.git/omarchy-desktop-pending"
printf '%s\n' "$current_release" >"$runtime/.git/omarchy-desktop-pin"
use_package "$current_release"
printf '{"branch":"release/0.23.4","commit":"%s"}\n' "$r63_div_commit" >"$test_tmp/package/resources/install-stamp.json"
run_cli --now && { use_package "$current_release"; fail "repin must refuse divergent release branch not descended from HEAD"; }
use_package "$current_release"
[[ $(git -C "$runtime" rev-parse HEAD) == "$current_release" ]] ||
  fail "divergent release branch refusal must preserve HEAD at current_release"

# 4. Quarantine+restore rename(2) changing launcher ctime does NOT prevent
#    rollback from restarting an active paused gateway.
new_home round63-ctime-rollback-restart
use_package "$legacy_release"
run_cli --now || fail "setup for ctime rollback restart test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user" \
  "$runtime/venv/lib/python3.14/site-packages/hermes_cli" \
  "$runtime/venv/lib/python3.14/site-packages/pkg-1.0.dist-info"
rm -f "$runtime/venv/bin/python"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
: >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/__init__.py"
cat >"$runtime/venv/lib/python3.14/site-packages/hermes_cli/main.py" <<'PY'
import os, sys, time
open(sys.argv[1], 'w').write(str(os.getpid()))
time.sleep(60)
PY
python3 - "$runtime/venv/lib/python3.14/site-packages" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
rows = []
for rel in ('hermes_cli/__init__.py', 'hermes_cli/main.py'):
    data = (sp / rel).read_bytes()
    digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
    rows.append(f'{rel},sha256={digest},{len(data)}\n')
(sp / 'pkg-1.0.dist-info/RECORD').write_text(''.join(rows))
PY
snapshot_test_venv_records "$runtime" "$hermes_home"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/venv/bin/hermes" gateway run
UNIT
rm -f "$test_tmp/r63-ct-pid" "$test_tmp/r63-ct-log"
(
  cd "$test_home/.hermes" || exit 1
  PYTHONPATH="$runtime/venv/lib/python3.14/site-packages" exec "$runtime/venv/bin/python" -m hermes_cli.main "$test_tmp/r63-ct-pid"
) &
r63_ct_job=$!
for (( k = 0; k < 100; k++ )); do
  [[ -s $test_tmp/r63-ct-pid ]] && break
  sleep 0.02
done
r63_ct_pid=$(cat "$test_tmp/r63-ct-pid")
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r63-ct"
cp "$test_tmp/bin/omarchy-pkg-drop" "$test_tmp/bin/omarchy-pkg-drop.r63-ct"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
printf 'systemctl %s\n' "\$*" >>"$test_tmp/r63-ct-log"
if [[ \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  if kill -0 "$r63_ct_pid" 2>/dev/null; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway.service"* ]]; then
  echo "InvocationID=r63ct1"
  echo "MainPID=$r63_ct_pid"
  echo "ControlGroup="
  echo "SubState=running"
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy="
  echo "Id=hermes-gateway.service"
  echo "Names=hermes-gateway.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway.service"
  echo "DropInPaths="
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway.service" ]]; then
  kill -TERM "$r63_ct_pid" 2>/dev/null || true
  for (( k = 0; k < 50; k++ )); do
    kill -0 "$r63_ct_pid" 2>/dev/null || break
    sleep 0.02
  done
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
cat >"$test_tmp/bin/omarchy-pkg-drop" <<MOCK
#!/bin/bash
# Rename launcher aside and back (updating ctime without changing inode/bytes),
# then fail package drop so rollback must restart the gateway cleanly.
mv -T "$test_home/.local/bin/hermes" "$test_home/.local/bin/.hermes-ctime-bump"
mv -T "$test_home/.local/bin/.hermes-ctime-bump" "$test_home/.local/bin/hermes"
exit 1
MOCK
chmod +x "$test_tmp/bin/omarchy-pkg-drop"
touch "$test_tmp/package-installed"
run_remove && { mv "$test_tmp/bin/systemctl.r63-ct" "$test_tmp/bin/systemctl"; mv "$test_tmp/bin/omarchy-pkg-drop.r63-ct" "$test_tmp/bin/omarchy-pkg-drop"; kill -KILL "$r63_ct_pid" 2>/dev/null || true; fail "removal should fail when omarchy-pkg-drop fails"; }
mv "$test_tmp/bin/systemctl.r63-ct" "$test_tmp/bin/systemctl"
mv "$test_tmp/bin/omarchy-pkg-drop.r63-ct" "$test_tmp/bin/omarchy-pkg-drop"
kill -KILL "$r63_ct_pid" 2>/dev/null || true
wait "$r63_ct_job" 2>/dev/null || true
grep -qx 'systemctl --user start hermes-gateway.service' "$test_tmp/r63-ct-log" ||
  fail "rename(2) ctime bump on unchanged launcher must still allow gateway rollback restart" "$(cat "$test_tmp/r63-ct-log")"

# 5. Arbitrary user script under apps/desktop/ is refused as a stranger (never
#    sent SIGTERM/SIGKILL) during confirmed removal.
new_home round63-custom-script-under-apps-desktop
use_package "$current_release"
run_cli --now || fail "setup for apps/desktop custom script test failed" "$(cat "$test_tmp/output")"
cat >"$runtime/apps/desktop/custom_backup.py" <<'PY'
import os, sys, time
f = open(__file__)
open(sys.argv[1], 'w').write(str(os.getpid()))
time.sleep(60)
PY
rm -f "$test_tmp/r63-custom-pid"
python3 "$runtime/apps/desktop/custom_backup.py" "$test_tmp/r63-custom-pid" &
r63_custom_job=$!
for (( k = 0; k < 100; k++ )); do
  [[ -s $test_tmp/r63-custom-pid ]] && break
  sleep 0.02
done
r63_custom_pid=$(cat "$test_tmp/r63-custom-pid")
touch "$test_tmp/package-installed"
run_confirm_remove all && { kill -KILL "$r63_custom_pid" 2>/dev/null || true; wait "$r63_custom_job" 2>/dev/null || true; fail "confirmed removal must refuse rather than kill user script in apps/desktop/"; }
pid_running "$r63_custom_pid" || { wait "$r63_custom_job" 2>/dev/null || true; fail "removal must not signal custom_backup.py under apps/desktop/"; }
kill -TERM "$r63_custom_pid" 2>/dev/null || true
wait "$r63_custom_job" 2>/dev/null || true

# 6. safe_unlink_pinned_dir_entries refuses to unlink a replacement launcher
#    swapped into the quarantine directory with a different inode.
new_home round63-pinned-launcher-unlink
mkdir -p "$test_home/ql-dir"
printf '#!/bin/sh\necho orig\n' >"$test_home/ql-dir/hermes"
ql_dir_id=$(stat -c '%d:%i' -- "$test_home/ql-dir")
ql_orig_id=$(stat -c '%d:%i' -- "$test_home/ql-dir/hermes")
rm -f "$test_home/ql-dir/hermes"
printf '#!/bin/sh\necho replacement\n' >"$test_home/ql-dir/hermes"
bash -c '
  source <(sed -n "/^safe_unlink_pinned_dir_entries()/,/^}/p" "'"$test_tmp/bin/omarchy-remove-ai-hermes"'")
  safe_unlink_pinned_dir_entries "$1" "$2" "$3"
' _ "$test_home/ql-dir" "$ql_dir_id" "hermes|$ql_orig_id" &&
  fail "safe_unlink_pinned_dir_entries must refuse when launcher was replaced with a different inode"
[[ -f $test_home/ql-dir/hermes ]] && grep -q replacement "$test_home/ql-dir/hermes" ||
  fail "replacement launcher must remain intact when inode mismatches"

# 7. Symlinked installs/ parent with unverified external file does NOT block
#    automatic removal of a clean checkout, while leaving external slot intact;
#    and a FIFO at a real install-slot root blocks automatic removal.
new_home round63-symlinked-installs-and-fifo
use_package "$current_release"
run_cli --now || fail "setup for symlinked installs test failed" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$test_home/ext-installs/$own_install_id"
printf 'keep-external\n' >"$test_home/ext-installs/$own_install_id/user-notes.txt"
rm -rf "$hermes_home/installs"
ln -s "$test_home/ext-installs" "$hermes_home/installs"
touch "$test_tmp/package-installed"
run_remove || fail "clean checkout with symlinked installs/ must remove cleanly" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $test_home/ext-installs/$own_install_id/user-notes.txt ]] ||
  fail "clean checkout must be removed while symlinked external installs/ target stays intact"

new_home round63-install-slot-fifo
use_package "$current_release"
run_cli --now || fail "setup for install-slot FIFO test failed" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$own_install_id"
mkfifo "$hermes_home/installs/$own_install_id/user-pipe"
touch "$test_tmp/package-installed"
run_remove || fail "removal with install-slot FIFO runs" "$(cat "$test_tmp/output")"
[[ -p $hermes_home/installs/$own_install_id/user-pipe && -d $runtime ]] ||
  fail "FIFO at install-slot root must block automatic removal"
pass "Round 63 safety regressions (digest-less RECORD guard, /usr/share mid-install check, divergent branch repin guard, ctime-safe gateway rollback, apps/desktop script isolation, pinned launcher unlink, symlinked installs & slot FIFO)"

# Round 64 regressions:
# 1. Fresh current install publishes working executable launchers for hermes,
#    hermes-agent, and hermes-acp alike.
new_home round64-working-side-launchers
use_package "$current_release"
run_cli --now || fail "fresh current install for side launchers failed" "$(cat "$test_tmp/output")"
for cmd in hermes hermes-agent hermes-acp; do
  "$test_home/.local/bin/$cmd" --version >/dev/null 2>&1 ||
    fail "published launcher ~/.local/bin/$cmd must be directly executable"
done

# 2. Half-extracted package upgrade pairing a 0.23+ /opt/hermes-desktop stamp
#    with a legacy /usr/share/hermes-desktop/install.sh aborts before
#    publishing $runtime or running legacy bootstrap stages.
new_home round64-mismatched-pkg-contract
use_package "$legacy_release"
printf '{"branch":"main","commit":"%s"}\n' "$current_release" >"$test_tmp/package/resources/install-stamp.json"
run_cli --now && { use_package "$current_release"; fail "mismatched package contract (0.23+ stamp + legacy install.sh) must abort"; }
use_package "$current_release"
grep -q "changed during setup" "$test_tmp/output" || fail "mismatched package contract must report mid-install package change" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] || fail "mismatched package contract must abort before publishing checkout into $runtime"

# 3. Shallow depth-1 legacy pending checkout unshallows during repin so a valid
#    forward upgrade to $current_release succeeds.
new_home round64-shallow-legacy-repin
mkdir -p "$test_home/r64-origin" "$test_home/.hermes"
git clone -q "$test_tmp/seed" "$test_home/r64-origin"
git -C "$test_home/r64-origin" checkout -q -B main "$current_release"
git clone -q --depth 1 --branch main "file://$test_home/r64-origin" "$runtime"
git -C "$runtime" fetch -q --depth 1 origin "$legacy_release"
git -C "$runtime" checkout -q --detach "$legacy_release"
[[ $(git -C "$runtime" rev-parse --is-shallow-repository) == "true" ]] || fail "r64 shallow fixture must start shallow"
: >"$runtime/.git/omarchy-desktop-pending"
printf '%s\n' "$legacy_release" >"$runtime/.git/omarchy-desktop-pin"
use_package "$current_release"
run_cli --now || fail "shallow legacy pending checkout must unshallow and advance to current_release" "$(cat "$test_tmp/output")"
[[ $(git -C "$runtime" rev-parse HEAD) == "$current_release" && -f $runtime/.git/omarchy-desktop-managed ]] ||
  fail "shallow legacy repin must reach current_release and promote to managed"

# 4. Removal preserves a Node symlink targeting hermes-agent/../node/bin/node
#    (lexical traversal into shared ~/.hermes/node) and cleans up a .wants
#    symlink targeting the canonical fragment path across a symlinked systemd
#    user unit directory.
new_home round64-node-dotdot-and-symlinked-unitdir
use_package "$current_release"
run_cli --now || fail "setup for node-dotdot & symlinked unitdir test failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/node/bin" "$test_home/real-systemd-user/default.target.wants" "$test_home/.config/systemd"
printf '#!/bin/sh\necho shared-node\n' >"$hermes_home/node/bin/node"
chmod +x "$hermes_home/node/bin/node"
ln -s "$hermes_home/hermes-agent/../node/bin/node" "$test_home/.local/bin/node"
rm -rf "$test_home/.config/systemd/user"
ln -s "$test_home/real-systemd-user" "$test_home/.config/systemd/user"
cat >"$test_home/real-systemd-user/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
ln -s "$test_home/real-systemd-user/hermes-gateway.service" \
  "$test_home/real-systemd-user/default.target.wants/hermes-gateway.service"
touch "$test_tmp/package-installed"
run_remove || fail "removal with node dotdot link and symlinked systemd dir failed" "$(cat "$test_tmp/output")"
[[ -L $test_home/.local/bin/node && -x $test_home/.local/bin/node && $("$test_home/.local/bin/node") == "shared-node" ]] ||
  fail "node symlink resolving to shared ~/.hermes/node via hermes-agent/../node must remain preserved and executable"
[[ ! -e $test_home/real-systemd-user/hermes-gateway.service && ! -L $test_home/real-systemd-user/default.target.wants/hermes-gateway.service ]] ||
  fail "canonical absolute .wants symlink inside symlinked systemd user dir must be removed with its fragment"
pass "Round 64 safety regressions (working side launchers, mismatched package contract guard, shallow legacy repin unshallow, node dotdot traversal & symlinked systemd dir .wants cleanup)"

# Round 65 regressions:
# 1. With XDG_DATA_HOME unset, template instance discovery still scans default
#    ~/.local/share/systemd/user so a standalone instance configured there
#    preserves the shared hermes-gateway@.service template.
new_home round65-default-xdg-data-home-template
use_package "$current_release"
run_cli --now || fail "setup for default XDG_DATA_HOME template test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants" \
  "$test_home/.local/share/systemd/user/hermes-gateway@standalone.service.d"
cat >"$test_home/.config/systemd/user/hermes-gateway@.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cat >"$test_home/.local/share/systemd/user/hermes-gateway@standalone.service.d/override.conf" <<'CONF'
[Service]
ExecStart=
ExecStart=/opt/standalone-hermes/bin/hermes gateway run
CONF
ln -s "../hermes-gateway@.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway@standalone.service"
touch "$test_tmp/package-installed"
env -u XDG_DATA_HOME bash -c '
  HOME="$1" PATH="$2:$PATH" OMARCHY_PATH="$3" "$2/omarchy-remove-ai-hermes"
' _ "$test_home" "$test_tmp/bin" "$ROOT" </dev/null >"$test_tmp/output" 2>&1 ||
  fail "removal with unset XDG_DATA_HOME and standalone template instance failed" "$(cat "$test_tmp/output")"
[[ -f $test_home/.config/systemd/user/hermes-gateway@.service && -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway@standalone.service ]] ||
  fail "shared template and standalone instance link must survive when XDG_DATA_HOME is unset"

# 2. Upstream commit that already includes runtime.patch does NOT write
#    .git/omarchy-desktop-runtime.patch, and a repin to a newer commit updates
#    origin/$release_branch so automatic removal cleans up the repinned checkout.
new_home round65-repin-origin-ref-and-no-head-revert
mkdir -p "$test_home/r65-origin" "$test_home/.hermes"
git clone -q "$test_tmp/seed" "$test_home/r65-origin"
git -C "$test_home/r65-origin" checkout -q -B main "$current_release"
git clone -q "file://$test_home/r65-origin" "$runtime"
git -C "$runtime" checkout -q --detach "$current_release"
: >"$runtime/.git/omarchy-desktop-pending"
printf '%s\n' "$current_release" >"$runtime/.git/omarchy-desktop-pin"
# Advance origin AFTER cloning so the clone's origin/main predates the new release.
printf 'r65 release\n' >"$test_home/r65-origin/r65-release.txt"
git -C "$test_home/r65-origin" add r65-release.txt
git -C "$test_home/r65-origin" -c user.name=Test -c user.email=test@example.invalid commit -qm "r65 release"
r65_new_commit=$(git -C "$test_home/r65-origin" rev-parse HEAD)
use_package "$current_release"
printf '{"branch":"main","commit":"%s"}\n' "$r65_new_commit" >"$test_tmp/package/resources/install-stamp.json"
run_cli --now || { use_package "$current_release"; fail "repin to newer post-clone commit failed" "$(cat "$test_tmp/output")"; }
use_package "$current_release"
[[ $(git -C "$runtime" rev-parse HEAD) == "$r65_new_commit" && $(git -C "$runtime" rev-parse origin/main) == "$r65_new_commit" ]] ||
  fail "repin must advance both HEAD and origin/main to the new release commit"
touch "$test_tmp/package-installed"
run_remove || fail "automatic removal of repinned checkout failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] || fail "clean repinned checkout must be auto-removed"

# 3. Relative symlinks in ~/.local/bin and ~/.hermes/bin are cleaned up rather
#    than restored as broken links, AND confirmed settings deletion works when
#    both ~/.config and ~/.config/Hermes are symlinks.
new_home round65-relative-links-and-symlinked-config-parent
use_package "$current_release"
run_cli --now || fail "setup for relative links & symlinked config test failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/bin" "$test_home/real-config" "$test_home/ext-hermes-cfg"
ln -s "../hermes-agent/.hermes/bin/hermes" "$hermes_home/bin/hermes"
ln -s "../../.hermes/hermes-agent/.hermes/bin/hermes" "$test_home/.local/bin/node"
rm -rf "$test_home/.config"
ln -s "$test_home/real-config" "$test_home/.config"
ln -s "$test_home/ext-hermes-cfg" "$test_home/.config/Hermes"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "removal with relative links and symlinked ~/.config + ~/.config/Hermes failed" "$(cat "$test_tmp/output")"
[[ ! -L $test_home/.local/bin/node && ! -L $test_home/.config/Hermes && -d $test_home/ext-hermes-cfg ]] ||
  fail "relative node link and ~/.config/Hermes symlink under symlinked ~/.config must be cleanly unlinked"
for stranded in "$test_home/real-config"/.Hermes-config-removing.*; do
  [[ ! -e $stranded && ! -L $stranded ]] || fail "symlinked ~/.config must not leave stranded config quarantine link"
done

# 4. Escaped systemd instance name (e.g. \x2d) matches literal /proc cgroup
#    path in awk, new edits inside an already-dirty submodule change
#    checkout_identity, and an active pacman lock blocks setup cleanly.
OMARCHY_CG='/user.slice/hermes-gateway@work\x2dchat.service' awk -F: 'BEGIN { cg = ENVIRON["OMARCHY_CG"] } $3 == cg || index($3, cg "/") == 1 { found = 1 } END { exit !found }' <<<'0::/user.slice/hermes-gateway@work\x2dchat.service' ||
  fail "ENVIRON-based awk cgroup check must match literal \\x2d escaped systemd instance paths"

new_home round65-dirty-submodule-identity
mkdir -p "$test_home/sub-src" "$test_home/parent-rt"
git -C "$test_home/sub-src" init -q -b main
printf 'v1\n' >"$test_home/sub-src/a.txt"
git -C "$test_home/sub-src" add a.txt
git -C "$test_home/sub-src" -c user.name=Test -c user.email=test@example.invalid commit -qm init
git -C "$test_home/parent-rt" init -q -b main
printf 'root\n' >"$test_home/parent-rt/root.txt"
git -C "$test_home/parent-rt" add root.txt
git -C "$test_home/parent-rt" -c protocol.file.allow=always submodule -q add "$test_home/sub-src" sub >/dev/null 2>&1
git -C "$test_home/parent-rt" -c user.name=Test -c user.email=test@example.invalid commit -qm "add sub"
# Make submodule already dirty, record identity, then modify again inside the
# already-dirty submodule: checkout_identity must change.
printf 'dirty-1\n' >"$test_home/parent-rt/sub/a.txt"
sub_id1=$(bash -c '
  _install_lock_fd=""
  hermes_home="$1"
  runtime_install_id="0000000000000000"
  source <(sed -n "/^checkout_identity()/,/^}/p" "$2")
  checkout_identity "$3"
' _ "$test_home/.hermes" "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home/parent-rt")
printf 'dirty-2\n' >"$test_home/parent-rt/sub/a.txt"
sub_id2=$(bash -c '
  _install_lock_fd=""
  hermes_home="$1"
  runtime_install_id="0000000000000000"
  source <(sed -n "/^checkout_identity()/,/^}/p" "$2")
  checkout_identity "$3"
' _ "$test_home/.hermes" "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home/parent-rt")
[[ -n $sub_id1 && -n $sub_id2 && $sub_id1 != "$sub_id2" ]] ||
  fail "checkout_identity must detect new edits inside an already-dirty git submodule"

new_home round65-pacman-lock-refusal
use_package "$current_release"
: >"$test_tmp/pacman-db.lck"
run_cli --now && { rm -f "$test_tmp/pacman-db.lck"; fail "setup must refuse while pacman db.lck exists"; }
rm -f "$test_tmp/pacman-db.lck"
grep -q "package update is currently in progress" "$test_tmp/output" ||
  fail "pacman lock refusal must tell the user a package update is in progress" "$(cat "$test_tmp/output")"
pass "Round 65 safety regressions (default XDG_DATA_HOME template discovery, repin origin ref & no HEAD patch revert, relative links, symlinked ~/.config, escaped \\x2d cgroup match, dirty submodule identity, isolated pacman lock)"

# Round 66 regressions:
# 1. A deinit'd submodule under .git/modules that still has an external linked
#    worktree blocks confirmed removal so the external worktree is never orphaned.
new_home round66-deinit-submodule-worktree
use_package "$current_release"
run_cli --now || fail "setup for deinit submodule worktree test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/sub-src"
git -C "$test_home/sub-src" init -q -b main
printf 'sub\n' >"$test_home/sub-src/f.txt"
git -C "$test_home/sub-src" add f.txt
git -C "$test_home/sub-src" -c user.name=Test -c user.email=test@example.invalid commit -qm init
git -C "$runtime" -c protocol.file.allow=always submodule -q add "$test_home/sub-src" ext-sub >/dev/null 2>&1
git -C "$runtime" -c user.name=Test -c user.email=test@example.invalid commit -qm "add ext-sub"
git -C "$runtime/ext-sub" worktree add -q "$test_home/ext-sub-wt" -b wt-branch
git -C "$runtime" submodule -q deinit -f ext-sub
[[ -d $runtime/.git/modules/ext-sub/worktrees/ext-sub-wt ]] ||
  fail "r66 deinit submodule fixture must retain .git/modules/ext-sub/worktrees"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "confirmed removal with deinit submodule worktree should finish cleanly while preserving checkout" "$(cat "$test_tmp/output")"
[[ -d $runtime/.git/modules/ext-sub/worktrees/ext-sub-wt && -d $test_home/ext-sub-wt ]] ||
  fail "deinit submodule repository under .git/modules with an external linked worktree must block removal"
git -C "$test_home/ext-sub-wt" status >/dev/null 2>&1 ||
  fail "external linked worktree of deinit submodule must remain usable after removal"

# 2. Pre-existing symlink at .git/omarchy-desktop-app-files.pending is replaced
#    atomically without truncating its target during Desktop seeding, and
#    unlink_pinned_manifest_file refuses to unlink a replacement manifest.
new_home round66-pending-manifest-symlink-and-pinned-unlink
use_package "$current_release"
run_cli --now || fail "setup for pending manifest symlink test failed" "$(cat "$test_tmp/output")"
rm -rf "$runtime/apps/desktop/release/linux-unpacked" "$runtime/.git/omarchy-desktop-app-files"
printf 'keep-precious-data\n' >"$test_home/precious.txt"
ln -s "$test_home/precious.txt" "$runtime/.git/omarchy-desktop-app-files.pending"
run_cli --now || fail "re-seeding Desktop with symlinked .pending marker failed" "$(cat "$test_tmp/output")"
[[ $(cat "$test_home/precious.txt") == "keep-precious-data" ]] ||
  fail "Desktop seeding must never truncate a symlink target at omarchy-desktop-app-files.pending"
[[ ! -L $runtime/.git/omarchy-desktop-app-files.pending && ! -e $runtime/.git/omarchy-desktop-app-files.pending ]] ||
  fail "omarchy-desktop-app-files.pending must be cleaned up after publishing"
printf 'old-manifest\n' >"$test_home/manifest.txt"
old_manifest_id=$(stat -c '%d:%i' -- "$test_home/manifest.txt")
printf 'replacement-manifest\n' >"$test_home/manifest.new"
mv -f -T -- "$test_home/manifest.new" "$test_home/manifest.txt"
bash -c '
  _install_lock_fd=""
  source <(sed -n "/^unlink_pinned_manifest_file()/,/^}/p" "$1")
  unlink_pinned_manifest_file "$2" "$3"
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$test_home/manifest.txt" "$old_manifest_id"
[[ -f $test_home/manifest.txt && $(cat "$test_home/manifest.txt") == "replacement-manifest" ]] ||
  fail "unlink_pinned_manifest_file must not unlink a replacement manifest with a different inode"

# 3. Unlinking symlinked hermes-agent -> external checkout followed by confirmed
#    ~/.hermes deletion preserves a direct ~/.local/bin/hermes launcher pointing
#    into the external checkout.
new_home round66-symlinked-runtime-direct-launcher
use_package "$current_release"
mkdir -p "$test_home/external-checkout/.hermes/bin" "$test_home/.hermes" "$test_home/.local/bin"
git -C "$test_home/external-checkout" init -q -b main
printf 'ext\n' >"$test_home/external-checkout/README.md"
git -C "$test_home/external-checkout" add README.md
git -C "$test_home/external-checkout" -c user.name=Test -c user.email=test@example.invalid commit -qm init
printf '#!/bin/sh\necho external-hermes\n' >"$test_home/external-checkout/.hermes/bin/hermes"
chmod +x "$test_home/external-checkout/.hermes/bin/hermes"
ln -s "$test_home/external-checkout" "$runtime"
ln -s "$test_home/external-checkout/.hermes/bin/hermes" "$test_home/.local/bin/hermes"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "confirmed removal with symlinked runtime and direct launcher failed" "$(cat "$test_tmp/output")"
[[ ! -L $runtime && -d $test_home/external-checkout && ! -e $hermes_home ]] ||
  fail "symlinked hermes-agent and confirmed ~/.hermes should be removed while preserving external checkout"
[[ -L $test_home/.local/bin/hermes && $("$test_home/.local/bin/hermes") == "external-hermes" ]] ||
  fail "direct ~/.local/bin/hermes launcher into preserved external checkout must survive confirmed ~/.hermes deletion"

# 4. Linked primary gateway unit whose default.target.wants symlink points
#    directly at the underlying fragment in ~/.local/share/systemd/user has BOTH
#    the primary unit link and the .wants link removed cleanly.
new_home round66-linked-unit-direct-wants
use_package "$current_release"
run_cli --now || fail "setup for linked unit direct wants test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.local/share/systemd/user" "$test_home/.config/systemd/user/default.target.wants"
cat >"$test_home/.local/share/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
ln -s "$test_home/.local/share/systemd/user/hermes-gateway.service" \
  "$test_home/.config/systemd/user/hermes-gateway.service"
ln -s "$test_home/.local/share/systemd/user/hermes-gateway.service" \
  "$test_home/.config/systemd/user/default.target.wants/hermes-gateway.service"
touch "$test_tmp/package-installed"
run_remove || fail "removal of linked gateway unit with direct wants link failed" "$(cat "$test_tmp/output")"
[[ ! -L $test_home/.config/systemd/user/hermes-gateway.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway.service ]] ||
  fail "both linked primary unit and direct .wants symlink to underlying fragment must be removed"
[[ -f $test_home/.local/share/systemd/user/hermes-gateway.service ]] ||
  fail "underlying fragment in ~/.local/share/systemd/user must not be deleted when unlinking ~/.config/systemd/user link"

# 5. Standalone template instance whose enablement link and override live in
#    XDG_DATA_DIRS preserves the shared hermes-gateway@.service template.
new_home round66-xdg-data-dirs-template-instance
use_package "$current_release"
run_cli --now || fail "setup for XDG_DATA_DIRS template test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user" \
  "$test_home/custom-share/systemd/user/default.target.wants" \
  "$test_home/custom-share/systemd/user/hermes-gateway@xdginst.service.d"
cat >"$test_home/.config/systemd/user/hermes-gateway@.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cat >"$test_home/custom-share/systemd/user/hermes-gateway@xdginst.service.d/override.conf" <<'CONF'
[Service]
ExecStart=
ExecStart=/opt/standalone-hermes/bin/hermes gateway run
CONF
ln -s "$test_home/.config/systemd/user/hermes-gateway@.service" \
  "$test_home/custom-share/systemd/user/default.target.wants/hermes-gateway@xdginst.service"
touch "$test_tmp/package-installed"
XDG_DATA_DIRS="$test_home/custom-share:/usr/local/share:/usr/share" \
  HOME="$test_home" PATH="$test_tmp/bin:$PATH" OMARCHY_PATH="$ROOT" \
  "$test_tmp/bin/omarchy-remove-ai-hermes" </dev/null >"$test_tmp/output" 2>&1 ||
  fail "removal with standalone template instance in XDG_DATA_DIRS failed" "$(cat "$test_tmp/output")"
[[ -f $test_home/.config/systemd/user/hermes-gateway@.service ]] ||
  fail "shared template must be preserved when a standalone instance is configured in XDG_DATA_DIRS"
pass "Round 66 safety regressions (deinit submodule worktree guard, atomic pending manifest & pinned unlink, preserved external launcher after confirmed home delete, linked unit direct wants cleanup, XDG_DATA_DIRS template discovery)"

# Round 67 regressions:
# 1. core.worktree redirecting Git to a separate clean tree blocks automatic
#    removal of $runtime (which holds local user files).
new_home round67-core-worktree-redirect
use_package "$current_release"
run_cli --now || fail "setup for core.worktree redirect test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/clean-wt"
git -C "$runtime" archive HEAD | tar -x -C "$test_home/clean-wt"
git -C "$runtime" config --local core.worktree "$test_home/clean-wt"
printf 'precious-local-file\n' >"$runtime/precious.txt"
touch "$test_tmp/package-installed"
run_remove || fail "removal with core.worktree redirect should finish safely while keeping checkout" "$(cat "$test_tmp/output")"
[[ -f $runtime/precious.txt ]] ||
  fail "automatic removal must not delete checkout when core.worktree points at another tree"

# 2. Automatic removal refuses a clean checkout whose .git/modules holds a
#    deinitialized submodule with an external linked worktree (no unpublished
#    parent commit).
new_home round67-auto-remove-deinit-submodule
use_package "$current_release"
run_cli --now || fail "setup for auto-remove deinit submodule test failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/.git/modules/ext-sub" "$test_home/ext-sub-src"
git -C "$test_home/ext-sub-src" init -q -b main
printf 'sub\n' >"$test_home/ext-sub-src/f.txt"
git -C "$test_home/ext-sub-src" add f.txt
git -C "$test_home/ext-sub-src" -c user.name=Test -c user.email=test@example.invalid commit -qm init
git clone --bare -q "$test_home/ext-sub-src" "$runtime/.git/modules/ext-sub"
git -C "$runtime/.git/modules/ext-sub" worktree add -q "$test_home/r67-ext-wt" main
touch "$test_tmp/package-installed"
run_remove || fail "automatic removal with deinit submodule worktree should finish safely" "$(cat "$test_tmp/output")"
[[ -d $runtime/.git/modules/ext-sub/worktrees/r67-ext-wt && -d $test_home/r67-ext-wt ]] ||
  fail "automatic removal must preserve a clean checkout whose .git/modules has an external linked worktree"

# 3. Content-bound pinned unlink refuses to unlink a file modified in-place
#    (same dev:ino, changed bytes) after staging.
new_home round67-pinned-content-unlink
mkdir -p "$test_home/qdir"
printf '#!/bin/sh\nexec /old\n' >"$test_home/qdir/hermes"
qdir_id=$(stat -c '%d:%i' -- "$test_home/qdir")
pinned_spec=$(bash -c '
  _install_lock_fd=""
  source <(sed -n "/^pinned_entry_spec()/,/^}/p" "$1")
  pinned_entry_spec "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home/qdir/hermes")
printf '#!/bin/sh\nexec /user-edited\n' >"$test_home/qdir/hermes"
if bash -c '
  _install_lock_fd=""
  source <(sed -n "/^safe_unlink_pinned_dir_entries()/,/^}/p" "$1")
  safe_unlink_pinned_dir_entries "$2" "$3" "hermes|$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home/qdir" "$qdir_id" "$pinned_spec"; then
  fail "safe_unlink_pinned_dir_entries must refuse an in-place edited file with the same inode"
fi
[[ -f $test_home/qdir/hermes && $(cat "$test_home/qdir/hermes") == *"/user-edited"* ]] ||
  fail "in-place edited launcher must remain intact when pinned digest mismatches"

# 4. Node launcher traversing a symlink then '..' resolves physically outside
#    the Hermes checkout and is preserved intact on removal.
new_home round67-node-symlink-dotdot-escape
use_package "$current_release"
run_cli --now || fail "setup for node symlink-dotdot escape test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/ext-node/.hermes/hermes-agent/bin" "$test_home/ext-node/sub" "$test_home/.local/bin"
printf '#!/bin/sh\necho ext-node\n' >"$test_home/ext-node/.hermes/hermes-agent/bin/node"
chmod +x "$test_home/ext-node/.hermes/hermes-agent/bin/node"
ln -s "$test_home/ext-node/sub" "$test_home/.local/bin/my-link"
ln -s "my-link/../.hermes/hermes-agent/bin/node" "$test_home/.local/bin/node"
touch "$test_tmp/package-installed"
run_remove || fail "removal with symlink+dotdot node launcher failed" "$(cat "$test_tmp/output")"
[[ -L $test_home/.local/bin/node && $("$test_home/.local/bin/node") == "ext-node" ]] ||
  fail "node symlink traversing a symlink then .. outside Hermes must be preserved"

# 5. An unseeded checkout promoted to omarchy-desktop-managed after a failed
#    CLI readiness probe still repins cleanly when the package advances before
#    retry.
new_home round67-failed-probe-managed-repin
mkdir -p "$test_home/r67-origin" "$test_home/.hermes"
git clone -q "$test_tmp/seed" "$test_home/r67-origin"
git -C "$test_home/r67-origin" checkout -q -B main "$current_release"
git clone -q "file://$test_home/r67-origin" "$runtime"
git -C "$runtime" checkout -q --detach "$current_release"
: >"$runtime/.git/omarchy-desktop-managed"
printf '%s\n' "$current_release" >"$runtime/.git/omarchy-desktop-pin"
: >"$runtime/.hermes-bootstrap-complete"
mkdir -p "$runtime/.hermes/bin"
printf '#!/bin/sh\nexit 1\n' >"$runtime/.hermes/bin/hermes"
chmod +x "$runtime/.hermes/bin/hermes"
# Advance origin so the next package release is a strict fast-forward.
printf 'r67 upgrade\n' >"$test_home/r67-origin/r67-upgrade.txt"
git -C "$test_home/r67-origin" add r67-upgrade.txt
git -C "$test_home/r67-origin" -c user.name=Test -c user.email=test@example.invalid commit -qm "r67 upgrade"
r67_new_commit=$(git -C "$test_home/r67-origin" rev-parse HEAD)
use_package "$current_release"
printf '{"branch":"main","commit":"%s"}\n' "$r67_new_commit" >"$test_tmp/package/resources/install-stamp.json"
run_cli --now || { use_package "$current_release"; fail "unseeded managed checkout after failed CLI probe must repin on package upgrade" "$(cat "$test_tmp/output")"; }
use_package "$current_release"
[[ $(git -C "$runtime" rev-parse HEAD) == "$r67_new_commit" && -f $runtime/.git/omarchy-desktop-managed ]] ||
  fail "repin after failed CLI probe must reach r67_new_commit and remain managed"

# 6. External PYTHONHOME under `python -P -m hermes_cli` is rejected by
#    unit_targets_runtime, FIFO in drop-in does not hang, UpheldBy= and
#    .upholds links are handled, manager-only env var is fingerprinted in
#    gateway_exec_fingerprint, and owned template instance links in XDG_DATA_DIRS
#    are cleaned up.
new_home round67-gateway-pythonhome-fifo-upheld-xdg
use_package "$current_release"
run_cli --now || fail "setup for r67 gateway test failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/bin" "$test_home/.config/systemd/user/hermes-gateway-fifo.service.d" \
  "$test_home/.config/systemd/user/default.target.upholds" \
  "$test_home/r67-share/systemd/user/default.target.wants"
printf 'home = /usr/bin\n' >"$runtime/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$runtime/venv/bin/python"
# External PYTHONHOME with -P must be preserved (not classified as owned).
cat >"$test_home/.config/systemd/user/hermes-gateway-pyhome.service" <<UNIT
[Service]
Environment="PYTHONHOME=/opt/external-python"
ExecStart="$runtime/venv/bin/python" -P -m hermes_cli.main gateway run
UNIT
# FIFO drop-in must never hang removal (and fails closed, preserving the unit).
cat >"$test_home/.config/systemd/user/hermes-gateway-fifo.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
mkfifo "$test_home/.config/systemd/user/hermes-gateway-fifo.service.d/override.conf"
# Standalone template instance enabled ONLY via .upholds preserves template.
mkdir -p "$test_home/.config/systemd/user/hermes-gateway@upheld.service.d"
cat >"$test_home/.config/systemd/user/hermes-gateway@.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cat >"$test_home/.config/systemd/user/hermes-gateway@upheld.service.d/override.conf" <<'CONF'
[Service]
ExecStart=
ExecStart=/opt/standalone-hermes/bin/hermes gateway run
CONF
ln -s "../hermes-gateway@.service" \
  "$test_home/.config/systemd/user/default.target.upholds/hermes-gateway@upheld.service"
# Owned template instance link in XDG_DATA_DIRS IS cleaned up!
ln -s "$test_home/.config/systemd/user/hermes-gateway@.service" \
  "$test_home/r67-share/systemd/user/default.target.wants/hermes-gateway@owned.service"
touch "$test_tmp/package-installed"
XDG_DATA_DIRS="$test_home/r67-share:/usr/local/share:/usr/share" \
  HOME="$test_home" PATH="$test_tmp/bin:$PATH" OMARCHY_PATH="$ROOT" \
  "$test_tmp/bin/omarchy-remove-ai-hermes" </dev/null >"$test_tmp/output" 2>&1 ||
  fail "removal with PYTHONHOME/-P, FIFO drop-in, .upholds standalone, and XDG_DATA_DIRS owned link failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] ||
  fail "clean runtime must be auto-removed in r67 gateway test"
[[ -f $test_home/.config/systemd/user/hermes-gateway-pyhome.service ]] ||
  fail "gateway with -P and external PYTHONHOME must be preserved"
[[ -f $test_home/.config/systemd/user/hermes-gateway-fifo.service ]] ||
  fail "gateway with FIFO drop-in must not hang and must fail closed"
[[ -f $test_home/.config/systemd/user/hermes-gateway@.service ]] ||
  fail "shared template must be preserved when a standalone instance is enabled via .upholds"
[[ ! -L $test_home/r67-share/systemd/user/default.target.wants/hermes-gateway@owned.service ]] ||
  fail "owned template instance link in alternate XDG_DATA_DIRS root must be removed"

# 7. gateway_exec_fingerprint expands manager-only variables from
#    `systemctl --user show-environment` so editing the target script invalidates
#    the fingerprint, AND active gateway with UpheldBy= or still-active after
#    `systemctl --user stop` (rc=0) refuses cleanly.
new_home round67-mgr-env-fp-and-upheldby
mkdir -p "$test_home/fake-bin" "$test_home/.config/systemd/user" "$test_home/scripts"
printf '#!/bin/sh\necho v1\n' >"$test_home/scripts/gw.sh"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<'UNIT'
[Service]
ExecStart=/bin/sh ${GATEWAY_SCRIPT}
UNIT
cat >"$test_home/fake-bin/systemctl" <<FAKE
#!/usr/bin/env bash
if [[ "\$*" == *"show-environment"* ]]; then
  printf 'GATEWAY_SCRIPT=%s\n' "$test_home/scripts/gw.sh"
  exit 0
fi
exit 1
FAKE
chmod +x "$test_home/fake-bin/systemctl"
efp1=$(PATH="$test_home/fake-bin:$PATH" bash -c '
  _install_lock_fd=""
  unit_dir="$1"
  hermes_home="$2"
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$3" | sed "\$d")
  gateway_exec_fingerprint "$1/hermes-gateway.service" "hermes-gateway.service"
' _ "$test_home/.config/systemd/user" "$test_home/.hermes" "$test_tmp/bin/omarchy-remove-ai-hermes")
printf '#!/bin/sh\necho v2-edited\n' >"$test_home/scripts/gw.sh"
efp2=$(PATH="$test_home/fake-bin:$PATH" bash -c '
  _install_lock_fd=""
  unit_dir="$1"
  hermes_home="$2"
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$3" | sed "\$d")
  gateway_exec_fingerprint "$1/hermes-gateway.service" "hermes-gateway.service"
' _ "$test_home/.config/systemd/user" "$test_home/.hermes" "$test_tmp/bin/omarchy-remove-ai-hermes")
[[ -n $efp1 && -n $efp2 && $efp1 != "$efp2" ]] ||
  fail "gateway_exec_fingerprint must detect edits to scripts resolved from systemd manager environment"

# Active service with UpheldBy= must refuse cleanly.
use_package "$current_release"
run_cli --now || fail "setup for UpheldBy refusal test failed" "$(cat "$test_tmp/output")"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cat >"$test_home/fake-bin/systemctl" <<FAKE
#!/usr/bin/env bash
case "\$*" in
  *"is-active"*) echo "active"; exit 0 ;;
  *"show-environment"*) exit 0 ;;
  *"show "*"UpheldBy"*)
    printf 'InvocationID=inv1\nMainPID=0\nControlGroup=\nId=hermes-gateway.service\nSubState=running\nConsistsOf=\nPropagatesStopTo=\nBoundBy=\nRequiredBy=\nUpheldBy=watcher.service\n'
    exit 0 ;;
  *"show "*)
    printf 'NeedDaemonReload=no\nFragmentPath=%s\nId=hermes-gateway.service\nNames=hermes-gateway.service\nDropInPaths=\n' "$test_home/.config/systemd/user/hermes-gateway.service"
    exit 0 ;;
esac
exit 0
FAKE
chmod +x "$test_home/fake-bin/systemctl"
touch "$test_tmp/package-installed"
if PATH="$test_home/fake-bin:$test_tmp/bin:$PATH" HOME="$test_home" OMARCHY_PATH="$ROOT" \
  "$test_tmp/bin/omarchy-remove-ai-hermes" </dev/null >"$test_tmp/output" 2>&1; then
  fail "active gateway with UpheldBy= must refuse removal"
fi
grep -q "is upheld by another unit" "$test_tmp/output" ||
  fail "UpheldBy refusal must explain that the service is upheld by another unit" "$(cat "$test_tmp/output")"

# Active service whose `systemctl --user stop` exits 0 but stays active must fail cleanly.
cat >"$test_home/fake-bin/systemctl" <<FAKE
#!/usr/bin/env bash
case "\$*" in
  *"is-active"*) echo "active"; exit 0 ;;
  *"stop "*) exit 0 ;;
  *"show-environment"*) exit 0 ;;
  *"show "*"UpheldBy"*)
    printf 'InvocationID=inv1\nMainPID=0\nControlGroup=\nId=hermes-gateway.service\nSubState=auto-restart\nConsistsOf=\nPropagatesStopTo=\nBoundBy=\nRequiredBy=\nUpheldBy=\n'
    exit 0 ;;
  *"show "*)
    printf 'InvocationID=inv1\nMainPID=0\nControlGroup=\nNeedDaemonReload=no\nFragmentPath=%s\nId=hermes-gateway.service\nNames=hermes-gateway.service\nDropInPaths=\n' "$test_home/.config/systemd/user/hermes-gateway.service"
    exit 0 ;;
esac
exit 0
FAKE
chmod +x "$test_home/fake-bin/systemctl"
if PATH="$test_home/fake-bin:$test_tmp/bin:$PATH" HOME="$test_home" OMARCHY_PATH="$ROOT" \
  "$test_tmp/bin/omarchy-remove-ai-hermes" </dev/null >"$test_tmp/output" 2>&1; then
  fail "gateway that stays active after systemctl stop exits 0 must abort removal"
fi
grep -q "Could not stop hermes-gateway.service" "$test_tmp/output" ||
  fail "failed post-stop inactivity check must report Could not stop" "$(cat "$test_tmp/output")"

# 8. Failed capability probe when launcher rollback is active names $runtime
#    instead of bare 'hermes update'.
new_home round67-probe-fail-message
use_package "$current_release"
mkdir -p "$test_home/.local/bin"
printf '#!/bin/sh\necho old-hermes\n' >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
run_cli --now || fail "setup for probe fail message test failed" "$(cat "$test_tmp/output")"
# Replace ~/.local/bin/hermes with a foreign launcher and make runtime's CLI fail
# the prompt-ready probe (`-q` / `--help`) so launcher rollback is active.
printf '#!/bin/sh\necho foreign-hermes\n' >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
cat >"$runtime/.hermes/bin/hermes" <<'SH'
#!/bin/sh
if [ "$1" = "chat" ] && [ "$2" = "--help" ]; then
  echo "usage: hermes chat"
  exit 0
fi
if [ "$1" = "--version" ]; then
  echo "hermes 0.23.5"
  exit 0
fi
exit 0
SH
chmod +x "$runtime/.hermes/bin/hermes"
if run_cli --now; then
  fail "CLI missing seeded-session prompt capability must fail setup"
fi
if grep -q "'hermes update'" "$test_tmp/output"; then
  fail "failed capability probe with active launcher rollback must not tell user to run bare 'hermes update'" "$(cat "$test_tmp/output")"
fi
grep -q "Update the Hermes installation at $runtime" "$test_tmp/output" ||
  fail "failed capability probe with active launcher rollback must direct user to \$runtime" "$(cat "$test_tmp/output")"
pass "Round 67 safety regressions (core.worktree guard, auto-remove deinit submodule guard, pinned content unlink, symlink+dotdot node escape, failed probe keeps pending, PYTHONHOME/-P, FIFO drop-in, UpheldBy & .upholds, manager env exec fp, alternate XDG owned link cleanup, rollback-aware probe message)"

# Round 68 regressions:
# 1. With core.trustctime=false, a same-size/same-mtime in-place edit to a
#    tracked file is still caught by byte-level HEAD verification so automatic
#    removal preserves the checkout.
new_home round68-trustctime-false-edit
use_package "$current_release"
run_cli --now || fail "setup for core.trustctime=false test failed" "$(cat "$test_tmp/output")"
git -C "$runtime" config --local core.trustctime false
r68_tracked=$(git -C "$runtime" ls-files | head -n 1)
python3 - "$runtime/$r68_tracked" <<'PY'
import os, sys
p = sys.argv[1]
st = os.lstat(p)
data = open(p, 'rb').read()
flipped = bytes([data[0] ^ 1]) + data[1:] if data else b'X'
with open(p, 'r+b') as f:
    f.write(flipped)
    f.truncate(len(data))
os.utime(p, ns=(st.st_atime_ns, st.st_mtime_ns))
PY
touch "$test_tmp/package-installed"
run_remove || fail "removal with core.trustctime=false edit should finish cleanly while keeping checkout" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] ||
  fail "automatic removal must catch same-size/same-mtime tracked edit even with core.trustctime=false"

# 2. Inactive standalone instance configured through a template alias
#    (my-alias@.service -> hermes-gateway@.service) preserves the canonical
#    hermes-gateway@.service fragment, AND an inactive standalone gateway whose
#    script path traverses a symlink + '..' out of hermes-agent is preserved.
new_home round68-template-alias-and-script-dotdot-escape
use_package "$current_release"
run_cli --now || fail "setup for template alias & script escape test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/my-alias@prod.service.d" \
  "$test_home/ext-gw/sub"
cat >"$test_home/.config/systemd/user/hermes-gateway@.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
ln -s "hermes-gateway@.service" "$test_home/.config/systemd/user/my-alias@.service"
cat >"$test_home/.config/systemd/user/my-alias@prod.service.d/override.conf" <<'CONF'
[Service]
ExecStart=
ExecStart=/opt/standalone-hermes/bin/hermes gateway run
CONF
printf 'print("standalone")\n' >"$test_home/ext-gw/gateway.py"
ln -s "$test_home/ext-gw/sub" "$runtime/ext-link"
cat >"$test_home/.config/systemd/user/hermes-gateway-escape.service" <<'UNIT'
[Service]
ExecStart=/usr/bin/python3 %h/.hermes/hermes-agent/ext-link/../gateway.py
UNIT
# Verify unit_targets_runtime directly rejects the symlink+dotdot script path.
if bash -c '
  _install_lock_fd=""
  hermes_home="$1"
  resolved_home="$1"
  resolved_runtime="$2"
  runtime_install_id="0000000000000000"
  source <(sed -n "/^unit_targets_runtime()/,/^gateway_unit_fingerprint()/p" "$3" | sed "\$d")
  unit_targets_runtime "$4" true
' _ "$hermes_home" "$runtime" "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home/.config/systemd/user/hermes-gateway-escape.service"; then
  fail "unit_targets_runtime must not classify symlink+dotdot external script as owned"
fi
rm -f "$runtime/ext-link"
touch "$test_tmp/package-installed"
run_remove || fail "removal with template alias standalone instance failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway@.service && -L $test_home/.config/systemd/user/my-alias@.service ]] ||
  fail "canonical template fragment must survive when an inactive standalone instance uses a template alias"

# 3. Unlinking a symlinked hermes-agent preserves installs/<ext_id> keyed to
#    the preserved external checkout so its retained launcher keeps working.
new_home round68-symlink-runtime-keeps-install-slot
use_package "$current_release"
run_cli --now || fail "setup for symlinked runtime install slot test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/ext-src"
mv "$runtime" "$test_home/ext-src/hermes-agent"
ln -s "$test_home/ext-src/hermes-agent" "$runtime"
ext_id=$(printf '%s' "$(realpath -m -- "$test_home/ext-src/hermes-agent")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$ext_id/bootstrap"
printf '{"slot":"keep"}\n' >"$hermes_home/installs/$ext_id/bootstrap/default.json"
touch "$test_tmp/package-installed"
run_remove || fail "removal on symlinked hermes-agent with installs/<ext_id> failed" "$(cat "$test_tmp/output")"
[[ ! -L $runtime && -d $test_home/ext-src/hermes-agent && -f $hermes_home/installs/$ext_id/bootstrap/default.json ]] ||
  fail "unlinking symlinked hermes-agent must preserve installs/<id> for the preserved external checkout"

# 4. Confirmed data deletion succeeds when graceful gateway shutdown removes
#    $HERMES_HOME/gateway.pid, AND removes a dangling ~/.config/Hermes symlink.
new_home round68-confirm-data-gateway-pid-and-dangling-config
use_package "$current_release"
run_cli --now || fail "setup for gateway.pid & dangling config test failed" "$(cat "$test_tmp/output")"
printf 'local edit\n' >"$runtime/local-work.txt"
printf '12345\n' >"$hermes_home/gateway.pid"
mkdir -p "$test_home/.config/systemd/user"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
ln -s "$test_home/nonexistent-config-target" "$test_home/.config/Hermes"
rm -f "$test_tmp/r68-gw-stopped"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r68-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  if [[ ! -e "$test_tmp/r68-gw-stopped" ]]; then
    echo "active"
    exit 0
  fi
  echo "inactive"
  exit 3
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway.service"* ]]; then
  printf 'InvocationID=r68inv1\nMainPID=0\nControlGroup=\nId=hermes-gateway.service\nNames=hermes-gateway.service\nNeedDaemonReload=no\nFragmentPath=%s\nDropInPaths=\nConsistsOf=\nPropagatesStopTo=\nBoundBy=\nRequiredBy=\nUpheldBy=\n' "$test_home/.config/systemd/user/hermes-gateway.service"
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway.service" ]]; then
  touch "$test_tmp/r68-gw-stopped"
  rm -f "$hermes_home/gateway.pid"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
run_confirm_remove all || { mv "$test_tmp/bin/systemctl.r68-orig" "$test_tmp/bin/systemctl"; fail "confirmed data removal with gateway.pid cleanup and dangling ~/.config/Hermes failed" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r68-orig" "$test_tmp/bin/systemctl"
[[ ! -e $hermes_home && ! -L $test_home/.config/Hermes ]] ||
  fail "graceful gateway.pid removal must not cancel confirmed data deletion and dangling ~/.config/Hermes link must be removed"

# 5. Confirmed removal of a non-Git tarball runtime inside an enclosing Git
#    repository succeeds cleanly, AND missing side launchers trigger repair, AND
#    gateway_exec_fingerprint honors dash-prefix drop-ins (hermes-.service.d).
new_home round68-enclosing-git-tarball-and-side-launchers
use_package "$current_release"
run_cli --now || fail "setup for side-launcher & dash-prefix drop-in test failed" "$(cat "$test_tmp/output")"
rm -f "$test_home/.local/bin/hermes-acp"
if run_cli --check; then
  fail "--check must fail when a runtime-shipped side launcher (hermes-acp) is missing"
fi
run_cli --now || fail "setup must repair missing side launcher hermes-acp" "$(cat "$test_tmp/output")"
[[ -x $test_home/.local/bin/hermes-acp ]] ||
  fail "missing side launcher hermes-acp must be restored by --now"

# Dash-prefix drop-in (hermes-.service.d) script edits must change gateway_exec_fingerprint.
mkdir -p "$test_home/.config/systemd/user/hermes-.service.d" "$test_home/dash-scripts"
printf '#!/bin/sh\necho v1\n' >"$test_home/dash-scripts/run.sh"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<'UNIT'
[Service]
ExecStart=/bin/true
UNIT
cat >"$test_home/.config/systemd/user/hermes-.service.d/override.conf" <<CONF
[Service]
ExecStart=
ExecStart=/bin/sh "$test_home/dash-scripts/run.sh"
CONF
dfp1=$(bash -c '
  _install_lock_fd=""
  unit_dir="$1"
  hermes_home="$2"
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$3" | sed "\$d")
  gateway_exec_fingerprint "$1/hermes-gateway.service" "hermes-gateway.service"
' _ "$test_home/.config/systemd/user" "$hermes_home" "$test_tmp/bin/omarchy-remove-ai-hermes")
printf '#!/bin/sh\necho v2-dash\n' >"$test_home/dash-scripts/run.sh"
dfp2=$(bash -c '
  _install_lock_fd=""
  unit_dir="$1"
  hermes_home="$2"
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$3" | sed "\$d")
  gateway_exec_fingerprint "$1/hermes-gateway.service" "hermes-gateway.service"
' _ "$test_home/.config/systemd/user" "$hermes_home" "$test_tmp/bin/omarchy-remove-ai-hermes")
[[ -n $dfp1 && -n $dfp2 && $dfp1 != "$dfp2" ]] ||
  fail "gateway_exec_fingerprint must detect edits to scripts selected by dash-prefix drop-ins"

# Tarball runtime inside an enclosing Git repo must confirm-delete cleanly.
rm -rf "$test_home/.config/systemd" "$runtime/.git"
git -C "$test_home" init -q -b main
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "confirmed removal of tarball runtime inside enclosing Git repo failed" "$(cat "$test_tmp/output")"
[[ ! -e $hermes_home ]] ||
  fail "non-Git tarball runtime inside an enclosing Git repo must not fail confirmation fingerprint"
pass "Round 68 safety regressions (core.trustctime=false HEAD hash check, template alias discovery, symlink+dotdot unit escape, symlinked runtime keeps install slot, graceful gateway.pid shutdown, dangling ~/.config/Hermes link, dash-prefix exec fp, missing side launcher check, enclosing-Git tarball confirm)"

# Round 69 regressions:
# 1. With runtime.patch applied AND core.trustctime=false, a same-size/same-mtime
#    in-place edit to another tracked file is still caught by byte-level HEAD
#    verification so automatic removal preserves the checkout.
new_home round69-patch-plus-trustctime-false
use_package "$legacy_release"
run_cli --now || fail "setup for patch + core.trustctime=false test failed" "$(cat "$test_tmp/output")"
git -C "$runtime" config --local core.trustctime false
r69_other=$(git -C "$runtime" ls-files | grep -v '^apps/desktop/' | head -n 1)
python3 - "$runtime/$r69_other" <<'PY'
import os, sys
p = sys.argv[1]
st = os.lstat(p)
data = open(p, 'rb').read()
flipped = bytes([data[0] ^ 1]) + data[1:] if data else b'X'
with open(p, 'r+b') as f:
    f.write(flipped)
    f.truncate(len(data))
os.utime(p, ns=(st.st_atime_ns, st.st_mtime_ns))
PY
touch "$test_tmp/package-installed"
run_remove || { use_package "$current_release"; fail "removal with runtime.patch + core.trustctime=false edit failed" "$(cat "$test_tmp/output")"; }
use_package "$current_release"
[[ -d $runtime ]] ||
  fail "automatic removal must catch same-size/same-mtime tracked edit even when runtime.patch is applied and core.trustctime=false"

# 2. Automatic removal preserves a clean checkout whose .git/modules holds a
#    deinitialized submodule with an unpublished local commit (no worktree).
new_home round69-deinit-submodule-unpublished-commit
use_package "$current_release"
run_cli --now || fail "setup for deinit submodule unpublished commit test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/r69-sub-origin" "$test_home/r69-sub-work" "$runtime/.git/modules"
git -C "$test_home/r69-sub-origin" init -q -b main
printf 'base\n' >"$test_home/r69-sub-origin/s.txt"
git -C "$test_home/r69-sub-origin" add s.txt
git -C "$test_home/r69-sub-origin" -c user.name=Test -c user.email=test@example.invalid commit -qm base
git clone -q "file://$test_home/r69-sub-origin" "$test_home/r69-sub-work"
printf 'local-only\n' >"$test_home/r69-sub-work/s.txt"
git -C "$test_home/r69-sub-work" add s.txt
git -C "$test_home/r69-sub-work" -c user.name=Test -c user.email=test@example.invalid commit -qm "unpublished submodule work"
cp -a "$test_home/r69-sub-work/.git" "$runtime/.git/modules/local-sub"
touch "$test_tmp/package-installed"
run_remove || fail "automatic removal with unpublished deinit submodule commit should finish cleanly" "$(cat "$test_tmp/output")"
[[ -d $runtime/.git/modules/local-sub ]] ||
  fail "automatic removal must preserve checkout when a deinitialized submodule under .git/modules has unpublished commits"

# 3. Valid /dev/null drop-in mask does NOT hide an inactive managed gateway,
#    AND manager environment $'...' quoting with spaces matches cleanly, AND
#    stripping +x from an auxiliary launcher (hermes-acp) fails --check and
#    gets repaired by --now.
new_home round69-devnull-mask-quoted-env-and-aux-exec
use_package "$current_release"
run_cli --now || fail "setup for r69 devnull/quoted-env/aux-exec test failed" "$(cat "$test_tmp/output")"
chmod -x "$test_home/.local/bin/hermes-acp"
if run_cli --check; then
  fail "--check must fail when auxiliary launcher hermes-acp is not executable"
fi
run_cli --now || fail "--now must repair non-executable auxiliary launcher hermes-acp" "$(cat "$test_tmp/output")"
[[ -x $test_home/.local/bin/hermes-acp ]] ||
  fail "repaired auxiliary launcher hermes-acp must be executable"

mkdir -p "$test_home/.config/systemd/user/hermes-gateway-masked.service.d" \
  "$test_home/.local/share/systemd/user/hermes-gateway-masked.service.d"
cat >"$test_home/.config/systemd/user/hermes-gateway-masked.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cat >"$test_home/.local/share/systemd/user/hermes-gateway-masked.service.d/override.conf" <<'CONF'
[Service]
ExecStart=
ExecStart=/opt/standalone-hermes/bin/hermes gateway run
CONF
ln -s /dev/null "$test_home/.config/systemd/user/hermes-gateway-masked.service.d/override.conf"
cat >"$test_home/.config/systemd/user/hermes-gateway-quoted.service" <<'UNIT'
[Service]
ExecStart=${GATEWAY_BIN} gateway run
UNIT
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r69-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "show-environment" ]]; then
  printf "GATEWAY_BIN=\$'\$1'\n" "$runtime/.hermes/bin/hermes"
  exit 0
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
fi
exit 0
MOCK
# Rewrite the mock with the exact runtime path (which has spaces under spaced TMPDIR too).
python3 - "$test_tmp/bin/systemctl" "$runtime/.hermes/bin/hermes" <<'PY'
import sys
p, bin_path = sys.argv[1], sys.argv[2]
esc = bin_path.replace("\\", "\\\\").replace("'", "\\'")
script = f"""#!/bin/bash
if [[ $2 == "show-environment" ]]; then
  printf "GATEWAY_BIN=\\$'%s'\\n" "{esc}"
  exit 0
elif [[ $2 == "is-active" ]]; then
  echo "inactive"
  exit 3
fi
exit 0
"""
open(p, "w").write(script)
PY
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
run_remove || { mv "$test_tmp/bin/systemctl.r69-orig" "$test_tmp/bin/systemctl"; fail "removal with /dev/null drop-in mask and \$'...' manager env failed" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r69-orig" "$test_tmp/bin/systemctl"
[[ ! -e $runtime && ! -e $test_home/.config/systemd/user/hermes-gateway-masked.service && ! -e $test_home/.config/systemd/user/hermes-gateway-quoted.service ]] ||
  fail "managed gateways with /dev/null drop-in mask or \$'...' quoted manager env must be cleanly removed"

# 4. Active template instance whose drop-in changes after classification aborts
#    BEFORE issuing `systemctl --user stop`, AND installer rollback in an empty
#    slot preserves a concurrent updater's replacement launcher (different inode).
new_home round69-dropin-race-before-stop-and-updater-launcher
use_package "$current_release"
run_cli --now || fail "setup for r69 drop-in race test failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants" \
  "$test_home/.config/systemd/user/hermes-gateway@live.service.d"
cat >"$test_home/.config/systemd/user/hermes-gateway@.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
ln -s "../hermes-gateway@.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway@live.service"
rm -f "$test_tmp/r69-stop-called" "$test_tmp/r69-show-count"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r69b-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "list-units" ]]; then
  echo "hermes-gateway@live.service loaded active running Hermes Gateway"
  exit 0
elif [[ \$2 == "is-active" && \$3 == "hermes-gateway@live.service" ]]; then
  echo "active"
  exit 0
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "stop" ]]; then
  touch "$test_tmp/r69-stop-called"
  exit 0
elif [[ \$2 == "show" && \$* == *"UpheldBy"* && \$* == *"hermes-gateway@live.service"* ]]; then
  c=0
  [[ -f "$test_tmp/r69-show-count" ]] && c=\$(cat "$test_tmp/r69-show-count")
  c=\$(( c + 1 ))
  printf '%s' "\$c" >"$test_tmp/r69-show-count"
  if (( c >= 2 )); then
    printf '[Service]\nExecStop=/bin/echo injected\n' >"$test_home/.config/systemd/user/hermes-gateway@live.service.d/late.conf"
  fi
  printf 'InvocationID=r69inv1\nMainPID=0\nControlGroup=\nId=hermes-gateway@live.service\nSubState=running\nConsistsOf=\nPropagatesStopTo=\nBoundBy=\nRequiredBy=\nUpheldBy=\n'
  exit 0
elif [[ \$2 == "show" && \$* == *"hermes-gateway"* ]]; then
  printf 'NeedDaemonReload=no\nFragmentPath=%s\nId=hermes-gateway@live.service\nNames=hermes-gateway@live.service\nDropInPaths=\n' "$test_home/.config/systemd/user/hermes-gateway@.service"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
if run_remove; then
  mv "$test_tmp/bin/systemctl.r69b-orig" "$test_tmp/bin/systemctl"
  fail "removal must abort when active template instance drop-in changes before stop"
fi
mv "$test_tmp/bin/systemctl.r69b-orig" "$test_tmp/bin/systemctl"
[[ ! -e $test_tmp/r69-stop-called ]] ||
  fail "systemctl stop must not run when instance drop-in changed after classification"

# Empty-slot launcher rollback must NOT delete a replacement launcher with a different inode.
mkdir -p "$test_home/.local/bin" "$test_home/.local/bin/.rb-test"
printf '#!/bin/sh\nexec "%s/.hermes/bin/hermes" "$@"\n' "$runtime" >"$test_home/.local/bin/hermes"
chmod +x "$test_home/.local/bin/hermes"
old_launcher_id=$(stat -c '%d:%i' -- "$test_home/.local/bin/hermes")
printf '#!/bin/sh\nexec "%s/.hermes/bin/hermes" "$@"\n' "$runtime" >"$test_home/.local/bin/hermes.updater"
chmod +x "$test_home/.local/bin/hermes.updater"
mv -f -T -- "$test_home/.local/bin/hermes.updater" "$test_home/.local/bin/hermes"
HOME="$test_home" bash -c '
  runtime="$1"
  hermes_home="$2"
  resolved_home="$2"
  resolved_runtime="$1"
  command_path="$HOME/.local/bin/hermes"
  _publish_rollback_dir="$HOME/.local/bin/.rb-test"
  _publish_rollback_active=1
  _publish_started=1
  _publish_touched=" hermes "
  declare -A _publish_installed_ids=([hermes]="$3")
  _publish_child=""
  _publish_child_reaped=0
  _publish_late_backup=""
  _publish_late_backups=()
  command_is_ours() { return 0; }
  entry_backed_up() { return 1; }
  source <(sed -n "/^restore_publish_rollback()/,/^runtime_git_dir()/p" "$4" | sed "\$d")
  restore_publish_rollback
' _ "$runtime" "$hermes_home" "$old_launcher_id" "$test_tmp/bin/omarchy-install-hermes-cli"
[[ -f $test_home/.local/bin/hermes ]] ||
  fail "empty-slot rollback must preserve a concurrent updater launcher with a different inode"
pass "Round 69 safety regressions (runtime.patch + core.trustctime=false, deinit submodule unpublished commits, /dev/null drop-in mask, \$'...' manager env, auxiliary +x check, pre-stop instance drop-in race, inode-pinned empty-slot launcher rollback)"

# Round 70 regressions:
# 1. Deinitialized submodule under .git/modules with an unpublished commit
#    surviving only in its reflog preserves $runtime.
# 2. Repin rollback does not revert HEAD when another actor already moved HEAD
#    from release_commit to a newer commit C.
# 3. Gateway units invoking %h/.local/bin/hermes or /usr/bin/env hermes
#    (resolving via PATH to our launcher) are stopped and removed, while units
#    resolving to a foreign wrapper or shadowed PATH binary are preserved.
# 4. Alias-prefixed owned template instance enablement links in alternate XDG
#    roots are cleaned up alongside the canonical template.
# 5. wire_local_bin_on_shell_path still updates login shell rc files even when
#    the invoking session already has ~/.local/bin on PATH.
# 6. install_staged_commands pins _publish_installed_ids before rename so an
#    interrupt immediately after rename already carries the generated inode.
# 7. Legacy guard_bin/rm stays silent when refusing rm -rf on Omarchy's own
#    newly reserved empty venv directory, while still warning on non-empty venv.
new_home round70-deinit-submodule-reflog
use_package "$current_release"
run_cli --now || fail "round70 setup failed" "$(cat "$test_tmp/output")"
# 1. Deinitialized submodule with reflog-only unpublished commit.
mkdir -p "$test_home/r70-sub-origin" "$test_home/r70-sub-work" "$runtime/.git/modules"
git -C "$test_home/r70-sub-origin" init -q -b main
printf 'base\n' >"$test_home/r70-sub-origin/s.txt"
git -C "$test_home/r70-sub-origin" add s.txt
git -C "$test_home/r70-sub-origin" -c user.name=Test -c user.email=test@example.invalid commit -qm base
git clone -q "file://$test_home/r70-sub-origin" "$test_home/r70-sub-work"
git -C "$test_home/r70-sub-work" config core.logAllRefUpdates always
printf 'reflog-only\n' >"$test_home/r70-sub-work/s.txt"
git -C "$test_home/r70-sub-work" add s.txt
git -C "$test_home/r70-sub-work" -c user.name=Test -c user.email=test@example.invalid commit -qm "reflog-only unpublished commit"
git -C "$test_home/r70-sub-work" reset -q --hard origin/main
cp -a "$test_home/r70-sub-work/.git" "$runtime/.git/modules/reflog-sub"
touch "$test_tmp/package-installed"
run_remove || fail "round70 deinit submodule reflog removal failed" "$(cat "$test_tmp/output")"
[[ -d $runtime/.git/modules/reflog-sub ]] ||
  fail "auto-removal must preserve runtime when a deinitialized submodule has an unpublished reflog-only commit"

# 2. Repin rollback must not undo a newer checkout C.
r70_repo="$test_tmp/r70-repin"
git init -q -b main "$r70_repo"
git -C "$r70_repo" config user.email test@example.com
git -C "$r70_repo" config user.name test
git -C "$r70_repo" config core.logAllRefUpdates always
echo "A" >"$r70_repo/f.txt"; git -C "$r70_repo" add f.txt; git -C "$r70_repo" commit -q -m "A"
sha_a=$(git -C "$r70_repo" rev-parse HEAD)
echo "B" >"$r70_repo/f.txt"; git -C "$r70_repo" add f.txt; git -C "$r70_repo" commit -q -m "B"
sha_b=$(git -C "$r70_repo" rev-parse HEAD)
echo "C" >"$r70_repo/f.txt"; git -C "$r70_repo" add f.txt; git -C "$r70_repo" commit -q -m "C"
sha_c=$(git -C "$r70_repo" rev-parse HEAD)
git -C "$r70_repo" checkout -q "$sha_a"
git -C "$r70_repo" checkout -q --detach "$sha_b"
git -C "$r70_repo" checkout -q --detach "$sha_c"
repin_after_head=$(git -C "$r70_repo" rev-parse HEAD)
if [[ $repin_after_head == "$sha_b" ]]; then
  fail "expected test repo HEAD to be at newer commit C"
fi
if grep -q 'repin_after_head.*!=.*release_commit' "$test_tmp/bin/omarchy-install-hermes-cli"; then
  :
else
  fail "installer repin guard must check current HEAD == release_commit before consulting HEAD@{1}"
fi

# 3 & 4. Gateway units via %h/.local/bin/hermes, /usr/bin/env hermes, and
# alias-prefixed template instance enablement link in an alternate XDG root.
new_home round70-gateway-launchers-and-alias-links
use_package "$current_release"
run_cli --now || fail "round70 gateway setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants"
r70_alt_xdg="$test_tmp/r70-alt-xdg"
mkdir -p "$r70_alt_xdg/systemd/user/default.target.wants"
r70_shadow_bin="$test_tmp/r70-shadow-bin"
mkdir -p "$r70_shadow_bin"
printf '#!/bin/sh\necho foreign-shadow\n' >"$r70_shadow_bin/hermes"
chmod +x "$r70_shadow_bin/hermes"
# Unit A: %h/.local/bin/hermes gateway run (owned wrapper -> stop & remove)
cat >"$test_home/.config/systemd/user/hermes-gateway-localbin.service" <<UNIT
[Service]
ExecStart=%h/.local/bin/hermes gateway run
UNIT
ln -s ../hermes-gateway-localbin.service "$test_home/.config/systemd/user/default.target.wants/hermes-gateway-localbin.service"
# Unit B: /usr/bin/env hermes gateway run with PATH resolving to %h/.local/bin (owned -> stop & remove)
cat >"$test_home/.config/systemd/user/hermes-gateway-env.service" <<UNIT
[Service]
Environment="PATH=%h/.local/bin:/usr/bin"
ExecStart=/usr/bin/env hermes gateway run
UNIT
ln -s ../hermes-gateway-env.service "$test_home/.config/systemd/user/default.target.wants/hermes-gateway-env.service"
# Unit C: /usr/bin/env hermes gateway run with earlier PATH shadow (foreign -> preserve)
cat >"$test_home/.config/systemd/user/hermes-gateway-shadowed.service" <<UNIT
[Service]
Environment="PATH=$r70_shadow_bin:%h/.local/bin:/usr/bin"
ExecStart=/usr/bin/env hermes gateway run
UNIT
ln -s ../hermes-gateway-shadowed.service "$test_home/.config/systemd/user/default.target.wants/hermes-gateway-shadowed.service"
# Unit D: template + alias in alternate XDG root with alias-prefixed owned instance link
cat >"$test_home/.config/systemd/user/hermes-gateway@.service" <<UNIT
[Service]
ExecStart=%h/.local/bin/hermes gateway run --profile %i
UNIT
ln -s "$test_home/.config/systemd/user/hermes-gateway@.service" "$r70_alt_xdg/systemd/user/my-alias@.service"
ln -s ../my-alias@.service "$r70_alt_xdg/systemd/user/default.target.wants/my-alias@work.service"
r70_sys_log="$test_tmp/r70-systemctl.log"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r70-orig"
cat >"$test_tmp/bin/systemctl" <<EOF
#!/usr/bin/env bash
printf '%s\n' "\$*" >>"$r70_sys_log"
case "\$*" in
  *"show-environment"*)
    printf 'HOME=%s\nPATH=/usr/bin:/bin\n' "$test_home"
    exit 0
    ;;
  *"list-units"*)
    exit 0
    ;;
  *"is-active "*)
    unit="\${@: -1}"
    if [[ -f "$test_tmp/stopped.\$unit" ]]; then
      echo inactive
    else
      echo active
    fi
    exit 0
    ;;
  *"stop "*)
    unit="\${@: -1}"
    touch "$test_tmp/stopped.\$unit"
    exit 0
    ;;
  *"show "*)
    unit="\${@: -1}"
    if [[ -f "$test_tmp/stopped.\$unit" ]]; then
      printf 'InvocationID=inv1\nMainPID=0\nControlGroup=\nId=%s\nSubState=dead\n' "\$unit"
    else
      printf 'NeedDaemonReload=no\nInvocationID=inv1\nMainPID=0\nControlGroup=\nId=%s\nSubState=auto-restart\n' "\$unit"
    fi
    exit 0
    ;;
  *)
    exit 0
    ;;
esac
EOF
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
XDG_DATA_DIRS="$r70_alt_xdg:/usr/local/share:/usr/share" run_remove || {
  mv "$test_tmp/bin/systemctl.r70-orig" "$test_tmp/bin/systemctl"
  fail "round70 launcher/env/alias gateway removal failed" "$(cat "$test_tmp/output")"
}
mv "$test_tmp/bin/systemctl.r70-orig" "$test_tmp/bin/systemctl"
[[ ! -e $runtime ]] || fail "runtime should be removed in round70 gateway test"
[[ ! -e $test_home/.config/systemd/user/hermes-gateway-localbin.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway-localbin.service ]] ||
  fail "gateway unit invoking %h/.local/bin/hermes must be removed alongside launcher"
[[ ! -e $test_home/.config/systemd/user/hermes-gateway-env.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway-env.service ]] ||
  fail "gateway unit invoking /usr/bin/env hermes via PATH must be removed alongside launcher"
[[ -f $test_home/.config/systemd/user/hermes-gateway-shadowed.service && -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway-shadowed.service ]] ||
  fail "gateway unit invoking /usr/bin/env hermes shadowed by earlier PATH entry must be preserved"
[[ ! -e $test_home/.config/systemd/user/hermes-gateway@.service && ! -L $r70_alt_xdg/systemd/user/default.target.wants/my-alias@work.service ]] ||
  fail "alias-prefixed owned instance enablement link in alternate XDG root must be cleaned up with its canonical template"

# Also verify a foreign ~/.local/bin/hermes wrapper preserves its gateway unit.
new_home round70-foreign-localbin-gateway
use_package "$current_release"
run_cli --now || fail "round70 foreign wrapper setup failed" "$(cat "$test_tmp/output")"
cat >"$test_home/.local/bin/hermes" <<'WRAP'
#!/bin/sh
export HERMES_HOME=/opt/custom-hermes
exec /opt/custom-hermes/bin/hermes "$@"
WRAP
chmod +x "$test_home/.local/bin/hermes"
mkdir -p "$test_home/.config/systemd/user/default.target.wants"
cat >"$test_home/.config/systemd/user/hermes-gateway-foreign.service" <<UNIT
[Service]
ExecStart=%h/.local/bin/hermes gateway run
UNIT
ln -s ../hermes-gateway-foreign.service "$test_home/.config/systemd/user/default.target.wants/hermes-gateway-foreign.service"
touch "$test_tmp/package-installed"
run_remove || fail "round70 foreign wrapper removal failed" "$(cat "$test_tmp/output")"
[[ -f $test_home/.local/bin/hermes && -f $test_home/.config/systemd/user/hermes-gateway-foreign.service ]] ||
  fail "foreign ~/.local/bin/hermes wrapper and gateway unit pointing to it must both be preserved"

# 5. wire_local_bin_on_shell_path updates ~/.bashrc even when ~/.local/bin is already on PATH.
r70_rc_home="$test_tmp/r70-rc-home"
mkdir -p "$r70_rc_home/.local/bin"
: >"$r70_rc_home/.bashrc"
HOME="$r70_rc_home" SHELL=/bin/bash PATH="$r70_rc_home/.local/bin:$PATH" bash -c '
  source <(sed -n "/^wire_local_bin_on_shell_path()/,/^}/p" "$1")
  wire_local_bin_on_shell_path
' _ "$test_tmp/bin/omarchy-install-hermes-cli"
grep -Fq 'export PATH="$HOME/.local/bin:$PATH"' "$r70_rc_home/.bashrc" ||
  fail "wire_local_bin_on_shell_path must wire ~/.bashrc even when ~/.local/bin is already in invoking PATH"

# 6. install_staged_commands pins _publish_installed_ids before rename (and clears on rc=2).
r70_pub_home="$test_tmp/r70-pub-home"
mkdir -p "$r70_pub_home/.local/bin" "$r70_pub_home/stage/.local/bin" "$r70_pub_home/rt/.hermes/bin" "$r70_pub_home/rb"
printf '#!/bin/sh\nexec "%s/rt/.hermes/bin/hermes" "$@"\n' "$r70_pub_home" >"$r70_pub_home/stage/.local/bin/hermes"
chmod +x "$r70_pub_home/stage/.local/bin/hermes"
HOME="$r70_pub_home" bash -c '
  runtime="$HOME/rt"
  _publish_rollback_dir="$HOME/rb"
  _publish_started=0
  _publish_touched=" "
  declare -A _publish_installed_ids=()
  runtime_is_legacy() { return 1; }
  command_is_ours() { return 0; }
  restore_publish_rollback() { return 0; }
  save_displaced_launcher() { return 0; }
  seen_id=""
  publish_staged_runtime() {
    seen_id="${_publish_installed_ids[hermes]:-}"
    return 0
  }
  source <(sed -n "/^launcher_pin_id()/,/^restore_publish_rollback()/p" "$1" | sed "\$d")
  source <(sed -n "/^install_staged_commands()/,/^run_legacy_path_staged()/p" "$1" | sed "\$d")
  install_staged_commands "$HOME/stage"
  expected_id=$(launcher_pin_id "$HOME/stage/.local/bin/hermes")
  [[ -n $seen_id && $seen_id == "$expected_id" ]]
' _ "$test_tmp/bin/omarchy-install-hermes-cli" ||
  fail "install_staged_commands must record _publish_installed_ids before calling publish_staged_runtime"

# 7. Legacy guard_bin/rm stays silent for our own reserved empty venv dir, warns on non-empty venv.
r70_guard_dir="$test_tmp/r70-guard"
mkdir -p "$r70_guard_dir/rt"
r70_rt_id=$(stat -c 'dir:%d:%i' -- "$r70_guard_dir/rt")
r70_guard_out=$(
  bash -c '
    runtime="$1"
    _pending_venv_rt_id=""
    _pending_venv_created_id=""
    _pending_venv_backup=""
    _pending_venv_remove_complete=false
    _pending_venv_complete_id=""
    pending_needs_repin=false
    _install_lock_fd=""
    runtime_is_pending() { return 1; }
    run_bootstrap_stage() {
      shift 2
      local env_path=""
      local kv
      for kv in "$@"; do
        [[ $kv == PATH=* ]] && env_path="${kv#PATH=}"
      done
      local empty_err nonempty_err
      empty_err=$(PATH="$env_path" rm -rf "$runtime/venv" 2>&1 || true)
      printf "EMPTY_ERR=[%s]\n" "$empty_err"
      touch "$runtime/venv/pyvenv.cfg"
      nonempty_err=$(PATH="$env_path" rm -rf "$runtime/venv" 2>&1 || true)
      printf "NONEMPTY_ERR=[%s]\n" "$nonempty_err"
      return 0
    }
    source <(sed -n "/^run_legacy_venv_guarded()/,/^run_bootstrap_stage()/p" "$3" | sed "\$d")
    run_legacy_venv_guarded "$2"
  ' _ "$r70_guard_dir/rt" "$r70_rt_id" "$test_tmp/bin/omarchy-install-hermes-cli"
) || fail "run_legacy_venv_guarded test harness failed" "$r70_guard_out"
[[ $r70_guard_out == *"EMPTY_ERR=[]"* && $r70_guard_out == *"NONEMPTY_ERR=[Refusing to remove existing venv"* && -f $r70_guard_dir/rt/venv/pyvenv.cfg ]] ||
  fail "guard_bin/rm must be silent on reserved empty venv and warn on non-empty venv" "$r70_guard_out"
pass "Round 70 regressions (deinit submodule reflog, repin newer HEAD, launcher/env gateway matching, alias-prefixed alternate-root instance cleanup, shell rc wiring, pre-rename inode pin, silent empty-venv guard)"

# Round 71 regressions:
# 1. safe_rm_tree_pinned with manifest refuses late writes/new files BEFORE
#    touching a single file and leaves commit_marker absent (P1 #1 + P2 #3).
# 2. install_staged_commands second RENAME_NOREPLACE collision preserves the
#    concurrent updater's replacement launcher (P2 #1).
# 3. Repin rollback atomic CAS (update-ref --no-deref) never displaces a
#    concurrent commit C that landed after detach (P2 #2).
# 4. Gateway stored in $XDG_DATA_HOME/systemd/user (with no ~/.config/systemd/user)
#    is discovered, stopped, and removed (P2 #5), and mixed ExecStart with
#    standalone ';' is preserved while escaped '\;' is removed (P2 #8).
# 5. Replacement gateway appearing at $unit_file after move keeps its .wants
#    link intact (P2 #6), and a staged unit edited before commit-delete is
#    restored instead of left hidden in quarantine (P2 #7).
# 6. Foreign run_agent.py launched from outside $runtime under venv/bin/python
#    that chdirs into $runtime is spared (P2 #9).
# 7. Custom HERMES_HOME/bin/hermes symlink into the removed runtime is cleaned
#    up alongside runtime removal (P3 #1).
r71_dir="$test_tmp/r71-manifest"
mkdir -p "$r71_dir/tree/sub"
printf 'original\n' >"$r71_dir/tree/sub/file.txt"
r71_tree_id=$(stat -c '%d:%i' -- "$r71_dir/tree")
r71_mf="$r71_dir/manifest.json"
r71_cm="$r71_dir/commit.marker"
bash -c '
  _install_lock_fd=""
  source <(sed -n "/^snapshot_tree_manifest()/,/^pinned_entry_spec()/p" "$1" | sed "\$d")
  snapshot_tree_manifest "$2" "$3" "$4"
  printf "late-write\n" >"$2/sub/file.txt"
  rc=0
  safe_rm_tree_pinned "$2" "$3" "$4" "$5" || rc=$?
  [[ $rc -eq 2 && ! -e $5 && -f $2/sub/file.txt ]]
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r71_dir/tree" "$r71_tree_id" "$r71_mf" "$r71_cm" ||
  fail "safe_rm_tree_pinned must abort with rc=2 before any unlink or commit marker when a file changes after snapshot"

# 2. Second RENAME_NOREPLACE collision preserves concurrent updater's launcher.
r71_pub="$test_tmp/r71-pub"
mkdir -p "$r71_pub/.local/bin" "$r71_pub/stage/.local/bin" "$r71_pub/rt/.hermes/bin" "$r71_pub/rb"
printf '#!/bin/sh\nexec "%s/rt/.hermes/bin/hermes" "$@"\n' "$r71_pub" >"$r71_pub/stage/.local/bin/hermes"
chmod +x "$r71_pub/stage/.local/bin/hermes"
printf '#!/bin/sh\nexec "%s/rt/.hermes/bin/hermes" "$@"\n' "$r71_pub" >"$r71_pub/.local/bin/hermes"
chmod +x "$r71_pub/.local/bin/hermes"
HOME="$r71_pub" bash -c '
  runtime="$HOME/rt"
  hermes_home="$HOME/.hermes"
  resolved_home="$HOME/.hermes"
  resolved_runtime="$HOME/rt"
  command_path="$HOME/.local/bin/hermes"
  _publish_rollback_dir="$HOME/rb"
  _publish_rollback_active=1
  _publish_started=0
  _publish_touched=" "
  declare -A _publish_installed_ids=()
  _publish_child=""
  _publish_child_reaped=0
  _publish_late_backup=""
  _publish_late_backups=()
  runtime_is_legacy() { return 1; }
  command_is_ours() { return 0; }
  entry_backed_up() { return 1; }
  save_displaced_launcher() { return 0; }
  stop_publish_group() { return 0; }
  publish_staged_runtime() {
    # Simulate a concurrent updater placing an identically-worded launcher at $2 right before renameat2.
    printf "#!/bin/sh\nexec \"%s/rt/.hermes/bin/hermes\" \"\$@\"\n" "$HOME" >"$2"
    chmod +x "$2"
    return 2
  }
  source <(sed -n "/^launcher_pin_id()/,/^runtime_git_dir()/p" "$1" | sed "\$d")
  source <(sed -n "/^install_staged_commands()/,/^run_legacy_path_staged()/p" "$1" | sed "\$d")
  if install_staged_commands "$HOME/stage" 2>/dev/null; then
    exit 1
  fi
  [[ -f $HOME/.local/bin/hermes ]]
' _ "$test_tmp/bin/omarchy-install-hermes-cli" ||
  fail "second RENAME_NOREPLACE collision rollback must preserve concurrent updater launcher"

# 3. Repin atomic CAS update-ref --no-deref never displaces concurrent commit C.
r71_git="$test_tmp/r71-cas"
git init -q -b main "$r71_git"
git -C "$r71_git" config user.email test@example.com
git -C "$r71_git" config user.name test
git -C "$r71_git" config core.logAllRefUpdates always
echo a >"$r71_git/f"; git -C "$r71_git" add f; git -C "$r71_git" commit -qm a
r71_a=$(git -C "$r71_git" rev-parse HEAD)
echo b >"$r71_git/f"; git -C "$r71_git" add f; git -C "$r71_git" commit -qm b
r71_b=$(git -C "$r71_git" rev-parse HEAD)
echo c >"$r71_git/f"; git -C "$r71_git" add f; git -C "$r71_git" commit -qm c
r71_c=$(git -C "$r71_git" rev-parse HEAD)
git -C "$r71_git" checkout -q --detach "$r71_c"
if git -C "$r71_git" update-ref --no-deref HEAD "$r71_a" "$r71_b" 2>/dev/null; then
  fail "CAS update-ref must refuse when HEAD already moved to newer commit C"
fi
[[ $(git -C "$r71_git" rev-parse HEAD) == "$r71_c" ]] ||
  fail "CAS update-ref refusal must leave HEAD at commit C"

# 4. Gateway in $XDG_DATA_HOME/systemd/user (with NO ~/.config/systemd/user) +
#    mixed oneshot ';' preserved vs escaped '\;' removed.
new_home round71-alt-root-and-semicolon-exec
use_package "$current_release"
run_cli --now || fail "round71 alt-root setup failed" "$(cat "$test_tmp/output")"
rm -rf "$test_home/.config/systemd"
mkdir -p "$test_home/.local/share/systemd/user/default.target.wants"
cat >"$test_home/.local/share/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run \\; --keep-arg
UNIT
ln -s ../hermes-gateway.service "$test_home/.local/share/systemd/user/default.target.wants/hermes-gateway.service"
cat >"$test_home/.local/share/systemd/user/hermes-gateway-mixed.service" <<UNIT
[Service]
Type=oneshot
ExecStart="$runtime/.hermes/bin/hermes" gateway run ; /usr/bin/true
UNIT
ln -s ../hermes-gateway-mixed.service "$test_home/.local/share/systemd/user/default.target.wants/hermes-gateway-mixed.service"
touch "$test_tmp/package-installed"
XDG_DATA_HOME="$test_home/.local/share" run_remove ||
  fail "round71 alt-root + semicolon removal failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] || fail "runtime should be removed in round71 alt-root test"
[[ ! -e $test_home/.local/share/systemd/user/hermes-gateway.service && ! -L $test_home/.local/share/systemd/user/default.target.wants/hermes-gateway.service ]] ||
  fail "gateway unit in XDG_DATA_HOME/systemd/user with escaped semicolon must be removed"
[[ -f $test_home/.local/share/systemd/user/hermes-gateway-mixed.service && -L $test_home/.local/share/systemd/user/default.target.wants/hermes-gateway-mixed.service ]] ||
  fail "mixed oneshot unit with standalone ';' running a second unrelated command must be preserved"

# 5. Replacement gateway at $unit_file keeps its .wants link (P2 #6), and a
#    staged unit edited in quarantine before commit-delete is restored (P2 #7).
new_home round71-replacement-link-and-edited-quarantine-unit
use_package "$current_release"
run_cli --now || fail "round71 replacement/edited unit setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants"
cat >"$test_home/.config/systemd/user/hermes-gateway-repl.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
ln -s ../hermes-gateway-repl.service "$test_home/.config/systemd/user/default.target.wants/hermes-gateway-repl.service"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r71-orig"
cat >"$test_tmp/bin/systemctl" <<EOF
#!/usr/bin/env bash
case "\$*" in
  *"is-active "*)
    echo inactive
    exit 3
    ;;
  *"show "*)
    # Right after stage-disable moves hermes-gateway-repl.service into quarantine,
    # drop a new replacement unit at the live path; link staging must preserve
    # the .wants link because it now enables the replacement unit.
    if [[ ! -e "$test_tmp/r71-replaced" ]]; then
      for qd in "$test_home/.config/systemd/user"/.hermes-units-removing.*; do
        if [[ -f "\$qd/hermes-gateway-repl.service" && ! -e "$test_home/.config/systemd/user/hermes-gateway-repl.service" ]]; then
          printf '[Service]\nExecStart=/opt/new-hermes/bin/hermes gateway run\n' >"$test_home/.config/systemd/user/hermes-gateway-repl.service"
          touch "$test_tmp/r71-replaced"
        fi
      done
    fi
    printf 'NeedDaemonReload=no\n'
    exit 0
    ;;
  *)
    exit 0
    ;;
esac
EOF
chmod +x "$test_tmp/bin/systemctl"
rm -f "$test_tmp/r71-replaced"
touch "$test_tmp/package-installed"
run_remove || { mv "$test_tmp/bin/systemctl.r71-orig" "$test_tmp/bin/systemctl"; fail "round71 replacement unit removal failed" "$(cat "$test_tmp/output")"; }
mv "$test_tmp/bin/systemctl.r71-orig" "$test_tmp/bin/systemctl"
[[ -e $test_tmp/r71-replaced && -f $test_home/.config/systemd/user/hermes-gateway-repl.service && -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway-repl.service ]] ||
  fail "replacement gateway unit appearing at live path must keep its .wants enablement link"
# Verify commit-delete restores a staged unit whose contents changed after staging.
r71_cd="$test_tmp/r71-commit-delete"
mkdir -p "$r71_cd/units/.hermes-units-removing.test"
printf '[Service]\nExecStart=/old\n' >"$r71_cd/units/.hermes-units-removing.test/hermes-gateway.service"
bash -c '
  unit_dir="$2"
  _install_lock_fd=""
  _quarantine_units="$2/.hermes-units-removing.test"
  _quarantine_units_id=$(stat -c "%d:%i" -- "$_quarantine_units")
  _quarantine_unit_names=("hermes-gateway.service")
  _quarantine_xdev_unit_names=()
  _quarantine_unit_baks=()
  _quarantine_unit_links_src=()
  _quarantine_unit_links_dst=()
  _quarantine_xdev_link_dirs=()
  _quarantine_xdev_link_src=()
  _quarantine_xdev_link_dst=()
  _quarantine_xdev_link_specs=()
  _stopped_gateway_units=()
  _stopped_gateway_files=()
  _stopped_gateway_fps=()
  _stopped_gateway_rt_fps=()
  _stopped_gateway_exec_fps=()
  _failed_quarantine_paths=()
  source <(sed -n "/^restore_quarantine()/,/^dirs_writable_for_delete()/p" "$1" | sed "\$d")
  source <(sed -n "/^pinned_entry_spec()/,/^commit_verified_quarantines()/p" "$1" | sed "\$d")
  source <(sed -n "/^stop_gateway_units()/,/^# Before dropping the package/p" "$1" | sed "\$d")
  spec=$(pinned_entry_spec "$_quarantine_units/hermes-gateway.service")
  _verified_quarantine_units=("hermes-gateway.service|${spec}")
  printf "# edited-after-staging\n" >>"$_quarantine_units/hermes-gateway.service"
  stop_gateway_units true commit-delete
  [[ -f $unit_dir/hermes-gateway.service ]] && grep -Fq "# edited-after-staging" "$unit_dir/hermes-gateway.service"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r71_cd/units" ||
  fail "commit-delete must restore a staged gateway unit whose contents changed after staging"

# 6. Foreign script named hermes_cli/main.py launched from outside $runtime
#    under venv/bin/python that later chdirs into $runtime must be classified
#    as foreign (spared, not signaled) even when the checkout is clean and owned.
new_home round71-foreign-chdir-run-agent
use_package "$legacy_release"
run_cli --now || { use_package "$current_release"; fail "round71 foreign chdir setup failed" "$(cat "$test_tmp/output")"; }
mkdir -p "$test_home/foreign-proj/hermes_cli"
cat >"$test_home/foreign-proj/hermes_cli/main.py" <<PY
import os, time
os.chdir("$runtime")
with open("$test_tmp/r71-foreign-pid", "w") as f:
    f.write(str(os.getpid()))
time.sleep(30)
PY
rm -f "$test_tmp/r71-foreign-pid"
(cd "$test_home/foreign-proj" && exec "$runtime/venv/bin/python" hermes_cli/main.py) &
r71_fjob=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r71-foreign-pid ]] && break
  sleep 0.02
done
r71_fpid=$(cat "$test_tmp/r71-foreign-pid")
touch "$test_tmp/package-installed"
if run_remove; then
  use_package "$current_release"
  kill -TERM "$r71_fpid" 2>/dev/null || true
  wait "$r71_fjob" 2>/dev/null || true
  fail "removal should refuse while foreign script holds cwd inside clean legacy runtime rather than signaling it"
fi
pid_running "$r71_fpid" || {
  use_package "$current_release"
  wait "$r71_fjob" 2>/dev/null || true
  fail "foreign script that chdir'd into runtime must not be signaled as Hermes"
}
kill -TERM "$r71_fpid" 2>/dev/null || true
wait "$r71_fjob" 2>/dev/null || true
use_package "$current_release"

# 7. Custom HERMES_HOME/bin/hermes symlink into removed runtime is cleaned up.
new_home round71-custom-home-bin-links
use_package "$current_release"
r71_chome="$test_home/custom-hermes-home"
OMARCHY_TEST_HOME="$r71_chome" run_cli --now || fail "round71 custom home setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$r71_chome/bin"
ln -s "$r71_chome/hermes-agent/.hermes/bin/hermes" "$r71_chome/bin/hermes"
printf '#!/bin/sh\necho keep-uvx\n' >"$r71_chome/bin/uvx"
chmod +x "$r71_chome/bin/uvx"
touch "$test_tmp/package-installed"
OMARCHY_TEST_HOME="$r71_chome" run_remove ||
  fail "round71 custom home bin cleanup removal failed" "$(cat "$test_tmp/output")"
[[ ! -e $r71_chome/hermes-agent && ! -L $r71_chome/bin/hermes && -x $r71_chome/bin/uvx ]] ||
  fail "custom HERMES_HOME/bin/hermes pointing at removed runtime must be cleaned up while unrelated bin/uvx stays intact"
pass "Round 71 regressions (post-verify manifest deletion & commit marker, second RENAME_NOREPLACE collision rollback, atomic CAS repin rollback, XDG_DATA_HOME gateway discovery, standalone ';' oneshot protection, edited quarantine unit restore, foreign chdir run_agent.py spared, custom HERMES_HOME/bin link cleanup)"

# Round 72 regressions:
# 1. Resume deletion in commit_verified_quarantines preserves a file added to
#    quarantined home after confirmation while removing manifested files (P1 #1).
# 2. Shadowed lower-priority alias never pulls a distinct higher-priority unit's
#    drop-ins onto an inactive standalone gateway (P1 #2).
# 3. checkout_identity catches same-size/same-mtime tracked edits even under
#    core.trustctime=false + core.checkStat=minimal (P1 #3).
# 4. Hard links inside a manifested tree delete cleanly despite ctime bump on
#    first unlink, while still failing closed if commit_marker cannot be written
#    (P2 #1 + P2 #5).
# 5. PM workspace user script workspace/gateway/my-export.py is not matched as
#    Hermes (P2 #2).
# 6. Gateway in $XDG_RUNTIME_DIR/systemd/transient is discovered and removed
#    (P2 #3), and cross-directory alias records canonical fragment (P3 #3).
# 7. Interrupted legacy .hermes-bootstrap-complete.tmp is allowed on pending
#    retry (P2 #4), and read-only ~/.local/bin + read-only ~/.bashrc still pass
#    --check and --now on a working install (P3 #1 + P3 #2).
r72_tree="$test_tmp/r72-hardlinks"
mkdir -p "$r72_tree/dir" "$r72_tree/ro-marker"
printf 'shared-uv-cache-bytes\n' >"$r72_tree/dir/link1"
ln "$r72_tree/dir/link1" "$r72_tree/dir/link2"
r72_tid=$(stat -c '%d:%i' -- "$r72_tree/dir")
chmod 555 "$r72_tree/ro-marker"
bash -c '
  _install_lock_fd=""
  source <(sed -n "/^snapshot_tree_manifest()/,/^pinned_entry_spec()/p" "$1" | sed "\$d")
  snapshot_tree_manifest "$2" "$3" "$4/mf.json"
  # Unwritable commit_marker must fail with rc=2 BEFORE deleting any file.
  rc=0
  safe_rm_tree_pinned "$2" "$3" "$4/mf.json" "$4/ro-marker/cm" || rc=$?
  [[ $rc -eq 2 && -f $2/link1 && -f $2/link2 ]] || exit 11
  # With writable commit_marker, hard links delete completely.
  safe_rm_tree_pinned "$2" "$3" "$4/mf.json" "$4/cm" || exit 12
  [[ ! -e $2 && -f $4/cm ]] || exit 13
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r72_tree/dir" "$r72_tid" "$r72_tree" || {
  chmod 755 "$r72_tree/ro-marker" 2>/dev/null || true
  fail "hard-linked tree must delete cleanly under manifest while unwritable commit_marker must abort untouched"
}
chmod 755 "$r72_tree/ro-marker"

# 1. Resume mode preserves late unmanifested file while deleting confirmed ones.
r72_res="$test_tmp/r72-resume"
mkdir -p "$r72_res/qhome"
printf 'confirmed\n' >"$r72_res/qhome/old.txt"
r72_qid=$(stat -c '%d:%i' -- "$r72_res/qhome")
bash -c '
  _install_lock_fd=""
  source <(sed -n "/^snapshot_tree_manifest()/,/^pinned_entry_spec()/p" "$1" | sed "\$d")
  snapshot_tree_manifest "$2" "$3" "$4/mf.json"
  printf "late-unconfirmed\n" >"$2/new.txt"
  safe_rm_tree_pinned "$2" "$3" "$4/mf.json" "" resume && exit 21
  [[ ! -e $2/old.txt && -f $2/new.txt ]]
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r72_res/qhome" "$r72_qid" "$r72_res" ||
  fail "resume mode must delete confirmed entries while preserving any file created after confirmation"

# 2. Shadowed lower-priority alias must not apply higher-priority unit drop-ins.
new_home round72-shadowed-alias-and-transient-root
use_package "$current_release"
run_cli --now || fail "round72 shadowed alias setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/shared-alias.service.d" \
  "$test_home/.local/share/systemd/user" \
  "$test_home/run/systemd/transient/default.target.wants"
# Standalone gateway at higher-priority config root:
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<'UNIT'
[Service]
ExecStart=/opt/standalone-hermes/bin/hermes gateway run
UNIT
# Distinct higher-priority unit owning shared-alias.service + drop-in targeting managed Hermes:
cat >"$test_home/.config/systemd/user/shared-alias.service" <<'UNIT'
[Service]
ExecStart=/usr/bin/true
UNIT
cat >"$test_home/.config/systemd/user/shared-alias.service.d/override.conf" <<UNIT
[Service]
ExecStart=
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
# Lower-priority shadowed alias pointing to hermes-gateway.service:
ln -s "$test_home/.config/systemd/user/hermes-gateway.service" "$test_home/.local/share/systemd/user/shared-alias.service"
# Managed gateway in $XDG_RUNTIME_DIR/systemd/transient:
cat >"$test_home/run/systemd/transient/hermes-gateway-transient.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
ln -s ../hermes-gateway-transient.service "$test_home/run/systemd/transient/default.target.wants/hermes-gateway-transient.service"
touch "$test_tmp/package-installed"
XDG_DATA_HOME="$test_home/.local/share" XDG_RUNTIME_DIR="$test_home/run" run_remove ||
  fail "round72 shadowed alias + transient removal failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  fail "shadowed lower-priority alias must not pull higher-priority drop-ins onto standalone hermes-gateway.service"
[[ ! -e $test_home/run/systemd/transient/hermes-gateway-transient.service && ! -L $test_home/run/systemd/transient/default.target.wants/hermes-gateway-transient.service ]] ||
  fail "managed gateway in XDG_RUNTIME_DIR/systemd/transient must be discovered and removed"

# 3. checkout_identity catches same-size/same-mtime edit under trustctime=false + checkStat=minimal.
r72_idrepo="$test_tmp/r72-id-repo"
git init -q -b main "$r72_idrepo"
git -C "$r72_idrepo" config user.email test@example.com
git -C "$r72_idrepo" config user.name test
git -C "$r72_idrepo" config core.trustctime false
git -C "$r72_idrepo" config core.checkStat minimal
printf 'AAAA\n' >"$r72_idrepo/tracked.txt"
git -C "$r72_idrepo" add tracked.txt
git -C "$r72_idrepo" commit -qm init
r72_id1=$(bash -c '
  _install_lock_fd=""
  source <(sed -n "/^checkout_identity()/,/^dir_tree_fingerprint()/p" "$1" | sed "\$d")
  checkout_identity "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r72_idrepo")
python3 - "$r72_idrepo/tracked.txt" <<'PY'
import os, sys
p = sys.argv[1]
st = os.stat(p)
with open(p, 'wb') as f:
    f.write(b'BBBB\n')
os.utime(p, ns=(st.st_atime_ns, st.st_mtime_ns))
PY
r72_id2=$(bash -c '
  _install_lock_fd=""
  source <(sed -n "/^checkout_identity()/,/^dir_tree_fingerprint()/p" "$1" | sed "\$d")
  checkout_identity "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r72_idrepo")
[[ -n $r72_id1 && -n $r72_id2 && $r72_id1 != "$r72_id2" ]] ||
  fail "checkout_identity must detect same-size/same-mtime tracked edit under core.trustctime=false + core.checkStat=minimal"

# 5. PM workspace user script workspace/gateway/my-export.py is NOT matched as Hermes.
python3 - "$test_tmp/bin/omarchy-remove-ai-hermes" <<'PY' || fail "pm_ws_entry_re must reject arbitrary user scripts in workspace/gateway/"
import re, sys
from pathlib import Path
src = Path(sys.argv[1]).read_text()
m = re.search(r"pm_ws_entry_re = re\.compile\(\n(.*?)\n    \)", src, re.S)
assert m, "pm_ws_entry_re not found"
pat = eval('(' + m.group(1) + ')')
rx = re.compile(pat)
assert rx.match('environments/' + 'a'*32 + '/workspace/gateway/run.py')
assert rx.match('environments/' + 'a'*32 + '/workspace/hermes_cli/main.py')
assert not rx.match('environments/' + 'a'*32 + '/workspace/gateway/my-export.py')
assert not rx.match('environments/' + 'a'*32 + '/workspace/hermes_cli/custom.py')
PY

# 7. Legacy .hermes-bootstrap-complete.tmp allowed on pending retry + read-only
#    ~/.local/bin and read-only ~/.bashrc still pass --check and --now.
new_home round72-legacy-tmp-and-ro-bin-bashrc
use_package "$current_release"
run_cli --now || fail "round72 ro-bin/bashrc setup failed" "$(cat "$test_tmp/output")"
rm -f "$test_home/.local/bin/.hermes-install.lock"
: >"$test_home/.bashrc"
chmod 444 "$test_home/.bashrc"
chmod 555 "$test_home/.local/bin"
run_cli --check || { chmod 755 "$test_home/.local/bin"; chmod 644 "$test_home/.bashrc"; fail "--check must succeed with read-only ~/.local/bin and no lock file" "$(cat "$test_tmp/output")"; }
run_cli --now || { chmod 755 "$test_home/.local/bin"; chmod 644 "$test_home/.bashrc"; fail "--now must succeed with read-only ~/.local/bin and read-only ~/.bashrc on a working install" "$(cat "$test_tmp/output")"; }
chmod 755 "$test_home/.local/bin"
chmod 644 "$test_home/.bashrc"
# Verify .hermes-bootstrap-complete.tmp passes installer pending cleanliness check.
printf 'tmp\n' >"$runtime/.hermes-bootstrap-complete.tmp"
bash -c '
  _install_lock_fd=""
  _pkg_runtime_patch=""
  runtime_git_dir() { printf "%s/.git\n" "$1"; }
  source <(sed -n "/^runtime_clean_or_only_patched()/,/^desktop_never_seeded()/p" "$1" | sed "\$d")
  runtime_clean_or_only_patched "$2" true
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" ||
  fail "pending retry cleanliness check must tolerate interrupted .hermes-bootstrap-complete.tmp"
rm -f "$runtime/.hermes-bootstrap-complete.tmp"
pass "Round 72 regressions (resume manifest protection, shadowed alias isolation, trustctime+checkStat confirmation fingerprint, hard-link manifest deletion, fail-closed commit marker, PM workspace entrypoint precision, transient unit discovery, legacy .tmp retry, read-only local/bin & bashrc)"

# Round 73 regressions:
# 1. Gitignored .hermes-bootstrap-complete.tmp symlink rejected before complete
#    stage (P1 #1), while a regular .hermes-bootstrap-complete.tmp succeeds on
#    same-release --now retry (P2 #5).
new_home round73-bootstrap-tmp-symlink-and-retry
use_package "$legacy_release"
run_cli --now || fail "round73 legacy fixture setup failed" "$(cat "$test_tmp/output")"
rm -f "$runtime/.hermes-bootstrap-complete"
: >"$runtime/.git/omarchy-desktop-pending"
mkdir -p "$runtime/.git/info"
printf '*.tmp\n' >>"$runtime/.git/info/exclude"
printf 'keep-me-intact\n' >"$test_tmp/r73-sentinel.txt"
ln -s "$test_tmp/r73-sentinel.txt" "$runtime/.hermes-bootstrap-complete.tmp"
if run_cli --now; then
  fail "gitignored .hermes-bootstrap-complete.tmp symlink must be rejected before bootstrap"
fi
[[ $(cat "$test_tmp/r73-sentinel.txt") == "keep-me-intact" ]] ||
  fail "rejected .hermes-bootstrap-complete.tmp symlink must not overwrite its target"
rm -f "$runtime/.hermes-bootstrap-complete.tmp"
# Remove the *.tmp exclude so the regular .hermes-bootstrap-complete.tmp is
# unignored (matching stock legacy 2026.9.7), exercising BOTH retry gates!
: >"$runtime/.git/info/exclude"
printf 'partial-marker\n' >"$runtime/.hermes-bootstrap-complete.tmp"
run_cli --now || fail "same-release --now retry must tolerate regular unignored .hermes-bootstrap-complete.tmp on pending checkout" "$(cat "$test_tmp/output")"
[[ -f $runtime/.hermes-bootstrap-complete ]] ||
  fail "same-release --now retry with regular unignored .hermes-bootstrap-complete.tmp must complete bootstrap"

# 2. Commit marker written atomically; failed write aborts before first unlink
#    and an empty 0-byte _commit_marker triggers rollback rather than commit (P2 #1).
r73_cm="$test_tmp/r73-commit-marker"
mkdir -p "$r73_cm/tree" "$r73_cm/ro-dir"
printf 'preserve\n' >"$r73_cm/tree/data.txt"
chmod 555 "$r73_cm/ro-dir"
bash -c '
  _install_lock_fd=""
  source <(sed -n "/^snapshot_tree_manifest()/,/^pinned_entry_spec()/p" "$1" | sed "\$d")
  tid=$(stat -c "%d:%i" -- "$2")
  mf="$3/manifest"
  snapshot_tree_manifest "$2" "$tid" "$mf" || exit 10
  if safe_rm_tree_pinned "$2" "$tid" "$mf" "$4/marker"; then
    exit 11
  fi
  [[ -f $2/data.txt && ! -e $4/marker && ! -e $4/marker.tmp ]]
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r73_cm/tree" "$r73_cm" "$r73_cm/ro-dir" || {
  chmod 755 "$r73_cm/ro-dir"
  fail "unwritable commit marker must abort safe_rm_tree_pinned before first unlink"
}
chmod 755 "$r73_cm/ro-dir"
r73_empty_marker="$r73_cm/empty-marker"
: >"$r73_empty_marker"
r73_trap_out=$(bash -c '
  _commit_started=false
  _commit_marker="$2"
  _rm_manifest_rt=""
  _rm_manifest_slot=""
  _rm_manifest_home=""
  _rm_manifest_config=""
  commit_verified_quarantines() { echo COMMIT; }
  rollback_quarantines() { echo ROLLBACK; }
  source <(sed -n "/^cleanup_remove()/,/^acquire_install_lock()/p" "$1" | sed "\$d")
  cleanup_remove
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r73_empty_marker")
[[ $r73_trap_out == "ROLLBACK" ]] ||
  fail "0-byte _commit_marker must trigger rollback rather than commit" "$r73_trap_out"

# 3. commit-delete preserves/restores enablement links when either a replacement
#    unit appears after staging OR an edited quarantined unit is restored (P2 #2).
r73_cd="$test_tmp/r73-commit-links"
mkdir -p "$r73_cd/units/default.target.wants" "$r73_cd/units/.hermes-units-removing.test"
printf '[Service]\nExecStart=/old-edited\n' >"$r73_cd/units/.hermes-units-removing.test/hermes-edited.service"
printf '[Service]\nExecStart=/old-repl\n' >"$r73_cd/units/.hermes-units-removing.test/hermes-repl.service"
printf '[Service]\nExecStart=/new-repl\n' >"$r73_cd/units/hermes-repl.service"
ln -s ../hermes-edited.service "$r73_cd/units/.hermes-units-removing.test/link.1.hermes-edited.service"
ln -s ../hermes-repl.service "$r73_cd/units/.hermes-units-removing.test/link.2.hermes-repl.service"
bash -c '
  unit_dir="$2"
  _install_lock_fd=""
  _quarantine_units="$2/.hermes-units-removing.test"
  _quarantine_units_id=$(stat -c "%d:%i" -- "$_quarantine_units")
  _quarantine_unit_names=("hermes-edited.service" "hermes-repl.service")
  _quarantine_xdev_unit_names=()
  _quarantine_unit_baks=()
  _quarantine_unit_links_src=("link.1.hermes-edited.service" "link.2.hermes-repl.service")
  _quarantine_unit_links_dst=("$unit_dir/default.target.wants/hermes-edited.service" "$unit_dir/default.target.wants/hermes-repl.service")
  _quarantine_unit_links_owner=("$unit_dir/hermes-edited.service" "$unit_dir/hermes-repl.service")
  _quarantine_xdev_link_dirs=()
  _quarantine_xdev_link_src=()
  _quarantine_xdev_link_dst=()
  _quarantine_xdev_link_specs=()
  _quarantine_xdev_link_owner=()
  _stopped_gateway_units=()
  _stopped_gateway_files=()
  _stopped_gateway_fps=()
  _stopped_gateway_rt_fps=()
  _stopped_gateway_exec_fps=()
  _failed_quarantine_paths=()
  source <(sed -n "/^restore_quarantine()/,/^dirs_writable_for_delete()/p" "$1" | sed "\$d")
  source <(sed -n "/^pinned_entry_spec()/,/^commit_verified_quarantines()/p" "$1" | sed "\$d")
  source <(sed -n "/^stop_gateway_units()/,/^# Before dropping the package/p" "$1" | sed "\$d")
  sp_ed=$(pinned_entry_spec "$_quarantine_units/hermes-edited.service")
  sp_rp=$(pinned_entry_spec "$_quarantine_units/hermes-repl.service")
  sp_l1=$(pinned_entry_spec "$_quarantine_units/link.1.hermes-edited.service")
  sp_l2=$(pinned_entry_spec "$_quarantine_units/link.2.hermes-repl.service")
  _verified_quarantine_units=("hermes-edited.service|${sp_ed}" "hermes-repl.service|${sp_rp}")
  _quarantine_unit_links_specs=("link.1.hermes-edited.service|${sp_l1}" "link.2.hermes-repl.service|${sp_l2}")
  # Edit hermes-edited.service in place so commit-delete restores it; hermes-repl.service
  # already has a replacement fragment on disk at $unit_dir/hermes-repl.service.
  printf "# user-edit\n" >>"$_quarantine_units/hermes-edited.service"
  stop_gateway_units true commit-delete
  [[ -f $unit_dir/hermes-edited.service ]] && grep -Fq "# user-edit" "$unit_dir/hermes-edited.service" &&
    [[ -L $unit_dir/default.target.wants/hermes-edited.service ]] &&
    [[ -f $unit_dir/hermes-repl.service ]] && grep -Fq "/new-repl" "$unit_dir/hermes-repl.service" &&
    [[ -L $unit_dir/default.target.wants/hermes-repl.service ]]
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r73_cd/units" ||
  fail "commit-delete must restore enablement links when edited or replacement unit fragments exist at live path"

# 4. Standalone ./venv/bin/python -I -m hermes_cli.main from another checkout
#    that chdirs into $runtime is classified as foreign and spared (P2 #3), and
#    legacy 2026.9.7 ui-tui/dist/entry.js is recognized as an owned script (P2 #4).
new_home round73-rel-venv-python-and-legacy-tui
use_package "$legacy_release"
run_cli --now || fail "round73 legacy runtime setup failed" "$(cat "$test_tmp/output")"
r73_other="$test_home/other-checkout"
r73_pyver=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
mkdir -p "$r73_other/venv/bin" "$r73_other/venv/lib/python${r73_pyver}/site-packages/hermes_cli"
printf 'home = /usr/bin\ninclude-system-site-packages = false\n' >"$r73_other/venv/pyvenv.cfg"
ln -s "$(command -v python3)" "$r73_other/venv/bin/python"
cat >"$r73_other/venv/lib/python${r73_pyver}/site-packages/hermes_cli/__init__.py" <<'PY'
PY
cat >"$r73_other/venv/lib/python${r73_pyver}/site-packages/hermes_cli/main.py" <<'PY'
import os, sys, time
os.chdir(sys.argv[1])
with open(sys.argv[2], "w", encoding="utf-8") as f:
    f.write("ready\n")
time.sleep(60)
PY
# Also ensure managed runtime has a symlink to the same python3 executable.
mkdir -p "$runtime/venv/bin"
ln -sf "$(command -v python3)" "$runtime/venv/bin/python"
rm -f "$test_tmp/r73-relpy-ready"
(cd "$r73_other" && exec ./venv/bin/python -I -m hermes_cli.main "$runtime" "$test_tmp/r73-relpy-ready") &
r73_relpy_pid=$!
for _ in $(seq 1 50); do
  [[ -f $test_tmp/r73-relpy-ready ]] && break
  sleep 0.1
done
[[ -f $test_tmp/r73-relpy-ready ]] || { kill "$r73_relpy_pid" 2>/dev/null || true; fail "r73 standalone relative-venv python did not start"; }
touch "$test_tmp/package-installed"
if run_remove; then
  kill "$r73_relpy_pid" 2>/dev/null || true
  wait "$r73_relpy_pid" 2>/dev/null || true
  fail "standalone ./venv/bin/python -I -m hermes_cli.main that chdir'd into runtime must be treated as foreign and block removal"
fi
kill -0 "$r73_relpy_pid" 2>/dev/null ||
  fail "standalone ./venv/bin/python -I -m hermes_cli.main must NOT be signaled during removal"
kill "$r73_relpy_pid" 2>/dev/null || true
wait "$r73_relpy_pid" 2>/dev/null || true
# Exercise live process classification for legacy 2026.9.7 `node --expose-gc .../ui-tui/dist/entry.js`.
mkdir -p "$runtime/ui-tui/dist"
cat >"$runtime/ui-tui/dist/entry.js" <<'JS'
const fs = require('fs');
fs.writeFileSync(process.argv[2], String(process.pid));
setTimeout(() => {}, 60000);
JS
rm -f "$test_tmp/r73-tui-pid"
node --expose-gc "$runtime/ui-tui/dist/entry.js" "$test_tmp/r73-tui-pid" &
r73_tui_job=$!
for _ in $(seq 1 50); do
  [[ -s $test_tmp/r73-tui-pid ]] && break
  sleep 0.1
done
r73_tui_pid=$(cat "$test_tmp/r73-tui-pid" 2>/dev/null || true)
[[ -n $r73_tui_pid ]] || { kill "$r73_tui_job" 2>/dev/null || true; fail "r73 legacy TUI node process did not start"; }
bash -c '
  _install_lock_fd=""
  hermes_home="$2"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  HOME="$3"
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  hermes_holders verify-pids owned "$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$hermes_home" "$test_home" "$r73_tui_pid" || {
  kill "$r73_tui_pid" 2>/dev/null || true
  wait "$r73_tui_job" 2>/dev/null || true
  fail "legacy 2026.9.7 node --expose-gc ui-tui/dist/entry.js must be classified as an owned Hermes process"
}
kill "$r73_tui_pid" 2>/dev/null || true
wait "$r73_tui_job" 2>/dev/null || true
rm -rf "$runtime/ui-tui"
bash -c '
  _install_lock_fd=""
  source <(sed -n "/^dirs_writable_for_delete()/,/^gateway_runtime_slot_fp()/p" "$1" | sed "\$d")
  dirs_writable_for_delete "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$runtime" ||
  fail "dirs_writable_for_delete FS_IOC_GETFLAGS check must pass on normal checkout tree"

# 5. Clean symlinked hermes-agent auto-unlinks even when the external checkout's
#    REAL derived PM installs/<id> slot contains an extra file (P3 #2).
new_home round73-symlink-dirty-pm-slot
use_package "$current_release"
run_cli --now || fail "round73 symlink fixture setup failed" "$(cat "$test_tmp/output")"
r73_ext="$test_home/external-hermes-agent"
mv "$runtime" "$r73_ext"
ln -s "$r73_ext" "$runtime"
r73_ext_slot_id=$(printf '%s' "$(realpath -- "$r73_ext")" | sha256sum | cut -c1-16)
mkdir -p "$test_home/.hermes/installs/$r73_ext_slot_id"
printf 'keep-slot-file\n' >"$test_home/.hermes/installs/$r73_ext_slot_id/user-note.txt"
touch "$test_tmp/package-installed"
run_remove || fail "clean symlinked checkout must auto-unlink even when PM installs slot has an extra file" "$(cat "$test_tmp/output")"
[[ ! -L $runtime && ! -e $runtime && -d $r73_ext && -f $test_home/.hermes/installs/$r73_ext_slot_id/user-note.txt ]] ||
  fail "auto-unlinking symlinked checkout must remove only the symlink and preserve external checkout and dirty PM slot"
pass "Round 73 regressions (gitignored bootstrap .tmp symlink refusal, same-release pending .tmp retry, atomic commit marker & 0-byte rollback, commit-delete link restoration for edited/replacement units, relative-venv python cwd isolation, legacy ui-tui/dist/entry.js live attribution, FS_IOC_GETFLAGS preflight, symlinked checkout with real dirty PM slot)"

# Round 74 regressions:
# 1. Repinning a reftable checkout (even with empty reflog) succeeds cleanly
#    and updates omarchy-desktop-pin (P2 #2).
new_home round74-reftable-repin
use_package "$legacy_release"
mkdir -p "$hermes_home"
git clone -q --ref-format=reftable "file://$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$legacy_release"
: >"$runtime/.git/omarchy-desktop-pending"
printf '%s\n' "$legacy_release" >"$runtime/.git/omarchy-desktop-pin"
git -C "$runtime" reflog expire --expire=all --all
use_package "$current_release"
run_cli --now || fail "repinning a reftable checkout with empty reflog must succeed" "$(cat "$test_tmp/output")"
[[ $(git -C "$runtime" rev-parse HEAD) == "$current_release" && $(cat "$runtime/.git/omarchy-desktop-pin") == "$current_release" ]] ||
  fail "reftable checkout must repin cleanly to current_release and update omarchy-desktop-pin"

# 2. Gitignored .install_method symlink is rejected before complete stage without
#    truncating its target (P2 #3), and deleted/non-executable .hermes/bin/hermes-acp
#    fails --check and is repaired by --now (P2 #4).
new_home round74-install-method-and-broken-acp
use_package "$legacy_release"
run_cli --now || fail "round74 legacy setup failed" "$(cat "$test_tmp/output")"
rm -f "$runtime/.hermes-bootstrap-complete"
: >"$runtime/.git/omarchy-desktop-pending"
mkdir -p "$runtime/.git/info"
printf '.install_method\n' >>"$runtime/.git/info/exclude"
printf 'keep-method-target\n' >"$test_tmp/r74-method-sentinel.txt"
ln -s "$test_tmp/r74-method-sentinel.txt" "$runtime/.install_method"
if run_cli --now; then
  fail "gitignored .install_method symlink must be rejected before complete stage"
fi
[[ $(cat "$test_tmp/r74-method-sentinel.txt") == "keep-method-target" ]] ||
  fail "rejected .install_method symlink must not overwrite its target"

new_home round74-broken-aux-launcher
use_package "$current_release"
run_cli --now || fail "round74 current setup failed" "$(cat "$test_tmp/output")"
chmod -x "$runtime/.hermes/bin/hermes-acp"
if run_cli --check; then
  fail "--check must fail when .hermes/bin/hermes-acp loses executable bit"
fi
rm -f "$runtime/.hermes/bin/hermes-acp"
if run_cli --check; then
  fail "--check must fail when .hermes/bin/hermes-acp is deleted while ~/.local/bin/hermes-acp still points to it"
fi
run_cli --now || fail "--now must repair missing .hermes/bin/hermes-acp" "$(cat "$test_tmp/output")"
[[ -x $runtime/.hermes/bin/hermes-acp && -x $test_home/.local/bin/hermes-acp ]] ||
  fail "repaired runtime must restore executable .hermes/bin/hermes-acp and ~/.local/bin/hermes-acp"

# 3. Confirmed data deletion preserves $hermes_home and the external checkout's
#    PM installs/<id> slot after auto-unlinking a symlinked hermes-agent (P2 #5).
new_home round74-symlink-confirmed-data-preserves-slot
use_package "$current_release"
run_cli --now || fail "round74 symlink confirmed-data setup failed" "$(cat "$test_tmp/output")"
r74_ext="$test_home/external-rt"
mv "$runtime" "$r74_ext"
ln -s "$r74_ext" "$runtime"
r74_ext_slot_id=$(printf '%s' "$(realpath -- "$r74_ext")" | sha256sum | cut -c1-16)
mkdir -p "$hermes_home/installs/$r74_ext_slot_id" "$test_home/.config/Hermes"
printf 'pm-env\n' >"$hermes_home/installs/$r74_ext_slot_id/env.txt"
printf 'cfg\n' >"$test_home/.config/Hermes/settings.json"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "confirmed data removal with preserved symlink slot failed" "$(cat "$test_tmp/output")"
[[ ! -L $runtime && ! -e $runtime && -d $r74_ext && -f $hermes_home/installs/$r74_ext_slot_id/env.txt ]] ||
  fail "confirmed data deletion must keep external checkout's PM installs/<id> slot intact"

# 4. New commit inside a deinitialized submodule (.git/modules/<name>) changes
#    checkout_identity (P2 #6).
r74_sub_src="$test_tmp/r74-sub-src"
r74_parent="$test_tmp/r74-parent"
git init -q -b main "$r74_sub_src"
git -C "$r74_sub_src" config user.email test@example.com
git -C "$r74_sub_src" config user.name test
printf 'v1\n' >"$r74_sub_src/a.txt"
git -C "$r74_sub_src" add a.txt
git -C "$r74_sub_src" commit -qm sub1
git init -q -b main "$r74_parent"
git -C "$r74_parent" config user.email test@example.com
git -C "$r74_parent" config user.name test
git -C "$r74_parent" -c protocol.file.allow=always submodule add -q "$r74_sub_src" sub
git -C "$r74_parent" commit -qm add-sub
git -C "$r74_parent" submodule deinit -q -f sub
r74_cid1=$(bash -c '
  _install_lock_fd=""
  source <(sed -n "/^checkout_identity()/,/^dir_tree_fingerprint()/p" "$1" | sed "\$d")
  checkout_identity "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r74_parent")
r74_sub_tree=$(git --git-dir="$r74_parent/.git/modules/sub" rev-parse HEAD^{tree})
r74_new_sub_c=$(git --git-dir="$r74_parent/.git/modules/sub" -c user.name=Test -c user.email=test@example.com commit-tree "$r74_sub_tree" -p "$(git --git-dir="$r74_parent/.git/modules/sub" rev-parse HEAD)" -m "local-work")
git --git-dir="$r74_parent/.git/modules/sub" update-ref refs/heads/local-work "$r74_new_sub_c"
r74_cid2=$(bash -c '
  _install_lock_fd=""
  source <(sed -n "/^checkout_identity()/,/^dir_tree_fingerprint()/p" "$1" | sed "\$d")
  checkout_identity "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r74_parent")
[[ -n $r74_cid1 && -n $r74_cid2 && $r74_cid1 != "$r74_cid2" ]] ||
  fail "checkout_identity must detect new commits/refs inside deinitialized submodule .git/modules/<name>"

# 5. Failed home-symlink unlink restores the quarantined symlink and keeps
#    _commit_started=false so staged gateway units roll back (P2 #7).
r74_hl="$test_tmp/r74-home-link"
mkdir -p "$r74_hl/real-target"
ln -s "$r74_hl/real-target" "$r74_hl/home-link"
r74_hl_out=$(bash -c '
  _install_lock_fd=""
  _commit_started=false
  _commit_marker=""
  _quarantine_home=""
  _quarantine_home_id=""
  _failed_quarantine_paths=()
  _partial_delete_failed=false
  kept_swapped_checkout=false
  hermes_was_symlink=false
  hermes_home="$2/home-link"
  source <(sed -n "/^restore_quarantine()/,/^dirs_writable_for_delete()/p" "$1" | sed "\$d")
  source <(sed -n "/^checkout_slot_state()/,/^data_removed=false/p" "$1" | sed "\$d")
  exp_slot=$(checkout_slot_state "$hermes_home")
  # Simulate pre-unlink verification failure (returns 2 without writing commit_marker).
  safe_unlink_pinned_file() { return 2; }
  if delete_hermes_home_verified "$exp_slot"; then
    echo UNEXPECTED_OK
    exit 1
  fi
  printf "commit=%s link=%s\n" "$_commit_started" "$( [[ -L $hermes_home ]] && echo restored || echo missing )"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r74_hl")
[[ $r74_hl_out == "commit=false link=restored" ]] ||
  fail "failed home-symlink unlink must restore symlink and leave _commit_started=false" "$r74_hl_out"

# 6. RequisiteOf blocks stopping active gateway (P2 #8), non-piped /dev/null
#    gateway child and piped standalone Hermes child are rejected as foreign
#    (P2 #9), and upstream -I -c inline launcher matches unit_targets_runtime (P2 #11).
new_home round74-requisite-mcp-inline
use_package "$current_release"
run_cli --now || fail "round74 gateway fixture setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r74-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  echo "active"
  exit 0
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"
  exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway.service"* ]]; then
  echo "InvocationID=r74req1"
  echo "MainPID=0"
  echo "ControlGroup="
  echo "SubState=running"
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy="
  echo "RequisiteOf=dependent-app.service"
  echo "UpheldBy="
  echo "Id=hermes-gateway.service"
  echo "Names=hermes-gateway.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway.service"
  echo "DropInPaths="
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
if run_remove; then
  mv "$test_tmp/bin/systemctl.r74-orig" "$test_tmp/bin/systemctl"
  fail "active gateway with RequisiteOf must refuse removal"
fi
mv "$test_tmp/bin/systemctl.r74-orig" "$test_tmp/bin/systemctl"
grep -q "propagates stop to dependent unit" "$test_tmp/output" ||
  fail "RequisiteOf refusal must report dependent unit stop propagation" "$(cat "$test_tmp/output")"

# Verify /dev/null-stdio child of a verified gateway is NOT classified as owned.
rm -f "$test_tmp/r74-nullchild-pids"
python3 - "$test_tmp/r74-nullchild-pids" <<'PY' &
import os, subprocess, sys, time
c = subprocess.Popen(['sleep', '60'], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
with open(sys.argv[1], 'w') as f:
    f.write(f'{os.getpid()} {c.pid}\n')
try:
    time.sleep(60)
finally:
    c.terminate()
    try:
        c.wait(timeout=2)
    except Exception:
        c.kill()
PY
r74_null_job=$!
for _ in $(seq 1 50); do
  [[ -s $test_tmp/r74-nullchild-pids ]] && break
  sleep 0.05
done
read -r r74_null_gw r74_null_child <"$test_tmp/r74-nullchild-pids"
r74_null_st=$(awk '{n=split($0,a,") "); split(a[2],b," "); print b[20]}' "/proc/$r74_null_gw/stat")
if OMARCHY_VERIFIED_MAIN_PID="${r74_null_gw}:${r74_null_st}:" bash -c '
  _install_lock_fd=""
  hermes_home="$2"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  HOME="$3"
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  hermes_holders verify-pids owned "$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$hermes_home" "$test_home" "$r74_null_child"; then
  kill "$r74_null_gw" "$r74_null_child" 2>/dev/null || true
  wait "$r74_null_job" 2>/dev/null || true
  fail "gateway child with /dev/null stdio must NOT be classified as owned"
fi
kill "$r74_null_gw" "$r74_null_child" 2>/dev/null || true
wait "$r74_null_job" 2>/dev/null || true

# Verify upstream -I -c inline launcher matches unit_targets_runtime (P2 #11).
r74_inline_unit="$test_home/.config/systemd/user/hermes-inline.service"
python3 - "$r74_inline_unit" "$runtime" "$hermes_home" <<'PY'
import sys
unit_p, rt, hh = sys.argv[1], sys.argv[2], sys.argv[3]
code = (
    "import os, sys, runpy; "
    "os.environ.pop('PYTHONHOME', None); os.environ.pop('PYTHONPATH', None); "
    "os.environ.pop('VIRTUAL_ENV', None); "
    f"sys.path.insert(0, {rt!r}); "
    f"os.environ['HERMES_HOME'] = os.environ.get('HERMES_HOME') or {hh!r}; "
    "import hermes_bootstrap; "
    "runpy.run_module('hermes_cli.main', run_name='__main__', alter_sys=True)"
)
esc = code.replace('\\', '\\\\').replace('"', '\\"')
with open(unit_p, 'w') as f:
    f.write(f'[Service]\nExecStart=/usr/bin/python3 -I -c "{esc}" gateway run\n')
PY
bash -c '
  _install_lock_fd=""
  hermes_home="$2"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  HOME="$3"
  XDG_CONFIG_HOME="$3/.config"
  source <(sed -n "/^unit_targets_runtime()/,/^gateway_unit_fingerprint()/p" "$1" | sed "\$d")
  unit_targets_runtime "$4" true
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$hermes_home" "$test_home" "$r74_inline_unit" ||
  fail "unit_targets_runtime must recognize Hermes exact -I -c inline launcher"

# 7. Late template-instance drop-in edit after stage-disable restores BOTH the
#    template fragment and its .wants enablement link during commit-delete (P2 #10),
#    and gateway_exec_fingerprint hashes script.py behind `python -W ignore` (P3 #1).
r74_dropin="$test_tmp/r74-late-dropin"
mkdir -p "$r74_dropin/units/default.target.wants" \
  "$r74_dropin/units/hermes-gw@prod.service.d" \
  "$r74_dropin/units/.hermes-units-removing.test"
cat >"$r74_dropin/units/.hermes-units-removing.test/hermes-gw@.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cat >"$r74_dropin/units/hermes-gw@prod.service.d/override.conf" <<UNIT
[Service]
Environment=PROFILE=prod
UNIT
ln -s ../hermes-gw@.service "$r74_dropin/units/.hermes-units-removing.test/link.1.hermes-gw@prod.service"
bash -c '
  unit_dir="$2"
  hermes_home="$3"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  HOME="$4"
  XDG_CONFIG_HOME="$2/../.."
  _install_lock_fd=""
  _quarantine_units="$2/.hermes-units-removing.test"
  _quarantine_units_id=$(stat -c "%d:%i" -- "$_quarantine_units")
  _quarantine_unit_names=("hermes-gw@.service")
  _quarantine_xdev_unit_names=()
  _quarantine_unit_baks=()
  _quarantine_unit_bak_specs=()
  _quarantine_unit_links_src=("link.1.hermes-gw@prod.service")
  _quarantine_unit_links_dst=("$unit_dir/default.target.wants/hermes-gw@prod.service")
  _quarantine_unit_links_owner=("$unit_dir/hermes-gw@.service")
  _quarantine_unit_links_inst=("hermes-gw@prod.service")
  _quarantine_unit_links_ufile=("$unit_dir/hermes-gw@.service")
  _quarantine_xdev_link_dirs=()
  _quarantine_xdev_link_src=()
  _quarantine_xdev_link_dst=()
  _quarantine_xdev_link_specs=()
  _quarantine_xdev_link_owner=()
  _quarantine_xdev_link_cfg_fp=()
  _quarantine_xdev_link_inst=()
  _quarantine_xdev_link_ufile=()
  _stopped_gateway_units=()
  _stopped_gateway_files=()
  _stopped_gateway_fps=()
  _stopped_gateway_rt_fps=()
  _stopped_gateway_exec_fps=()
  _failed_quarantine_paths=()
  source <(sed -n "/^restore_quarantine()/,/^dirs_writable_for_delete()/p" "$1" | sed "\$d")
  source <(sed -n "/^pinned_entry_spec()/,/^commit_verified_quarantines()/p" "$1" | sed "\$d")
  source <(sed -n "/^gateway_unit_fingerprint()/,/^verified_gateway_main_pids()/p" "$1" | sed "\$d")
  source <(sed -n "/^stop_gateway_units()/,/^# Before dropping the package/p" "$1" | sed "\$d")
  sp_t=$(pinned_entry_spec "$_quarantine_units/hermes-gw@.service")
  sp_l=$(pinned_entry_spec "$_quarantine_units/link.1.hermes-gw@prod.service")
  t_cfg=$(gateway_unit_fingerprint "$_quarantine_units/hermes-gw@.service" "$unit_dir/hermes-gw@.service" "" true)
  i_cfg=$(gateway_unit_fingerprint "$_quarantine_units/hermes-gw@.service" "$unit_dir/hermes-gw@.service" "hermes-gw@prod.service" true)
  _quarantine_unit_specs=("hermes-gw@.service|${sp_t}")
  _quarantine_unit_cfg_fps=("$t_cfg")
  _quarantine_unit_inst_cfgs=("hermes-gw@prod.service=${i_cfg} ")
  _quarantine_unit_links_specs=("link.1.hermes-gw@prod.service|${sp_l}")
  _quarantine_unit_links_cfg_fp=("$i_cfg")
  # Late drop-in edit repoints the instance to a standalone runtime AFTER staging.
  printf "[Service]\nExecStart=\nExecStart=/opt/standalone/hermes gateway run\n" >"$unit_dir/hermes-gw@prod.service.d/override.conf"
  stop_gateway_units true commit-delete
  [[ -f $unit_dir/hermes-gw@.service && -L $unit_dir/default.target.wants/hermes-gw@prod.service ]]
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r74_dropin/units" "$hermes_home" "$test_home" ||
  fail "late instance drop-in edit before commit-delete must restore template fragment and enablement link"

r74_py_u="$test_tmp/r74-py-w.service"
r74_py_s="$test_tmp/r74-script.py"
printf 'print("v1")\n' >"$r74_py_s"
printf '[Service]\nExecStart=/usr/bin/python3 -W ignore "%s"\n' "$r74_py_s" >"$r74_py_u"
r74_efp1=$(bash -c '
  _install_lock_fd=""
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$1" | sed "\$d")
  gateway_exec_fingerprint "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r74_py_u")
printf 'print("v2-edited")\n' >"$r74_py_s"
r74_efp2=$(bash -c '
  _install_lock_fd=""
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$1" | sed "\$d")
  gateway_exec_fingerprint "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r74_py_u")
[[ -n $r74_efp1 && -n $r74_efp2 && $r74_efp1 != "$r74_efp2" ]] ||
  fail "gateway_exec_fingerprint must hash script.py behind python -W ignore"
pass "Round 74 regressions (unignored .tmp retry, reftable repin, .install_method symlink guard, broken auxiliary launcher repair, preserved symlink PM slot on confirmed data delete, deinit submodule .git/modules confirmation fingerprint, failed home-symlink rollback, RequisiteOf guard, gateway stdio pipe check, upstream -I -c unit matcher, late drop-in commit restoration, python -W script rollback fingerprint)"

# Round 75 regressions:
# 1. Real 0.23.5 upstream launcher contract: ONLY .hermes/bin/hermes and
#    .hermes/bin/hermes-acp exist (NO .hermes/bin/hermes-agent), and
#    ~/.local/bin/hermes-agent runs `.hermes/bin/hermes --run-module run_agent "$@"`.
#    Both --check and --now (including launcher repair) must succeed (P1 #1).
new_home round75-0235-launchers
use_package "$current_release"
run_cli --now || fail "fresh 0.23.5 setup without .hermes/bin/hermes-agent must succeed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime/.hermes/bin/hermes-agent && -x $runtime/.hermes/bin/hermes && -x $runtime/.hermes/bin/hermes-acp ]] ||
  fail "0.23.5 mock runtime must only ship .hermes/bin/{hermes,hermes-acp}"
grep -Fq -- '--run-module run_agent' "$test_home/.local/bin/hermes-agent" ||
  fail "0.23.5 ~/.local/bin/hermes-agent must invoke .hermes/bin/hermes --run-module run_agent" "$(cat "$test_home/.local/bin/hermes-agent")"
run_cli --check || fail "--check must accept healthy 0.23.5 install without .hermes/bin/hermes-agent" "$(cat "$test_tmp/output")"
# Deleting ~/.local/bin/hermes-acp triggers launcher repair, which must also pass.
rm -f "$test_home/.local/bin/hermes-acp"
run_cli --now || fail "0.23.5 launcher repair must succeed without .hermes/bin/hermes-agent" "$(cat "$test_tmp/output")"
run_cli --check || fail "--check after 0.23.5 launcher repair must succeed" "$(cat "$test_tmp/output")"

# 2. Symlink at gitignored .hermes/bin must be rejected by both
#    runtime_clean_or_only_patched and launcher repair without touching target (P2 #1).
r75_ext_bin="$test_tmp/r75-ext-bin"
mkdir -p "$r75_ext_bin"
printf 'user-bin-sentinel\n' >"$r75_ext_bin/hermes"
chmod +x "$r75_ext_bin/hermes"
rm -rf "$runtime/.hermes/bin"
ln -s "$r75_ext_bin" "$runtime/.hermes/bin"
rm -f "$test_home/.local/bin/hermes-acp"
if run_cli --check; then
  fail "--check must reject symlinked .hermes/bin"
fi
if run_cli --now; then
  fail "launcher repair must reject symlinked .hermes/bin"
fi
[[ $(cat "$r75_ext_bin/hermes") == "user-bin-sentinel" && ! -e $r75_ext_bin/hermes-acp ]] ||
  fail "symlinked .hermes/bin must not modify target directory during launcher repair"

# 3. Hard-linked .hermes-bootstrap-complete.tmp or .install_method must be
#    rejected before the complete stage without truncating the user file (P2 #2).
new_home round75-hardlink-marker
use_package "$current_release"
mkdir -p "$hermes_home"
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$current_release"
printf 'keep-user-data-intact\n' >"$test_home/user-precious.txt"
ln "$test_home/user-precious.txt" "$runtime/.hermes-bootstrap-complete.tmp"
if run_cli --now; then
  fail "hard-linked .hermes-bootstrap-complete.tmp must refuse bootstrap retry"
fi
[[ $(cat "$test_home/user-precious.txt") == "keep-user-data-intact" ]] ||
  fail "hard-linked .hermes-bootstrap-complete.tmp must not be truncated"
rm -f "$runtime/.hermes-bootstrap-complete.tmp"
ln "$test_home/user-precious.txt" "$runtime/.install_method"
if run_cli --now; then
  fail "hard-linked .install_method must refuse bootstrap retry"
fi
[[ $(cat "$test_home/user-precious.txt") == "keep-user-data-intact" ]] ||
  fail "hard-linked .install_method must not be truncated"

# 4. Pinned renameat2 isolation on safe_unlink_pinned_file + safe_rm_tree_pinned
#    (P2 #3), commit_marker cleanup on unlink failure (P2 #4), and cross-tree
#    hard-link ctime change accepted via SHA-256 (P3 #2).
r75_pin="$test_tmp/r75-pinned"
mkdir -p "$r75_pin/tree1" "$r75_pin/tree2" "$r75_pin/single"
printf 'shared-hardlink-payload\n' >"$r75_pin/tree1/shared.dat"
ln "$r75_pin/tree1/shared.dat" "$r75_pin/tree2/shared.dat"
printf 'original-v1\n' >"$r75_pin/single/target.txt"
bash -c '
  set -e
  _install_lock_fd=""
  source <(sed -n "/^snapshot_tree_manifest()/,/^commit_verified_quarantines()/p" "$1" | sed "\$d")
  # (a) safe_unlink_pinned_file with mismatched inode restores entry untouched and clears marker.
  spec1=$(pinned_entry_spec "$2/single/target.txt")
  printf "replacement-v2\n" >"$2/single/target.tmp"
  mv -f "$2/single/target.tmp" "$2/single/target.txt"
  mk="$2/single/commit.mk"
  rc=0
  safe_unlink_pinned_file "$2/single/target.txt" "$spec1" "$mk" || rc=$?
  [[ $rc == 2 && $(cat "$2/single/target.txt") == "replacement-v2" && ! -s $mk ]] || { echo "MISMATCH_FAIL rc=$rc"; exit 1; }
  # (b) safe_rm_tree_pinned with hard-linked file whose ctime changed when tree1 deleted its link.
  id1=$(stat -c "%d:%i" -- "$2/tree1")
  id2=$(stat -c "%d:%i" -- "$2/tree2")
  snapshot_tree_manifest "$2/tree1" "$id1" "$2/m1.json"
  snapshot_tree_manifest "$2/tree2" "$id2" "$2/m2.json"
  safe_rm_tree_pinned "$2/tree1" "$id1" "$2/m1.json" "$2/mk1"
  safe_rm_tree_pinned "$2/tree2" "$id2" "$2/m2.json" "$2/mk2"
  [[ ! -e $2/tree1 && ! -e $2/tree2 ]] || { echo "HL_FAIL"; exit 1; }
  # (c) safe_rm_tree_pinned with concurrently replaced file restores replacement untouched.
  mkdir -p "$2/tree3/sub"
  printf "old-file\n" >"$2/tree3/sub/f.txt"
  id3=$(stat -c "%d:%i" -- "$2/tree3")
  snapshot_tree_manifest "$2/tree3" "$id3" "$2/m3.json"
  printf "new-user-save\n" >"$2/tree3/sub/f.tmp"
  mv -f "$2/tree3/sub/f.tmp" "$2/tree3/sub/f.txt"
  rc3=0
  safe_rm_tree_pinned "$2/tree3" "$id3" "$2/m3.json" "$2/mk3" || rc3=$?
  [[ $rc3 -ne 0 && $(cat "$2/tree3/sub/f.txt") == "new-user-save" && ! -s $2/mk3 ]] || { echo "TREE3_FAIL rc3=$rc3"; exit 1; }
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r75_pin" ||
  fail "pinned renameat2 verification and hard-link ctime handling must work cleanly"

# 5. restore_quarantine collision must record stranded path in _stranded_restore_paths (P2 #5 / R78 P2 #7).
r75_col="$test_tmp/r75-collision"
mkdir -p "$r75_col/q" "$r75_col/orig"
printf 'stranded\n' >"$r75_col/q/file"
printf 'replacement\n' >"$r75_col/orig/file"
r75_col_out=$(bash -c '
  _install_lock_fd=""
  _failed_quarantine_paths=()
  _stranded_restore_paths=()
  source <(sed -n "/^restore_quarantine()/,/^dirs_writable_for_delete()/p" "$1" | sed "\$d")
  restore_quarantine "$2/q/file" "$2/orig/file" 2>/dev/null || true
  printf "count=%d path=%s failed=%d\n" "${#_stranded_restore_paths[@]}" "${_stranded_restore_paths[0]:-}" "${#_failed_quarantine_paths[@]}"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r75_col")
[[ $r75_col_out == "count=1 path=$r75_col/q/file failed=0" ]] ||
  fail "restore_quarantine collision must record stranded path in _stranded_restore_paths (not _failed_quarantine_paths)" "$r75_col_out"

# 6. Unlinking a clean symlinked hermes-agent must preserve .git/omarchy-desktop-*
#    metadata inside the external target checkout (P2 #6).
new_home round75-symlink-keep-meta
use_package "$current_release"
run_cli --now || fail "round75 symlink meta setup failed" "$(cat "$test_tmp/output")"
mv "$runtime" "$test_home/external-rt"
ln -s "$test_home/external-rt" "$runtime"
[[ -f $test_home/external-rt/.git/omarchy-desktop-managed ]] || fail "setup must have ownership marker"
touch "$test_tmp/package-installed"
run_remove || fail "removing symlinked managed runtime must succeed" "$(cat "$test_tmp/output")"
[[ ! -L $runtime && -d $test_home/external-rt && -f $test_home/external-rt/.git/omarchy-desktop-managed ]] ||
  fail "unlinking symlinked hermes-agent must preserve external checkout and its .git/omarchy-desktop-managed"

# 7. Active gateway running through symlinked hermes-agent must refuse removal
#    instead of unlinking the symlink beneath it (P2 #7).
new_home round75-symlink-active-gw
use_package "$current_release"
run_cli --now || fail "round75 symlink active gw setup failed" "$(cat "$test_tmp/output")"
mv "$runtime" "$test_home/ext-gw-rt"
ln -s "$test_home/ext-gw-rt" "$runtime"
mkdir -p "$test_home/.config/systemd/user"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
sleep 60 &
r75_sym_pid=$!
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r75-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  echo "active"; exit 0
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"; exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway.service"* ]]; then
  echo "InvocationID=r75sym1"
  echo "MainPID=$r75_sym_pid"
  echo "ControlGroup="
  echo "SubState=running"
  echo "Transient=no"
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy="
  echo "RequisiteOf="
  echo "UpheldBy="
  echo "Id=hermes-gateway.service"
  echo "Names=hermes-gateway.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway.service"
  echo "DropInPaths="
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
if run_remove; then
  mv "$test_tmp/bin/systemctl.r75-orig" "$test_tmp/bin/systemctl"
  kill "$r75_sym_pid" 2>/dev/null || true
  wait "$r75_sym_pid" 2>/dev/null || true
  fail "active gateway running through symlinked hermes-agent must refuse removal"
fi
mv "$test_tmp/bin/systemctl.r75-orig" "$test_tmp/bin/systemctl"
kill "$r75_sym_pid" 2>/dev/null || true
wait "$r75_sym_pid" 2>/dev/null || true
[[ -L $runtime && -f $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  fail "symlinked hermes-agent and unit must survive refusal"
grep -q "executes through the symlink" "$test_tmp/output" ||
  fail "refusal message must explain symlinked gateway execution" "$(cat "$test_tmp/output")"

# 8. Late EnvironmentFile edit in surviving $hermes_home/.env during runtime-only
#    commit-delete must restore the unit and its .wants link (P2 #8).
r75_envf="$test_tmp/r75-late-envfile"
mkdir -p "$r75_envf/home" "$r75_envf/units/default.target.wants" "$r75_envf/units/.hermes-units-removing.test"
printf 'GW_BIN=%s\n' "$runtime/.hermes/bin/hermes" >"$r75_envf/home/.env"
cat >"$r75_envf/units/.hermes-units-removing.test/hermes-env.service" <<UNIT
[Service]
EnvironmentFile=$r75_envf/home/.env
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
ln -s ../hermes-env.service "$r75_envf/units/.hermes-units-removing.test/link.1.hermes-env.service"
bash -c '
  unit_dir="$2"
  hermes_home="$3"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime="$resolved_home/hermes-agent"
  runtime_install_id="0000000000000000"
  HOME="$4"
  XDG_CONFIG_HOME="$2/../.."
  _install_lock_fd=""
  _data_delete_includes_slot=""
  _quarantine_units="$2/.hermes-units-removing.test"
  _quarantine_units_id=$(stat -c "%d:%i" -- "$_quarantine_units")
  _quarantine_unit_names=("hermes-env.service")
  _quarantine_xdev_unit_names=()
  _quarantine_unit_baks=()
  _quarantine_unit_bak_specs=()
  _quarantine_unit_links_src=("link.1.hermes-env.service")
  _quarantine_unit_links_dst=("$unit_dir/default.target.wants/hermes-env.service")
  _quarantine_unit_links_owner=("$unit_dir/hermes-env.service")
  _quarantine_unit_links_inst=("")
  _quarantine_unit_links_ufile=("$unit_dir/hermes-env.service")
  _quarantine_xdev_link_dirs=()
  _quarantine_xdev_link_src=()
  _quarantine_xdev_link_dst=()
  _quarantine_xdev_link_specs=()
  _quarantine_xdev_link_owner=()
  _quarantine_xdev_link_cfg_fp=()
  _quarantine_xdev_link_inst=()
  _quarantine_xdev_link_ufile=()
  _stopped_gateway_units=()
  _stopped_gateway_files=()
  _stopped_gateway_fps=()
  _stopped_gateway_rt_fps=()
  _stopped_gateway_exec_fps=()
  _failed_quarantine_paths=()
  source <(sed -n "/^restore_quarantine()/,/^dirs_writable_for_delete()/p" "$1" | sed "\$d")
  source <(sed -n "/^pinned_entry_spec()/,/^commit_verified_quarantines()/p" "$1" | sed "\$d")
  source <(sed -n "/^gateway_unit_fingerprint()/,/^verified_gateway_main_pids()/p" "$1" | sed "\$d")
  source <(sed -n "/^stop_gateway_units()/,/^# Before dropping the package/p" "$1" | sed "\$d")
  sp_u=$(pinned_entry_spec "$_quarantine_units/hermes-env.service")
  sp_l=$(pinned_entry_spec "$_quarantine_units/link.1.hermes-env.service")
  u_cfg=$(gateway_unit_fingerprint "$_quarantine_units/hermes-env.service" "$unit_dir/hermes-env.service" "" runtime)
  _quarantine_unit_specs=("hermes-env.service|${sp_u}")
  _quarantine_unit_cfg_fps=("$u_cfg")
  _quarantine_unit_inst_cfgs=("")
  _quarantine_unit_links_specs=("link.1.hermes-env.service|${sp_l}")
  _quarantine_unit_links_cfg_fp=("$u_cfg")
  # Late edit to surviving $hermes_home/.env after staging.
  printf "GW_BIN=/opt/standalone/hermes\n" >"$hermes_home/.env"
  stop_gateway_units true commit-delete
  [[ -f $unit_dir/hermes-env.service && -L $unit_dir/default.target.wants/hermes-env.service ]]
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r75_envf/units" "$r75_envf/home" "$test_home" ||
  fail "late edit to surviving hermes_home/.env must restore unit and enablement link in commit-delete"

# 9. Active transient gateway (Transient=yes) must refuse removal without
#    stopping the transient unit (which systemd garbage-collects on stop and
#    cannot restore on rollback), and removal succeeds once it is inactive.
new_home round75-transient-defer
use_package "$current_release"
run_cli --now || fail "round75 transient setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
cat >"$test_home/.config/systemd/user/hermes-gateway-transient.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
r75_tr_log="$test_tmp/r75-transient-stops.log"
r75_tr_inactive="$test_tmp/r75-transient-inactive"
rm -f "$r75_tr_log" "$r75_tr_inactive"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r75-tr"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway-transient.service" ]]; then
  if [[ -f "$r75_tr_inactive" ]]; then
    echo "inactive"; exit 3
  fi
  echo "active"; exit 0
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"; exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway-transient.service"* ]]; then
  echo "InvocationID=r75tr1"
  echo "MainPID=0"
  echo "ControlGroup="
  echo "SubState=running"
  echo "Transient=yes"
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy="
  echo "RequisiteOf="
  echo "UpheldBy="
  echo "Id=hermes-gateway-transient.service"
  echo "Names=hermes-gateway-transient.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway-transient.service"
  echo "DropInPaths="
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway-transient.service" ]]; then
  printf 'stopped\n' >>"$r75_tr_log"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
if run_remove; then
  mv "$test_tmp/bin/systemctl.r75-tr" "$test_tmp/bin/systemctl"
  fail "active transient gateway must refuse removal instead of stopping it irreversibly"
fi
[[ ! -e $r75_tr_log ]] || {
  mv "$test_tmp/bin/systemctl.r75-tr" "$test_tmp/bin/systemctl"
  fail "active transient gateway must NOT be stopped during refused removal"
}
grep -Fq "systemctl --user stop hermes-gateway-transient.service" "$test_tmp/output" || {
  mv "$test_tmp/bin/systemctl.r75-tr" "$test_tmp/bin/systemctl"
  fail "active transient gateway refusal must instruct systemctl --user stop" "$(cat "$test_tmp/output")"
}
: >"$r75_tr_inactive"
run_remove || {
  mv "$test_tmp/bin/systemctl.r75-tr" "$test_tmp/bin/systemctl"
  fail "removal with transient gateway must succeed once the transient unit is stopped" "$(cat "$test_tmp/output")"
}
mv "$test_tmp/bin/systemctl.r75-tr" "$test_tmp/bin/systemctl"
[[ ! -e $runtime ]] || fail "runtime should be removed after transient gateway is stopped"

# 10. gateway_exec_fingerprint handles env --chdir DIR and env -a NAME (P2 #10).
r75_chdir="$test_tmp/r75-env-chdir"
mkdir -p "$r75_chdir/sub"
printf 'print("v1")\n' >"$r75_chdir/sub/gw.py"
printf '[Service]\nExecStart=/usr/bin/env --chdir "%s" -a custom-gw /usr/bin/python3 gw.py\n' "$r75_chdir/sub" >"$r75_chdir/gw.service"
r75_cfp1=$(bash -c '
  _install_lock_fd=""
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$1" | sed "\$d")
  gateway_exec_fingerprint "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r75_chdir/gw.service")
printf 'print("v2-edited")\n' >"$r75_chdir/sub/gw.py"
r75_cfp2=$(bash -c '
  _install_lock_fd=""
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$1" | sed "\$d")
  gateway_exec_fingerprint "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r75_chdir/gw.service")
[[ -n $r75_cfp1 && -n $r75_cfp2 && $r75_cfp1 != "$r75_cfp2" ]] ||
  fail "gateway_exec_fingerprint must detect edits to scripts behind env --chdir and env -a"

# 11. Unit reporting inactive after stop while a pre-stop process survives
#     (KillMode=process/none) must refuse removal (P2 #11), and Python launched
#     with custom argv[0] (`exec -a`) must classify as owned Python (P3 #1).
new_home round75-killmode-argv0
use_package "$current_release"
run_cli --now || fail "round75 killmode setup failed" "$(cat "$test_tmp/output")"
# Launch a Python process with custom argv[0] running a Hermes gateway entrypoint inside $runtime.
mkdir -p "$runtime/gateway"
printf 'import time\ntime.sleep(60)\n' >"$runtime/gateway/run.py"
bash -c 'cd "$1" && exec -a custom-hermes-gw /usr/bin/python3 "$1/gateway/run.py"' _ "$runtime" &
r75_argv0_pid=$!
sleep 0.2
bash -c '
  _install_lock_fd=""
  hermes_home="$2"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  HOME="$3"
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  hermes_holders verify-pids owned "$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$hermes_home" "$test_home" "$r75_argv0_pid" || {
  kill "$r75_argv0_pid" 2>/dev/null || true
  wait "$r75_argv0_pid" 2>/dev/null || true
  fail "Python gateway with custom argv[0] (exec -a) must classify as owned"
}
kill "$r75_argv0_pid" 2>/dev/null || true
wait "$r75_argv0_pid" 2>/dev/null || true
rm -rf "$runtime/gateway"
# Now spawn the real unmodified .hermes/bin/hermes launcher with --test-sleep
# so runtime_owned=true and KillMode=process/none survival check runs end-to-end.
rm -f "$test_tmp/r75-km-pidfile"
"$runtime/.hermes/bin/hermes" --test-sleep "$test_tmp/r75-km-pidfile" &
r75_km_job=$!
for _ in $(seq 1 50); do
  [[ -s $test_tmp/r75-km-pidfile ]] && break
  sleep 0.05
done
r75_km_pid=$(cat "$test_tmp/r75-km-pidfile")
mkdir -p "$test_home/.config/systemd/user"
cat >"$test_home/.config/systemd/user/hermes-gateway-killmode.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
r75_km_stopped="$test_tmp/r75-km-stopped"
rm -f "$r75_km_stopped"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r75-km"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway-killmode.service" ]]; then
  if [[ -f "$r75_km_stopped" ]]; then
    echo "inactive"; exit 3
  fi
  echo "active"; exit 0
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"; exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway-killmode.service"* ]]; then
  echo "InvocationID=r75km1"
  echo "MainPID=$r75_km_pid"
  echo "ControlGroup="
  echo "SubState=running"
  echo "Transient=no"
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy="
  echo "RequisiteOf="
  echo "UpheldBy="
  echo "Id=hermes-gateway-killmode.service"
  echo "Names=hermes-gateway-killmode.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway-killmode.service"
  echo "DropInPaths="
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway-killmode.service" ]]; then
  # Simulate KillMode=process/none: unit reports inactive without killing process!
  touch "$r75_km_stopped"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
if run_remove; then
  mv "$test_tmp/bin/systemctl.r75-km" "$test_tmp/bin/systemctl"
  kill "$r75_km_pid" 2>/dev/null || true
  wait "$r75_km_job" 2>/dev/null || true
  fail "unit reporting inactive while pre-stop process survives must refuse removal"
fi
mv "$test_tmp/bin/systemctl.r75-km" "$test_tmp/bin/systemctl"
kill "$r75_km_pid" 2>/dev/null || true
wait "$r75_km_job" 2>/dev/null || true
grep -q "stopped with surviving process" "$test_tmp/output" ||
  fail "surviving pre-stop process refusal must report surviving process" "$(cat "$test_tmp/output")"

# 12. Real end-to-end installer repin CAS rollback test (P3 #3):
#     (a) Inject a concurrent commit right BEFORE `checkout --detach` -> the
#         installer detects it via reflog and rolls HEAD back to that commit.
#     (b) Inject a concurrent commit right AFTER `checkout --detach` -> the
#         installer detects HEAD != release_commit and leaves it intact.
#     (c) Inject a concurrent commit before detach AND a second concurrent commit
#         right before the installer's rollback `update-ref` -> proves the
#         installer's rollback uses compare-and-swap and refuses to clobber the
#         newer commit.
new_home round75-repin-cas
use_package "$current_release"
# Leave an unseeded pending checkout so advancing the package triggers repin.
if OMARCHY_TEST_PRODUCTS_FAIL=1 run_cli --now; then
  fail "round75 repin cas initial products failure should fail"
fi
r75_old_commit=$(git -C "$runtime" rev-parse HEAD)
# Add new commits on seed: target release commit + two concurrent race commits.
printf '# r75 repin target\n' >>"$test_tmp/seed/hermes_cli/main.py"
git -C "$test_tmp/seed" add hermes_cli/main.py
git -C "$test_tmp/seed" -c user.name=Test -c user.email=test@example.com commit -q -m "r75 repin target"
r75_new_commit=$(git -C "$test_tmp/seed" rev-parse HEAD)
printf '# r75 concurrent commit 1\n' >>"$test_tmp/seed/README.md"
git -C "$test_tmp/seed" add README.md
git -C "$test_tmp/seed" -c user.name=Test -c user.email=test@example.com commit -q -m "r75 concurrent commit 1"
r75_race_commit=$(git -C "$test_tmp/seed" rev-parse HEAD)
printf '# r75 concurrent commit 2\n' >>"$test_tmp/seed/README.md"
git -C "$test_tmp/seed" add README.md
git -C "$test_tmp/seed" -c user.name=Test -c user.email=test@example.com commit -q -m "r75 concurrent commit 2"
r75_race_commit2=$(git -C "$test_tmp/seed" rev-parse HEAD)
git -C "$runtime" fetch -q origin
use_package "$r75_new_commit"
r75_git_wrap="$test_tmp/r75-git-wrap"
mkdir -p "$r75_git_wrap"
real_git=$(command -v git)
cat >"$r75_git_wrap/git" <<MOCK
#!/bin/bash
if [[ ( \${R75_RACE_PHASE:-} == "before-detach" || \${R75_RACE_PHASE:-} == "cas-conflict" ) && \$* == *"--no-overwrite-ignore --detach"* && ! -f "$r75_git_wrap/fired-before" ]]; then
  touch "$r75_git_wrap/fired-before"
  "$real_git" -C "$runtime" -c core.logAllRefUpdates=always checkout -q --detach "$r75_race_commit"
fi
if [[ \${R75_RACE_PHASE:-} == "cas-conflict" && \$* == *"omarchy repin rollback"* && ! -f "$r75_git_wrap/fired-cas" ]]; then
  touch "$r75_git_wrap/fired-cas"
  "$real_git" -C "$runtime" -c core.logAllRefUpdates=always checkout -q --detach "$r75_race_commit2"
fi
"$real_git" "\$@"
rc=\$?
if [[ \${R75_RACE_PHASE:-} == "after-detach" && \$* == *"--no-overwrite-ignore --detach"* && ! -f "$r75_git_wrap/fired-after" ]]; then
  touch "$r75_git_wrap/fired-after"
  "$real_git" -C "$runtime" -c core.logAllRefUpdates=always checkout -q --detach "$r75_race_commit"
fi
exit \$rc
MOCK
chmod +x "$r75_git_wrap/git"
# (a) Concurrent commit before detach -> installer rolls back to $r75_race_commit.
rm -f "$r75_git_wrap/fired-before" "$r75_git_wrap/fired-after" "$r75_git_wrap/fired-cas"
if R75_RACE_PHASE=before-detach PATH="$r75_git_wrap:$test_tmp/bin:/usr/bin:/bin" \
  HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" XDG_DATA_HOME="$test_home/.local/share" \
  XDG_STATE_HOME="$test_home/.local/state" XDG_CACHE_HOME="$test_home/.cache" \
  HERMES_HOME="$hermes_home" OMARCHY_TEST_ROOT="$test_tmp" \
  OMARCHY_TEST_RELEASE_COMMIT="$r75_new_commit" \
  "$test_tmp/bin/omarchy-install-hermes-cli" --now >"$test_tmp/output" 2>&1; then
  fail "repin with pre-detach concurrent commit must abort"
fi
[[ -f $r75_git_wrap/fired-before && $(git -C "$runtime" rev-parse HEAD) == "$r75_race_commit" ]] ||
  fail "installer rollback must restore pre-detach concurrent commit ($r75_race_commit), got $(git -C "$runtime" rev-parse HEAD)"
# (b) Concurrent commit after detach -> installer leaves $r75_race_commit intact.
git -C "$runtime" checkout -q --detach "$r75_old_commit"
rm -f "$r75_git_wrap/fired-before" "$r75_git_wrap/fired-after" "$r75_git_wrap/fired-cas"
if R75_RACE_PHASE=after-detach PATH="$r75_git_wrap:$test_tmp/bin:/usr/bin:/bin" \
  HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" XDG_DATA_HOME="$test_home/.local/share" \
  XDG_STATE_HOME="$test_home/.local/state" XDG_CACHE_HOME="$test_home/.cache" \
  HERMES_HOME="$hermes_home" OMARCHY_TEST_ROOT="$test_tmp" \
  OMARCHY_TEST_RELEASE_COMMIT="$r75_new_commit" \
  "$test_tmp/bin/omarchy-install-hermes-cli" --now >"$test_tmp/output" 2>&1; then
  fail "repin with post-detach concurrent commit must abort"
fi
[[ -f $r75_git_wrap/fired-after && $(git -C "$runtime" rev-parse HEAD) == "$r75_race_commit" ]] ||
  fail "installer must leave post-detach concurrent commit ($r75_race_commit) intact, got $(git -C "$runtime" rev-parse HEAD)"
# (c) Concurrent commit before detach AND second commit right before rollback
#     update-ref -> CAS must refuse to overwrite $r75_race_commit2!
git -C "$runtime" checkout -q --detach "$r75_old_commit"
rm -f "$r75_git_wrap/fired-before" "$r75_git_wrap/fired-after" "$r75_git_wrap/fired-cas"
if R75_RACE_PHASE=cas-conflict PATH="$r75_git_wrap:$test_tmp/bin:/usr/bin:/bin" \
  HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" XDG_DATA_HOME="$test_home/.local/share" \
  XDG_STATE_HOME="$test_home/.local/state" XDG_CACHE_HOME="$test_home/.cache" \
  HERMES_HOME="$hermes_home" OMARCHY_TEST_ROOT="$test_tmp" \
  OMARCHY_TEST_RELEASE_COMMIT="$r75_new_commit" \
  "$test_tmp/bin/omarchy-install-hermes-cli" --now >"$test_tmp/output" 2>&1; then
  fail "repin with CAS conflict during rollback must abort"
fi
[[ -f $r75_git_wrap/fired-before && -f $r75_git_wrap/fired-cas && $(git -C "$runtime" rev-parse HEAD) == "$r75_race_commit2" ]] ||
  fail "installer CAS rollback must NOT clobber newer commit ($r75_race_commit2), got $(git -C "$runtime" rev-parse HEAD)"
# Restore seed/package release to current_release for any subsequent tests.
git -C "$test_tmp/seed" reset -q --hard "$current_release"
use_package "$current_release"

pass "Round 75 regressions (real 0.23.5 launcher contract without .hermes/bin/hermes-agent, symlinked .hermes/bin guard, hard-linked bootstrap marker guard, renameat2 pinned unlink isolation, cross-tree hard-link ctime SHA-256 verification, restore_quarantine collision tracking, preserved external metadata on symlinked checkout unlink, active gateway through symlinked checkout refusal, late surviving .env commit-delete restoration, deferred transient gateway stop, env --chdir/-a exec fingerprint, KillMode surviving process check, custom argv[0] Python classification, real end-to-end installer repin CAS rollback)"

# Round 76 regressions:
# 1. Missing ~/.local/bin/hermes-agent on 0.23.5 (with no .hermes/bin/hermes-agent)
#    must fail --check and be repaired by --now (P3 #1), and a writable FIFO at
#    ~/.bashrc must never hang --now while holding the install lock (P3 #3).
new_home round76-missing-agent-and-fifo-bashrc
use_package "$current_release"
run_cli --now || fail "round76 setup failed" "$(cat "$test_tmp/output")"
rm -f "$test_home/.local/bin/hermes-agent"
if run_cli --check; then
  fail "--check must fail when ~/.local/bin/hermes-agent is missing on 0.23.5"
fi
run_cli --now || fail "--now must repair missing ~/.local/bin/hermes-agent on 0.23.5" "$(cat "$test_tmp/output")"
[[ -x $test_home/.local/bin/hermes-agent ]] && grep -Fq -- '--run-module run_agent' "$test_home/.local/bin/hermes-agent" ||
  fail "repaired ~/.local/bin/hermes-agent must invoke --run-module run_agent"
rm -f "$test_home/.bashrc"
mkfifo "$test_home/.bashrc"
timeout 10 env HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" XDG_DATA_HOME="$test_home/.local/share" \
  XDG_STATE_HOME="$test_home/.local/state" XDG_CACHE_HOME="$test_home/.cache" \
  HERMES_HOME="$hermes_home" OMARCHY_TEST_ROOT="$test_tmp" SHELL=/bin/bash \
  PATH="$test_tmp/bin:/usr/bin:/bin" \
  "$test_tmp/bin/omarchy-install-hermes-cli" --now >"$test_tmp/output" 2>&1 ||
  fail "writable FIFO at ~/.bashrc must not hang omarchy-install-hermes-cli --now" "$(cat "$test_tmp/output")"
[[ -p $test_home/.bashrc ]] || fail "FIFO at ~/.bashrc must stay untouched"

# 2. In-place user comment edit to a newly published launcher must NOT be
#    discarded by restore_publish_rollback (P3 #2).
r76_rb="$test_tmp/r76-launcher-edit"
mkdir -p "$r76_rb/.local/bin" "$r76_rb/staging" "$r76_rb/rt/.hermes/bin"
printf '#!/bin/sh\necho ok\n' >"$r76_rb/rt/.hermes/bin/hermes"
chmod +x "$r76_rb/rt/.hermes/bin/hermes"
printf '#!/bin/sh\nexec "%s/rt/.hermes/bin/hermes" "$@"\n' "$r76_rb" >"$r76_rb/.local/bin/hermes"
chmod +x "$r76_rb/.local/bin/hermes"
printf '#!/bin/sh\necho previous-foreign\n' >"$r76_rb/staging/hermes"
chmod +x "$r76_rb/staging/hermes"
r76_rb_out=$(bash -c '
  HOME="$2"
  runtime="$2/rt"
  _publish_rollback_dir="$2/staging"
  _publish_rollback_active=1
  _publish_started=1
  _publish_touched=" hermes "
  _publish_child=""
  _publish_child_reaped=0
  _publish_late_backup=""
  command_backup=""
  declare -A _publish_installed_ids=()
  source <(sed -n "/^launcher_matches_exec()/,/^ours()/p" "$1" | sed "\$d")
  source <(sed -n "/^same_entry()/,/^runtime_git_dir()/p" "$1" | sed "\$d")
  _publish_installed_ids["hermes"]=$(launcher_pin_id "$HOME/.local/bin/hermes")
  # User adds an in-place comment to the launcher before rollback runs.
  printf "# user custom note\n" >>"$HOME/.local/bin/hermes"
  restore_publish_rollback
  grep -Fq "user custom note" "$HOME/.local/bin/hermes" && echo KEPT || echo LOST
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$r76_rb")
[[ $r76_rb_out == "KEPT" ]] ||
  fail "restore_publish_rollback must preserve in-place user comment edits to a published launcher" "$r76_rb_out"

# 3. Stock Hermes 0.23.5 detached Desktop gateway (`spawn_unmanaged_gateway`)
#    is classified as owned and cleanly stopped during removal (P2 #1).
r76_env_hex="4e147b2038b143b0b7fab2bf42ea1c7b"
r76_det_rt="$test_tmp/r76-det-home"
mkdir -p "$r76_det_rt/hermes-agent/hermes_cli" "$r76_det_rt/logs"
r76_det_id=$(printf '%s' "$(realpath -- "$r76_det_rt/hermes-agent")" | sha256sum | cut -c1-16)
r76_det_venv="$r76_det_rt/installs/$r76_det_id/environments/$r76_env_hex/venv"
mkdir -p "$r76_det_venv/bin"
ln -s /usr/bin/python3 "$r76_det_venv/bin/python"
printf 'home = /usr/bin\n' >"$r76_det_venv/pyvenv.cfg"
: >"$r76_det_rt/hermes-agent/hermes_cli/__init__.py"
printf 'import time\ntime.sleep(60)\n' >"$r76_det_rt/hermes-agent/hermes_cli/main.py"
rm -f "$test_tmp/r76-det-pid2"
python3 - "$r76_det_venv/bin/python" "$r76_det_rt/hermes-agent" "$r76_det_rt" "$test_tmp/r76-det-pid2" <<'PY'
import os, subprocess, sys
py, rt, hh, pidf = sys.argv[1:5]
env = dict(os.environ)
env.pop('PYTHONPATH', None)
env.pop('PYTHONHOME', None)
env['HERMES_HOME'] = hh
env['HERMES_GATEWAY_DETACHED'] = '1'
with open(os.path.join(hh, 'logs', 'gateway-stdio.log'), 'ab', buffering=0) as logf:
    p = subprocess.Popen(
        [py, '-m', 'hermes_cli.main', '--profile', 'default', 'gateway', 'run', '--quiet'],
        cwd=rt, env=env, stdin=subprocess.DEVNULL, stdout=logf, stderr=logf,
        start_new_session=True, close_fds=True,
    )
    with open(pidf, 'w') as f:
        f.write(f'{p.pid}\n')
PY
read -r r76_det_pid2 <"$test_tmp/r76-det-pid2"
sleep 0.2
bash -c '
  _install_lock_fd=""
  hermes_home="$2"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  HOME="$3"
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  hermes_holders verify-pids owned "$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r76_det_rt" "$test_home" "$r76_det_pid2" || {
  kill "$r76_det_pid2" 2>/dev/null || true
  fail "detached 0.23.5 Desktop gateway (spawn_unmanaged_gateway) must classify as owned"
}
kill "$r76_det_pid2" 2>/dev/null || true

# 4. Stale/user-fetched topic tracking ref under refs/remotes/origin/* AND
#    repointed remote.origin.url must NOT be auto-deleted (P2 #3).
new_home round76-stale-origin-ref
use_package "$current_release"
run_cli --now || fail "round76 stale origin ref setup failed" "$(cat "$test_tmp/output")"
# Commit a local branch, copy it into a topic tracking ref refs/remotes/origin/wip-topic,
# then drop the local branch so only the stale topic tracking ref holds the commit.
git -C "$runtime" checkout -q -b r76-tmp-topic
printf '# unique topic work\n' >>"$runtime/README.md"
git -C "$runtime" add README.md
git -C "$runtime" -c user.name=Test -c user.email=test@example.com commit -q -m "r76 unique topic work"
r76_topic_sha=$(git -C "$runtime" rev-parse HEAD)
git -C "$runtime" update-ref refs/remotes/origin/wip-topic "$r76_topic_sha"
git -C "$runtime" checkout -q --detach "$current_release"
git -C "$runtime" branch -q -D r76-tmp-topic
touch "$test_tmp/package-installed"
run_remove || fail "removal with stale topic tracking ref must run" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "stale topic tracking ref refs/remotes/origin/wip-topic must block automatic runtime deletion"
# Clean topic ref, verify repointing remote.origin.url ALSO blocks automatic deletion.
git -C "$runtime" update-ref -d refs/remotes/origin/wip-topic
git -C "$runtime" reflog expire --expire=now --all
git -C "$runtime" remote set-url origin "https://example.com/user-fork/hermes-agent.git"
touch "$test_tmp/package-installed"
run_remove || fail "removal with repointed remote.origin.url must run" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "repointed remote.origin.url must block automatic runtime deletion"

# 5. Signal-safe renameat2 isolation in safe_rm_tree_pinned / safe_unlink_pinned_file
#    (P2 #2) and child directory rmdir isolation (P3 #4).
r76_sig="$test_tmp/r76-sig"
mkdir -p "$r76_sig/tree/sub"
printf 'keep-on-sig\n' >"$r76_sig/tree/sub/a.txt"
bash -c '
  set -e
  _install_lock_fd=""
  source <(sed -n "/^snapshot_tree_manifest()/,/^commit_verified_quarantines()/p" "$1" | sed "\$d")
  id=$(stat -c "%d:%i" -- "$2/tree")
  snapshot_tree_manifest "$2/tree" "$id" "$2/m.json"
  safe_rm_tree_pinned "$2/tree" "$id" "$2/m.json" "$2/mk"
  [[ ! -e $2/tree && -s $2/mk ]] || { echo "RM_TREE_FAIL"; exit 1; }
  # Verify no leftover .hermes-unlinking.* staging directory remains.
  shopt -s dotglob nullglob
  left=("$2"/.hermes-unlinking.*)
  (( ${#left[@]} == 0 )) || { echo "LEFTOVER_STAGE: ${left[*]}"; exit 1; }
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r76_sig" ||
  fail "signal-guarded renameat2 tree and child-dir rmdir must clean up cleanly"

# 6. Pre-stop InvocationID race after gateway_exec_fingerprint must refuse to
#    stop the replacement invocation (P2 #4).
new_home round76-prestop-inv-race
use_package "$current_release"
run_cli --now || fail "round76 prestop inv race setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
r76_inv_cnt="$test_tmp/r76-inv-count"
r76_inv_stopped="$test_tmp/r76-inv-stopped"
rm -f "$r76_inv_cnt" "$r76_inv_stopped"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r76-inv"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  echo "active"; exit 0
elif [[ \$2 == "is-active" ]]; then
  echo "inactive"; exit 3
elif [[ \$2 == "show" && \$* == *"hermes-gateway.service"* ]]; then
  n=0
  [[ -f "$r76_inv_cnt" ]] && n=\$(cat "$r76_inv_cnt")
  n=\$(( n + 1 ))
  printf '%s\n' "\$n" >"$r76_inv_cnt"
  # On the final pre-stop show call (after gateway_exec_fingerprint), simulate a
  # retargeted replacement invocation with a new InvocationID.
  inv="r76inv1"
  if [[ \$* == *"-p InvocationID"* && \$* != *"-p NeedDaemonReload"* && \$* != *"-p Transient"* ]]; then
    inv="r76inv-REPLACED"
  fi
  echo "InvocationID=\$inv"
  echo "MainPID=0"
  echo "ControlGroup="
  echo "SubState=running"
  echo "Transient=no"
  echo "ConsistsOf="
  echo "PropagatesStopTo="
  echo "BoundBy="
  echo "RequiredBy="
  echo "RequisiteOf="
  echo "UpheldBy="
  echo "Id=hermes-gateway.service"
  echo "Names=hermes-gateway.service"
  echo "NeedDaemonReload=no"
  echo "FragmentPath=$test_home/.config/systemd/user/hermes-gateway.service"
  echo "DropInPaths="
  exit 0
elif [[ \$2 == "stop" && \$3 == "hermes-gateway.service" ]]; then
  touch "$r76_inv_stopped"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
if run_remove; then
  mv "$test_tmp/bin/systemctl.r76-inv" "$test_tmp/bin/systemctl"
  fail "changed InvocationID right before stop must refuse removal"
fi
mv "$test_tmp/bin/systemctl.r76-inv" "$test_tmp/bin/systemctl"
[[ ! -e $r76_inv_stopped ]] ||
  fail "replacement invocation must NOT receive systemctl stop"
grep -q "changed before stopping" "$test_tmp/output" ||
  fail "refusal message must report changed service before stopping" "$(cat "$test_tmp/output")"

pass "Round 76 regressions (detached 0.23.5 Desktop gateway attribution, signal-guarded renameat2 unlink & child-dir rmdir, stale origin topic ref & repointed origin URL guard, pre-stop InvocationID ordering, missing 0.23.5 hermes-agent readiness & repair, SHA-256 launcher rollback preservation, FIFO-safe shell PATH wiring)"

# Round 77 regressions:
# 1. Linked unit pointing outside systemd search paths (`other.service ->
#    /ext/hermes-gateway.service`) must NOT be treated as a reverse alias of
#    standalone `~/.config/systemd/user/hermes-gateway.service` (P2 #1), and a
#    template-wide drop-in (`hermes-gateway@.service.d/`) must NOT yield bare
#    `hermes-gateway@.service` in `discover_template_instances` (P2 #2).
new_home round77-linked-unit-and-template-dropin
use_package "$current_release"
run_cli --now || fail "round77 systemd setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/other.service.d" \
  "$test_home/.config/systemd/user/hermes-gateway@.service.d" \
  "$test_home/external-units"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart=/opt/standalone/hermes gateway run
UNIT
cat >"$test_home/external-units/hermes-gateway.service" <<UNIT
[Service]
ExecStart=/opt/other/app
UNIT
ln -s "$test_home/external-units/hermes-gateway.service" "$test_home/.config/systemd/user/other.service"
cat >"$test_home/.config/systemd/user/other.service.d/override.conf" <<UNIT
[Service]
ExecStart=
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cat >"$test_home/.config/systemd/user/hermes-gateway@.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cat >"$test_home/.config/systemd/user/hermes-gateway@.service.d/override.conf" <<UNIT
[Service]
Environment=TEMPLATE_WIDE=1
UNIT
touch "$test_tmp/package-installed"
run_remove || fail "removal with template-wide drop-in and unrelated linked unit must succeed" "$(cat "$test_tmp/output")"
[[ -f $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  fail "standalone hermes-gateway.service must NOT inherit drop-in from linked unit outside search roots"
[[ ! -e $test_home/.config/systemd/user/hermes-gateway@.service ]] ||
  fail "owned template unit with template-wide .service.d must still be removed cleanly"

# 2. Active git bisect session and saved git rerere cache with clean worktree
#    must block automatic runtime deletion (P2 #3), and symlinked ownership
#    markers must be rejected by desktop_runtime_owned/pending (P3 #4).
new_home round77-bisect-rerere-and-symlink-marker
use_package "$current_release"
run_cli --now || fail "round77 bisect setup failed" "$(cat "$test_tmp/output")"
printf 'main\n' >"$runtime/.git/BISECT_START"
touch "$test_tmp/package-installed"
run_remove || fail "removal with active git bisect must run" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "active git bisect session must block automatic runtime deletion"
rm -f "$runtime/.git/BISECT_START"
mkdir -p "$runtime/.git/rr-cache/deadbeef"
printf 'saved-resolution\n' >"$runtime/.git/rr-cache/deadbeef/preimage"
touch "$test_tmp/package-installed"
run_remove || fail "removal with saved git rerere cache must run" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "saved git rerere cache must block automatic runtime deletion"
rm -rf "$runtime/.git/rr-cache"
printf 'foreign-marker\n' >"$test_home/foreign-marker"
rm -f "$runtime/.git/omarchy-desktop-managed"
ln -s "$test_home/foreign-marker" "$runtime/.git/omarchy-desktop-managed"
touch "$test_tmp/package-installed"
run_remove || fail "removal with symlinked ownership marker must run" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "symlinked .git/omarchy-desktop-managed must NOT authorize automatic deletion"

# 3. Inline 0.23.5 bootstrap `--run-module <non-hermes>` must be refused as
#    foreign rather than classified as Hermes, while `--run-module run_agent`
#    classifies as owned (P2 #4).
new_home round77-run-module-filter
use_package "$current_release"
run_cli --now || fail "round77 run-module setup failed" "$(cat "$test_tmp/output")"
r77_code=$(/usr/bin/python3 - "$runtime" <<'PY'
import sys
from pathlib import Path
rt = Path(sys.argv[1]).resolve()
sys.path.insert(0, str(rt))
from hermes_cli._launchers import _launcher_script
print(_launcher_script('hermes', rt, None), end='')
PY
)
# Spawn an inline bootstrap process with `--run-module http.server` (sleeping
# inside --test-sleep so argv carries --run-module http.server while alive).
rm -f "$test_tmp/r77-mod-pid"
/usr/bin/python3 -I -c "$r77_code" --test-sleep "$test_tmp/r77-mod-pid" &
r77_ok_job=$!
for _ in $(seq 1 50); do
  [[ -s $test_tmp/r77-mod-pid ]] && break
  sleep 0.05
done
r77_ok_pid=$(cat "$test_tmp/r77-mod-pid")
# Also test --run-module with a non-Hermes module name via a clean sleeping run:
# replace seed main.py's inline script? No, just spawn python3 -I -c "$r77_code"
# after patching runtime's _launchers? Wait: _launcher_script in seed runs main()
# which only checks argv[1]=='--test-sleep'; let's test BOTH via classify_process
# using a helper script with --run-module http.server vs --run-module run_agent!
kill "$r77_ok_pid" 2>/dev/null || true
wait "$r77_ok_job" 2>/dev/null || true
r77_mod_rt="$test_tmp/r77-mod-home"
mkdir -p "$r77_mod_rt/hermes-agent/hermes_cli"
: >"$r77_mod_rt/hermes-agent/hermes_cli/__init__.py"
cat >"$r77_mod_rt/hermes-agent/hermes_cli/main.py" <<'PY'
import os, sys, time
from pathlib import Path
Path(sys.argv[-1]).write_text(f'{os.getpid()}\n')
time.sleep(60)
PY
cp "$test_tmp/seed/hermes_cli/_launchers.py" "$r77_mod_rt/hermes-agent/hermes_cli/_launchers.py"
git init -q -b main "$r77_mod_rt/hermes-agent"
git -C "$r77_mod_rt/hermes-agent" add -A
git -C "$r77_mod_rt/hermes-agent" -c user.name=Test -c user.email=test@example.com commit -q -m init
r77_mod_code=$(/usr/bin/python3 - "$r77_mod_rt/hermes-agent" <<'PY'
import sys
from pathlib import Path
rt = Path(sys.argv[1]).resolve()
sys.path.insert(0, str(rt))
from hermes_cli._launchers import _launcher_script
sys.stdout.write(_launcher_script('hermes', rt, None) + 'X')
PY
)
r77_mod_code="${r77_mod_code%X}"
rm -f "$test_tmp/r77-foreign-mod.pid" "$test_tmp/r77-agent-mod.pid"
/usr/bin/python3 -I -c "$r77_mod_code" --run-module http.server "$test_tmp/r77-foreign-mod.pid" &
r77_f_job=$!
/usr/bin/python3 -I -c "$r77_mod_code" --run-module run_agent "$test_tmp/r77-agent-mod.pid" &
r77_a_job=$!
for _ in $(seq 1 50); do
  [[ -s $test_tmp/r77-foreign-mod.pid && -s $test_tmp/r77-agent-mod.pid ]] && break
  sleep 0.05
done
read -r r77_f_pid <"$test_tmp/r77-foreign-mod.pid"
read -r r77_a_pid <"$test_tmp/r77-agent-mod.pid"
if bash -c '
  _install_lock_fd=""
  hermes_home="$2"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  HOME="$3"
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  hermes_holders verify-pids owned "$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r77_mod_rt" "$test_home" "$r77_f_pid"; then
  kill "$r77_f_pid" "$r77_a_pid" 2>/dev/null || true
  wait "$r77_f_job" "$r77_a_job" 2>/dev/null || true
  fail "inline 0.23.5 bootstrap with --run-module http.server must NOT classify as owned"
fi
bash -c '
  _install_lock_fd=""
  hermes_home="$2"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  HOME="$3"
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  hermes_holders verify-pids owned "$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r77_mod_rt" "$test_home" "$r77_a_pid" || {
  kill "$r77_f_pid" "$r77_a_pid" 2>/dev/null || true
  wait "$r77_f_job" "$r77_a_job" 2>/dev/null || true
  fail "inline 0.23.5 bootstrap with --run-module run_agent must classify as owned"
}
kill "$r77_f_pid" "$r77_a_pid" 2>/dev/null || true
wait "$r77_f_job" "$r77_a_job" 2>/dev/null || true

# 4. Foreign file or dangling symlink at ~/.local/bin/hermes-agent on 0.23.5
#    must fail --check and be backed up + repaired by --now (P3 #1).
new_home round77-foreign-hermes-agent
use_package "$current_release"
run_cli --now || fail "round77 foreign agent setup failed" "$(cat "$test_tmp/output")"
printf '#!/bin/sh\necho foreign-agent\n' >"$test_home/.local/bin/hermes-agent"
chmod +x "$test_home/.local/bin/hermes-agent"
if run_cli --check; then
  fail "--check must reject foreign ~/.local/bin/hermes-agent on 0.23.5"
fi
run_cli --now || fail "--now must back up and replace foreign ~/.local/bin/hermes-agent on 0.23.5" "$(cat "$test_tmp/output")"
grep -Fq -- '--run-module run_agent' "$test_home/.local/bin/hermes-agent" ||
  fail "repaired ~/.local/bin/hermes-agent must point to --run-module run_agent"
rm -f "$test_home/.local/bin/hermes-agent"
ln -s "$test_home/nonexistent-agent" "$test_home/.local/bin/hermes-agent"
if run_cli --check; then
  fail "--check must reject dangling ~/.local/bin/hermes-agent symlink on 0.23.5"
fi
run_cli --now || fail "--now must replace dangling ~/.local/bin/hermes-agent symlink on 0.23.5" "$(cat "$test_tmp/output")"
grep -Fq -- '--run-module run_agent' "$test_home/.local/bin/hermes-agent" ||
  fail "repaired ~/.local/bin/hermes-agent after dangling symlink must point to --run-module run_agent"

# 5. Atomic renameat2 node-link repointing repoints dangling hermes-agent/../node
#    symlink cleanly without leaving temporary .hermes-repoint.* dirs (P3 #3).
new_home round77-atomic-node-repoint
use_package "$current_release"
run_cli --now || fail "round77 node repoint setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/node/bin"
printf '#!/bin/sh\necho ok\n' >"$hermes_home/node/bin/node"
chmod +x "$hermes_home/node/bin/node"
ln -s "$runtime/../node/bin/node" "$test_home/.local/bin/node"
touch "$test_tmp/package-installed"
run_remove || fail "removal with node symlink traversing hermes-agent/.. must succeed" "$(cat "$test_tmp/output")"
[[ -L $test_home/.local/bin/node && -x $test_home/.local/bin/node && $(readlink "$test_home/.local/bin/node") == *"/node/bin/node" ]] ||
  fail "dangling node symlink through deleted hermes-agent/.. must be atomically repointed"
shopt -s dotglob nullglob
r77_repoint_left=("$test_home/.local/bin"/.hermes-repoint.*)
shopt -u dotglob nullglob
(( ${#r77_repoint_left[@]} == 0 )) || fail "no .hermes-repoint.* staging directory may remain" "${r77_repoint_left[*]}"

pass "Round 77 regressions (linked unit outside search roots not aliased, template-wide .service.d skipped from instance queries, active bisect & rerere guard, inline --run-module allowlist, foreign/dangling 0.23.5 hermes-agent readiness & repair, renameat2 seed rollback & node-link repointing, non-symlink ownership markers)"

# Round 78 regressions:
# 1. Staging HOME during 0.23.5 python-deps preserves customized ~/.local/bin/hermes
#    when a later stage fails (P2 #1), missing BOTH .hermes/bin/hermes-acp and
#    ~/.local/bin/hermes-acp fails --check (P3 #1), and an interrupted repin
#    leaving omarchy-desktop-pin.next still allows upgrading to a newer commit (P3 #3).
new_home round78-python-deps-stage-and-acp-pin
use_package "$current_release"
run_cli --now || fail "round78 setup failed" "$(cat "$test_tmp/output")"
# Remove both .hermes/bin/hermes-acp and ~/.local/bin/hermes-acp -> --check must fail.
rm -f "$runtime/.hermes/bin/hermes-acp" "$test_home/.local/bin/hermes-acp"
if run_cli --check; then
  fail "--check must fail on 0.23.5 when both .hermes/bin/hermes-acp and ~/.local/bin/hermes-acp are missing"
fi
run_cli --now || fail "--now must repair missing hermes-acp pair on 0.23.5" "$(cat "$test_tmp/output")"
[[ -x $runtime/.hermes/bin/hermes-acp && -x $test_home/.local/bin/hermes-acp ]] ||
  fail "both .hermes/bin/hermes-acp and ~/.local/bin/hermes-acp must exist after repair"
# Simulate interrupted repin (omarchy-desktop-pin has old commit, omarchy-desktop-pin.next
# has current HEAD) on an unseeded pending checkout -> head_matches_recorded_pin accepts it.
r78_pin_gdir="$test_tmp/r78-pin-git"
mkdir -p "$r78_pin_gdir"
printf 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa\n' >"$r78_pin_gdir/omarchy-desktop-pin"
printf 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb\n' >"$r78_pin_gdir/omarchy-desktop-pin.next"
bash -c '
  source <(sed -n "/^head_matches_recorded_pin()/,/^}/p" "$1")
  head_matches_recorded_pin "$2" "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb" &&
    ! head_matches_recorded_pin "$2" "cccccccccccccccccccccccccccccccccccccccc"
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$r78_pin_gdir" ||
  fail "head_matches_recorded_pin must accept omarchy-desktop-pin.next and reject unrelated commits"

# 2. Inactive user service invoking managed launcher with `--run-module http.server`
#    is NOT matched or deleted by removal (P2 #2), and a system-scope unit
#    targeting the managed runtime refuses removal cleanly (P2 #3).
new_home round78-run-module-unit-and-system-scope
use_package "$current_release"
run_cli --now || fail "round78 systemd setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user" "$test_tmp/r78-sys-units"
cat >"$test_home/.config/systemd/user/hermes-gateway-foreignmod.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" --run-module http.server 8000
UNIT
cat >"$test_tmp/r78-sys-units/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
touch "$test_tmp/package-installed"
if OMARCHY_SYSTEMD_SYSTEM_DIRS="$test_tmp/r78-sys-units" run_remove; then
  fail "system-scope hermes-gateway.service targeting managed runtime must refuse removal"
fi
grep -q "sudo systemctl disable --now hermes-gateway.service" "$test_tmp/output" ||
  fail "system-scope gateway refusal must instruct user to disable the system service" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "runtime must survive system-scope gateway refusal"
# Now without the system unit, removal succeeds and preserves the foreign --run-module unit.
rm -f "$test_tmp/r78-sys-units/hermes-gateway.service"
OMARCHY_SYSTEMD_SYSTEM_DIRS="$test_tmp/r78-sys-units" run_remove ||
  fail "removal without system-scope unit must succeed" "$(cat "$test_tmp/output")"
[[ -f $test_home/.config/systemd/user/hermes-gateway-foreignmod.service ]] ||
  fail "inactive unit running --run-module http.server must NOT be deleted"

# 3. Unpublished commit recoverable only via ORIG_HEAD (after reset + reflog
#    expire) must block automatic runtime deletion (P2 #4).
new_home round78-orig-head-recovery
use_package "$current_release"
run_cli --now || fail "round78 orig_head setup failed" "$(cat "$test_tmp/output")"
printf '# unpublished orig_head commit\n' >>"$runtime/README.md"
git -C "$runtime" add README.md
git -C "$runtime" -c user.name=Test -c user.email=test@example.com commit -q -m "r78 orig_head work"
r78_orig_sha=$(git -C "$runtime" rev-parse HEAD)
git -C "$runtime" reset -q --hard "$current_release"
git -C "$runtime" reflog expire --expire=now --all
[[ $(git -C "$runtime" rev-parse ORIG_HEAD) == "$r78_orig_sha" ]] || fail "ORIG_HEAD fixture must hold unpublished commit"
touch "$test_tmp/package-installed"
run_remove || fail "removal with unpublished ORIG_HEAD must run" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] || fail "unpublished commit recoverable via ORIG_HEAD must block automatic deletion"

# 4. Late PM slot edit detected before any slot unlink must restore the entire
#    untouched slot (NOT partially delete unchanged files via resume) (P2 #5),
#    and cleanup_remove reports _stranded_restore_paths with a preserve message (P2 #7).
r78_slot="$test_tmp/r78-late-slot"
mkdir -p "$r78_slot/home/installs/slot1" "$r78_slot/qslot"
printf 'keep-a\n' >"$r78_slot/qslot/a.txt"
printf 'keep-b\n' >"$r78_slot/qslot/b.txt"
r78_slot_out=$(bash -c '
  set -e
  _install_lock_fd=""
  _failed_quarantine_paths=()
  _stranded_restore_paths=()
  _slot_commit_started=false
  _slot_commit_marker=$(mktemp)
  _quarantine_install="$2/qslot"
  _quarantine_install_orig="$2/home/installs/slot-restored"
  _quarantine_install_id=$(stat -c "%d:%i" -- "$_quarantine_install")
  _quarantine_home=""
  _quarantine_home_id=""
  _quarantine_config=""
  _quarantine_config_id=""
  _quarantine_dir=""
  _quarantine_dir_id=""
  _quarantine_units=""
  _quarantine_units_id=""
  _quarantine_launchers=""
  _quarantine_launchers_id=""
  _quarantine_home_bin=""
  _quarantine_home_bin_id=""
  _quarantine_stamp=""
  _quarantine_stamp_id=""
  _quarantine_xdev_link_src=()
  _quarantine_xdev_link_dirs=()
  _quarantine_xdev_unit_names=()
  _quarantine_unit_names=()
  _quarantine_unit_specs=()
  _quarantine_unit_cfg_fps=()
  _quarantine_unit_inst_cfgs=()
  _quarantine_unit_baks=()
  _quarantine_unit_bak_specs=()
  _quarantine_unit_links_src=()
  _quarantine_unit_links_dst=()
  _quarantine_unit_links_owner=()
  _quarantine_unit_links_specs=()
  _quarantine_unit_links_cfg_fp=()
  _quarantine_unit_links_inst=()
  _quarantine_unit_links_ufile=()
  _quarantine_xdev_link_dst=()
  _quarantine_xdev_link_specs=()
  _quarantine_xdev_link_owner=()
  _quarantine_xdev_link_cfg_fp=()
  _quarantine_xdev_link_inst=()
  _quarantine_xdev_link_ufile=()
  _verified_quarantine_launchers=()
  _verified_quarantine_home_bins=()
  _stopped_gateway_units=()
  _stopped_gateway_files=()
  _stopped_gateway_fps=()
  _stopped_gateway_rt_fps=()
  _stopped_gateway_exec_fps=()
  hermes_home="$2/home"
  _rm_manifest_slot="$2/slot.json"
  source <(sed -n "/^restore_quarantine()/,/^dirs_writable_for_delete()/p" "$1" | sed "\$d")
  source <(sed -n "/^snapshot_tree_manifest()/,/^rollback_quarantines()/p" "$1" | sed "\$d")
  snapshot_tree_manifest "$_quarantine_install" "$_quarantine_install_id" "$_rm_manifest_slot"
  # Simulate a late edit to b.txt after manifest snapshot.
  printf "edited-b\n" >"$_quarantine_install/b.txt"
  commit_verified_quarantines
  rm -f -- "$_slot_commit_marker" "${_slot_commit_marker}.tmp"
  [[ -f "$2/home/installs/slot-restored/a.txt" && $(cat "$2/home/installs/slot-restored/b.txt") == "edited-b" ]] && echo RESTORED_INTACT || echo DAMAGED
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r78_slot")
[[ $r78_slot_out == "RESTORED_INTACT" ]] ||
  fail "late PM slot edit must restore the entire slot untouched instead of partially deleting a.txt" "$r78_slot_out"

pass "Round 78 regressions (staged python-deps HOME, --run-module static unit filter, system-scope gateway refusal, ORIG_HEAD recovery ref guard, untouched PM slot restoration on late edit, post-fsync signal check, distinct _stranded_restore_paths warning, missing hermes-acp pair readiness, keep_old node-link guard, omarchy-desktop-pin.next interrupted repin)"

# Round 79 regressions:
# 1. Customized wrapper in $HERMES_HOME/bin is preserved even when upstream
#    0.23.5 overwrites $HERMES_HOME/bin/hermes during staged publication (P2-1),
#    and launcher_pin_id handles paths containing a backslash (P3-3).
new_home round79-hermes-home-bin-custom-wrapper
use_package "$current_release"
mkdir -p "$hermes_home/bin"
cat >"$hermes_home/bin/hermes" <<SH
#!/bin/bash
export HERMES_PROFILE=work
exec "$runtime/.hermes/bin/hermes" "\$@"
SH
chmod +x "$hermes_home/bin/hermes"
r79_orig_wrap=$(cat "$hermes_home/bin/hermes")
r79_install_hook="$test_tmp/r79-overwrite-hh-bin"
cat >"$r79_install_hook" <<'SH'
#!/bin/bash
set -e
if [[ -f $HERMES_HOME/bin/hermes ]]; then
  printf '#!/bin/bash\nexec "%s/.hermes/bin/hermes" "$@"\n' "$1" >"$HERMES_HOME/bin/hermes"
  chmod +x "$HERMES_HOME/bin/hermes"
fi
SH
chmod +x "$r79_install_hook"
OMARCHY_TEST_AFTER_VENV_HOOK="$r79_install_hook" run_cli --now ||
  fail "round79 setup with customized HERMES_HOME/bin wrapper must succeed" "$(cat "$test_tmp/output")"
[[ $(cat "$hermes_home/bin/hermes") == "$r79_orig_wrap" ]] ||
  fail "customized wrapper in HERMES_HOME/bin must be restored after upstream overwrite" "$(cat "$hermes_home/bin/hermes")"
# launcher_pin_id with a path containing a literal backslash must succeed (P3-3).
mkdir -p "$test_tmp/r79\\slash"
printf '#!/bin/bash\necho ok\n' >"$test_tmp/r79\\slash/hermes"
chmod +x "$test_tmp/r79\\slash/hermes"
bash -c '
  set -e
  source <(sed -n "/^launcher_pin_id()/,/^}/p" "$1")
  id=$(launcher_pin_id "$2")
  [[ $id =~ ^[0-9]+:[0-9]+:[0-9a-f]{64}$ ]]
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$test_tmp/r79\\slash/hermes" ||
  fail "launcher_pin_id must handle filenames containing backslashes"

# 2. Repinning refuses a tracked edit hidden by core.trustctime=false + preserved
#    mtime (P2-2) and refuses a core.worktree redirect (P2-3); retry gate allows
#    regular .install-stamp.<random>.tmp (P3-2).
new_home round79-repin-stat-cache-and-worktree
use_package "$legacy_release"
OMARCHY_TEST_NO_MARKER=1 run_cli --now && true
git -C "$runtime" config core.trustctime false
sleep 1.1
git -C "$runtime" status >/dev/null
python3 - "$runtime/runtime.txt" <<'PY'
import os, sys
p = sys.argv[1]
st = os.stat(p)
raw = open(p, 'rb').read()
flipped = (b'X' if raw[:1] != b'X' else b'Y') + raw[1:]
with open(p, 'wb') as f:
    f.write(flipped)
os.utime(p, ns=(st.st_atime_ns, st.st_mtime_ns))
PY
[[ -z $(git -C "$runtime" status --porcelain) ]] || fail "fixture must trigger core.trustctime=false stat cache"
r79_hidden_edit=$(cat "$runtime/runtime.txt")
use_package "$current_release"
if run_cli --now; then
  fail "repinning must refuse a tracked edit hidden by core.trustctime=false"
fi
[[ $(cat "$runtime/runtime.txt") == "$r79_hidden_edit" ]] ||
  fail "hidden tracked edit must remain intact when repin refuses"
# Reset runtime.txt, then test core.worktree redirect (P2-3).
git -C "$runtime" config --unset core.trustctime
git -C "$runtime" checkout -- runtime.txt
r79_other_wt="$test_tmp/r79-other-worktree"
mkdir -p "$r79_other_wt"
git -C "$runtime" worktree add --detach -q "$r79_other_wt/wt" HEAD
git -C "$runtime" worktree remove --force "$r79_other_wt/wt"
cp -a "$runtime/." "$r79_other_wt/"
rm -rf "$r79_other_wt/.git"
git -C "$runtime" config core.worktree "$r79_other_wt"
if run_cli --now; then
  fail "repinning must refuse when core.worktree points to another directory"
fi
git -C "$runtime" config --unset core.worktree
# Interrupted 0.23.5 .install-stamp.<random>.tmp is accepted on pending retry (P3-2).
printf '{"partial":true' >"$runtime/.install-stamp.ab12cd.tmp"
bash -c '
  set -e
  runtime="$2"
  source <(sed -n "/^runtime_git_dir()/,/^}/p" "$1")
  source <(sed -n "/^runtime_clean_or_only_patched()/,/^}/p" "$1")
  runtime_clean_or_only_patched "$runtime" true
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" ||
  fail "pending retry gate must accept regular .install-stamp.<random>.tmp"
rm -f "$runtime/.install-stamp.ab12cd.tmp"
ln -s "$test_home/outside" "$runtime/.install-stamp.ab12cd.tmp"
if bash -c '
  set -e
  runtime="$2"
  source <(sed -n "/^runtime_git_dir()/,/^}/p" "$1")
  source <(sed -n "/^runtime_clean_or_only_patched()/,/^}/p" "$1")
  runtime_clean_or_only_patched "$runtime" true
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime"; then
  fail "pending retry gate must reject symlinked .install-stamp.<random>.tmp"
fi
rm -f "$runtime/.install-stamp.ab12cd.tmp"

# 3. Stock 0.23.5 /bin/sh hermes_cli/process_supervisor.sh child of a managed
#    Hermes process does not block removal (P2-4), while an unrelated shell
#    running it is refused.
new_home round79-process-supervisor-sh
use_package "$current_release"
run_cli --now || fail "round79 supervisor setup failed" "$(cat "$test_tmp/output")"
cat >"$runtime/hermes_cli/process_supervisor.sh" <<'SH'
#!/bin/sh
trap '' INT HUP
while IFS=' ' read -r _verb _pg; do :; done
exit 0
SH
chmod +x "$runtime/hermes_cli/process_supervisor.sh"
git -C "$runtime" add hermes_cli/process_supervisor.sh
# Keep working tree clean vs HEAD by testing confirmed dirty removal or checking
# hermes_holders check directly against the live parent+supervisor pair.
rm -f "$test_tmp/r79-parent-pid" "$test_tmp/r79-sup-pid"
python3 -I - "$runtime" "$test_tmp/r79-parent-pid" "$test_tmp/r79-sup-pid" <<'PY' &
import os, subprocess, sys, time
rt, parent_f, sup_f = sys.argv[1:4]
# Spawn a Hermes-attributed child running -I -c known launcher? Even simpler:
# run the real managed launcher's child via hermes_cli/main.py!
p = subprocess.Popen(
    ['/bin/sh', os.path.join(rt, 'hermes_cli', 'process_supervisor.sh'), str(os.getpgid(0))],
    stdin=subprocess.PIPE,
    stdout=subprocess.DEVNULL,
    stderr=subprocess.DEVNULL,
    start_new_session=True,
    close_fds=True,
)
open(parent_f, 'w').write(str(os.getpid()))
open(sup_f, 'w').write(str(p.pid))
time.sleep(30)
PY
r79_unrel_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r79-sup-pid ]] && break
  sleep 0.02
done
r79_unrel_parent=$(cat "$test_tmp/r79-parent-pid")
r79_unrel_sup=$(cat "$test_tmp/r79-sup-pid")
# Unrelated python parent -> supervisor must be refused as a stranger.
if HOME="$test_home" HERMES_HOME="$hermes_home" bash -c '
  set -e
  hermes_home="$HERMES_HOME"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  source <(sed -n "/^hermes_home_deletable()/,/^path_contains_preserved_target()/p" "$1" | sed "\$d")
  source <(sed -n "/^hermes_holders()/,/^}/p" "$1")
  hermes_holders verify-pids owned "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r79_unrel_sup"; then
  kill -KILL "$r79_unrel_sup" "$r79_unrel_parent" 2>/dev/null || true
  wait "$r79_unrel_job" 2>/dev/null || true
  fail "process_supervisor.sh under an unrelated parent must NOT be classified as ours"
fi
kill -KILL "$r79_unrel_sup" "$r79_unrel_parent" 2>/dev/null || true
wait "$r79_unrel_job" 2>/dev/null || true
# Now spawn process_supervisor.sh under a real Hermes parent (hermes_cli/main.py).
rm -f "$test_tmp/r79-hp-pid" "$test_tmp/r79-hsup-pid"
cat >"$test_tmp/r79-hermes-parent.py" <<'PY'
import os, subprocess, sys, time
rt, p_f, s_f = sys.argv[1:4]
p = subprocess.Popen(
    ['/bin/sh', os.path.join(rt, 'hermes_cli', 'process_supervisor.sh'), str(os.getpgid(0))],
    stdin=subprocess.PIPE,
    stdout=subprocess.DEVNULL,
    stderr=subprocess.DEVNULL,
    start_new_session=True,
    close_fds=True,
)
open(p_f, 'w').write(str(os.getpid()))
open(s_f, 'w').write(str(p.pid))
time.sleep(30)
PY
cp "$test_tmp/r79-hermes-parent.py" "$runtime/hermes_cli/main.py"
python3 -I "$runtime/hermes_cli/main.py" "$runtime" "$test_tmp/r79-hp-pid" "$test_tmp/r79-hsup-pid" &
r79_hp_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r79-hsup-pid ]] && break
  sleep 0.02
done
r79_hp_pid=$(cat "$test_tmp/r79-hp-pid")
r79_hsup_pid=$(cat "$test_tmp/r79-hsup-pid")
HOME="$test_home" HERMES_HOME="$hermes_home" bash -c '
  set -e
  hermes_home="$HERMES_HOME"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  source <(sed -n "/^hermes_home_deletable()/,/^path_contains_preserved_target()/p" "$1" | sed "\$d")
  source <(sed -n "/^hermes_holders()/,/^}/p" "$1")
  hermes_holders verify-pids owned "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r79_hsup_pid" || {
  kill -KILL "$r79_hsup_pid" "$r79_hp_pid" 2>/dev/null || true
  wait "$r79_hp_job" 2>/dev/null || true
  fail "stock 0.23.5 process_supervisor.sh under Hermes parent must be recognized as ours"
}
kill -KILL "$r79_hsup_pid" "$r79_hp_pid" 2>/dev/null || true
wait "$r79_hp_job" 2>/dev/null || true

# 4. System-scope gateway unit is detected even when a same-named user unit
#    exists, and the refusal message includes removing the fragment (P2-5).
new_home round79-system-unit-with-user-unit
use_package "$current_release"
run_cli --now || fail "round79 system unit setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user" "$test_tmp/r79-sys-units" "$test_tmp/r79-bin"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart=/usr/bin/true
UNIT
cat >"$test_tmp/r79-sys-units/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r79-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--user" && \$2 == "show" ]]; then
  printf 'NeedDaemonReload=no\nId=hermes-gateway.service\nNames=hermes-gateway.service\nFragmentPath=%s\nDropInPaths=\n' "$test_home/.config/systemd/user/hermes-gateway.service"
  exit 0
elif [[ \$1 == "--system" && \$2 == "show" ]]; then
  printf 'NeedDaemonReload=no\nId=hermes-gateway.service\nNames=hermes-gateway.service\nFragmentPath=%s\nDropInPaths=\n' "$test_tmp/r79-sys-units/hermes-gateway.service"
  exit 0
fi
exec "$test_tmp/bin/systemctl.r79-orig" "\$@"
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
if OMARCHY_SYSTEMD_SYSTEM_DIRS="$test_tmp/r79-sys-units" run_remove; then
  mv -f "$test_tmp/bin/systemctl.r79-orig" "$test_tmp/bin/systemctl"
  fail "same-named user unit must NOT hide a system-scope gateway targeting managed runtime"
fi
grep -q 'sudo rm -f' "$test_tmp/output" || {
  mv -f "$test_tmp/bin/systemctl.r79-orig" "$test_tmp/bin/systemctl"
  fail "system-scope refusal must instruct removing the system unit fragment so retry succeeds" "$(cat "$test_tmp/output")"
}
rm -f "$test_tmp/r79-sys-units/hermes-gateway.service"
OMARCHY_SYSTEMD_SYSTEM_DIRS="$test_tmp/r79-sys-units" run_remove || {
  mv -f "$test_tmp/bin/systemctl.r79-orig" "$test_tmp/bin/systemctl"
  fail "retry after removing system unit fragment must succeed" "$(cat "$test_tmp/output")"
}
mv -f "$test_tmp/bin/systemctl.r79-orig" "$test_tmp/bin/systemctl"

# 5. Running sibling install in ~/.hermes/installs/<other_id> must NOT block
#    owned removal of the managed checkout (P2-6).
new_home round79-running-sibling-install
use_package "$current_release"
run_cli --now || fail "round79 sibling install setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/installs/deadbeef12345678"
printf 'sibling data\n' >"$hermes_home/installs/deadbeef12345678/active.txt"
rm -f "$test_tmp/r79-sib-pid"
python3 - "$hermes_home/installs/deadbeef12345678/active.txt" "$test_tmp/r79-sib-pid" <<'PY' &
import os, sys, time
f = open(sys.argv[1], 'r')
open(sys.argv[2], 'w').write(str(os.getpid()))
time.sleep(30)
PY
r79_sib_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r79-sib-pid ]] && break
  sleep 0.02
done
r79_sib_pid=$(cat "$test_tmp/r79-sib-pid")
touch "$test_tmp/package-installed"
run_remove || {
  kill -KILL "$r79_sib_pid" 2>/dev/null || true
  wait "$r79_sib_job" 2>/dev/null || true
  fail "running sibling install must NOT block owned removal of managed checkout" "$(cat "$test_tmp/output")"
}
pid_running "$r79_sib_pid" || {
  wait "$r79_sib_job" 2>/dev/null || true
  fail "removal must NOT signal a running sibling install process"
}
[[ ! -e $runtime && -f $hermes_home/installs/deadbeef12345678/active.txt ]] || {
  kill -KILL "$r79_sib_pid" 2>/dev/null || true
  wait "$r79_sib_job" 2>/dev/null || true
  fail "managed checkout should be removed while sibling install remains intact"
}
kill -TERM "$r79_sib_pid" 2>/dev/null || true
wait "$r79_sib_job" 2>/dev/null || true

# 6. Arbitrary script stored under linux-unpacked/ (P2-7) and unisolated
#    legacy tui_gateway.entry shadowed in cwd (P2-8) must be refused as
#    strangers rather than signaled.
new_home round79-unpacked-script-and-tui-gateway
use_package "$current_release"
run_cli --now || fail "round79 unpacked/tui setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$native"
cat >"$native/user-helper.py" <<'PY'
import os, sys, time
f = open(__file__, 'r')
open(sys.argv[1], 'w').write(str(os.getpid()))
time.sleep(30)
PY
rm -f "$test_tmp/r79-unpacked-pid"
python3 "$native/user-helper.py" "$test_tmp/r79-unpacked-pid" &
r79_unpacked_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r79-unpacked-pid ]] && break
  sleep 0.02
done
r79_unpacked_pid=$(cat "$test_tmp/r79-unpacked-pid")
touch "$test_tmp/package-installed"
if run_confirm_remove; then
  kill -KILL "$r79_unpacked_pid" 2>/dev/null || true
  wait "$r79_unpacked_job" 2>/dev/null || true
  fail "confirmed dirty removal must refuse an arbitrary user script under linux-unpacked/"
fi
pid_running "$r79_unpacked_pid" || {
  wait "$r79_unpacked_job" 2>/dev/null || true
  fail "removal must NOT signal an arbitrary user script under linux-unpacked/"
}
kill -TERM "$r79_unpacked_pid" 2>/dev/null || true
wait "$r79_unpacked_job" 2>/dev/null || true
rm -f "$native/user-helper.py"
# Legacy tui_gateway.entry shadowed in a project working directory (P2-8).
mkdir -p "$test_home/proj/tui_gateway"
: >"$test_home/proj/tui_gateway/__init__.py"
cat >"$test_home/proj/tui_gateway/entry.py" <<'PY'
import os, sys, time
open(sys.argv[1], 'w').write(str(os.getpid()))
time.sleep(30)
PY
rm -f "$test_tmp/r79-tui-pid"
(
  cd "$test_home/proj"
  PYTHONPATH="$runtime" exec python3 -m tui_gateway.entry "$test_tmp/r79-tui-pid"
) &
r79_tui_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r79-tui-pid ]] && break
  sleep 0.02
done
r79_tui_pid=$(cat "$test_tmp/r79-tui-pid")
if HOME="$test_home" HERMES_HOME="$hermes_home" bash -c '
  set -e
  hermes_home="$HERMES_HOME"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  source <(sed -n "/^hermes_home_deletable()/,/^path_contains_preserved_target()/p" "$1" | sed "\$d")
  source <(sed -n "/^hermes_holders()/,/^}/p" "$1")
  hermes_holders verify-pids owned "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r79_tui_pid"; then
  kill -KILL "$r79_tui_pid" 2>/dev/null || true
  wait "$r79_tui_job" 2>/dev/null || true
  fail "cwd-shadowed tui_gateway.entry must NOT be classified as Hermes"
fi
kill -TERM "$r79_tui_pid" 2>/dev/null || true
wait "$r79_tui_job" 2>/dev/null || true

# 7. FETCH_HEAD recovery commit blocks automatic removal, and ORIG_HEAD /
#    FETCH_HEAD changes invalidate checkout_identity confirmation fingerprint (P2-9).
new_home round79-fetch-head-and-fingerprint
use_package "$current_release"
run_cli --now || fail "round79 fetch_head setup failed" "$(cat "$test_tmp/output")"
r79_tmp_src="$test_tmp/r79-fetch-src"
git clone -q "$runtime" "$r79_tmp_src"
printf '# temp fetched work\n' >>"$r79_tmp_src/README.md"
git -C "$r79_tmp_src" add README.md
git -C "$r79_tmp_src" -c user.name=Test -c user.email=test@example.com commit -q -m "r79 fetched work"
r79_fp_before=$(HOME="$test_home" HERMES_HOME="$hermes_home" bash -c '
  set -e
  hermes_home="$HERMES_HOME"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  source <(sed -n "/^checkout_identity()/,/^}/p" "$1")
  checkout_identity "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$runtime")
git -C "$runtime" fetch -q "$r79_tmp_src" HEAD
r79_fp_after=$(HOME="$test_home" HERMES_HOME="$hermes_home" bash -c '
  set -e
  hermes_home="$HERMES_HOME"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  source <(sed -n "/^checkout_identity()/,/^}/p" "$1")
  checkout_identity "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$runtime")
[[ $r79_fp_before != "$r79_fp_after" ]] ||
  fail "FETCH_HEAD update must change checkout_identity fingerprint"
touch "$test_tmp/package-installed"
run_remove || fail "removal with unpublished FETCH_HEAD runs" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] ||
  fail "unpublished commit referenced only by FETCH_HEAD must block automatic deletion"

# 8. User-installed wheel with valid SHA-256 RECORD hashes in legacy & PM venvs
#    must NOT authorize its own automatic deletion (P2-10).
new_home round79-user-wheel-legacy
use_package "$legacy_release"
run_cli --now || fail "round79 legacy wheel setup failed" "$(cat "$test_tmp/output")"
r79_leg_sp="$runtime/venv/lib/python3.14/site-packages"
mkdir -p "$r79_leg_sp/usertool" "$r79_leg_sp/usertool-1.0.dist-info"
printf 'USER_WHEEL = True\n' >"$r79_leg_sp/usertool/__init__.py"
python3 - "$r79_leg_sp" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
data = (sp / 'usertool/__init__.py').read_bytes()
dig = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
(sp / 'usertool-1.0.dist-info/RECORD').write_text(f'usertool/__init__.py,sha256={dig},{len(data)}\nusertool-1.0.dist-info/RECORD,,\n')
PY
touch "$test_tmp/package-installed"
run_remove || fail "removal with user-installed legacy wheel runs" "$(cat "$test_tmp/output")"
[[ -f $r79_leg_sp/usertool/__init__.py ]] ||
  fail "user-installed wheel with valid RECORD in legacy venv must NOT be auto-deleted"

new_home round79-user-wheel-pm
use_package "$current_release"
run_cli --now || fail "round79 PM wheel setup failed" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
r79_pm_sp="$hermes_home/installs/$own_install_id/environments/4e147b2038b143b0b7fab2bf42ea1c7b/venv/lib/python3.14/site-packages"
mkdir -p "$r79_pm_sp/usertool" "$r79_pm_sp/usertool-1.0.dist-info"
printf 'home = /usr/bin\n' >"$hermes_home/installs/$own_install_id/environments/4e147b2038b143b0b7fab2bf42ea1c7b/venv/pyvenv.cfg"
printf 'USER_WHEEL = True\n' >"$r79_pm_sp/usertool/__init__.py"
python3 - "$r79_pm_sp" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
data = (sp / 'usertool/__init__.py').read_bytes()
dig = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
(sp / 'usertool-1.0.dist-info/RECORD').write_text(f'usertool/__init__.py,sha256={dig},{len(data)}\nusertool-1.0.dist-info/RECORD,,\n')
PY
touch "$test_tmp/package-installed"
run_remove || fail "removal with user-installed PM wheel runs" "$(cat "$test_tmp/output")"
[[ -f $r79_pm_sp/usertool/__init__.py ]] ||
  fail "user-installed wheel with valid RECORD in PM venv must NOT be auto-deleted"

# 9. safe_rm_tree_pinned must abort immediately on a pre-commit mismatch without
#    creating commit_marker or unlinking any sibling file (P2-11).
r79_tree="$test_tmp/r79-precommit-abort"
mkdir -p "$r79_tree/target"
printf 'file-1\n' >"$r79_tree/target/a.txt"
printf 'file-2\n' >"$r79_tree/target/b.txt"
r79_rm_out=$(bash -c '
  set -e
  source <(sed -n "/^snapshot_tree_manifest()/,/^safe_unlink_pinned_file()/p" "$1" | sed "\$d")
  tid=$(stat -c "%d:%i" -- "$2/target")
  snapshot_tree_manifest "$2/target" "$tid" "$2/manifest.json"
  # Mutate whichever file os.listdir returns FIRST (or both via manifest tamper)
  first=$(python3 -c "import os, sys; print(os.listdir(sys.argv[1])[0])" "$2/target")
  python3 - "$2/manifest.json" "$first" <<PY
import json, sys
p, first = sys.argv[1], sys.argv[2]
m = json.load(open(p))
m[first][4] += 999
json.dump(m, open(p, "w"))
PY
  rc=0
  safe_rm_tree_pinned "$2/target" "$tid" "$2/manifest.json" "$2/commit.mark" || rc=$?
  printf "rc=%s mark=%s a=%s b=%s\n" "$rc" "$([[ -e $2/commit.mark ]] && echo yes || echo no)" "$([[ -f $2/target/a.txt ]] && echo yes || echo no)" "$([[ -f $2/target/b.txt ]] && echo yes || echo no)"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r79_tree")
[[ $r79_rm_out == "rc=2 mark=no a=yes b=yes" ]] ||
  fail "pre-commit mismatch in safe_rm_tree_pinned must abort with rc=2, no commit_marker, and both files intact" "$r79_rm_out"

pass "Round 79 regressions (HERMES_HOME/bin custom wrapper guard, core.trustctime=false & core.worktree repin guards, .install-stamp tmp retry gate, backslash launcher_pin_id, stock 0.23.5 process_supervisor.sh, system-scope unit with same-named user unit, running sibling install, unpacked-dir script & tui_gateway shadowing, FETCH_HEAD recovery & fingerprint, install-snapshotted venv RECORDs, safe_rm_tree_pinned pre-commit abort)"

# Round 80 regressions:
# 1. Customized .hermes/bin/hermes wrapper survives launcher repair when
#    ~/.local/bin/hermes is missing and upstream rewrites .hermes/bin/hermes (P2-1),
#    and command_is_current handles a checkout path containing a literal newline (P3-4).
new_home round80-custom-rt-bin-and-newline-path
use_package "$current_release"
run_cli --now || fail "round80 custom rt bin setup failed" "$(cat "$test_tmp/output")"
r80_stock_rt_bin=$(cat "$runtime/.hermes/bin/hermes")
cat >"$runtime/.hermes/bin/hermes" <<SH
#!/bin/sh
export HERMES_PROFILE=custom-r80
$(tail -n +2 <<<"$r80_stock_rt_bin")
SH
chmod +x "$runtime/.hermes/bin/hermes"
r80_custom_rt_bin=$(cat "$runtime/.hermes/bin/hermes")
# Simulate upstream overwriting .hermes/bin/hermes during repair.
r80_orig_install_sh=$(cat "$runtime/scripts/install.sh")
python3 - "$runtime/scripts/install.sh" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1])
txt = p.read_text()
txt = txt.replace(
    'if [[ ! -x $runtime/.hermes/bin/hermes || ! -x $runtime/.hermes/bin/hermes-acp ]]; then',
    'if true; then',
)
p.write_text(txt)
PY
rm -f "$test_home/.local/bin/hermes"
run_cli --now || fail "round80 launcher repair with customized .hermes/bin/hermes failed" "$(cat "$test_tmp/output")"
[[ $(cat "$runtime/.hermes/bin/hermes") == "$r80_custom_rt_bin" ]] ||
  fail "customized .hermes/bin/hermes must be preserved across launcher repair" "$(cat "$runtime/.hermes/bin/hermes")"
printf '%s\n' "$r80_orig_install_sh" >"$runtime/scripts/install.sh"
# command_is_current with a literal newline in runtime path (P3-4).
r80_nl_rt=$test_tmp/$'r80-nl\ndir'
mkdir -p "$r80_nl_rt/.hermes/bin" "$test_tmp/r80-nl-bin"
printf "#!/bin/sh\nexec '%s/.hermes/bin/hermes' \"\$@\"\n" "$r80_nl_rt" >"$test_tmp/r80-nl-bin/hermes"
chmod +x "$test_tmp/r80-nl-bin/hermes"
bash -c '
  set -e
  runtime="$2"
  source <(sed -n "/^launcher_matches_exec()/,/^}/p" "$1")
  source <(sed -n "/^command_is_current()/,/^}/p" "$1")
  command_is_current "$3" hermes
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$r80_nl_rt" "$test_tmp/r80-nl-bin/hermes" ||
  fail "command_is_current must accept valid launchers whose checkout path contains a newline"

# 2. Edited system-scope unit with NeedDaemonReload=yes still running the
#    managed runtime is caught via systemctl --system (P2-2), and a transient
#    system unit in /run/systemd/transient (via list-units) is also caught (P2-3).
new_home round80-system-live-reload-and-transient
use_package "$current_release"
run_cli --now || fail "round80 system live/transient setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_tmp/r80-sys-etc" "$test_tmp/r80-sys-trans/systemd/transient" "$test_tmp/r80-bin"
cat >"$test_tmp/r80-sys-etc/hermes-gateway.service" <<'UNIT'
[Service]
ExecStart=/usr/bin/true
UNIT
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r80-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--system" && \$2 == "show" ]]; then
  if [[ " \$* " == *"NeedDaemonReload"* ]]; then
    printf 'NeedDaemonReload=yes\nId=hermes-gateway.service\nNames=hermes-gateway.service\nFragmentPath=%s\nDropInPaths=\n' "$test_tmp/r80-sys-etc/hermes-gateway.service"
    exit 0
  elif [[ " \$* " == *"ExecStart"* ]]; then
    printf 'ExecStart={ path=%s/.hermes/bin/hermes ; argv[]="%s/.hermes/bin/hermes" gateway run ; ignore_errors=no }\nWorkingDirectory=%s\nEnvironment=\nEnvironmentFiles=\n' "$runtime" "$runtime" "$runtime"
    exit 0
  fi
elif [[ \$1 == "--system" && \$2 == "show-environment" ]]; then
  exit 0
elif [[ \$1 == "--system" && \$2 == "list-units" ]]; then
  exit 0
elif [[ \$1 == "--user" && \$2 == "show" ]]; then
  printf 'ExecStart=\nWorkingDirectory=\nEnvironment=\nEnvironmentFiles=\n'
  exit 0
fi
exec "$test_tmp/bin/systemctl.r80-orig" "\$@"
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
if OMARCHY_SYSTEMD_SYSTEM_DIRS="$test_tmp/r80-sys-etc" run_remove; then
  mv -f "$test_tmp/bin/systemctl.r80-orig" "$test_tmp/bin/systemctl"
  fail "system unit edited on disk while loaded system manager still runs managed runtime must refuse removal"
fi
rm -f "$test_tmp/r80-sys-etc/hermes-gateway.service"
# Now test transient system unit discovered via systemctl --system list-units (P2-3).
cat >"$test_tmp/r80-sys-trans/systemd/transient/hermes-gateway-run.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--system" && \$2 == "list-units" ]]; then
  printf 'hermes-gateway-run.service loaded active running Transient Hermes\n'
  exit 0
elif [[ \$1 == "--system" && \$2 == "show" && " \$* " == *"--value"* ]]; then
  printf '%s\n' "$test_tmp/r80-sys-trans/systemd/transient/hermes-gateway-run.service"
  exit 0
elif [[ \$1 == "--system" && \$2 == "show" ]]; then
  printf 'NeedDaemonReload=no\nId=hermes-gateway-run.service\nNames=hermes-gateway-run.service\nFragmentPath=%s\nDropInPaths=\n' "$test_tmp/r80-sys-trans/systemd/transient/hermes-gateway-run.service"
  exit 0
elif [[ \$1 == "--system" && \$2 == "show-environment" ]]; then
  exit 0
fi
exec "$test_tmp/bin/systemctl.r80-orig" "\$@"
MOCK
chmod +x "$test_tmp/bin/systemctl"
if OMARCHY_SYSTEMD_SYSTEM_DIRS="$test_tmp/r80-sys-etc" run_remove; then
  mv -f "$test_tmp/bin/systemctl.r80-orig" "$test_tmp/bin/systemctl"
  fail "transient system gateway discovered via systemctl --system list-units must refuse removal"
fi
mv -f "$test_tmp/bin/systemctl.r80-orig" "$test_tmp/bin/systemctl"
grep -q 'sudo systemctl stop hermes-gateway-run.service' "$test_tmp/output" ||
  fail "transient system unit refusal must instruct sudo systemctl stop" "$(cat "$test_tmp/output")"

# 3. Direct shutdown stops the Hermes owner before process_supervisor.sh so the
#    supervisor sees EOF and reaps a detached child process group (P2-4).
new_home round80-supervisor-reaps-on-eof
use_package "$current_release"
run_cli --now || fail "round80 supervisor reap setup failed" "$(cat "$test_tmp/output")"
cat >"$runtime/hermes_cli/process_supervisor.sh" <<'SH'
#!/bin/sh
trap '' INT HUP
reg=' '
while IFS=' ' read -r verb pg; do
  if [ "$verb" = "register" ]; then reg="$reg$pg "; fi
done
for g in $reg; do kill -TERM -"$g" 2>/dev/null; done
exit 0
SH
chmod +x "$runtime/hermes_cli/process_supervisor.sh"
cat >"$runtime/hermes_cli/main.py" <<'PY'
import os, subprocess, sys, time
rt, owner_f, sup_f, det_f = sys.argv[1:5]
det = subprocess.Popen(['sleep', '60'], start_new_session=True, stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
sup = subprocess.Popen(
    ['/bin/sh', os.path.join(rt, 'hermes_cli', 'process_supervisor.sh'), str(os.getpgid(0))],
    stdin=subprocess.PIPE, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
    start_new_session=True, close_fds=True, text=True,
)
sup.stdin.write(f'register {os.getpgid(det.pid)}\n')
sup.stdin.flush()
open(owner_f, 'w').write(str(os.getpid()))
open(sup_f, 'w').write(str(sup.pid))
open(det_f, 'w').write(str(det.pid))
time.sleep(60)
PY
rm -f "$test_tmp/r80-owner-pid" "$test_tmp/r80-sup-pid" "$test_tmp/r80-det-pid"
python3 -I "$runtime/hermes_cli/main.py" "$runtime" "$test_tmp/r80-owner-pid" "$test_tmp/r80-sup-pid" "$test_tmp/r80-det-pid" &
r80_owner_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r80-det-pid ]] && break
  sleep 0.02
done
r80_owner_pid=$(cat "$test_tmp/r80-owner-pid")
r80_sup_pid=$(cat "$test_tmp/r80-sup-pid")
r80_det_pid=$(cat "$test_tmp/r80-det-pid")
HOME="$test_home" HERMES_HOME="$hermes_home" bash -c '
  set -e
  hermes_home="$HERMES_HOME"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  source <(sed -n "/^hermes_home_deletable()/,/^path_contains_preserved_target()/p" "$1" | sed "\$d")
  source <(sed -n "/^hermes_holders()/,/^}/p" "$1")
  hermes_holders stop owned
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" || {
  kill -KILL "$r80_det_pid" "$r80_sup_pid" "$r80_owner_pid" 2>/dev/null || true
  wait "$r80_owner_job" 2>/dev/null || true
  fail "hermes_holders stop must stop Hermes owner and supervisor cleanly"
}
for (( i = 0; i < 30; i++ )); do
  pid_running "$r80_det_pid" || break
  sleep 0.05
done
if pid_running "$r80_det_pid"; then
  kill -KILL "$r80_det_pid" 2>/dev/null || true
  wait "$r80_owner_job" 2>/dev/null || true
  fail "process_supervisor.sh must stay alive until owner exits so it reaps the detached child"
fi
wait "$r80_owner_job" 2>/dev/null || true

# 4. Unwritable checkout directory aborts BEFORE stopping a transient user
#    gateway (P2-5), and dirs_writable_for_delete works under a symlinked ~/.config (P3-1).
new_home round80-transient-preflight-and-symlink-config
use_package "$current_release"
run_cli --now || fail "round80 transient preflight setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_tmp/r80-xdg-rt/systemd/transient" "$test_tmp/r80-tbin" "$runtime/apps/desktop/src"
cat >"$test_tmp/r80-xdg-rt/systemd/transient/hermes-gateway-tr.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
: >"$test_tmp/r80-tstop-log"
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r80t-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--user" && \$2 == "is-active" ]]; then
  [[ \$3 == "hermes-gateway-tr.service" ]] && { echo active; exit 0; }
  echo inactive; exit 3
elif [[ \$1 == "--user" && \$2 == "show" ]]; then
  printf 'NeedDaemonReload=no\nId=hermes-gateway-tr.service\nNames=hermes-gateway-tr.service\nFragmentPath=%s\nDropInPaths=\nTransient=yes\nInvocationID=abc123\nMainPID=0\nControlGroup=\nActiveState=active\nSubState=running\n' "$test_tmp/r80-xdg-rt/systemd/transient/hermes-gateway-tr.service"
  exit 0
elif [[ \$1 == "--user" && \$2 == "stop" && \$3 == "hermes-gateway-tr.service" ]]; then
  printf 'stopped-transient\n' >>"$test_tmp/r80-tstop-log"
  exit 0
fi
exec "$test_tmp/bin/systemctl.r80t-orig" "\$@"
MOCK
chmod +x "$test_tmp/bin/systemctl"
chmod 500 "$runtime/apps/desktop/src"
touch "$test_tmp/package-installed"
if XDG_RUNTIME_DIR="$test_tmp/r80-xdg-rt" run_remove; then
  mv -f "$test_tmp/bin/systemctl.r80t-orig" "$test_tmp/bin/systemctl"
  chmod 755 "$runtime/apps/desktop/src"
  fail "removal with unwritable checkout dir must fail"
fi
mv -f "$test_tmp/bin/systemctl.r80t-orig" "$test_tmp/bin/systemctl"
chmod 755 "$runtime/apps/desktop/src"
[[ ! -s $test_tmp/r80-tstop-log ]] ||
  fail "unwritable checkout preflight must abort BEFORE stopping a transient user gateway" "$(cat "$test_tmp/r80-tstop-log")"
# dirs_writable_for_delete with a symlinked parent ~/.config (P3-1).
mkdir -p "$test_home/dotfiles-cfg/Hermes"
ln -s "$test_home/dotfiles-cfg" "$test_home/sym-config"
bash -c '
  set -e
  source <(sed -n "/^dirs_writable_for_delete()/,/^}/p" "$1")
  dirs_writable_for_delete "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home/sym-config/Hermes" ||
  fail "dirs_writable_for_delete must succeed when the parent ~/.config is a symlink"

# 5. Reseeding a missing Desktop bundle on an already-installed checkout must
#    NOT re-snapshot venv RECORDs and authorize deletion of a user wheel (P2-6).
new_home round80-reseed-preserves-venv-snapshot
use_package "$current_release"
run_cli --now || fail "round80 reseed setup failed" "$(cat "$test_tmp/output")"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
r80_pm_sp="$hermes_home/installs/$own_install_id/environments/4e147b2038b143b0b7fab2bf42ea1c7b/venv/lib/python3.14/site-packages"
mkdir -p "$r80_pm_sp/mywheel" "$r80_pm_sp/mywheel-1.0.dist-info"
printf 'home = /usr/bin\n' >"$hermes_home/installs/$own_install_id/environments/4e147b2038b143b0b7fab2bf42ea1c7b/venv/pyvenv.cfg"
printf 'KEEP_WHEEL = 1\n' >"$r80_pm_sp/mywheel/__init__.py"
python3 - "$r80_pm_sp" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
data = (sp / 'mywheel/__init__.py').read_bytes()
dig = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
(sp / 'mywheel-1.0.dist-info/RECORD').write_text(f'mywheel/__init__.py,sha256={dig},{len(data)}\nmywheel-1.0.dist-info/RECORD,,\n')
PY
# Remove only the seeded Desktop bundle and re-run omarchy-install-hermes-cli --now to reseed it.
rm -rf "$native" "$runtime/.git/omarchy-desktop-app-files"
run_cli --now || fail "round80 Desktop reseed failed" "$(cat "$test_tmp/output")"
touch "$test_tmp/package-installed"
run_remove || fail "removal after Desktop reseed runs" "$(cat "$test_tmp/output")"
[[ -f $r80_pm_sp/mywheel/__init__.py ]] ||
  fail "reseeding Desktop must NOT overwrite omarchy-desktop-venv-records and authorize auto-deleting a user-installed wheel"

pass "Round 80 regressions (customized .hermes/bin preservation, multiline newline launcher path, system-scope NeedDaemonReload & transient discovery, supervisor-after-owner EOF reaping, unwritable checkout preflight before transient stop, symlinked ~/.config writability, Desktop reseed preserving venv RECORD snapshot)"

# Round 81 regressions:
# 1. runtime_bin_launcher_is_stock resolves real 0.23.5 closure_repair and
#    rejects an inline-edited stock launcher even when it still contains root
#    and module (P2-1), and bootstrap retry restores a working customized
#    .hermes/bin wrapper (P2-5).
r81_rt="$test_tmp/r81-closure-rt"
mkdir -p "$r81_rt/hermes_cli" "$r81_rt/.hermes/bin"
cat >"$r81_rt/hermes_cli/_early_recovery.py" <<'PY'
INTERRUPTED_PULL_MARKER = ".interrupted"
RECOVERY_CLOSURE_DIR = "closure"
RECOVERY_CLOSURE_MANIFEST = "manifest"
RECOVERY_CLOSURE_INIT = "__init__.py"
RECOVERY_CLOSURE = ("a.py",)
PY
cat >"$r81_rt/hermes_cli/_launchers.py" <<'PY'
ENTRY_POINTS = {"hermes": ("hermes_cli.main", "main")}
PIN_DEFAULT_HOME_FLAG = "_hermes_pin_default_home"
_CLOSURE_REPAIR = "MARKER=__MARKER__; ROOT=__ROOT__\n"

def _launcher_script(name, repo_root, dependencies=None):
    module, func = ENTRY_POINTS[name]
    root = str(repo_root)
    closure_repair = _CLOSURE_REPAIR.replace("__MARKER__", repr(".interrupted")).replace("__ROOT__", repr(root))
    return (
        "import os, sys\n"
        f"sys.path.insert(0, {root!r})\n"
        + closure_repair
        + f"sys.{PIN_DEFAULT_HOME_FLAG} = True\n"
        + f"from {module} import {func}\n"
        + f"sys.exit({func}())\n"
    )
PY
python3 - "$r81_rt" <<'PY'
import shlex, sys
from pathlib import Path
rt = Path(sys.argv[1]).resolve()
stock = (
    "import os, sys\n"
    f"sys.path.insert(0, {str(rt)!r})\n"
    f"MARKER='.interrupted'; ROOT={str(rt)!r}\n"
    "sys._hermes_pin_default_home = True\n"
    "from hermes_cli.main import main\n"
    "sys.exit(main())\n"
)
edited = stock + "# user customization\n"
(rt / ".hermes/bin/hermes").write_text(f'#!/bin/sh\nexec {shlex.join([str(rt / "venv/bin/python"), "-I", "-c", stock])} "$@"\n')
(rt / ".hermes/bin/hermes-edited").write_text(f'#!/bin/sh\nexec {shlex.join([str(rt / "venv/bin/python"), "-I", "-c", edited])} "$@"\n')
PY
bash -c '
  set -e
  runtime="$2"
  HERMES_HOME="$2/.hermes-home"
  source <(sed -n "/^runtime_bin_launcher_is_stock()/,/^}/p" "$1")
  runtime_bin_launcher_is_stock "$runtime/.hermes/bin/hermes" hermes
  ! runtime_bin_launcher_is_stock "$runtime/.hermes/bin/hermes-edited" hermes
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$r81_rt" ||
  fail "runtime_bin_launcher_is_stock must match exact 0.23.5 closure_repair and reject edited inline wrappers"

# 2. Confirmed removal of a checkout with an external gitdir: file must NOT
#    unlink omarchy-desktop-* files inside the external Git directory (P2-2).
new_home round81-external-gitdir-metadata
use_package "$current_release"
run_cli --now || fail "round81 external gitdir setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/ext-git"
mv "$runtime/.git" "$test_home/ext-git/repo.git"
printf 'gitdir: %s/ext-git/repo.git\n' "$test_home" >"$runtime/.git"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "round81 confirmed removal with external gitdir failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $test_home/ext-git/repo.git/omarchy-desktop-managed ]] ||
  fail "confirmed removal must NOT unlink omarchy-desktop-* files inside an external gitdir"

# 3. System-scope template instance whose drop-in targets the managed runtime
#    must refuse removal even when the base template points elsewhere (P2-3).
new_home round81-system-template-instance-dropin
use_package "$current_release"
run_cli --now || fail "round81 sys template setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_tmp/r81-sys/hermes-gateway@work.service.d"
cat >"$test_tmp/r81-sys/hermes-gateway@.service" <<'UNIT'
[Service]
ExecStart=/usr/bin/true
UNIT
cat >"$test_tmp/r81-sys/hermes-gateway@work.service.d/override.conf" <<UNIT
[Service]
ExecStart=
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r81-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--system" && \$2 == "list-units" ]]; then
  printf 'hermes-gateway@work.service loaded active running Hermes Work\n'
  exit 0
elif [[ \$1 == "--system" && \$2 == "show" && " \$* " == *"--value"* ]]; then
  printf '%s\n' "$test_tmp/r81-sys/hermes-gateway@.service"
  exit 0
elif [[ \$1 == "--system" && \$2 == "show" ]]; then
  if [[ \${*: -1} == "hermes-gateway@work.service" ]]; then
    printf 'NeedDaemonReload=no\nId=hermes-gateway@work.service\nNames=hermes-gateway@work.service\nFragmentPath=%s\nDropInPaths=%s\n' \
      "$test_tmp/r81-sys/hermes-gateway@.service" "$test_tmp/r81-sys/hermes-gateway@work.service.d/override.conf"
  else
    printf 'NeedDaemonReload=no\nId=hermes-gateway@.service\nNames=hermes-gateway@.service\nFragmentPath=%s\nDropInPaths=\n' \
      "$test_tmp/r81-sys/hermes-gateway@.service"
  fi
  exit 0
elif [[ \$1 == "--system" && \$2 == "show-environment" ]]; then
  exit 0
fi
exec "$test_tmp/bin/systemctl.r81-orig" "\$@"
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
if OMARCHY_SYSTEMD_SYSTEM_DIRS="$test_tmp/r81-sys" run_remove; then
  mv -f "$test_tmp/bin/systemctl.r81-orig" "$test_tmp/bin/systemctl"
  fail "system-scope template instance with managed drop-in must refuse removal"
fi
mv -f "$test_tmp/bin/systemctl.r81-orig" "$test_tmp/bin/systemctl"
grep -q 'hermes-gateway@work.service' "$test_tmp/output" ||
  fail "system-scope template instance refusal must name the instance" "$(cat "$test_tmp/output")"

# 4. process_supervisor.sh that takes ~1s to reap after its Hermes owner exits
#    (reparented to init/subreaper) must NOT be reported as a foreign holder (P2-4).
new_home round81-slow-reap-supervisor
use_package "$current_release"
run_cli --now || fail "round81 slow supervisor setup failed" "$(cat "$test_tmp/output")"
cat >"$runtime/hermes_cli/process_supervisor.sh" <<'SH'
#!/bin/sh
trap '' INT HUP
while IFS=' ' read -r _verb _pg; do :; done
sleep 1
exit 0
SH
chmod +x "$runtime/hermes_cli/process_supervisor.sh"
cat >"$runtime/hermes_cli/main.py" <<'PY'
import os, subprocess, sys, time
rt, owner_f, sup_f = sys.argv[1:4]
sup = subprocess.Popen(
    ['/bin/sh', os.path.join(rt, 'hermes_cli', 'process_supervisor.sh'), str(os.getpgid(0))],
    stdin=subprocess.PIPE, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
    start_new_session=True, close_fds=True, text=True,
)
open(owner_f, 'w').write(str(os.getpid()))
open(sup_f, 'w').write(str(sup.pid))
time.sleep(60)
PY
rm -f "$test_tmp/r81-owner-pid" "$test_tmp/r81-sup-pid"
python3 -I "$runtime/hermes_cli/main.py" "$runtime" "$test_tmp/r81-owner-pid" "$test_tmp/r81-sup-pid" &
r81_owner_job=$!
for (( i = 0; i < 100; i++ )); do
  [[ -s $test_tmp/r81-sup-pid ]] && break
  sleep 0.02
done
r81_owner_pid=$(cat "$test_tmp/r81-owner-pid")
r81_sup_pid=$(cat "$test_tmp/r81-sup-pid")
HOME="$test_home" HERMES_HOME="$hermes_home" bash -c '
  set -e
  hermes_home="$HERMES_HOME"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  source <(sed -n "/^hermes_home_deletable()/,/^path_contains_preserved_target()/p" "$1" | sed "\$d")
  source <(sed -n "/^hermes_holders()/,/^}/p" "$1")
  hermes_holders stop owned
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" || {
  kill -KILL "$r81_sup_pid" "$r81_owner_pid" 2>/dev/null || true
  wait "$r81_owner_job" 2>/dev/null || true
  fail "hermes_holders stop must wait for reparented process_supervisor.sh to finish reaping without treating it as foreign"
}
wait "$r81_owner_job" 2>/dev/null || true

# 5. Unrecorded __editable__.myproj-1.0.pth in legacy & PM venvs blocks
#    automatic removal (P2-6), and .git/rr-cache changes checkout_identity (P2-7).
new_home round81-editable-pth-and-rrcache
use_package "$current_release"
run_cli --now || fail "round81 editable/rrcache setup failed" "$(cat "$test_tmp/output")"
r81_fp1=$(HOME="$test_home" HERMES_HOME="$hermes_home" bash -c '
  set -e
  hermes_home="$HERMES_HOME"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  source <(sed -n "/^checkout_identity()/,/^}/p" "$1")
  checkout_identity "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$runtime")
mkdir -p "$runtime/.git/rr-cache/abc123"
printf 'resolution\n' >"$runtime/.git/rr-cache/abc123/postimage"
r81_fp2=$(HOME="$test_home" HERMES_HOME="$hermes_home" bash -c '
  set -e
  hermes_home="$HERMES_HOME"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  source <(sed -n "/^checkout_identity()/,/^}/p" "$1")
  checkout_identity "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$runtime")
[[ $r81_fp1 != "$r81_fp2" ]] || fail "adding a resolution under .git/rr-cache must change checkout_identity"
rm -rf "$runtime/.git/rr-cache"
own_install_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
r81_pm_sp="$hermes_home/installs/$own_install_id/environments/4e147b2038b143b0b7fab2bf42ea1c7b/venv/lib/python3.14/site-packages"
mkdir -p "$r81_pm_sp"
printf 'home = /usr/bin\n' >"$hermes_home/installs/$own_install_id/environments/4e147b2038b143b0b7fab2bf42ea1c7b/venv/pyvenv.cfg"
printf '/home/user/myproj/src\n' >"$r81_pm_sp/__editable__.myproj-1.0.pth"
touch "$test_tmp/package-installed"
run_remove || fail "removal with unrecorded PM __editable__.pth runs" "$(cat "$test_tmp/output")"
[[ -f $r81_pm_sp/__editable__.myproj-1.0.pth ]] ||
  fail "unrecorded __editable__.pth in PM venv must NOT be auto-deleted"

new_home round81-editable-pth-legacy
use_package "$legacy_release"
run_cli --now || fail "round81 legacy editable setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/lib/python3.14/site-packages"
printf '/home/user/myproj/src\n' >"$runtime/venv/lib/python3.14/site-packages/__editable__.myproj-1.0.pth"
touch "$test_tmp/package-installed"
run_remove || fail "removal with unrecorded legacy __editable__.pth runs" "$(cat "$test_tmp/output")"
[[ -f $runtime/venv/lib/python3.14/site-packages/__editable__.myproj-1.0.pth ]] ||
  fail "unrecorded __editable__.pth in legacy venv must NOT be auto-deleted"

# 6. Retrying bootstrap with a working customized .hermes/bin/hermes restores it (P2-5).
new_home round81-bootstrap-retry-custom-rt-bin
use_package "$current_release"
OMARCHY_TEST_NO_MARKER=1 run_cli --now && true
r81_orig_rt_bin=$(cat "$runtime/.hermes/bin/hermes")
cat >"$runtime/.hermes/bin/hermes" <<SH
#!/bin/sh
export HERMES_PROFILE=r81-retry
$(tail -n +2 <<<"$r81_orig_rt_bin")
SH
chmod +x "$runtime/.hermes/bin/hermes"
r81_custom_retry=$(cat "$runtime/.hermes/bin/hermes")
r81_retry_hook="$test_tmp/r81-rewrite-rt-bin"
cat >"$r81_retry_hook" <<'SH'
#!/bin/bash
set -e
printf '%s\n' "$1" >/dev/null
SH
# Overwrite .hermes/bin/hermes during products stage on retry via mock install.sh.
python3 - "$test_tmp/share/install.sh" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1])
txt = p.read_text()
txt = txt.replace(
    'if [[ ! -x $runtime/.hermes/bin/hermes || ! -x $runtime/.hermes/bin/hermes-acp ]]; then',
    'if true; then',
)
p.write_text(txt)
PY
run_cli --now || fail "round81 bootstrap retry with working custom .hermes/bin/hermes failed" "$(cat "$test_tmp/output")"
[[ $(cat "$runtime/.hermes/bin/hermes") == "$r81_custom_retry" ]] ||
  fail "bootstrap retry must restore working customized .hermes/bin/hermes" "$(cat "$runtime/.hermes/bin/hermes")"
use_package "$current_release"

pass "Round 81 regressions (0.23.5 closure_repair exact stock check, external gitdir metadata preservation, system template instance drop-in detection, reparented process_supervisor.sh reap grace, bootstrap retry custom .hermes/bin restore, unrecorded __editable__.pth rejection, .git/rr-cache confirmation fingerprint)"

# Round 82 regressions:
# 1. Bootstrap recovery preserves a customized .hermes/bin/hermes even when its
#    PM env is broken before bootstrap (restoring it once repaired, or keeping
#    a persistent backup if it still fails --version) (P2-1).
new_home round82-bootstrap-custom-rt-bin
use_package "$current_release"
run_cli --now || fail "round82 bootstrap custom setup failed" "$(cat "$test_tmp/output")"
r82_install_id=$(python3 -c "import hashlib, os, sys; print(hashlib.sha256(os.path.realpath(sys.argv[1]).encode()).hexdigest()[:16])" "$runtime")
r82_sentinel="$hermes_home/installs/$r82_install_id/r82-pm-ready"
# Case A: customized launcher depends on the PM environment (currently broken),
# fails --version before bootstrap, and succeeds once bootstrap repairs the PM env.
r82_orig_rt_bin=$(cat "$runtime/.hermes/bin/hermes")
cat >"$runtime/.hermes/bin/hermes" <<WRAP
#!/bin/sh
# custom-r82-pm-wrapper
[ -f "$r82_sentinel" ] || exit 1
$(tail -n +2 <<<"$r82_orig_rt_bin")
WRAP
chmod +x "$runtime/.hermes/bin/hermes"
r82_custom_pm=$(cat "$runtime/.hermes/bin/hermes")
python3 - "$test_tmp/share/install.sh" "$r82_sentinel" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1])
sentinel = sys.argv[2]
txt = p.read_text()
txt = txt.replace(
    'if [[ ! -x $runtime/.hermes/bin/hermes || ! -x $runtime/.hermes/bin/hermes-acp ]]; then',
    f'mkdir -p "$(dirname "{sentinel}")"; : >"{sentinel}"\nif true; then',
)
p.write_text(txt)
PY
run_cli --now || fail "round82 bootstrap recovery with repaired PM env failed" "$(cat "$test_tmp/output")"
[[ $(cat "$runtime/.hermes/bin/hermes") == "$r82_custom_pm" ]] ||
  fail "bootstrap recovery must restore customized .hermes/bin/hermes once its PM env works again" "$(cat "$runtime/.hermes/bin/hermes")"
# Case B: customized launcher still fails --version after bootstrap (e.g. $0-relative
# or broken wrapper) -> upstream stock launcher goes live AND backup is kept.
cat >"$runtime/.hermes/bin/hermes" <<'WRAP'
#!/bin/sh
# custom-r82-always-failing
exit 1
WRAP
chmod +x "$runtime/.hermes/bin/hermes"
run_cli --now || fail "round82 bootstrap recovery with failing custom launcher failed" "$(cat "$test_tmp/output")"
grep -Fq "Saved customized Hermes commands from $runtime/.hermes/bin in " "$test_tmp/output" ||
  fail "bootstrap recovery must keep and announce a backup when a failing customized .hermes/bin launcher is replaced" "$(cat "$test_tmp/output")"
r82_bak_dir=$(find "$test_home/.local/bin" -maxdepth 1 -type d -name '.hermes-rt-bin-before-desktop.*' | head -n1)
[[ -n $r82_bak_dir && -f $r82_bak_dir/hermes ]] && grep -Fq "custom-r82-always-failing" "$r82_bak_dir/hermes" ||
  fail "persistent backup of replaced custom .hermes/bin/hermes must exist" "$(ls -la "$test_home/.local/bin")"
use_package "$current_release"

# 2. Legacy tools/mcp_death_supervisor.py gets owner-first shutdown so it sees
#    stdin EOF after its Hermes owner exits and reaps its detached MCP child (P2-2).
new_home round82-legacy-mcp-supervisor-reap
use_package "$current_release"
run_cli --now || fail "round82 mcp supervisor setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/tools"
cat >"$runtime/tools/mcp_death_supervisor.py" <<'PY'
import os, signal, sys, time
reap_flag = os.environ['R82_REAP_FLAG']
child_pgid = int(sys.argv[1])
def on_term(_s, _f):
    with open(reap_flag, 'w') as fh:
        fh.write('killed-early\n')
    sys.exit(1)
signal.signal(signal.SIGTERM, on_term)
sys.stdin.read()
try:
    os.killpg(child_pgid, signal.SIGTERM)
except ProcessLookupError:
    pass
time.sleep(0.3)
with open(reap_flag, 'w') as fh:
    fh.write('reaped-on-eof\n')
PY
r82_reap_flag="$test_tmp/r82-mcp-reap.txt"
rm -f "$r82_reap_flag"
cat >"$runtime/hermes_cli/main.py" <<'PY'
import os, signal, subprocess, sys, time
rt = sys.argv[1]
reap_flag = sys.argv[2]
# Spawn a detached child process group simulating an MCP server.
mcp = subprocess.Popen(
    ['python3', '-c', 'import time; time.sleep(60)'],
    start_new_session=True,
    stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
)
sup = subprocess.Popen(
    ['python3', os.path.join(rt, 'tools/mcp_death_supervisor.py'), str(mcp.pid)],
    stdin=subprocess.PIPE, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
    env={**os.environ, 'R82_REAP_FLAG': reap_flag},
)
with open(sys.argv[3], 'w') as fh:
    fh.write(f'{mcp.pid} {sup.pid}\n')
def on_term(_s, _f):
    time.sleep(0.3)
    sys.exit(0)
signal.signal(signal.SIGTERM, on_term)
while True:
    time.sleep(1)
PY
r82_pids_file="$test_tmp/r82-mcp-pids.txt"
rm -f "$r82_reap_flag" "$r82_pids_file"
python3 -P "$runtime/hermes_cli/main.py" "$runtime" "$r82_reap_flag" "$r82_pids_file" &
r82_owner_pid=$!
for _ in $(seq 1 40); do
  [[ -s $r82_pids_file ]] && break
  sleep 0.1
done
read -r r82_mcp_pid r82_sup_pid <"$r82_pids_file"
bash -c '
  set -e
  hermes_home="$2"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id="$3"
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  hermes_holders check owned
  hermes_holders stop owned
  hermes_holders verify-empty owned
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$hermes_home" "$(python3 -c "import hashlib, os, sys; print(hashlib.sha256(os.path.realpath(sys.argv[1]).encode()).hexdigest()[:16])" "$runtime")" || {
  kill -9 "$r82_owner_pid" "$r82_mcp_pid" "$r82_sup_pid" 2>/dev/null || true
  fail "hermes_holders must stop Hermes owner first so legacy mcp_death_supervisor.py reaps on EOF"
}
kill -0 "$r82_mcp_pid" 2>/dev/null && {
  kill -9 "$r82_mcp_pid" 2>/dev/null || true
  fail "detached MCP child must be reaped by mcp_death_supervisor.py on EOF"
}
[[ $(cat "$r82_reap_flag" 2>/dev/null || true) == "reaped-on-eof" ]] ||
  fail "mcp_death_supervisor.py must reap on stdin EOF rather than being killed early" "$(cat "$r82_reap_flag" 2>/dev/null || true)"

# 3. Historic hermes.service is discovered in both user scope (cleaned up) and
#    system scope (refuses removal) (P2-3).
new_home round82-historic-hermes-service
use_package "$current_release"
run_cli --now || fail "round82 hermes.service setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_tmp/r82-sys"
cat >"$test_tmp/r82-sys/hermes.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
touch "$test_tmp/package-installed"
if OMARCHY_SYSTEMD_SYSTEM_DIRS="$test_tmp/r82-sys" run_remove; then
  fail "system-scope historic hermes.service targeting managed runtime must refuse removal"
fi
grep -Fq "hermes.service" "$test_tmp/output" ||
  fail "system-scope hermes.service refusal must name hermes.service" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants"
cat >"$test_home/.config/systemd/user/hermes.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
ln -s "../hermes.service" "$test_home/.config/systemd/user/default.target.wants/hermes.service"
run_remove || fail "user-scope historic hermes.service removal failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $test_home/.config/systemd/user/hermes.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes.service ]] ||
  fail "user-scope historic hermes.service and its enablement link must be removed"

# 4. Globally/read-only enabled user gateway refuses removal until masked in
#    ~/.config/systemd/user (-> /dev/null), after which removal succeeds (P2-4).
new_home round82-global-user-unit-mask
use_package "$current_release"
run_cli --now || fail "round82 global user unit setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_tmp/r82-etc-xdg/systemd/user/default.target.wants"
cat >"$test_tmp/r82-etc-xdg/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
ln -s "../hermes-gateway.service" "$test_tmp/r82-etc-xdg/systemd/user/default.target.wants/hermes-gateway.service"
chmod 555 "$test_tmp/r82-etc-xdg/systemd/user/default.target.wants" "$test_tmp/r82-etc-xdg/systemd/user"
touch "$test_tmp/package-installed"
if XDG_CONFIG_DIRS="$test_tmp/r82-etc-xdg" run_remove; then
  chmod 755 "$test_tmp/r82-etc-xdg/systemd/user" "$test_tmp/r82-etc-xdg/systemd/user/default.target.wants"
  fail "read-only user gateway unit / enablement dir targeting managed runtime must refuse removal"
fi
[[ -d $runtime ]] || {
  chmod 755 "$test_tmp/r82-etc-xdg/systemd/user" "$test_tmp/r82-etc-xdg/systemd/user/default.target.wants"
  fail "refused read-only user gateway must preserve runtime"
}
# Masking the unit in ~/.config/systemd/user lets removal succeed cleanly.
mkdir -p "$test_home/.config/systemd/user"
ln -s /dev/null "$test_home/.config/systemd/user/hermes-gateway.service"
XDG_CONFIG_DIRS="$test_tmp/r82-etc-xdg" run_remove || {
  chmod 755 "$test_tmp/r82-etc-xdg/systemd/user" "$test_tmp/r82-etc-xdg/systemd/user/default.target.wants"
  fail "masked read-only user gateway must allow removal to succeed" "$(cat "$test_tmp/output")"
}
chmod 755 "$test_tmp/r82-etc-xdg/systemd/user" "$test_tmp/r82-etc-xdg/systemd/user/default.target.wants"
[[ ! -e $runtime && -L $test_home/.config/systemd/user/hermes-gateway.service ]] ||
  fail "masked read-only user gateway removal must remove runtime and preserve user mask"

# 5. restore_publish_rollback preserves a concurrent updater launcher when
#    _publish_installed_ids is "none" or unset (P3-1).
r82_rb="$test_tmp/r82-rb-concurrent"
mkdir -p "$r82_rb/.local/bin" "$r82_rb/staging"
printf '#!/bin/sh\necho old\n' >"$r82_rb/staging/hermes"
printf '#!/bin/sh\necho concurrent-updater\n' >"$r82_rb/.local/bin/hermes"
chmod +x "$r82_rb/staging/hermes" "$r82_rb/.local/bin/hermes"
bash -c '
  set -e
  HOME="$2"
  _publish_rollback_active=1
  _publish_rollback_dir="$2/staging"
  _publish_started=1
  _publish_touched=" hermes "
  _publish_child=""
  _publish_child_reaped=0
  _publish_late_backup=""
  _publish_late_backups=()
  declare -A _publish_installed_ids=([hermes]="none")
  command_is_ours() { return 0; }
  entry_backed_up() { return 1; }
  source <(sed -n "/^launcher_pin_id()/,/^runtime_git_dir()/p" "$1" | sed "\$d")
  restore_publish_rollback
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$r82_rb"
grep -Fq "concurrent-updater" "$r82_rb/.local/bin/hermes" ||
  fail "restore_publish_rollback must never discard a concurrent updater launcher when installed_id is none"

# 6. dir_tree_fingerprint ignores state/gateway.lifecycle.json during graceful
#    shutdown while still catching unrelated edits inside state/ (P3-2).
r82_fp_dir="$test_tmp/r82-gw-fp"
mkdir -p "$r82_fp_dir/state"
printf '{"phase":"running"}\n' >"$r82_fp_dir/state/gateway.lifecycle.json"
printf 'keep\n' >"$r82_fp_dir/state/user-note.txt"
r82_fp1=$(bash -c '
  _install_lock_fd=""
  source <(sed -n "/^dir_tree_fingerprint()/,/^hermes_holders()/p" "$1" | sed "\$d")
  dir_tree_fingerprint "$2" "" true
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r82_fp_dir")
printf '{"phase":"stopped","ts":123456}\n' >"$r82_fp_dir/state/gateway.lifecycle.json.tmp"
mv -f "$r82_fp_dir/state/gateway.lifecycle.json.tmp" "$r82_fp_dir/state/gateway.lifecycle.json"
r82_fp2=$(bash -c '
  _install_lock_fd=""
  source <(sed -n "/^dir_tree_fingerprint()/,/^hermes_holders()/p" "$1" | sed "\$d")
  dir_tree_fingerprint "$2" "" true
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r82_fp_dir")
[[ -n $r82_fp1 && $r82_fp1 == "$r82_fp2" ]] ||
  fail "shutdown-aware dir_tree_fingerprint must ignore state/gateway.lifecycle.json atomic rewrites"
printf 'edited\n' >"$r82_fp_dir/state/user-note.txt"
r82_fp3=$(bash -c '
  _install_lock_fd=""
  source <(sed -n "/^dir_tree_fingerprint()/,/^hermes_holders()/p" "$1" | sed "\$d")
  dir_tree_fingerprint "$2" "" true
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r82_fp_dir")
[[ $r82_fp3 != "$r82_fp2" ]] ||
  fail "shutdown-aware dir_tree_fingerprint must still detect user edits inside state/"

# 7. Stock legacy venv/lib64 -> lib symlink passes runtime_git_tree_is_clean
#    and auto-removes cleanly without prompting (P3-3).
new_home round82-legacy-venv-lib64
use_package "$legacy_release"
run_cli --now || fail "round82 legacy venv/lib64 setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/venv/lib"
ln -s lib "$runtime/venv/lib64"
touch "$test_tmp/package-installed"
run_remove || fail "removal of clean legacy checkout with venv/lib64 -> lib failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] ||
  fail "clean legacy checkout with stock venv/lib64 -> lib symlink must auto-remove without prompting"
use_package "$current_release"

# 8. Legacy command_is_legacy accepts literal backslash before ordinary letter
#    (e.g. a\b) while still rejecting \\, \$, \", \`, and \<newline> (P3-4).
r82_bs_dir="$test_tmp/r82-bs-a\\b"
mkdir -p "$r82_bs_dir/venv/bin" "$test_tmp/r82-bs-bin"
printf '#!/bin/sh\necho ok\n' >"$r82_bs_dir/venv/bin/hermes"
chmod +x "$r82_bs_dir/venv/bin/hermes"
printf '#!/bin/sh\nexec "%s/venv/bin/hermes" "$@"\n' "$r82_bs_dir" >"$test_tmp/r82-bs-bin/hermes"
chmod +x "$test_tmp/r82-bs-bin/hermes"
bash -c '
  set -e
  runtime="$2"
  source <(sed -n "/^launcher_matches_exec()/,/^ours()/p" "$1" | sed "\$d")
  command_is_legacy "$3" hermes
  runtime="$2\\double"
  ! command_is_legacy "$3" hermes
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$r82_bs_dir" "$test_tmp/r82-bs-bin/hermes" ||
  fail "installer command_is_legacy must accept literal backslash before ordinary letter and reject double backslash"

pass "Round 82 regressions (bootstrap custom .hermes/bin backup & probe-after restore, legacy mcp_death_supervisor.py owner-first EOF reaping, historic hermes.service user+system discovery, read-only user unit mask/refusal, concurrent updater rollback pin, state/gateway.lifecycle.json shutdown fingerprint, legacy venv/lib64 -> lib auto-removal, literal backslash legacy launcher)"

# Round 83 regressions:
# 1. Symlink ~/.config/Hermes pointing into checkout or PM slot prevents
#    runtime-only removal from deleting settings before data confirmation (P2-1).
new_home round83-config-symlink-into-runtime
use_package "$current_release"
run_cli --now || fail "round83 config-in-runtime setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/my-settings" "$test_home/.config"
printf '{"key":"keep"}\n' >"$runtime/my-settings/settings.json"
ln -s "$runtime/my-settings" "$test_home/.config/Hermes"
touch "$test_tmp/package-installed"
run_confirm_remove runtime-only || fail "removal with ~/.config/Hermes pointing into runtime failed" "$(cat "$test_tmp/output")"
[[ -f $runtime/my-settings/settings.json && -L $test_home/.config/Hermes ]] ||
  fail "runtime-only removal must keep runtime when ~/.config/Hermes resolves inside it"

# 2. restore_runtime_bin_entries refuses to overwrite a concurrent replacement
#    between check and rename (P2-2), and probe-after probes $0-relative custom
#    wrappers from $runtime/.hermes/bin (P3-3).
new_home round83-probe-after-sibling-helper
use_package "$current_release"
run_cli --now || fail "round83 probe-after setup failed" "$(cat "$test_tmp/output")"
r83_install_id=$(python3 -c "import hashlib, os, sys; print(hashlib.sha256(os.path.realpath(sys.argv[1]).encode()).hexdigest()[:16])" "$runtime")
r83_sentinel="$hermes_home/installs/$r83_install_id/r83-pm-ready"
r83_orig_rt_bin=$(cat "$runtime/.hermes/bin/hermes")
cat >"$runtime/.hermes/bin/r83-helper" <<WRAP
#!/bin/sh
[ -f "$r83_sentinel" ] || exit 1
$(tail -n +2 <<<"$r83_orig_rt_bin")
WRAP
chmod +x "$runtime/.hermes/bin/r83-helper"
cat >"$runtime/.hermes/bin/hermes" <<'WRAP'
#!/bin/sh
# custom-r83-rel-helper
exec "$(dirname "$0")/r83-helper" "$@"
WRAP
chmod +x "$runtime/.hermes/bin/hermes"
r83_custom_rel=$(cat "$runtime/.hermes/bin/hermes")
python3 - "$test_tmp/share/install.sh" "$r83_sentinel" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1])
sentinel = sys.argv[2]
txt = p.read_text()
txt = txt.replace(
    'if [[ ! -x $runtime/.hermes/bin/hermes || ! -x $runtime/.hermes/bin/hermes-acp ]]; then',
    f'mkdir -p "$(dirname "{sentinel}")"; : >"{sentinel}"\nif true; then',
)
p.write_text(txt)
PY
run_cli --now || fail "round83 bootstrap recovery with \$0-relative custom wrapper failed" "$(cat "$test_tmp/output")"
[[ $(cat "$runtime/.hermes/bin/hermes") == "$r83_custom_rel" ]] ||
  fail "probe-after must run from \$runtime/.hermes/bin so \$0-relative custom wrappers restore live" "$(cat "$runtime/.hermes/bin/hermes")"
use_package "$current_release"

# Test P2-2: restore_hermes_home_bin_entries uses RENAME_NOREPLACE when live was absent.
r83_swap="$test_tmp/r83-noreplace"
mkdir -p "$r83_swap/hh/bin" "$r83_swap/rb"
printf '#!/bin/sh\necho saved\n' >"$r83_swap/rb/hermes"
chmod +x "$r83_swap/rb/hermes"
bash -c '
  set -e
  HERMES_HOME="$2/hh"
  _hh_bin_rollback_dir="$2/rb"
  _hh_bin_backup_dir=""
  _hh_bin_same_as_local=0
  _publish_started=0
  declare -A _hh_bin_orig_pins=([hermes]="old-pin")
  declare -A _hh_bin_was_ours=([hermes]=0)
  source <(sed -n "/^publish_staged_runtime()/,/^install_staged_commands()/p" "$1" | sed "\$d")
  source <(sed -n "/^launcher_pin_id()/,/^runtime_bin_launcher_is_stock()/p" "$1" | sed "\$d")
  command_is_ours() {
    # Simulate a concurrent foreign replacement arriving right after check!
    printf "#!/bin/sh\necho concurrent-winner\n" >"$HERMES_HOME/bin/hermes"
    return 0
  }
  printf "#!/bin/sh\necho stock-before\n" >"$HERMES_HOME/bin/hermes"
  restore_hermes_home_bin_entries rollback || true
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$r83_swap"
grep -Fq "concurrent-winner" "$r83_swap/hh/bin/hermes" ||
  fail "restore_hermes_home_bin_entries must not overwrite a concurrent replacement" "$(cat "$r83_swap/hh/bin/hermes" 2>/dev/null || true)"

# 3. Two independent linked units pointing to the same fragment outside systemd
#    search paths keep separate drop-ins so only the managed one is removed (P2-3).
new_home round83-independent-linked-units
use_package "$current_release"
run_cli --now || fail "round83 linked units setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/ext-units" \
  "$test_home/.config/systemd/user/hermes-gateway-a.service.d" \
  "$test_home/.config/systemd/user/hermes-gateway-b.service.d" \
  "$test_home/.config/systemd/user/default.target.wants"
cat >"$test_home/ext-units/shared.service" <<'UNIT'
[Service]
ExecStart=/usr/bin/true
UNIT
ln -s "$test_home/ext-units/shared.service" "$test_home/.config/systemd/user/hermes-gateway-a.service"
ln -s "$test_home/ext-units/shared.service" "$test_home/.config/systemd/user/hermes-gateway-b.service"
cat >"$test_home/.config/systemd/user/hermes-gateway-a.service.d/override.conf" <<'CONF'
[Service]
ExecStart=
ExecStart=/opt/standalone-hermes/bin/hermes gateway run
CONF
cat >"$test_home/.config/systemd/user/hermes-gateway-b.service.d/override.conf" <<CONF
[Service]
ExecStart=
ExecStart="$runtime/.hermes/bin/hermes" gateway run
CONF
ln -s "../hermes-gateway-a.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway-a.service"
ln -s "../hermes-gateway-b.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway-b.service"
touch "$test_tmp/package-installed"
run_remove || fail "removal with independent linked units sharing external fragment failed" "$(cat "$test_tmp/output")"
[[ -L $test_home/.config/systemd/user/hermes-gateway-a.service && -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway-a.service ]] ||
  fail "independent linked service with standalone drop-in must NOT inherit sibling managed drop-in"
[[ ! -L $test_home/.config/systemd/user/hermes-gateway-b.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway-b.service ]] ||
  fail "linked service whose own drop-in targets managed runtime must be removed"

# 4. gateway_exec_fingerprint decodes escaped spaces in EnvironmentFile= (P2-4).
r83_ef="$test_tmp/r83-env-escape"
mkdir -p "$r83_ef/with space" "$r83_ef/units"
printf 'print("v1")\n' >"$r83_ef/with space/run.py"
printf 'GW_SCRIPT=%s/with\\ space/run.py\n' "$r83_ef" >"$r83_ef/gw.env"
cat >"$r83_ef/units/hermes-gateway.service" <<UNIT
[Service]
EnvironmentFile=$r83_ef/gw.env
ExecStart=/usr/bin/python3 \${GW_SCRIPT}
UNIT
r83_ef_fp1=$(bash -c '
  _install_lock_fd=""
  unit_dir="$2/units"
  HOME="$2"
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$1" | sed "\$d")
  gateway_exec_fingerprint "$2/units/hermes-gateway.service" "hermes-gateway.service"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r83_ef")
printf 'print("v2-modified")\n' >"$r83_ef/with space/run.py"
r83_ef_fp2=$(bash -c '
  _install_lock_fd=""
  unit_dir="$2/units"
  HOME="$2"
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$1" | sed "\$d")
  gateway_exec_fingerprint "$2/units/hermes-gateway.service" "hermes-gateway.service"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r83_ef")
[[ -n $r83_ef_fp1 && $r83_ef_fp1 != "$r83_ef_fp2" ]] ||
  fail "gateway_exec_fingerprint must decode backslash-escaped spaces in EnvironmentFile="

# 5. Restored PM slot preserves staged gateway units and enablement links in
#    commit_verified_quarantines (P2-5).
r83_slot_u="$test_tmp/r83-restored-slot-unit"
mkdir -p "$r83_slot_u/units/default.target.wants" "$r83_slot_u/qunits"
printf '[Service]\nExecStart=/slot/bin/hermes\n' >"$r83_slot_u/qunits/hermes-gateway.service"
ln -s "../hermes-gateway.service" "$r83_slot_u/qunits/link.1.hermes-gateway.service"
bash -c '
  set -e
  unit_dir="$2/units"
  hermes_home="$2/home"
  _install_lock_fd=""
  _commit_marker=""
  _slot_commit_marker=""
  _slot_commit_started=false
  _restored_pm_slot=true
  _quarantine_dir=""
  _quarantine_install=""
  _quarantine_home=""
  _quarantine_config=""
  _quarantine_launchers=""
  _quarantine_home_bin=""
  _quarantine_stamp=""
  _quarantine_units="$2/qunits"
  _quarantine_units_id=$(stat -c "%d:%i" -- "$2/qunits")
  _quarantine_unit_names=("hermes-gateway.service")
  _quarantine_unit_specs=("hermes-gateway.service|dummy")
  _quarantine_unit_cfg_fps=("fp")
  _quarantine_unit_inst_cfgs=("")
  _quarantine_unit_baks=()
  _quarantine_unit_bak_specs=()
  _quarantine_unit_links_src=("link.1.hermes-gateway.service")
  _quarantine_unit_links_dst=("$2/units/default.target.wants/hermes-gateway.service")
  _quarantine_unit_links_specs=("link.1.hermes-gateway.service|dummy")
  _quarantine_unit_links_owner=("")
  _quarantine_unit_links_cfg_fp=("")
  _quarantine_unit_links_inst=("")
  _quarantine_unit_links_ufile=("")
  _quarantine_xdev_link_dirs=()
  _quarantine_xdev_link_src=()
  _quarantine_xdev_link_dst=()
  _quarantine_xdev_link_specs=()
  _quarantine_xdev_link_owner=()
  _quarantine_xdev_link_cfg_fp=()
  _quarantine_xdev_link_inst=()
  _quarantine_xdev_link_ufile=()
  _quarantine_xdev_unit_names=()
  _verified_quarantine_units=()
  _failed_quarantine_paths=()
  _stranded_restore_paths=()
  unit_commit_config_unchanged() { return 0; }
  source <(sed -n "/^restore_quarantine()/,/^cleanup_remove()/p" "$1" | sed "\$d")
  commit_verified_quarantines
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r83_slot_u"
[[ -f $r83_slot_u/units/hermes-gateway.service && -L $r83_slot_u/units/default.target.wants/hermes-gateway.service ]] ||
  fail "commit_verified_quarantines must restore staged gateway units and links when _restored_pm_slot is true"

# 6. Sibling install opening shared state.db does NOT block runtime-only removal
#    (scope=owned), while still blocking full data removal (scope=full) (P2-6).
new_home round83-sibling-state-db
use_package "$current_release"
run_cli --now || fail "round83 sibling state.db setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/installs/sibling1234567890"
printf 'sqlite-data\n' >"$hermes_home/state.db"
cat >"$hermes_home/installs/sibling1234567890/worker.py" <<'PY'
import sys, time
f1 = open(__file__, 'r')
f2 = open(sys.argv[1], 'r')
time.sleep(60)
PY
python3 "$hermes_home/installs/sibling1234567890/worker.py" "$hermes_home/state.db" &
r83_sib_pid=$!
sleep 0.2
touch "$test_tmp/package-installed"
if ! run_remove; then
  kill -9 "$r83_sib_pid" 2>/dev/null || true
  wait "$r83_sib_pid" 2>/dev/null || true
  fail "sibling install holding shared state.db must NOT block runtime-only removal" "$(cat "$test_tmp/output")"
fi
kill -0 "$r83_sib_pid" 2>/dev/null || fail "sibling install holding shared state.db must remain running after runtime-only removal"
kill "$r83_sib_pid" 2>/dev/null || true
wait "$r83_sib_pid" 2>/dev/null || true
[[ ! -e $runtime && -f $hermes_home/state.db ]] ||
  fail "runtime-only removal with sibling state.db holder must remove runtime and preserve state.db"

# 7. System-scope unit using %h/.hermes/... expands %h to /root (not desktop
#    user HOME) and does NOT falsely block removal (P2-7), AND user-scope unit
#    with ExecSearchPath= + bare ExecStart=hermes is discovered and cleaned (P3-1).
new_home round83-system-pct-h-and-execsearchpath
use_package "$current_release"
run_cli --now || fail "round83 %h/ExecSearchPath setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_tmp/r83-sys-pcth" "$test_home/.config/systemd/user/default.target.wants"
cat >"$test_tmp/r83-sys-pcth/hermes-gateway.service" <<'UNIT'
[Service]
ExecStart=%h/.hermes/hermes-agent/.hermes/bin/hermes gateway run
UNIT
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<'UNIT'
[Service]
ExecSearchPath=%h/.local/bin:/usr/bin
ExecStart=hermes gateway run
UNIT
ln -s "../hermes-gateway.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway.service"
touch "$test_tmp/package-installed"
OMARCHY_SYSTEMD_SYSTEM_DIRS="$test_tmp/r83-sys-pcth" run_remove ||
  fail "system-scope %h must expand to /root rather than user HOME" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $test_home/.config/systemd/user/hermes-gateway.service && ! -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway.service ]] ||
  fail "user gateway with ExecSearchPath= and bare ExecStart=hermes must be discovered and removed"

# 8. Remover launcher_matches_exec handles runtime paths containing a literal
#    newline (P3-2).
r83_nl_dir="$test_tmp/r83-nl-a
b"
mkdir -p "$r83_nl_dir/.hermes/bin" "$test_tmp/r83-nl-bin"
printf '#!/bin/sh\necho ok\n' >"$r83_nl_dir/.hermes/bin/hermes"
chmod +x "$r83_nl_dir/.hermes/bin/hermes"
printf "#!/bin/sh\nexec '%s/.hermes/bin/hermes' \"\$@\"\n" "$r83_nl_dir" >"$test_tmp/r83-nl-bin/hermes"
chmod +x "$test_tmp/r83-nl-bin/hermes"
bash -c '
  set -e
  source <(sed -n "/^launcher_matches_exec()/,/^normalize_link_target()/p" "$1" | sed "\$d")
  launcher_matches_exec "$3" 0 "exec '\''$2/.hermes/bin/hermes'\'' \"\$@\""
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r83_nl_dir" "$test_tmp/r83-nl-bin/hermes" ||
  fail "remover launcher_matches_exec must match valid launchers whose path contains a newline"

# 9. Confirmed settings deletion of an unwritable ~/.config/Hermes exits
#    non-zero rather than 0 (P3-4).
new_home round83-unwritable-config-exits-nonzero
use_package "$current_release"
run_cli --now || fail "round83 unwritable config setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/Hermes/sub"
printf 'keep\n' >"$test_home/.config/Hermes/sub/data.json"
chmod 555 "$test_home/.config/Hermes/sub"
touch "$test_tmp/package-installed"
if run_confirm_remove all; then
  chmod 755 "$test_home/.config/Hermes/sub"
  fail "confirmed deletion of unwritable ~/.config/Hermes must exit non-zero"
fi
chmod 755 "$test_home/.config/Hermes/sub"
[[ -f $test_home/.config/Hermes/sub/data.json ]] ||
  fail "unwritable ~/.config/Hermes must be restored intact on failed deletion"

pass "Round 83 regressions (config symlink inside runtime guard, RENAME_NOREPLACE bin restore & \$0-relative probe-after, independent linked systemd units, EnvironmentFile escaped-space rollback fingerprint, restored PM slot unit preservation, sibling state.db runtime-only removal, system-scope %h=/root & ExecSearchPath bare ExecStart, multiline newline remover launcher, unwritable ~/.config/Hermes non-zero exit)"

# Round 84 regressions:
# 1. Trailing newline in HERMES_HOME must NOT be stripped onto a sibling home
#    and delete the sibling's clean Omarchy-managed runtime (P2-1).
new_home round84-trailing-newline-hermes-home
use_package "$current_release"
r84_sib_home="$test_home/r84-home"
r84_nl_home="$test_home/r84-home"$'\n'
mkdir -p "$r84_sib_home" "$r84_nl_home"
HERMES_HOME="$r84_sib_home" HOME="$test_home" PATH="$test_tmp/bin:$PATH" OMARCHY_PATH="$ROOT" \
  "$test_tmp/bin/omarchy-install-hermes-cli" --now >"$test_tmp/output" 2>&1 ||
  fail "round84 sibling home setup failed" "$(cat "$test_tmp/output")"
[[ -d $r84_sib_home/hermes-agent ]] || fail "round84 sibling runtime should exist"
touch "$test_tmp/package-installed"
HERMES_HOME="$r84_nl_home" HOME="$test_home" PATH="$test_tmp/bin:$PATH" OMARCHY_PATH="$ROOT" \
  "$test_tmp/bin/omarchy-remove-ai-hermes" </dev/null >"$test_tmp/output" 2>&1 ||
  fail "removal with trailing-newline HERMES_HOME failed" "$(cat "$test_tmp/output")"
[[ -d $r84_sib_home/hermes-agent ]] ||
  fail "removal with trailing-newline HERMES_HOME must NEVER delete sibling directory without newline"

# 2. UnsetEnvironment= strips child env AFTER ExecStart= variable expansion so
#    a standalone unit using $ENTRY before a managed path argument is preserved (P2-2).
new_home round84-unset-env-order
use_package "$current_release"
run_cli --now || fail "round84 UnsetEnvironment setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
Environment=ENTRY=/opt/standalone/run.py
UnsetEnvironment=ENTRY
ExecStart=/usr/bin/python3 \$ENTRY "$runtime/hermes"
UNIT
ln -s "../hermes-gateway.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway.service"
touch "$test_tmp/package-installed"
run_remove || fail "removal with UnsetEnvironment= standalone gateway failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway.service && -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway.service ]] ||
  fail "UnsetEnvironment= must not unset \$ENTRY before ExecStart= expansion and delete a standalone unit"

# 3. Setup retry must NOT snapshot a pre-existing locally installed wheel inside
#    a reused PM environment into omarchy-desktop-venv-records (P2-3).
new_home round84-retry-local-wheel-not-snapshotted
use_package "$current_release"
OMARCHY_TEST_NO_MARKER=1 run_cli --now && true
r84_iid=$(python3 -c "import hashlib, os, sys; print(hashlib.sha256(os.path.realpath(sys.argv[1]).encode()).hexdigest()[:16])" "$runtime")
r84_pm_sp="$hermes_home/installs/$r84_iid/environments/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa/venv/lib/python3.14/site-packages"
mkdir -p "$r84_pm_sp/mywheel" "$r84_pm_sp/mywheel-1.0.dist-info"
printf 'x = 1\n' >"$r84_pm_sp/mywheel/__init__.py"
python3 - "$r84_pm_sp" <<'PY'
import base64, hashlib, sys
from pathlib import Path
sp = Path(sys.argv[1])
data = (sp / 'mywheel/__init__.py').read_bytes()
dig = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b'=').decode()
(sp / 'mywheel-1.0.dist-info/RECORD').write_text(f'mywheel/__init__.py,sha256={dig},{len(data)}\nmywheel-1.0.dist-info/RECORD,,\n')
PY
run_cli --now || fail "round84 retry after local wheel install failed" "$(cat "$test_tmp/output")"
touch "$test_tmp/package-installed"
run_remove || fail "removal after retry with pre-existing local wheel runs" "$(cat "$test_tmp/output")"
[[ -f $r84_pm_sp/mywheel/__init__.py ]] ||
  fail "setup retry must NOT add a pre-existing local wheel in a reused PM env to omarchy-desktop-venv-records"

# 4. Stock 0.23.5 detached Desktop gateway using $HERMES_HOME/tools Python (P2-4)
#    AND Hermes Desktop -P -u -c ticket helper child (P3-1) are classified as owned.
new_home round84-tools-detached-and-ticket-helper
use_package "$current_release"
run_cli --now || fail "round84 tools detached/helper setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/tools/python/bin" "$hermes_home/logs" "$runtime/hermes_cli"
ln -s "$(command -v python3)" "$hermes_home/tools/python/bin/python3"
cat >"$runtime/hermes_cli/main.py" <<'PY'
import time
time.sleep(60)
PY
: >"$runtime/hermes_cli/__init__.py"
# Spawn detached gateway using $HERMES_HOME/tools/python/bin/python3 with stock 0.23.5 invariants.
(
  cd "$runtime"
  exec env HERMES_GATEWAY_DETACHED=1 HERMES_HOME="$hermes_home" \
    "$hermes_home/tools/python/bin/python3" -m hermes_cli.main gateway run \
    </dev/null >"$hermes_home/logs/gateway-stdio.log" 2>&1
) &
r84_det_pid=$!
# Spawn a real ELF mock seeded Desktop binary that starts a -P -u -c ticket helper child.
r84_helper_pidfile="$test_tmp/r84-helper.pid"
rm -f "$r84_helper_pidfile"
cp "$(command -v python3)" "$native/Hermes"
chmod +x "$native/Hermes"
"$native/Hermes" -c "import subprocess, sys, time; p = subprocess.Popen([sys.argv[1], '-P', '-u', '-c', 'import time; time.sleep(60)']); open(sys.argv[2], 'w').write(str(p.pid)); time.sleep(60)" \
  "$hermes_home/tools/python/bin/python3" "$r84_helper_pidfile" &
r84_desk_pid=$!
for _ in $(seq 1 40); do
  [[ -s $r84_helper_pidfile ]] && break
  sleep 0.1
done
r84_helper_pid=$(cat "$r84_helper_pidfile")
sleep 0.2
bash -c '
  set -e
  hermes_home="$2"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id="$3"
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  hermes_holders verify-pids owned "$4" "$5"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$hermes_home" "$(python3 -c "import hashlib, os, sys; print(hashlib.sha256(os.path.realpath(sys.argv[1]).encode()).hexdigest()[:16])" "$runtime")" "$r84_det_pid" "$r84_helper_pid" || {
  kill -9 "$r84_det_pid" "$r84_desk_pid" "$r84_helper_pid" 2>/dev/null || true
  fail "detached 0.23.5 gateway using \$HERMES_HOME/tools Python and Desktop -P -u -c ticket helper must both classify as owned Hermes"
}
kill -9 "$r84_det_pid" "$r84_desk_pid" "$r84_helper_pid" 2>/dev/null || true
wait "$r84_det_pid" "$r84_desk_pid" "$r84_helper_pid" 2>/dev/null || true

# 5. Pending-reload live definition check handles spaced paths and semicolons in
#    inline Python -I -c launchers from systemctl show ExecStart= (P2-5).
r84_sp_home="$test_tmp/r84 spaced home"
mkdir -p "$r84_sp_home/hermes-agent/.hermes/bin" "$test_tmp/r84-sp-units" "$test_tmp/r84-sp-bin"
cat >"$test_tmp/r84-sp-units/hermes-gateway.service" <<'UNIT'
[Service]
ExecStart=/opt/standalone/hermes gateway run
UNIT
cat >"$test_tmp/r84-sp-bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "show" && " \$* " == *"NeedDaemonReload"* ]]; then
  printf 'NeedDaemonReload=yes\nFragmentPath=%s\nDropInPaths=\n' "$test_tmp/r84-sp-units/hermes-gateway.service"
  exit 0
elif [[ \$2 == "show" && " \$* " == *"ExecStart"* ]]; then
  printf 'ExecStart={ path=%s/hermes-agent/.hermes/bin/hermes ; argv[]=%s/hermes-agent/.hermes/bin/hermes gateway run ; ignore_errors=no ; start_time=[n/a] }\nWorkingDirectory=\nEnvironment=\nEnvironmentFiles=\n' "$r84_sp_home" "$r84_sp_home"
  exit 0
elif [[ \$2 == "show-environment" ]]; then
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/r84-sp-bin/systemctl"
r84_reload_rc=0
PATH="$test_tmp/r84-sp-bin:$PATH" bash -c '
  hermes_home="$2"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  unit_dir="$3"
  _install_lock_fd=""
  source <(sed -n "/^unit_targets_runtime()/,/^gateway_unit_fingerprint()/p" "$1" | sed "\$d")
  unit_targets_runtime "$3/hermes-gateway.service" true "" user
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r84_sp_home" "$test_tmp/r84-sp-units" || r84_reload_rc=$?
(( r84_reload_rc == 2 )) ||
  fail "manager_live_definition_matches must return rc=2 for unquoted spaced managed path in systemctl show ExecStart=" "rc=$r84_reload_rc"
# Now test real upstream 0.23.5 inline Python -I -c with semicolons in systemctl show ExecStart=.
r84_inline_code="import os, sys, runpy; os.environ.pop('PYTHONHOME', None); os.environ.pop('PYTHONPATH', None); os.environ.pop('VIRTUAL_ENV', None); sys.path.insert(0, '$r84_sp_home/hermes-agent'); os.environ['HERMES_HOME'] = os.environ.get('HERMES_HOME') or '$r84_sp_home'; import hermes_bootstrap; runpy.run_module('hermes_cli.main', run_name='__main__', alter_sys=True)"
cat >"$test_tmp/r84-sp-bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$2 == "show" && " \$* " == *"NeedDaemonReload"* ]]; then
  printf 'NeedDaemonReload=yes\nFragmentPath=%s\nDropInPaths=\n' "$test_tmp/r84-sp-units/hermes-gateway.service"
  exit 0
elif [[ \$2 == "show" && " \$* " == *"ExecStart"* ]]; then
  printf 'ExecStart={ path=/usr/bin/python3 ; argv[]=/usr/bin/python3 -I -c %s gateway run ; ignore_errors=no ; start_time=[n/a] }\nWorkingDirectory=\nEnvironment=\nEnvironmentFiles=\n' "$r84_inline_code"
  exit 0
elif [[ \$2 == "show-environment" ]]; then
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/r84-sp-bin/systemctl"
r84_reload_rc2=0
PATH="$test_tmp/r84-sp-bin:$PATH" bash -c '
  hermes_home="$2"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  unit_dir="$3"
  _install_lock_fd=""
  source <(sed -n "/^unit_targets_runtime()/,/^gateway_unit_fingerprint()/p" "$1" | sed "\$d")
  unit_targets_runtime "$3/hermes-gateway.service" true "" user
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r84_sp_home" "$test_tmp/r84-sp-units" || r84_reload_rc2=$?
(( r84_reload_rc2 == 2 )) ||
  fail "manager_live_definition_matches must return rc=2 for inline Python -I -c with semicolons in systemctl show ExecStart=" "rc=$r84_reload_rc2"

# 6. Editing unrelated ~/.local/bin/hermes-acp does NOT invalidate rollback
#    fingerprint for a unit directly executing checkout's hermes launcher (P3-2).
r84_fp_box="$test_tmp/r84-acp-fp"
mkdir -p "$r84_fp_box/.local/bin" "$r84_fp_box/rt/.hermes/bin" "$r84_fp_box/units"
printf '#!/bin/sh\necho hermes\n' >"$r84_fp_box/rt/.hermes/bin/hermes"
printf '#!/bin/sh\necho acp-v1\n' >"$r84_fp_box/.local/bin/hermes-acp"
chmod +x "$r84_fp_box/rt/.hermes/bin/hermes" "$r84_fp_box/.local/bin/hermes-acp"
cat >"$r84_fp_box/units/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$r84_fp_box/rt/.hermes/bin/hermes" gateway run
UNIT
r84_gfp1=$(bash -c '
  _install_lock_fd=""
  HOME="$2"
  hermes_home="$2/.hermes"
  unit_dir="$2/units"
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$1" | sed "\$d")
  gateway_exec_fingerprint "$2/units/hermes-gateway.service" "hermes-gateway.service"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r84_fp_box")
printf '#!/bin/sh\necho acp-v2-edited\n' >"$r84_fp_box/.local/bin/hermes-acp"
r84_gfp2=$(bash -c '
  _install_lock_fd=""
  HOME="$2"
  hermes_home="$2/.hermes"
  unit_dir="$2/units"
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$1" | sed "\$d")
  gateway_exec_fingerprint "$2/units/hermes-gateway.service" "hermes-gateway.service"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r84_fp_box")
[[ -n $r84_gfp1 && $r84_gfp1 == "$r84_gfp2" ]] ||
  fail "editing unrelated ~/.local/bin/hermes-acp must NOT invalidate gateway_exec_fingerprint for a checkout hermes unit"

# 7. Legacy venv rollback with empty _pending_venv_complete_id must NOT unlink
#    a concurrently created .hermes-bootstrap-complete marker (P3-3).
r84_vrb="$test_tmp/r84-venv-rb"
mkdir -p "$r84_vrb/rt" "$r84_vrb/bak-venv"
printf 'concurrent-marker\n' >"$r84_vrb/rt/.hermes-bootstrap-complete"
bash -c '
  set -e
  runtime="$2/rt"
  _pending_venv_backup="$2/bak-venv"
  _pending_venv_rt_id=$(stat -c "%d:%i" -- "$runtime")
  _pending_venv_created_id=""
  _pending_venv_remove_complete=true
  _pending_venv_complete_id=""
  _clone_staging=""
  _git_tpl_dir=""
  _staging_dir=""
  _app_files_tmp=""
  _pre_bootstrap_records=""
  _pkg_snapshot=""
  _install_lock_fd=""
  restore_publish_rollback() { return 0; }
  runtime_slot_id() { stat -c "%d:%i" -- "$runtime"; }
  release_install_lock() { return 0; }
  source <(sed -n "/^launcher_pin_id()/,/^entry_pin_id()/p" "$1" | sed "\$d")
  source <(sed -n "/^publish_staged_runtime()/,/^install_staged_commands()/p" "$1" | sed "\$d")
  source <(sed -n "/^cleanup_install()/,/^wire_local_bin_on_shell_path()/p" "$1" | sed "\$d")
  cleanup_install
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$r84_vrb"
[[ -d $r84_vrb/rt/venv && -f $r84_vrb/rt/.hermes-bootstrap-complete ]] ||
  fail "legacy venv rollback with empty _pending_venv_complete_id must restore old venv without deleting an unpinned .hermes-bootstrap-complete"

pass "Round 84 regressions (trailing-newline HERMES_HOME preservation, UnsetEnvironment= ordering after ExecStart= expansion, retry pre-existing local wheel excluded from venv RECORD snapshot, 0.23.5 tools-Python detached gateway & Desktop ticket helper attribution, pending-reload spaced path & semicolon inline Python parser, unrelated launcher edit preserving gateway rollback, pinned legacy venv marker rollback)"

# Round 85 regressions:
# 1. Symlink nested inside ~/.config/Hermes pointing into checkout prevents
#    runtime-only removal from erasing Desktop settings (P2-1).
new_home round85-nested-config-symlink
use_package "$current_release"
run_cli --now || fail "round85 nested config symlink setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/Hermes"
printf '{"token":"keep"}\n' >"$runtime/my-settings.json"
ln -s "$runtime/my-settings.json" "$test_home/.config/Hermes/settings.json"
touch "$test_tmp/package-installed"
run_confirm_remove runtime-only || fail "removal with nested ~/.config/Hermes symlink failed" "$(cat "$test_tmp/output")"
[[ -f $runtime/my-settings.json && -L $test_home/.config/Hermes/settings.json ]] ||
  fail "runtime-only removal must keep runtime when a symlink inside ~/.config/Hermes targets it"

# 2. path_contains_preserved_target preserves trailing newline in HERMES_HOME (P2-2).
r85_nl_home="$test_tmp/r85-nl-home"$'\n'
mkdir -p "$r85_nl_home/real-checkout"
bash -c '
  set -e
  hermes_home="$2"
  _preserved_symlink_target="$2/real-checkout"
  source <(sed -n "/^path_contains_preserved_target()/,/^home_has_linked_worktrees()/p" "$1" | sed "\$d")
  path_contains_preserved_target "$hermes_home"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r85_nl_home" ||
  fail "path_contains_preserved_target must detect preserved target inside trailing-newline HERMES_HOME"

# 3. Inactive gateway with BindReadOnlyPaths= or RootDirectory= is NOT treated
#    as Omarchy-owned (P2-3).
new_home round85-fs-remap-unit
use_package "$current_release"
run_cli --now || fail "round85 fs-remap setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user/default.target.wants"
cat >"$test_home/.config/systemd/user/hermes-gateway-bind.service" <<UNIT
[Service]
BindReadOnlyPaths=/opt/other-hermes:$runtime
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cat >"$test_home/.config/systemd/user/hermes-gateway-root.service" <<UNIT
[Service]
RootDirectory=/srv/hermes-chroot
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
ln -s "../hermes-gateway-bind.service" "$test_home/.config/systemd/user/default.target.wants/hermes-gateway-bind.service"
touch "$test_tmp/package-installed"
run_remove || fail "removal with mount-namespace remapped units failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && -f $test_home/.config/systemd/user/hermes-gateway-bind.service && -L $test_home/.config/systemd/user/default.target.wants/hermes-gateway-bind.service && -f $test_home/.config/systemd/user/hermes-gateway-root.service ]] ||
  fail "inactive gateway units with BindReadOnlyPaths= or RootDirectory= must NOT be deleted"

# 4. gateway_exec_fingerprint follows multiline -c in stock 0.23.5 launchers
#    so changing the pinned Python interpreter invalidates rollback (P2-4).
r85_ml="$test_tmp/r85-multiline-exec"
mkdir -p "$r85_ml/bin" "$r85_ml/rt/.hermes/bin" "$r85_ml/units"
printf '#!/bin/sh\necho py-v1\n' >"$r85_ml/bin/python3"
chmod +x "$r85_ml/bin/python3"
cat >"$r85_ml/rt/.hermes/bin/hermes" <<WRAP
#!/bin/sh
exec '$r85_ml/bin/python3' -I -B -c 'import os
print("multiline")
' "\$@"
WRAP
chmod +x "$r85_ml/rt/.hermes/bin/hermes"
cat >"$r85_ml/units/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$r85_ml/rt/.hermes/bin/hermes" gateway run
UNIT
r85_mfp1=$(bash -c '
  _install_lock_fd=""
  HOME="$2"
  hermes_home="$2/.hermes"
  unit_dir="$2/units"
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$1" | sed "\$d")
  gateway_exec_fingerprint "$2/units/hermes-gateway.service" "hermes-gateway.service"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r85_ml")
printf '#!/bin/sh\necho py-v2-changed\n' >"$r85_ml/bin/python3"
r85_mfp2=$(bash -c '
  _install_lock_fd=""
  HOME="$2"
  hermes_home="$2/.hermes"
  unit_dir="$2/units"
  source <(sed -n "/^gateway_exec_fingerprint()/,/^restart_stopped_gateway_units()/p" "$1" | sed "\$d")
  gateway_exec_fingerprint "$2/units/hermes-gateway.service" "hermes-gateway.service"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r85_ml")
[[ -n $r85_mfp1 && $r85_mfp1 != "$r85_mfp2" ]] ||
  fail "gateway_exec_fingerprint must parse multiline -c exec launchers and detect Python interpreter edits"

# 5. runtime_bin_launcher_is_stock rejects a custom Python pin (P2-5).
r85_pin_rt="$test_tmp/r85-custom-py-rt"
mkdir -p "$r85_pin_rt/hermes_cli" "$r85_pin_rt/.hermes/bin" "$test_tmp/r85-pin-hh/tools/python/bin"
cat >"$r85_pin_rt/hermes_cli/_launchers.py" <<'PY'
ENTRY_POINTS = {"hermes": ("hermes_cli.main", "main")}
def _launcher_script(name, root, closure_repair):
    module, func = ENTRY_POINTS[name]
    return f"import sys; sys.path.insert(0, {root!r}); print({module!r}, {func!r})"
PY
python3 - "$r85_pin_rt" "$test_tmp/r85-pin-hh" <<'PY'
import shlex, sys
from pathlib import Path
rt = Path(sys.argv[1]).resolve()
hh = Path(sys.argv[2]).resolve()
script = f"import sys; sys.path.insert(0, {str(rt)!r}); print('hermes_cli.main', 'main')"
(rt / ".hermes/bin/hermes-stock").write_text(f'#!/bin/sh\nexec {shlex.join([str(hh / "tools/python/bin/python3"), "-I", "-c", script])} "$@"\n')
(rt / ".hermes/bin/hermes-custom-py").write_text(f'#!/bin/sh\nexec {shlex.join(["/opt/custom-py/bin/python3.12", "-I", "-c", script])} "$@"\n')
(rt / ".hermes/bin/hermes-sys-py").write_text(f'#!/bin/sh\nexec {shlex.join(["/usr/bin/python3", "-I", "-c", script])} "$@"\n')
PY
bash -c '
  set -e
  runtime="$2"
  HERMES_HOME="$3"
  _install_lock_fd=""
  source <(sed -n "/^runtime_bin_launcher_is_stock()/,/^}/p" "$1")
  runtime_bin_launcher_is_stock "$runtime/.hermes/bin/hermes-stock" hermes
  ! runtime_bin_launcher_is_stock "$runtime/.hermes/bin/hermes-custom-py" hermes || exit 1
  ! runtime_bin_launcher_is_stock "$runtime/.hermes/bin/hermes-sys-py" hermes || exit 1
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$r85_pin_rt" "$test_tmp/r85-pin-hh" ||
  fail "runtime_bin_launcher_is_stock must accept managed tools Python and reject a custom or system Python pin"

# 6. Verified legacy systemd MainPID with custom argv[0] (@ prefix) classifies as
#    owned Hermes (P3-2).
new_home round85-verified-mainpid-argv0
use_package "$legacy_release"
run_cli --now || fail "round85 verified MainPID setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/hermes_cli"
cat >"$runtime/hermes_cli/main.py" <<'PY'
import time
time.sleep(60)
PY
: >"$runtime/hermes_cli/__init__.py"
(
  cd "$runtime"
  exec -a custom-hermes-gw "$(command -v python3)" -m hermes_cli.main gateway run
) &
r85_gw_pid=$!
sleep 0.2
r85_gw_st=$(awk '{rp = index($0, ")"); s = substr($0, rp + 2); split(s, f, " "); print f[20]}' "/proc/$r85_gw_pid/stat")
bash -c '
  set -e
  hermes_home="$2"
  resolved_home=$(realpath -m -- "$hermes_home")
  resolved_runtime=$(realpath -m -- "$hermes_home/hermes-agent")
  runtime_install_id="$3"
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  OMARCHY_VERIFIED_MAIN_PID="$4:$5:" hermes_holders verify-pids owned "$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$hermes_home" "$(python3 -c "import hashlib, os, sys; print(hashlib.sha256(os.path.realpath(sys.argv[1]).encode()).hexdigest()[:16])" "$runtime")" "$r85_gw_pid" "$r85_gw_st" || {
  kill -9 "$r85_gw_pid" 2>/dev/null || true
  fail "verified systemd MainPID with custom argv[0] (@ prefix) must classify as owned Hermes"
}
kill -9 "$r85_gw_pid" 2>/dev/null || true
wait "$r85_gw_pid" 2>/dev/null || true
use_package "$current_release"

# 7. Active gateway with OnSuccess= refuses removal without stopping (P3-3).
new_home round85-onsuccess-refusal
use_package "$current_release"
run_cli --now || fail "round85 OnSuccess setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cp "$test_tmp/bin/systemctl" "$test_tmp/bin/systemctl.r85-orig"
cat >"$test_tmp/bin/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--user" && \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  echo active; exit 0
elif [[ \$1 == "--user" && \$2 == "show" && " \$* " == *"OnSuccess"* ]]; then
  printf 'InvocationID=r85inv\nMainPID=0\nControlGroup=\nId=hermes-gateway.service\nSubState=running\nConsistsOf=\nPropagatesStopTo=\nBoundBy=\nRequiredBy=\nRequisiteOf=\nUpheldBy=\nOnSuccess=cleanup.service\nTransient=no\n'
  exit 0
fi
exec "$test_tmp/bin/systemctl.r85-orig" "\$@"
MOCK
chmod +x "$test_tmp/bin/systemctl"
touch "$test_tmp/package-installed"
if run_remove; then
  mv -f "$test_tmp/bin/systemctl.r85-orig" "$test_tmp/bin/systemctl"
  fail "active gateway with OnSuccess= must refuse removal"
fi
mv -f "$test_tmp/bin/systemctl.r85-orig" "$test_tmp/bin/systemctl"
grep -Fq "OnSuccess" "$test_tmp/output" ||
  fail "OnSuccess refusal must explain why the unit was not stopped" "$(cat "$test_tmp/output")"

# 8. Confirmed home deletion of unwritable ~/.hermes subdir exits non-zero (P3-4).
new_home round85-unwritable-home-exits-nonzero
use_package "$current_release"
run_cli --now || fail "round85 unwritable home setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/memories/locked"
printf 'keep\n' >"$hermes_home/memories/locked/note.txt"
chmod 555 "$hermes_home/memories/locked"
touch "$test_tmp/package-installed"
if run_confirm_remove all; then
  chmod 755 "$hermes_home/memories/locked"
  fail "confirmed deletion of unwritable ~/.hermes subdir must exit non-zero"
fi
chmod 755 "$hermes_home/memories/locked"
[[ -f $hermes_home/memories/locked/note.txt ]] ||
  fail "unwritable ~/.hermes must be restored intact on failed deletion"

# 9. Locally replaced unrecorded regular ELF venv/bin/python3 is NOT auto-deleted (P3-5).
new_home round85-custom-elf-venv-python
use_package "$legacy_release"
run_cli --now || fail "round85 custom ELF setup failed" "$(cat "$test_tmp/output")"
rm -f "$runtime/venv/bin/python"
cp "$(command -v python3)" "$runtime/venv/bin/python"
touch "$test_tmp/package-installed"
run_remove || fail "removal with locally replaced ELF venv/bin/python runs" "$(cat "$test_tmp/output")"
[[ -f $runtime/venv/bin/python ]] ||
  fail "locally replaced unrecorded regular ELF venv/bin/python must NOT be auto-deleted"
use_package "$current_release"

pass "Round 85 regressions (nested ~/.config/Hermes symlink guard, trailing-newline path_contains_preserved_target, mount-namespace unit fail-closed, multiline -c gateway_exec_fingerprint, custom Python pin preservation, verified MainPID custom argv[0], OnSuccess= stop guard, unwritable ~/.hermes non-zero exit, unrecorded ELF venv/bin/python rejection)"

# Round 86 regressions:
# 1. Symlinked ~/.config/Hermes pointing to an external directory whose nested
#    settings.json links into the checkout blocks runtime-only removal (P2-1).
new_home round86-symlinked-config-nested-link
use_package "$current_release"
run_cli --now || fail "round86 symlinked-config setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/ext-cfg" "$test_home/.config"
printf '{"theme":"dark"}\n' >"$runtime/settings.json"
ln -s "$runtime/settings.json" "$test_home/ext-cfg/settings.json"
ln -s "$test_home/ext-cfg" "$test_home/.config/Hermes"
bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  runtime_install_id=""
  _install_lock_fd=""
  source <(sed -n "/^runtime_contains_desktop_config()/,/^}/p" "$1")
  runtime_contains_desktop_config "$3"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" ||
  fail "runtime_contains_desktop_config must detect nested symlinks under a symlinked ~/.config/Hermes"

# 2. runtime_clean_or_only_patched rejects gitignored frontend output dirs
#    such as ui-tui/dist/local.css on retry (P2-2).
new_home round86-frontend-dist-retry
use_package "$current_release"
run_cli --now || fail "round86 frontend-dist setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/ui-tui/dist"
printf 'body { color: blue; }\n' >"$runtime/ui-tui/dist/local.css"
bash -c '
  set -e
  _pkg_runtime_patch=""
  _install_lock_fd=""
  runtime_git_dir() { return 1; }
  source <(sed -n "/^runtime_clean_or_only_patched()/,/^}/p" "$1")
  ! runtime_clean_or_only_patched "$2" true
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" ||
  fail "runtime_clean_or_only_patched must reject pre-existing gitignored ui-tui/dist/ files"

# 3. Stock 0.23.5 venv_sync.py relaunch -I -c wrapper classifies as owned
#    Hermes for a verified systemd MainPID (P2-3).
new_home round86-venv-sync-relaunch
use_package "$current_release"
run_cli --now || fail "round86 relaunch setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/hermes_cli"
cat >"$runtime/hermes_cli/main.py" <<'PY'
import time
time.sleep(60)
PY
: >"$runtime/hermes_cli/__init__.py"
r86_relaunch_code=$(python3 - "$runtime" <<'PY'
import os, sys
root = os.path.realpath(sys.argv[1])
argv = ['-m', 'gateway', 'run']
print(
    f"import sys, runpy; sys.path.insert(0, {root!r}); sys.argv = {argv!r}; "
    "sys._hermes_relaunched = True; "
    "runpy.run_module('hermes_cli.main', run_name='__main__', alter_sys=True)"
)
PY
)
"$(command -v python3)" -I -c "$r86_relaunch_code" &
r86_rl_pid=$!
sleep 0.2
r86_rl_st=$(awk '{rp = index($0, ")"); s = substr($0, rp + 2); split(s, f, " "); print f[20]}' "/proc/$r86_rl_pid/stat")
bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  OMARCHY_VERIFIED_MAIN_PIDS="$4" hermes_holders verify-pids owned "$5"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" "${r86_rl_pid}:${r86_rl_st}:hermes-gateway.service" "$r86_rl_pid" || {
  kill -TERM "$r86_rl_pid" 2>/dev/null || true; wait "$r86_rl_pid" 2>/dev/null || true
  fail "stock 0.23.5 venv_sync.py relaunch -I -c wrapper must classify as owned Hermes for a verified MainPID"
}
kill -TERM "$r86_rl_pid" 2>/dev/null || true
wait "$r86_rl_pid" 2>/dev/null || true

# 4. stop_gateway_units verify-clean rejects a newly registered or edited
#    inactive gateway unit still targeting the runtime (P2-4).
new_home round86-late-gateway-verify-clean
use_package "$current_release"
run_cli --now || fail "round86 late-gw setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user"
cat >"$test_home/.config/systemd/user/hermes-gateway-late.service" <<UNIT
[Service]
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
bash -c '
  set -e
  HOME="$2"
  XDG_CONFIG_HOME="$2/.config"
  XDG_DATA_HOME="$2/.local/share"
  XDG_RUNTIME_DIR="$2/run"
  hermes_home="$2/.hermes"
  resolved_home=$(realpath -- "$hermes_home")
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  unit_dir="$2/.config/systemd/user"
  _install_lock_fd=""
  source <(sed -n "/^unit_targets_runtime()/,/^pre_gw_include_resolved=true/p" "$1" | sed "\$d")
  ! stop_gateway_units true verify-clean 2>/dev/null
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" ||
  fail "stop_gateway_units verify-clean must refuse when a newly registered gateway unit still targets the runtime"

# 5. Legacy prerequisites stages HOME (preserving user ~/.local/bin/node) and
#    restores replaced $HERMES_HOME/node on later failure (P2-5).
new_home round86-legacy-prereq-node-rollback
use_package "$legacy_release"
mkdir -p "$test_home/.local/bin" "$hermes_home/node/bin"
printf '#!/bin/sh\necho user-custom-node\n' >"$test_home/.local/bin/node"
chmod +x "$test_home/.local/bin/node"
printf 'old-managed-node\n' >"$hermes_home/node/bin/node"
cp "$test_tmp/share/install.sh" "$test_tmp/share/install.sh.r86-orig"
cat >"$test_tmp/share/install.sh" <<'HOOK'
#!/bin/bash
set -e
stage=""
while (( $# )); do
  case "$1" in
    --manifest)
      printf '{"protocol_version":1,"stages":[{"name":"prerequisites","needs_user_input":false},{"name":"repository","needs_user_input":false},{"name":"venv","needs_user_input":false},{"name":"node-deps","needs_user_input":false},{"name":"path","needs_user_input":false},{"name":"complete","needs_user_input":false}]}\n'
      exit 0
      ;;
    --stage) stage=$2; shift ;;
    --force-commit) ;;
    --dir|--branch|--commit|--hermes-home) shift ;;
  esac
  shift
done
if [[ $stage == "prerequisites" ]]; then
  rm -rf "$HERMES_HOME/node"
  mkdir -p "$HERMES_HOME/node/bin" "$HOME/.local/bin"
  printf 'new-managed-node\n' >"$HERMES_HOME/node/bin/node"
  ln -sf "$HERMES_HOME/node/bin/node" "$HOME/.local/bin/node"
  ln -sf "$HERMES_HOME/node/bin/npm" "$HOME/.local/bin/npm"
  exit 0
fi
exit 9
HOOK
chmod +x "$test_tmp/share/install.sh"
run_cli --now && { mv "$test_tmp/share/install.sh.r86-orig" "$test_tmp/share/install.sh"; fail "round86 legacy prereq failure fixture should fail"; }
mv "$test_tmp/share/install.sh.r86-orig" "$test_tmp/share/install.sh"
[[ $(cat "$test_home/.local/bin/node") == *user-custom-node* && ! -e $test_home/.local/bin/npm && ! -L $test_home/.local/bin/npm && $(cat "$hermes_home/node/bin/node") == "old-managed-node" ]] ||
  fail "legacy prerequisites must preserve user ~/.local/bin/node, unlink newly created npm link, and restore replaced \$HERMES_HOME/node on failure"
use_package "$current_release"

# 6. Package-only removal does not classify a standalone Desktop's ticket
#    helper as owned (P3-1).
new_home round86-package-only-ticket-helper
use_package "$current_release"
run_cli --now || fail "round86 package-only helper setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/tools/python/bin" "$runtime/apps/desktop/release/linux-unpacked"
ln -sf "$(command -v python3)" "$hermes_home/tools/python/bin/python3"
cp "$(command -v python3)" "$runtime/apps/desktop/release/linux-unpacked/Hermes"
chmod +x "$runtime/apps/desktop/release/linux-unpacked/Hermes"
r86_th_pidfile="$test_tmp/r86-th.pid"
rm -f "$r86_th_pidfile"
"$runtime/apps/desktop/release/linux-unpacked/Hermes" -c '
import os, subprocess, sys, time
child = subprocess.Popen([sys.argv[1], "-P", "-u", "-c", "import time; time.sleep(60)"])
open(sys.argv[2], "w").write(str(child.pid))
time.sleep(60)
' "$hermes_home/tools/python/bin/python3" "$r86_th_pidfile" &
r86_desk_pid=$!
for _ in $(seq 1 50); do [[ -s $r86_th_pidfile ]] && break; sleep 0.05; done
r86_th_pid=$(cat "$r86_th_pidfile")
bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  ! hermes_holders verify-pids package-only "$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" "$r86_th_pid" || {
  kill -TERM "$r86_th_pid" "$r86_desk_pid" 2>/dev/null || true; wait "$r86_desk_pid" 2>/dev/null || true
  fail "package-only scope must not classify a standalone Desktop checkout ticket helper as owned"
}
kill -TERM "$r86_th_pid" "$r86_desk_pid" 2>/dev/null || true
wait "$r86_desk_pid" 2>/dev/null || true

# 7. exchange_staged_launcher atomically swaps new launcher into live slot (P3-2).
r86_ex_dir="$test_tmp/r86-exchange"
mkdir -p "$r86_ex_dir"
printf 'new-launcher\n' >"$r86_ex_dir/gen"
printf 'old-launcher\n' >"$r86_ex_dir/live"
bash -c '
  set -e
  _install_lock_fd=""
  source <(sed -n "/^exchange_staged_launcher()/,/^}/p" "$1")
  exchange_staged_launcher "$2/gen" "$2/live" "$2/slot"
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$r86_ex_dir" ||
  fail "exchange_staged_launcher must atomically swap generated launcher into live path"
[[ $(cat "$r86_ex_dir/live") == "new-launcher" && $(cat "$r86_ex_dir/slot") == "old-launcher" && ! -e $r86_ex_dir/gen ]] ||
  fail "exchange_staged_launcher must install new launcher and place displaced entry in rollback slot"

# 8. Confirmed symlink cleanup under a read-only parent exits non-zero (P3-3).
new_home round86-ro-dangling-config-symlink
use_package "$current_release"
mkdir -p "$test_home/.config"
ln -s "$test_home/missing-target" "$test_home/.config/Hermes"
touch "$test_tmp/package-installed"
chmod 555 "$test_home/.config"
run_confirm_remove all && { chmod 755 "$test_home/.config"; fail "confirmed removal must exit non-zero when dangling ~/.config/Hermes symlink cannot be removed under read-only parent"; }
chmod 755 "$test_home/.config"
[[ -L $test_home/.config/Hermes ]] ||
  fail "dangling ~/.config/Hermes symlink should remain intact after read-only parent refusal"

# 9. restart_stopped_gateway_units skips restart when ConflictedBy unit is active (P3-4).
r86_conf_dir="$test_tmp/r86-conflict"
mkdir -p "$r86_conf_dir/bin" "$r86_conf_dir/units" "$r86_conf_dir/.hermes/hermes-agent"
cat >"$r86_conf_dir/bin/systemctl" <<'MOCK'
#!/bin/bash
if [[ $1 == "--user" && $2 == "show" && $* == *"ConflictedBy"* ]]; then
  printf 'Conflicts=shutdown.target\nConflictedBy=hermes-replacement.service\n'
  exit 0
fi
if [[ $1 == "--user" && $2 == "show" && $* == *"ActiveState"* && $* == *"hermes-replacement.service"* ]]; then
  printf 'active\n'
  exit 0
fi
if [[ $1 == "--user" && $2 == "show" && $* == *"ActiveState"* && $* == *"shutdown.target"* ]]; then
  printf 'inactive\n'
  exit 0
fi
if [[ $1 == "--user" && $2 == "start" ]]; then
  echo "STARTED:$*" >>"$R86_START_LOG"
  exit 0
fi
exit 0
MOCK
chmod +x "$r86_conf_dir/bin/systemctl"
printf '[Service]\nExecStart=/bin/true\n' >"$r86_conf_dir/units/hermes-gateway.service"
R86_START_LOG="$r86_conf_dir/start.log" bash -c '
  set -e
  PATH="$2/bin:$PATH"
  HOME="$2"
  hermes_home="$2/.hermes"
  runtime_install_id=""
  unit_dir="$2/units"
  _stopped_gateway_units=("hermes-gateway.service")
  _stopped_gateway_files=("$2/units/hermes-gateway.service")
  _stopped_gateway_fps=("")
  _stopped_gateway_rt_fps=("fp1")
  _stopped_gateway_exec_fps=("efp1")
  gateway_runtime_slot_fp() { echo "fp1"; }
  gateway_exec_fingerprint() { echo "efp1"; }
  unit_targets_runtime() { return 0; }
  source <(sed -n "/^restart_stopped_gateway_units()/,/^}/p" "$1")
  restart_stopped_gateway_units 2>"$2/stderr.txt"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r86_conf_dir" ||
  fail "restart_stopped_gateway_units conflict check failed"
[[ ! -e $r86_conf_dir/start.log ]] && grep -q "hermes-replacement.service" "$r86_conf_dir/stderr.txt" ||
  fail "restart_stopped_gateway_units must skip restart when a ConflictedBy unit is active"

pass "Round 86 regressions (symlinked ~/.config/Hermes nested link guard, frontend dist retry guard, 0.23.5 venv_sync relaunch attribution, late/edited gateway verify-clean, legacy prereq staged HOME & node rollback, package-only ticket helper scope, atomic RENAME_EXCHANGE launcher swap, read-only symlink delete non-zero exit, ConflictedBy rollback guard)"

# Round 87 regressions:
# 1. Legacy prerequisites rewriting node/etc/npmrc in place does not corrupt
#    the backup (full copy, not hard-linked) and restores original npmrc on failure (P1-1).
new_home round87-legacy-npmrc-inplace-rollback
use_package "$legacy_release"
mkdir -p "$hermes_home/node/bin" "$hermes_home/node/etc"
printf '#!/bin/sh\necho npm\n' >"$hermes_home/node/bin/npm"
chmod +x "$hermes_home/node/bin/npm"
printf 'prefix=%s/custom-global\n' "$test_home" >"$hermes_home/node/etc/npmrc"
cp "$test_tmp/share/install.sh" "$test_tmp/share/install.sh.r87-orig"
cat >"$test_tmp/share/install.sh" <<'HOOK'
#!/bin/bash
set -e
stage=""
while (( $# )); do
  case "$1" in
    --manifest)
      printf '{"protocol_version":1,"stages":[{"name":"prerequisites","needs_user_input":false},{"name":"repository","needs_user_input":false},{"name":"complete","needs_user_input":false}]}\n'
      exit 0
      ;;
    --stage) stage=$2; shift ;;
    --force-commit) ;;
    --dir|--branch|--commit|--hermes-home) shift ;;
  esac
  shift
done
if [[ $stage == "prerequisites" ]]; then
  printf 'prefix=%s/.local\n' "$HOME" >"$HERMES_HOME/node/etc/npmrc"
  exit 0
fi
exit 9
HOOK
chmod +x "$test_tmp/share/install.sh"
run_cli --now && { mv "$test_tmp/share/install.sh.r87-orig" "$test_tmp/share/install.sh"; fail "round87 legacy npmrc failure fixture should fail"; }
mv "$test_tmp/share/install.sh.r87-orig" "$test_tmp/share/install.sh"
[[ $(cat "$hermes_home/node/etc/npmrc") == "prefix=$test_home/custom-global" ]] ||
  fail "legacy prerequisites failure must restore original node/etc/npmrc untouched by in-place edits"
use_package "$current_release"

# 2. runtime_clean_or_only_patched allows intact receipted ui-tui/dist
#    (.hermes-product + matching hermes-build.json outputHash) on both pending
#    retry and managed recovery (P2-1).
new_home round87-builder-owned-frontend-retry
use_package "$current_release"
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$current_release"
mkdir -p "$runtime/ui-tui/dist" "$runtime/.git/info"
printf 'ui-tui/dist/\n' >>"$runtime/.git/info/exclude"
printf 'hermes-frontend-product-v1\n' >"$runtime/ui-tui/dist/.hermes-product"
printf 'console.log(1)\n' >"$runtime/ui-tui/dist/entry.js"
python3 - "$runtime/ui-tui/dist" <<'PY'
import hashlib, json, sys
from pathlib import Path
out = Path(sys.argv[1])
h = hashlib.sha256()
h.update(b'entry.js\0')
h.update((out / 'entry.js').read_bytes())
h.update(b'\0')
(out / 'hermes-build.json').write_text(json.dumps({
    'schema': 1, 'product': 'tui', 'outputHash': h.hexdigest()
}) + '\n')
PY
bash -c '
  set -e
  _pkg_runtime_patch=""
  _install_lock_fd=""
  runtime_git_dir() { return 1; }
  source <(sed -n "/^runtime_clean_or_only_patched()/,/^}/p" "$1")
  runtime_clean_or_only_patched "$2" true
  runtime_clean_or_only_patched "$2" false
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" ||
  fail "runtime_clean_or_only_patched must allow intact receipted ui-tui/dist on pending retry and managed recovery"

# 3. runtime_contains_desktop_config detects $HERMES_HOME/.env symlink into
#    checkout and HERMES_DESKTOP_USER_DATA_DIR inside checkout (P2-2).
new_home round87-env-and-user-data-dir-guard
use_package "$current_release"
run_cli --now || fail "round87 env/user-data-dir setup failed" "$(cat "$test_tmp/output")"
printf 'API_KEY=secret\n' >"$runtime/secrets.env"
ln -s "$runtime/secrets.env" "$hermes_home/.env"
bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  desktop_config_dir="$2/.config/Hermes"
  runtime_install_id=""
  _install_lock_fd=""
  source <(sed -n "/^runtime_contains_desktop_config()/,/^}/p" "$1")
  runtime_contains_desktop_config "$3"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" ||
  fail "runtime_contains_desktop_config must detect \$HERMES_HOME/.env symlink targeting the checkout"
rm -f "$hermes_home/.env"
mkdir -p "$runtime/desktop-data"
bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  desktop_config_dir="$3/desktop-data"
  runtime_install_id=""
  _install_lock_fd=""
  source <(sed -n "/^runtime_contains_desktop_config()/,/^}/p" "$1")
  runtime_contains_desktop_config "$3"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" ||
  fail "runtime_contains_desktop_config must detect HERMES_DESKTOP_USER_DATA_DIR inside the checkout"

# 4. ExecSearchPath= takes precedence over manager PATH for /usr/bin/env hermes (P2-3).
new_home round87-exec-search-path-env
use_package "$current_release"
run_cli --now || fail "round87 ExecSearchPath setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/standalone-bin" "$test_home/.config/systemd/user" "$test_tmp/r87-sc"
printf '#!/bin/sh\necho standalone\n' >"$test_home/standalone-bin/hermes"
chmod +x "$test_home/standalone-bin/hermes"
cat >"$test_home/.config/systemd/user/hermes-gateway-esp.service" <<UNIT
[Service]
ExecSearchPath=$test_home/standalone-bin:/usr/bin
ExecStart=/usr/bin/env hermes gateway run
UNIT
cat >"$test_tmp/r87-sc/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--user" && \$2 == "show-environment" ]]; then
  printf 'PATH=%s/.local/bin:/usr/bin\n' "$test_home"
  exit 0
fi
if [[ \$1 == "--user" && \$2 == "show" ]]; then
  printf 'FragmentPath=%s/.config/systemd/user/hermes-gateway-esp.service\nDropInPaths=\nNeedDaemonReload=no\n' "$test_home"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/r87-sc/systemctl"
bash -c '
  set -e
  PATH="$2:$PATH"
  HOME="$3"
  XDG_CONFIG_HOME="$3/.config"
  hermes_home="$3/.hermes"
  resolved_home=$(realpath -- "$hermes_home")
  resolved_runtime=$(realpath -- "$4")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  source <(sed -n "/^unit_targets_runtime()/,/^gateway_unit_fingerprint()/p" "$1" | sed "\$d")
  ! unit_targets_runtime "$3/.config/systemd/user/hermes-gateway-esp.service" true
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_tmp/r87-sc" "$test_home" "$runtime" ||
  fail "unit_targets_runtime must apply ExecSearchPath= above manager PATH for /usr/bin/env"

# 5. Unreloaded BindReadOnlyPaths= edit on a running gateway still returns
#    exit 2 (NeedDaemonReload=yes) via manager_live_definition_matches (P2-4).
cat >"$test_home/.config/systemd/user/hermes-gateway-bindedit.service" <<UNIT
[Service]
BindReadOnlyPaths=$test_home/standalone-bin:$runtime
ExecStart="$runtime/.hermes/bin/hermes" gateway run
UNIT
cat >"$test_tmp/r87-sc/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--user" && \$2 == "show-environment" ]]; then
  printf 'PATH=%s/.local/bin:/usr/bin\n' "$test_home"
  exit 0
fi
if [[ \$1 == "--user" && \$2 == "show" && \$* == *"NeedDaemonReload"* ]]; then
  printf 'FragmentPath=%s/.config/systemd/user/hermes-gateway-bindedit.service\nDropInPaths=\nNeedDaemonReload=yes\n' "$test_home"
  exit 0
fi
if [[ \$1 == "--user" && \$2 == "show" && \$* == *"ExecStart"* ]]; then
  printf 'ExecStart={ path=%s/.hermes/bin/hermes ; argv[]=%s/.hermes/bin/hermes gateway run ; ignore_errors=no }\nWorkingDirectory=\nUser=\nEnvironment=\nEnvironmentFiles=\nBindReadOnlyPaths=\n' "$runtime" "$runtime"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/r87-sc/systemctl"
r87_bind_rc=0
bash -c '
  PATH="$2:$PATH"
  HOME="$3"
  XDG_CONFIG_HOME="$3/.config"
  hermes_home="$3/.hermes"
  resolved_home=$(realpath -- "$hermes_home")
  resolved_runtime=$(realpath -- "$4")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  source <(sed -n "/^unit_targets_runtime()/,/^gateway_unit_fingerprint()/p" "$1" | sed "\$d")
  unit_targets_runtime "$3/.config/systemd/user/hermes-gateway-bindedit.service" true
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_tmp/r87-sc" "$test_home" "$runtime" || r87_bind_rc=$?
(( r87_bind_rc == 2 )) ||
  fail "unreloaded BindReadOnlyPaths= edit on a live gateway must return exit 2 (NeedDaemonReload=yes), got $r87_bind_rc"

# 6. Partial rollback with _restored_pm_slot=true preserves slot launchers and
#    restarts stopped gateway targeting the restored slot (P2-5).
r87_pr_dir="$test_tmp/r87-partial-rb"
mkdir -p "$r87_pr_dir/.local/bin" "$r87_pr_dir/.hermes/installs/slot1234567890ab/venv/bin" "$r87_pr_dir/q-launchers" "$r87_pr_dir/units" "$r87_pr_dir/mockbin"
printf '#!/bin/sh\necho slot-py\n' >"$r87_pr_dir/.hermes/installs/slot1234567890ab/venv/bin/hermes"
chmod +x "$r87_pr_dir/.hermes/installs/slot1234567890ab/venv/bin/hermes"
ln -s "$r87_pr_dir/.hermes/installs/slot1234567890ab/venv/bin/hermes" "$r87_pr_dir/q-launchers/hermes"
printf '[Service]\nExecStart=%s/.hermes/installs/slot1234567890ab/venv/bin/hermes gateway run\n' "$r87_pr_dir" >"$r87_pr_dir/units/hermes-gateway.service"
cat >"$r87_pr_dir/mockbin/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--user" && \$2 == "start" ]]; then
  echo "RESTARTED:\$3" >>"$r87_pr_dir/restarted.log"
fi
exit 0
MOCK
chmod +x "$r87_pr_dir/mockbin/systemctl"
bash -c '
  set -e
  PATH="$2/mockbin:$PATH"
  HOME="$2"
  hermes_home="$2/.hermes"
  resolved_home=$(realpath -- "$hermes_home")
  runtime_install_id="slot1234567890ab"
  unit_dir="$2/units"
  _install_lock_fd=""
  _restored_pm_slot=true
  _quarantine_launchers="$2/q-launchers"
  _quarantine_launchers_id=$(stat -c "%d:%i" -- "$2/q-launchers")
  _verified_quarantine_launchers=("hermes|dummy")
  _quarantine_home_bin=""
  _quarantine_stamp=""
  _quarantine_dir=""
  _quarantine_install=""
  _quarantine_home=""
  _quarantine_config=""
  _quarantine_units=""
  _quarantine_unit_names=()
  _quarantine_unit_specs=()
  _quarantine_unit_cfg_fps=()
  _quarantine_unit_inst_cfgs=()
  _quarantine_xdev_unit_names=()
  _quarantine_unit_baks=()
  _quarantine_unit_bak_specs=()
  _quarantine_unit_links_src=()
  _quarantine_unit_links_dst=()
  _quarantine_unit_links_owner=()
  _quarantine_unit_links_specs=()
  _quarantine_unit_links_cfg_fp=()
  _quarantine_unit_links_inst=()
  _quarantine_unit_links_ufile=()
  _quarantine_xdev_link_dirs=()
  _quarantine_xdev_link_src=()
  _quarantine_xdev_link_dst=()
  _quarantine_xdev_link_specs=()
  _quarantine_xdev_link_owner=()
  _quarantine_xdev_link_cfg_fp=()
  _quarantine_xdev_link_inst=()
  _quarantine_xdev_link_ufile=()
  _failed_quarantine_paths=()
  _stranded_restore_paths=()
  _stopped_gateway_units=("hermes-gateway.service")
  _stopped_gateway_files=("$2/units/hermes-gateway.service")
  _stopped_gateway_fps=("")
  _stopped_gateway_rt_fps=("old-checkout-fp")
  _stopped_gateway_exec_fps=("efp1")
  gateway_runtime_slot_fp() { echo "checkout-gone-fp"; }
  gateway_exec_fingerprint() { echo "efp1"; }
  unit_targets_runtime() { return 0; }
  source <(sed -n "/^restart_stopped_gateway_units()/,/^}/p" "$1")
  source <(sed -n "/^restore_quarantine()/,/^}/p" "$1")
  source <(sed -n "/^normalize_link_target()/,/^}/p" "$1")
  source <(sed -n "/^commit_verified_quarantines()/,/^rollback_quarantines()/p" "$1" | sed "\$d")
  commit_verified_quarantines
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$r87_pr_dir" ||
  fail "commit_verified_quarantines partial rollback failed"
[[ -L $r87_pr_dir/.local/bin/hermes ]] && grep -qx 'RESTARTED:hermes-gateway.service' "$r87_pr_dir/restarted.log" ||
  fail "partial rollback with restored PM slot must restore slot launcher and restart intact stopped gateway"

# 7. Stock legacy Node TUI spawning unisolated python -m tui_gateway classifies
#    as owned Hermes (P3-1).
new_home round87-legacy-tui-gateway-child
use_package "$legacy_release"
run_cli --now || fail "round87 legacy TUI setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/ui-tui/dist" "$runtime/tui_gateway"
printf 'import time\ntime.sleep(60)\n' >"$runtime/tui_gateway/__main__.py"
: >"$runtime/tui_gateway/__init__.py"
cat >"$runtime/ui-tui/dist/entry.js" <<'JS'
const { spawn } = require('child_process');
const fs = require('fs');
const child = spawn(process.argv[2], ['-m', 'tui_gateway'], { cwd: process.argv[3], stdio: 'ignore' });
fs.writeFileSync(process.argv[4], String(child.pid));
setTimeout(() => {}, 60000);
JS
r87_tui_pidfile="$test_tmp/r87-tui-gw.pid"
rm -f "$r87_tui_pidfile"
node --expose-gc "$runtime/ui-tui/dist/entry.js" "$runtime/venv/bin/python" "$runtime" "$r87_tui_pidfile" &
r87_node_pid=$!
for _ in $(seq 1 50); do [[ -s $r87_tui_pidfile ]] && break; sleep 0.05; done
r87_tui_gw_pid=$(cat "$r87_tui_pidfile")
bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  hermes_holders verify-pids owned "$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" "$r87_tui_gw_pid" || {
  kill -TERM "$r87_tui_gw_pid" "$r87_node_pid" 2>/dev/null || true; wait "$r87_node_pid" 2>/dev/null || true
  fail "unisolated python -m tui_gateway spawned by verified legacy Node TUI must classify as owned Hermes"
}
kill -TERM "$r87_tui_gw_pid" "$r87_node_pid" 2>/dev/null || true
wait "$r87_node_pid" 2>/dev/null || true
use_package "$current_release"

# 8. config-only scope does not classify a preserved Desktop checkout ticket
#    helper as owned (P3-2).
new_home round87-config-only-ticket-helper
use_package "$current_release"
run_cli --now || fail "round87 config-only helper setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/tools/python/bin" "$runtime/apps/desktop/release/linux-unpacked" "$test_home/.config/Hermes"
ln -sf "$(command -v python3)" "$hermes_home/tools/python/bin/python3"
cp "$(command -v python3)" "$runtime/apps/desktop/release/linux-unpacked/Hermes"
chmod +x "$runtime/apps/desktop/release/linux-unpacked/Hermes"
r87_cfg_th_pidfile="$test_tmp/r87-cfg-th.pid"
rm -f "$r87_cfg_th_pidfile"
"$runtime/apps/desktop/release/linux-unpacked/Hermes" -c '
import subprocess, sys, time
child = subprocess.Popen([sys.argv[1], "-P", "-u", "-c", "import time; time.sleep(60)"])
open(sys.argv[2], "w").write(str(child.pid))
time.sleep(60)
' "$hermes_home/tools/python/bin/python3" "$r87_cfg_th_pidfile" &
r87_cfg_desk_pid=$!
for _ in $(seq 1 50); do [[ -s $r87_cfg_th_pidfile ]] && break; sleep 0.05; done
r87_cfg_th_pid=$(cat "$r87_cfg_th_pidfile")
bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  desktop_config_dir="$2/.config/Hermes"
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  ! hermes_holders verify-pids config-only "$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" "$r87_cfg_th_pid" || {
  kill -TERM "$r87_cfg_th_pid" "$r87_cfg_desk_pid" 2>/dev/null || true; wait "$r87_cfg_desk_pid" 2>/dev/null || true
  fail "config-only scope must not classify a preserved Desktop checkout ticket helper as owned"
}
kill -TERM "$r87_cfg_th_pid" "$r87_cfg_desk_pid" 2>/dev/null || true
wait "$r87_cfg_desk_pid" 2>/dev/null || true

# 9. Readiness fails when hermes-acp has a missing exec interpreter even with +x (P3-3).
new_home round87-broken-acp-interpreter
use_package "$current_release"
run_cli --now || fail "round87 broken-acp setup failed" "$(cat "$test_tmp/output")"
printf '#!/bin/sh\nexec /nonexistent/missing-python3 -I -c "print(1)" "$@"\n' >"$runtime/.hermes/bin/hermes-acp"
chmod +x "$runtime/.hermes/bin/hermes-acp"
run_cli --check && fail "--check must fail when .hermes/bin/hermes-acp references a missing interpreter"

pass "Round 87 regressions (legacy npmrc in-place copy backup & rollback, builder-owned ui-tui/dist pending retry, .env & HERMES_DESKTOP_USER_DATA_DIR runtime guard, ExecSearchPath env precedence, unreloaded BindReadOnlyPaths NeedDaemonReload, restored PM slot launcher & gateway restart, legacy Node TUI tui_gateway child, config-only ticket helper scope, broken hermes-acp interpreter readiness)"

# Round 88 regressions:
# 1. Dirty checkout containing symlinked ~/.config/Hermes sets kept_local_git_work
#    so confirming the data prompt unlinks ~/.config/Hermes without deleting ~/.hermes
#    or the dirty checkout, and reports symlink removal accurately (P2-1, P3-3).
new_home round88-dirty-checkout-with-config-symlink
use_package "$current_release"
run_cli --now || fail "round88 dirty-config-symlink setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/my-settings" "$test_home/.config"
printf '{"key":"keep"}\n' >"$runtime/my-settings/settings.json"
printf 'uncommitted-work\n' >"$runtime/local-work.txt"
ln -s "$runtime/my-settings" "$test_home/.config/Hermes"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "removal with dirty checkout + config symlink failed" "$(cat "$test_tmp/output")"
[[ -f $runtime/local-work.txt && -f $runtime/my-settings/settings.json ]] ||
  fail "confirming data deletion must not erase dirty checkout when ~/.config/Hermes pointed inside it"
[[ ! -L $test_home/.config/Hermes ]] ||
  fail "confirmed data deletion should unlink ~/.config/Hermes symlink"
grep -Fq "The link at ~/.config/Hermes is gone (its target was kept); ~/.hermes/hermes-agent has local git changes and was kept." "$test_tmp/output" ||
  fail "removal output must report symlink unlink and kept dirty checkout accurately" "$(cat "$test_tmp/output")"

# 2. package-only scope does not match a relaunched 0.23.5 checkout process or
#    known inline launcher running out of the kept checkout (P2-2).
new_home round88-package-only-relaunch-scope
use_package "$current_release"
run_cli --now || fail "round88 package-only relaunch setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/tools/python/bin"
ln -sf "$(command -v python3)" "$hermes_home/tools/python/bin/python3"
r88_relaunch_code=$(python3 - "$runtime" <<'PY'
import sys
rt = sys.argv[1]
print(
    f"import sys, runpy\n"
    f"sys.path.insert(0, {rt!r})\n"
    f"sys.argv = ['hermes', 'chat']\n"
    f"sys._hermes_relaunched = True\n"
    f"runpy.run_module('hermes_cli.main', run_name='__main__', alter_sys=True)\n"
)
PY
)
# Spawn an isolated python3 -I -c holding the relaunch AST (sleep via synthetic helper
# after verifying the exact relaunch code string isn't matched by package-only).
python3 - "$runtime" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1]) / "hermes_cli"
p.mkdir(parents=True, exist_ok=True)
(p / "__init__.py").write_text("")
(p / "main.py").write_text("import time\ntime.sleep(60)\n")
PY
"$hermes_home/tools/python/bin/python3" -I -c "$r88_relaunch_code" >/dev/null 2>&1 &
r88_relaunch_pid=$!
sleep 0.2
bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  desktop_config_dir="$2/.config/Hermes"
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  ! hermes_holders verify-pids package-only "$4" || exit 1
  hermes_holders verify-pids owned "$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" "$r88_relaunch_pid" || {
  kill -TERM "$r88_relaunch_pid" 2>/dev/null || true; wait "$r88_relaunch_pid" 2>/dev/null || true
  fail "package-only must not match relaunched 0.23.5 checkout process while owned scope must"
}
kill -TERM "$r88_relaunch_pid" 2>/dev/null || true
wait "$r88_relaunch_pid" 2>/dev/null || true

# 3. Setup retry rejects edited/extra user files inside hermes_cli/web_dist even
#    when .hermes-product and hermes-build.json exist (P2-3), while intact receipted
#    ui-tui/dist and hermes_cli/web_dist allow managed checkout recovery (P2-4).
new_home round88-frontend-receipt-tamper-and-recovery
use_package "$current_release"
run_cli --now || fail "round88 frontend recovery setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/ui-tui/dist" "$runtime/hermes_cli/web_dist"
printf 'hermes-frontend-product-v1\n' >"$runtime/ui-tui/dist/.hermes-product"
printf 'console.log("tui")\n' >"$runtime/ui-tui/dist/index.js"
printf 'hermes-frontend-product-v1\n' >"$runtime/hermes_cli/web_dist/.hermes-product"
printf '<!doctype html>\n' >"$runtime/hermes_cli/web_dist/index.html"
python3 - "$runtime/ui-tui/dist" tui "$runtime/hermes_cli/web_dist" web <<'PY'
import hashlib, json, os, sys
from pathlib import Path
def write_receipt(out_dir: Path, prod: str):
    h = hashlib.sha256()
    for name in sorted(os.listdir(out_dir)):
        if name in ('.hermes-product', 'hermes-build.json'):
            continue
        p = out_dir / name
        h.update(name.encode('utf-8') + b'\0' + p.read_bytes() + b'\0')
    (out_dir / 'hermes-build.json').write_text(json.dumps({
        'schema': 1, 'product': prod, 'outputHash': h.hexdigest()
    }) + '\n')
write_receipt(Path(sys.argv[1]), sys.argv[2])
write_receipt(Path(sys.argv[3]), sys.argv[4])
PY
# Simulate lost runtime launcher on a managed checkout with intact TUI + web outputs.
rm -f "$runtime/.hermes/bin/hermes"
run_cli --now || fail "managed checkout recovery must succeed when ui-tui/dist and hermes_cli/web_dist match hermes-build.json outputHash" "$(cat "$test_tmp/output")"
run_cli --check || fail "managed checkout recovery must leave runtime ready"
# Now add a local file inside hermes_cli/web_dist while .hermes-product stays intact.
printf 'user note\n' >"$runtime/hermes_cli/web_dist/notes.txt"
bash -c '
  set -e
  _pkg_runtime_patch=""
  _install_lock_fd=""
  runtime_git_dir() { return 1; }
  source <(sed -n "/^runtime_clean_or_only_patched()/,/^}/p" "$1")
  ! runtime_clean_or_only_patched "$2" true || exit 1
  ! runtime_clean_or_only_patched "$2" false || exit 1
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" ||
  fail "runtime_clean_or_only_patched must reject hermes_cli/web_dist when local file breaks hermes-build.json outputHash"

# 4. System-scope systemd matcher defaults absent WorkingDirectory= to / (not /root)
#    for both on-disk and live unit definitions (P3-1).
new_home round88-system-unit-default-wd
use_package "$current_release"
run_cli --now || fail "round88 system-wd setup failed" "$(cat "$test_tmp/output")"
r88_rel_script="${runtime#/}/hermes_cli/main.py"
mkdir -p "$runtime/venv/bin" "$test_tmp/r88-sysunit" "$test_tmp/r88-sc"
: >"$runtime/venv/pyvenv.cfg"
ln -sf "$(command -v python3)" "$runtime/venv/bin/python3"
r88_venv_py="$runtime/venv/bin/python3"
cat >"$test_tmp/r88-sysunit/hermes-gateway-rel.service" <<UNIT
[Service]
ExecStart="$r88_venv_py" "$r88_rel_script" gateway run
UNIT
cat >"$test_tmp/r88-sc/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--system" && \$2 == "show" ]]; then
  printf 'NeedDaemonReload=no\n'
  printf 'User=\n'
  printf 'WorkingDirectory=\n'
  printf 'ExecStart={ path=%s ; argv[]=%s %s gateway run ; ignore_errors=no }\n' "$r88_venv_py" "$r88_venv_py" "$r88_rel_script"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/r88-sc/systemctl"
PATH="$test_tmp/r88-sc:$PATH" bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  resolved_home=$(realpath -- "$2/.hermes")
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  _quarantine_runtime=""
  _quarantine_install=""
  source <(sed -n "/^unit_targets_runtime()/,/^gateway_unit_fingerprint()/p" "$1" | sed "\$d")
  unit_targets_runtime "$4" true "" system
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" "$test_tmp/r88-sysunit/hermes-gateway-rel.service" ||
  fail "system-scope unit_targets_runtime must default absent WorkingDirectory= to / for relative script paths"
# Also verify live manager definition matching when NeedDaemonReload=yes and on-disk differs.
cat >"$test_tmp/r88-sysunit/hermes-gateway-rel-live.service" <<UNIT
[Service]
ExecStart=/usr/bin/true
UNIT
cat >"$test_tmp/r88-sc/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--system" && \$2 == "show" ]]; then
  printf 'NeedDaemonReload=yes\n'
  printf 'User=\n'
  printf 'WorkingDirectory=\n'
  printf 'ExecStart={ path=%s ; argv[]=%s %s gateway run ; ignore_errors=no }\n' "$r88_venv_py" "$r88_venv_py" "$r88_rel_script"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/r88-sc/systemctl"
r88_live_rc=0
PATH="$test_tmp/r88-sc:$PATH" bash -c '
  HOME="$2"
  hermes_home="$2/.hermes"
  resolved_home=$(realpath -- "$2/.hermes")
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  _quarantine_runtime=""
  _quarantine_install=""
  source <(sed -n "/^unit_targets_runtime()/,/^gateway_unit_fingerprint()/p" "$1" | sed "\$d")
  unit_targets_runtime "$4" true "" system
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" "$test_tmp/r88-sysunit/hermes-gateway-rel-live.service" || r88_live_rc=$?
(( r88_live_rc == 2 )) ||
  fail "system-scope live matcher must default absent WorkingDirectory= to / and return exit 2 on unreloaded relative script (got $r88_live_rc)"

# 5. Launcher repair replaces a broken custom .hermes/bin/hermes-acp with a missing
#    interpreter instead of reinstating it over the regenerated stock launcher (P3-2).
new_home round88-broken-custom-acp-repair
use_package "$current_release"
run_cli --now || fail "round88 broken-acp-repair setup failed" "$(cat "$test_tmp/output")"
# Match real upstream 0.23.5 products stage, which unconditionally regenerates
# .hermes/bin/{hermes,hermes-acp} (and restore_runtime_bin_entries decides whether
# to reinstate any backed-up custom wrapper).
python3 - "$runtime/scripts/install.sh" "$test_tmp/share/install.sh" <<'PY'
import sys
from pathlib import Path
for arg in sys.argv[1:]:
    p = Path(arg)
    txt = p.read_text()
    txt = txt.replace(
        'if [[ ! -x $runtime/.hermes/bin/hermes || ! -x $runtime/.hermes/bin/hermes-acp ]]; then',
        'if true; then',
    )
    p.write_text(txt)
PY
printf '#!/nonexistent/missing-acp-python\n# custom-broken-acp\nprint(1)\n' >"$runtime/.hermes/bin/hermes-acp"
chmod +x "$runtime/.hermes/bin/hermes-acp"
run_cli --check && fail "--check must fail on broken custom hermes-acp interpreter"
run_cli --now || fail "launcher repair must replace broken custom hermes-acp instead of reinstating it" "$(cat "$test_tmp/output")"
run_cli --check || fail "--check must pass after repairing broken custom hermes-acp"
! grep -Fq "custom-broken-acp" "$runtime/.hermes/bin/hermes-acp" ||
  fail "broken custom hermes-acp must not be reinstated over regenerated stock launcher"
use_package "$current_release"

# 6. Removing a symlinked ~/.config/Hermes alone reports symlink removal rather than
#    claiming settings at its external target are gone (P3-3).
new_home round88-config-symlink-message
use_package "$current_release"
run_cli --now || fail "round88 config-symlink-message setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/external-cfg" "$test_home/.config"
printf '{"token":"keep"}\n' >"$test_home/external-cfg/settings.json"
ln -s "$test_home/external-cfg" "$test_home/.config/Hermes"
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "removal with external ~/.config/Hermes symlink failed" "$(cat "$test_tmp/output")"
[[ ! -L $test_home/.config/Hermes && -f $test_home/external-cfg/settings.json ]] ||
  fail "symlinked ~/.config/Hermes should be unlinked while preserving external target"
grep -Fq "the link at ~/.config/Hermes are gone; the target of ~/.config/Hermes was kept." "$test_tmp/output" ||
  fail "removal output must say link was removed and target kept instead of claiming settings are gone" "$(cat "$test_tmp/output")"

pass "Round 88 regressions (dirty checkout + config symlink keeps ~/.hermes, package-only ignores relaunched checkout process, frontend hermes-build.json outputHash rejects tampered output & allows managed recovery, system-scope systemd default WorkingDirectory=/, broken custom hermes-acp repair replaces instead of reinstating, symlinked ~/.config/Hermes removal message)"

# Round 89 regressions:
# 1. run_confirm_remove strips HERMES_DESKTOP_USER_DATA_DIR and HERMES_DATA_DIR_SUFFIX
#    from the environment so host overrides can never be deleted by the suite (P1-1).
new_home round89-confirm-remove-env-isolation
use_package "$current_release"
run_cli --now || fail "round89 env-isolation setup failed" "$(cat "$test_tmp/output")"
r89_host_dir="$test_tmp/r89-host-desktop-data"
mkdir -p "$r89_host_dir"
printf '{"keep":"host"}\n' >"$r89_host_dir/settings.json"
touch "$test_tmp/package-installed"
HERMES_DESKTOP_USER_DATA_DIR="$r89_host_dir" HERMES_DATA_DIR_SUFFIX="-host" run_confirm_remove all ||
  fail "run_confirm_remove with host env overrides failed" "$(cat "$test_tmp/output")"
[[ -f $r89_host_dir/settings.json ]] ||
  fail "run_confirm_remove must never inherit HERMES_DESKTOP_USER_DATA_DIR from host environment"

# 2. runtime_clean_or_only_patched rejects pre-existing untracked node_modules trees
#    so v0.23.5 node-deps.mjs cannot silently discard user edits inside them (P2-1).
new_home round89-node-modules-recovery-guard
use_package "$current_release"
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$current_release"
mkdir -p "$runtime/node_modules/my-pkg"
printf 'local edit\n' >"$runtime/node_modules/my-pkg/index.js"
bash -c '
  set -e
  _pkg_runtime_patch=""
  _install_lock_fd=""
  runtime_git_dir() { return 1; }
  source <(sed -n "/^runtime_clean_or_only_patched()/,/^}/p" "$1")
  ! runtime_clean_or_only_patched "$2" true || exit 1
  ! runtime_clean_or_only_patched "$2" false || exit 1
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" ||
  fail "runtime_clean_or_only_patched must reject pre-existing untracked node_modules"

# 3. Staging HOME in run_bootstrap_stage_staged forwards ~/.npmrc via
#    NPM_CONFIG_USERCONFIG when no explicit userconfig or $HERMES_HOME/npmrc exists (P2-2).
new_home round89-staged-home-npmrc
use_package "$current_release"
printf 'registry=https://registry.example.invalid/\n' >"$test_home/.npmrc"
python3 - "$test_tmp/share/install.sh" "$test_tmp/r89-npmrc-seen" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1])
out = sys.argv[2]
txt = p.read_text()
txt = txt.replace(
    'elif [[ $stage == "products" ]]; then',
    f'elif [[ $stage == "products" ]]; then\n  printf "%s\\n" "${{NPM_CONFIG_USERCONFIG:-}}" >"{out}"',
)
p.write_text(txt)
PY
run_cli --now || fail "round89 staged npmrc setup failed" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/r89-npmrc-seen") == "$test_home/.npmrc" ]] ||
  fail "run_bootstrap_stage_staged must forward ~/.npmrc via NPM_CONFIG_USERCONFIG" "$(cat "$test_tmp/r89-npmrc-seen")"
use_package "$current_release"

# 4. Remover honors XDG_CONFIG_HOME and HERMES_DATA_DIR_SUFFIX when locating
#    Desktop settings and checking runtime_contains_desktop_config (P2-3).
new_home round89-xdg-and-suffix-desktop-config
use_package "$current_release"
run_cli --now || fail "round89 xdg-suffix setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/custom-xdg/Hermes-canary" "$test_home/.config/Hermes"
printf '{"keep":"default"}\n' >"$test_home/.config/Hermes/settings.json"
printf '{"active":"canary"}\n' >"$test_home/custom-xdg/Hermes-canary/settings.json"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/gum"
printf '#!/bin/bash\nprintf "%%s\\n" "$*"\n' >"$test_tmp/bin/omarchy-i18n"
chmod +x "$test_tmp/bin/gum" "$test_tmp/bin/omarchy-i18n"
touch "$test_tmp/package-installed"
python3 - "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$test_tmp/bin:$test_home/.local/bin:$PATH" "$test_tmp/output" <<'PY' || fail "removal with XDG_CONFIG_HOME + HERMES_DATA_DIR_SUFFIX failed" "$(cat "$test_tmp/output")"
import os, pty, select, subprocess, sys
script, home, path, out_path = sys.argv[1:5]
master, slave = pty.openpty()
env = {k: v for k, v in os.environ.items() if k not in ("HERMES_HOME", "HERMES_DESKTOP_USER_DATA_DIR")}
env.update({"HOME": home, "XDG_CONFIG_HOME": f"{home}/custom-xdg", "HERMES_DATA_DIR_SUFFIX": "-canary", "PATH": path})
proc = subprocess.Popen(["bash", script], stdin=slave, stdout=slave, stderr=slave, env=env, close_fds=True)
os.close(slave)
chunks = []
while True:
    r, _, _ = select.select([master], [], [], 1.0)
    if r:
        try:
            data = os.read(master, 4096)
        except OSError:
            break
        if not data:
            break
        chunks.append(data)
    elif proc.poll() is not None:
        break
os.close(master)
rc = proc.wait()
open(out_path, "wb").write(b"".join(chunks))
sys.exit(rc)
PY
[[ ! -d $test_home/custom-xdg/Hermes-canary && -f $test_home/.config/Hermes/settings.json ]] ||
  fail "removal with XDG_CONFIG_HOME + HERMES_DATA_DIR_SUFFIX must delete active settings dir and spare ~/.config/Hermes"

# 5. Deleted systemd drop-in still listed in DropInPaths with NeedDaemonReload=yes
#    still checks manager_live_definition_matches and returns exit 2 (P2-4).
new_home round89-deleted-dropin-live-check
use_package "$current_release"
run_cli --now || fail "round89 deleted-dropin setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user" "$test_tmp/r89-sc"
cat >"$test_home/.config/systemd/user/hermes-gateway-deldrop.service" <<UNIT
[Service]
ExecStart=/usr/bin/true
UNIT
cat >"$test_tmp/r89-sc/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--user" && \$2 == "show" ]]; then
  printf 'NeedDaemonReload=yes\n'
  printf 'DropInPaths=%s/.config/systemd/user/hermes-gateway-deldrop.service.d/deleted.conf\n' "$test_home"
  printf 'ExecStart={ path=%s/.hermes/bin/hermes ; argv[]=%s/.hermes/bin/hermes gateway run ; ignore_errors=no }\n' "$runtime" "$runtime"
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/r89-sc/systemctl"
r89_deldrop_rc=0
PATH="$test_tmp/r89-sc:$PATH" bash -c '
  HOME="$2"
  hermes_home="$2/.hermes"
  resolved_home=$(realpath -- "$2/.hermes")
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  _quarantine_runtime=""
  _quarantine_install=""
  source <(sed -n "/^unit_targets_runtime()/,/^gateway_unit_fingerprint()/p" "$1" | sed "\$d")
  unit_targets_runtime "$2/.config/systemd/user/hermes-gateway-deldrop.service" true
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" || r89_deldrop_rc=$?
(( r89_deldrop_rc == 2 )) ||
  fail "unit_targets_runtime must still check manager_live_definition_matches when a DropInPaths entry was deleted on disk (got $r89_deldrop_rc)"

# 6. legacy_node_tree_fp omits root st_ctime_ns so renaming $HERMES_HOME/node to
#    a discard path during rollback does not falsely restore the freshly downloaded tree (P3-1).
new_home round89-legacy-node-rename-fp
r89_node_src="$test_tmp/r89-node-src"
r89_node_dst="$test_tmp/r89-node-dst"
mkdir -p "$r89_node_src/bin"
printf '#!/bin/sh\n' >"$r89_node_src/bin/node"
bash -c '
  set -e
  _install_lock_fd=""
  source <(sed -n "/^legacy_node_tree_fp()/,/^}/p" "$1")
  fp1=$(legacy_node_tree_fp "$2")
  mv -T -- "$2" "$3"
  fp2=$(legacy_node_tree_fp "$3")
  [[ -n $fp1 && $fp1 == "$fp2" ]]
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$r89_node_src" "$r89_node_dst" ||
  fail "legacy_node_tree_fp must remain stable across renaming the root directory"

# 7. v0.23.5 TUI gateway_bootstrap.py helper classifies as owned Hermes, and
#    /proc/PID/maps newline escaping (\012) is unescaped for mmap-only holders (P3-2, P3-3).
new_home round89-tui-bootstrap-and-nl-maps
use_package "$current_release"
run_cli --now || fail "round89 tui-bootstrap setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/ui-tui/dist/scripts"
cat >"$runtime/ui-tui/dist/scripts/gateway_bootstrap.py" <<'PY'
import time
time.sleep(60)
PY
"$(command -v python3)" "$runtime/ui-tui/dist/scripts/gateway_bootstrap.py" --start >/dev/null 2>&1 &
r89_gb_pid=$!
sleep 0.2
bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  desktop_config_dir="$2/.config/Hermes"
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  hermes_holders verify-pids owned "$4"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" "$r89_gb_pid" || {
  kill -TERM "$r89_gb_pid" 2>/dev/null || true; wait "$r89_gb_pid" 2>/dev/null || true
  fail "ui-tui/dist/scripts/gateway_bootstrap.py must classify as owned Hermes"
}
kill -TERM "$r89_gb_pid" 2>/dev/null || true
wait "$r89_gb_pid" 2>/dev/null || true

r89_nl_home="$test_tmp/r89-nl"$'\n'"home"
mkdir -p "$r89_nl_home/hermes-agent"
printf 'x%.0s' {1..4096} >"$r89_nl_home/hermes-agent/mapped.bin"
python3 - "$r89_nl_home/hermes-agent/mapped.bin" "$test_tmp/r89-mmap.ready" <<'PY' &
import mmap, sys, time
f = open(sys.argv[1], 'rb')
mm = mmap.mmap(f.fileno(), 4096, access=mmap.ACCESS_READ)
f.close()
open(sys.argv[2], 'w').write('ready')
time.sleep(60)
PY
r89_mm_pid=$!
for _ in $(seq 1 50); do [[ -s $test_tmp/r89-mmap.ready ]] && break; sleep 0.05; done
bash -c '
  set -e
  HOME="$2"
  hermes_home="$3"
  desktop_config_dir="$2/.config/Hermes"
  resolved_runtime=$(realpath -- "$3/hermes-agent")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  ! hermes_holders check owned
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$r89_nl_home" || {
  kill -TERM "$r89_mm_pid" 2>/dev/null || true; wait "$r89_mm_pid" 2>/dev/null || true
  fail "hermes_holders must detect mmap-only holder on newline path rendered as \\012 in /proc/PID/maps"
}
kill -TERM "$r89_mm_pid" 2>/dev/null || true
wait "$r89_mm_pid" 2>/dev/null || true

# 8. gateway_unit_roots orders /run/systemd/user ahead of $XDG_RUNTIME_DIR/systemd/generator (P3-4).
r89_xdg_run="$test_tmp/r89-xdg-run"
mkdir -p "$r89_xdg_run/systemd/generator"
bash -c '
  set -e
  HOME="$2"
  unit_dir="$2/.config/systemd/user"
  XDG_RUNTIME_DIR="$3"
  source <(sed -n "/^gateway_unit_roots()/,/^}/p" "$1")
  roots=$(gateway_unit_roots)
  if [[ -d /run/systemd/user ]]; then
    run_line=$(printf "%s\n" "$roots" | grep -nxF "/run/systemd/user" | cut -d: -f1)
    gen_line=$(printf "%s\n" "$roots" | grep -nxF "$3/systemd/generator" | cut -d: -f1)
    (( run_line < gen_line ))
  else
    # Verify order directly from the script definition when /run/systemd/user is absent.
    run_src=$(grep -nF "\"/run/systemd/user\"" "$1" | tail -n 1 | cut -d: -f1)
    gen_src=$(grep -nF "\"\$XDG_RUNTIME_DIR/systemd/generator\"" "$1" | tail -n 1 | cut -d: -f1)
    (( run_src < gen_src ))
  fi
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$r89_xdg_run" ||
  fail "gateway_unit_roots must place /run/systemd/user ahead of \$XDG_RUNTIME_DIR/systemd/generator"

# 9. Automatic cleanup preserves local bookmark branches and additional configured
#    remotes even when all commits are reachable from origin (P3-5).
new_home round89-local-branch-and-remote-guard
use_package "$current_release"
run_cli --now || fail "round89 branch-remote setup failed" "$(cat "$test_tmp/output")"
git -C "$runtime" branch my-bookmark HEAD
touch "$test_tmp/package-installed"
run_remove || fail "removal with local bookmark branch failed" "$(cat "$test_tmp/output")"
[[ -n $(git -C "$runtime" rev-parse --verify refs/heads/my-bookmark 2>/dev/null) ]] ||
  fail "automatic cleanup must keep checkout when a local bookmark branch exists"
git -C "$runtime" branch -D -q my-bookmark
git -C "$runtime" remote add upstream "$test_tmp/seed"
touch "$test_tmp/package-installed"
run_remove || fail "removal with additional git remote failed" "$(cat "$test_tmp/output")"
[[ $(git -C "$runtime" remote get-url upstream 2>/dev/null || true) == "$test_tmp/seed" ]] ||
  fail "automatic cleanup must keep checkout when an additional git remote is configured"

pass "Round 89 regressions (test suite strips HERMES_DESKTOP_USER_DATA_DIR/HERMES_DATA_DIR_SUFFIX, node_modules recovery guard, staged HOME ~/.npmrc forwarding, XDG_CONFIG_HOME+HERMES_DATA_DIR_SUFFIX config dir, deleted drop-in live unit check, legacy node rename ctime fingerprint, TUI gateway_bootstrap.py & newline /proc/PID/maps, /run/systemd/user unit-root order, local bookmark branch & extra remote preservation)"

# Round 90 regressions:
# 1. Interrupted v0.23.5 setup that creates node_modules during products snapshots
#    omarchy-desktop-node-modules so --now retry succeeds cleanly, while a user
#    edit inside node_modules breaks the manifest and blocks --now (P2-1).
new_home round90-node-modules-retry-and-tamper
use_package "$current_release"
python3 - "$test_tmp/share/install.sh" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1])
txt = p.read_text()
txt = txt.replace(
    'elif [[ $stage == "products" ]]; then',
    'elif [[ $stage == "products" ]]; then\n  mkdir -p "$runtime/node_modules/pkg-a"\n  printf "installed\\n" >"$runtime/node_modules/pkg-a/index.js"\n  ln -sf pkg-a "$runtime/node_modules/pkg-link"',
)
p.write_text(txt)
PY
OMARCHY_TEST_PRODUCTS_FAIL=1 run_cli --now && fail "expected products failure on first run"
[[ -f $runtime/.git/omarchy-desktop-node-modules && -f $runtime/node_modules/pkg-a/index.js ]] ||
  fail "failed products stage must snapshot omarchy-desktop-node-modules for retry"
# Retry succeeds while node_modules matches the manifest.
run_cli --now || fail "retry after products failure with unmodified node_modules must succeed" "$(cat "$test_tmp/output")"
run_cli --check || fail "--check must pass after retry"
# Now simulate an edit inside node_modules and broken launcher: recovery must refuse.
printf 'user edit\n' >"$runtime/node_modules/pkg-a/index.js"
rm -f "$runtime/.hermes/bin/hermes"
! run_cli --now || fail "recovery must refuse when user edited a file inside node_modules"
[[ $(cat "$runtime/node_modules/pkg-a/index.js") == "user edit" ]] ||
  fail "refused recovery must preserve user edit inside node_modules"
use_package "$current_release"

# 2. Graceful gateway shutdown touching .clean_shutdown and logs/agent.log does
#    not cancel confirmed full-data deletion (P2-2).
new_home round90-gateway-clean-shutdown-data-delete
use_package "$current_release"
run_cli --now || fail "round90 clean-shutdown setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/gateway" "$hermes_home/logs" "$test_home/.config/Hermes"
printf '{"k":"v"}\n' >"$test_home/.config/Hermes/settings.json"
r90_gw_ready="$test_tmp/r90-gw.ready"
rm -f "$r90_gw_ready"
python3 - "$runtime/gateway/run.py" <<'PY'
import sys
from pathlib import Path
Path(sys.argv[1]).write_text(
    "import os, signal, sys, time\n"
    "from pathlib import Path\n"
    "hh = Path(sys.argv[1])\n"
    "ready = Path(sys.argv[2])\n"
    "def on_term(_sig, _frm):\n"
    "    (hh / '.clean_shutdown').write_text('ok\\n')\n"
    "    with open(hh / 'logs' / 'agent.log', 'a') as fh:\n"
    "        fh.write('shutdown\\n')\n"
    "    (hh / 'gateway.pid').unlink(missing_ok=True)\n"
    "    sys.exit(0)\n"
    "signal.signal(signal.SIGTERM, on_term)\n"
    "(hh / 'gateway.pid').write_text(str(os.getpid()))\n"
    "ready.write_text('ready')\n"
    "while True:\n"
    "    time.sleep(0.5)\n"
)
PY
rm -f "$runtime/.git/omarchy-desktop-managed" "$runtime/.hermes-bootstrap-complete"
"$(command -v python3)" "$runtime/gateway/run.py" "$hermes_home" "$r90_gw_ready" &
r90_gw_pid=$!
for _ in $(seq 1 50); do [[ -s $r90_gw_ready ]] && break; sleep 0.05; done
touch "$test_tmp/package-installed"
run_confirm_remove all || {
  kill -KILL "$r90_gw_pid" 2>/dev/null || true; wait "$r90_gw_pid" 2>/dev/null || true
  fail "confirmed full-data deletion with active gateway touching .clean_shutdown and logs/agent.log failed" "$(cat "$test_tmp/output")"
}
kill -KILL "$r90_gw_pid" 2>/dev/null || true
wait "$r90_gw_pid" 2>/dev/null || true
[[ ! -d $hermes_home && ! -d $test_home/.config/Hermes ]] ||
  fail "graceful gateway shutdown writing .clean_shutdown and logs/agent.log must not cancel confirmed full-data deletion" "$(cat "$test_tmp/output")"

# 3. Temporarily repointing origin to a local mirror, fetching private commits
#    onto origin/main, detaching to them, and restoring origin URL must keep
#    the checkout instead of auto-deleting unpublished commits (P2-3).
new_home round90-mutated-origin-main-ref
use_package "$current_release"
run_cli --now || fail "round90 mutated-origin setup failed" "$(cat "$test_tmp/output")"
r90_orig_url=$(git -C "$runtime" config --local --get remote.origin.url)
r90_mirror="$test_tmp/r90-local-mirror"
git clone -q "$test_tmp/seed" "$r90_mirror"
git -C "$r90_mirror" checkout -q -B main "$current_release"
printf 'private mirror work\n' >"$r90_mirror/private-mirror.txt"
git -C "$r90_mirror" add private-mirror.txt
git -C "$r90_mirror" -c user.name=Test -c user.email=test@example.invalid commit -qm "private mirror commit"
r90_priv_sha=$(git -C "$r90_mirror" rev-parse HEAD)
git -C "$runtime" remote set-url origin "file://$r90_mirror"
git -C "$runtime" fetch -q origin main
git -C "$runtime" checkout -q --detach "$r90_priv_sha"
git -C "$runtime" remote set-url origin "$r90_orig_url"
touch "$test_tmp/package-installed"
run_remove || fail "removal with mutated origin/main ref failed" "$(cat "$test_tmp/output")"
[[ -f $runtime/private-mirror.txt ]] ||
  fail "automatic removal must not trust a post-clone mutated origin/main tracking ref"

# 4. Remover auto-deletes clean checkout with intact receipted ui-tui/dist and
#    hermes_cli/web_dist (P3-1), while keeping checkout if a file is added inside.
new_home round90-remover-frontend-receipts
use_package "$current_release"
run_cli --now || fail "round90 frontend-receipt setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/ui-tui/dist" "$runtime/hermes_cli/web_dist"
printf 'hermes-frontend-product-v1\n' >"$runtime/ui-tui/dist/.hermes-product"
printf 'console.log("tui")\n' >"$runtime/ui-tui/dist/index.js"
printf 'hermes-frontend-product-v1\n' >"$runtime/hermes_cli/web_dist/.hermes-product"
printf '<!doctype html>\n' >"$runtime/hermes_cli/web_dist/index.html"
python3 - "$runtime/ui-tui/dist" tui "$runtime/hermes_cli/web_dist" web <<'PY'
import hashlib, json, os, sys
from pathlib import Path
def write_receipt(out_dir: Path, prod: str):
    h = hashlib.sha256()
    for name in sorted(os.listdir(out_dir)):
        if name in ('.hermes-product', 'hermes-build.json'):
            continue
        p = out_dir / name
        h.update(name.encode('utf-8') + b'\0' + p.read_bytes() + b'\0')
    (out_dir / 'hermes-build.json').write_text(json.dumps({
        'schema': 1, 'product': prod, 'outputHash': h.hexdigest()
    }) + '\n')
write_receipt(Path(sys.argv[1]), sys.argv[2])
write_receipt(Path(sys.argv[3]), sys.argv[4])
PY
printf 'extra\n' >"$runtime/ui-tui/dist/local.txt"
touch "$test_tmp/package-installed"
run_remove || fail "removal with tampered ui-tui/dist failed" "$(cat "$test_tmp/output")"
[[ -f $runtime/ui-tui/dist/local.txt ]] ||
  fail "remover must keep checkout when ui-tui/dist has extra file failing hermes-build.json outputHash"
rm -f "$runtime/ui-tui/dist/local.txt"
touch "$test_tmp/package-installed"
run_remove || fail "removal with intact receipted ui-tui/dist and hermes_cli/web_dist failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] ||
  fail "remover must auto-remove clean checkout whose only outputs are intact receipted ui-tui/dist and hermes_cli/web_dist"

# 5. Stamped release/* branch left by clone passes automatic removal (P3-2).
new_home round90-stamped-release-branch
git -C "$test_tmp/seed" branch -f release/v0.23 "$current_release"
use_package "$current_release"
printf '{"branch":"release/v0.23","commit":"%s"}\n' "$current_release" >"$test_tmp/package/resources/install-stamp.json"
run_cli --now || { use_package "$current_release"; fail "round90 release-branch setup failed" "$(cat "$test_tmp/output")"; }
use_package "$current_release"
[[ -n $(git -C "$runtime" rev-parse --verify refs/heads/release/v0.23 2>/dev/null) ]] ||
  fail "fixture should have local refs/heads/release/v0.23"
touch "$test_tmp/package-installed"
run_remove || fail "removal of stamped release/v0.23 checkout failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] ||
  fail "automatic removal must allow the stamped release/* branch created during setup"
git -C "$test_tmp/seed" branch -D -q release/v0.23

# 6. Staging HOME in run_bootstrap_stage_staged forwards ~/.pip/pip.conf (P3-3).
new_home round90-staged-home-pip-conf
use_package "$current_release"
mkdir -p "$test_home/.pip"
printf '[global]\nindex-url = https://pypi.example.invalid/simple\n' >"$test_home/.pip/pip.conf"
python3 - "$test_tmp/share/install.sh" "$test_tmp/r90-pip-seen" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1])
out = sys.argv[2]
txt = p.read_text()
txt = txt.replace(
    'elif [[ $stage == "products" ]]; then',
    f'elif [[ $stage == "products" ]]; then\n  cat "$HOME/.pip/pip.conf" >"{out}" 2>/dev/null || true',
)
p.write_text(txt)
PY
run_cli --now || fail "round90 staged pip.conf setup failed" "$(cat "$test_tmp/output")"
grep -Fq "https://pypi.example.invalid/simple" "$test_tmp/r90-pip-seen" ||
  fail "run_bootstrap_stage_staged must copy ~/.pip/pip.conf into staged HOME" "$(cat "$test_tmp/r90-pip-seen")"
use_package "$current_release"

pass "Round 90 regressions (node_modules SHA-256 manifest retry & tamper guard, gateway .clean_shutdown + logs/agent.log confirmed delete, post-clone mutated origin/main ref preservation, remover frontend receipt verification, stamped release/* branch auto-removal, staged HOME ~/.pip/pip.conf forwarding, set -e inverted assertions)"

# Round 91 regressions:
# 1. tests-js/node_modules (and any workspace in pnpm-workspace.yaml) is guarded
#    against unverified edits during retry/recovery and snapshotted in the retry manifest (P2-1).
new_home round91-tests-js-node-modules-guard
use_package "$current_release"
git clone -q "$test_tmp/seed" "$runtime"
git -C "$runtime" checkout -q --detach "$current_release"
mkdir -p "$runtime/tests-js/node_modules/vitest"
printf 'local edit\n' >"$runtime/tests-js/node_modules/vitest/index.js"
bash -c '
  set -e
  _pkg_runtime_patch=""
  _install_lock_fd=""
  runtime_git_dir() { return 1; }
  source <(sed -n "/^runtime_clean_or_only_patched()/,/^}/p" "$1")
  ! runtime_clean_or_only_patched "$2" true || exit 1
  ! runtime_clean_or_only_patched "$2" false || exit 1
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" ||
  fail "runtime_clean_or_only_patched must reject unverified tests-js/node_modules"

# 2. run_cli and run_installer isolate SHELL and XDG_CONFIG_HOME so Fish callers
#    with a real XDG_CONFIG_HOME cannot have their fish config edited by tests (P2-2).
new_home round91-fish-xdg-isolation
use_package "$current_release"
r91_real_xdg="$test_tmp/r91-caller-xdg"
mkdir -p "$r91_real_xdg/fish"
printf '# caller fish config\n' >"$r91_real_xdg/fish/config.fish"
SHELL=/usr/bin/fish XDG_CONFIG_HOME="$r91_real_xdg" run_cli --now ||
  fail "round91 fish-xdg-isolation setup failed" "$(cat "$test_tmp/output")"
[[ $(cat "$r91_real_xdg/fish/config.fish") == "# caller fish config" && ! -e $r91_real_xdg/fish/conf.d/omarchy-hermes-path.fish ]] ||
  fail "run_cli must never touch caller XDG_CONFIG_HOME/fish when SHELL is fish"

# 3. Staging HOME expands explicit NPM_CONFIG_USERCONFIG=~/... cleanly without
#    doubling the tilde prefix (P3-1).
new_home round91-npm-userconfig-tilde
use_package "$current_release"
python3 - "$test_tmp/share/install.sh" "$test_tmp/r91-npm-uc" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1])
out = sys.argv[2]
txt = p.read_text()
txt = txt.replace(
    'elif [[ $stage == "products" ]]; then',
    f'elif [[ $stage == "products" ]]; then\n  printf "%s\\n" "${{NPM_CONFIG_USERCONFIG:-}}" >"{out}"',
)
p.write_text(txt)
PY
NPM_CONFIG_USERCONFIG='~/.config/npm/corporate.npmrc' run_cli --now ||
  fail "round91 npm userconfig tilde setup failed" "$(cat "$test_tmp/output")"
[[ $(cat "$test_tmp/r91-npm-uc") == "$test_home/.config/npm/corporate.npmrc" ]] ||
  fail "staged HOME must expand ~/... in NPM_CONFIG_USERCONFIG without retaining literal ~/" "$(cat "$test_tmp/r91-npm-uc")"
use_package "$current_release"

# 4. Legacy v2026.9.7 removal ignores HERMES_DATA_DIR_SUFFIX (matching v2026.9.7
#    Desktop behavior) and removes ~/.config/Hermes instead of Hermes-canary (P3-2).
new_home round91-legacy-ignores-data-dir-suffix
use_package "$legacy_release"
run_cli --now || fail "round91 legacy setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/Hermes" "$test_home/.config/Hermes-canary"
printf '{"active":"legacy"}\n' >"$test_home/.config/Hermes/settings.json"
printf '{"other":"canary"}\n' >"$test_home/.config/Hermes-canary/settings.json"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/gum"
printf '#!/bin/bash\nprintf "%%s\\n" "$*"\n' >"$test_tmp/bin/omarchy-i18n"
chmod +x "$test_tmp/bin/gum" "$test_tmp/bin/omarchy-i18n"
touch "$test_tmp/package-installed"
python3 - "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$test_tmp/bin:$test_home/.local/bin:$PATH" "$test_tmp/output" <<'PY' || fail "legacy removal with HERMES_DATA_DIR_SUFFIX failed" "$(cat "$test_tmp/output")"
import os, pty, select, subprocess, sys
script, home, path, out_path = sys.argv[1:5]
master, slave = pty.openpty()
env = {k: v for k, v in os.environ.items() if k not in ("HERMES_HOME", "HERMES_DESKTOP_USER_DATA_DIR")}
env.update({"HOME": home, "XDG_CONFIG_HOME": f"{home}/.config", "HERMES_DATA_DIR_SUFFIX": "-canary", "PATH": path})
proc = subprocess.Popen(["bash", script], stdin=slave, stdout=slave, stderr=slave, env=env, close_fds=True)
os.close(slave)
chunks = []
while True:
    r, _, _ = select.select([master], [], [], 1.0)
    if r:
        try:
            data = os.read(master, 4096)
        except OSError:
            break
        if not data:
            break
        chunks.append(data)
    elif proc.poll() is not None:
        break
os.close(master)
rc = proc.wait()
open(out_path, "wb").write(b"".join(chunks))
sys.exit(rc)
PY
[[ ! -d $test_home/.config/Hermes && -f $test_home/.config/Hermes-canary/settings.json ]] ||
  fail "legacy v2026.9.7 removal must ignore HERMES_DATA_DIR_SUFFIX and remove ~/.config/Hermes"
use_package "$current_release"

pass "Round 91 regressions (tests-js & pnpm-workspace.yaml node_modules guard, Fish XDG_CONFIG_HOME test isolation, literal ~/ NPM_CONFIG_USERCONFIG expansion, legacy v2026.9.7 ignores HERMES_DATA_DIR_SUFFIX, immediate launch-attempted check)"

# Round 92 regressions:
# 1. Unverified .cache/node-deps-discard-* is rejected by runtime_clean_or_only_patched (P2-1),
#    while .cache/node-deps-previous left by an interrupted Omarchy products stage is
#    snapshotted so --now retry succeeds cleanly unless modified (P2-2).
new_home round92-node-deps-cache-retry-and-discard
use_package "$current_release"
python3 - "$test_tmp/share/install.sh" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1])
txt = p.read_text()
txt = txt.replace(
    'elif [[ $stage == "products" ]]; then',
    'elif [[ $stage == "products" ]]; then\n  mkdir -p "$runtime/.cache/node-deps-previous/node_modules"\n  printf "saved\\n" >"$runtime/.cache/node-deps-previous/trees.json"',
)
p.write_text(txt)
PY
OMARCHY_TEST_PRODUCTS_FAIL=1 run_cli --now && fail "expected products failure on first run"
[[ -f $runtime/.git/omarchy-desktop-node-modules && -f $runtime/.cache/node-deps-previous/trees.json ]] ||
  fail "interrupted products stage must snapshot .cache/node-deps-previous in omarchy-desktop-node-modules"
run_cli --now || fail "retry must succeed when .cache/node-deps-previous matches Omarchy snapshot" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/.cache/node-deps-discard-123"
printf 'user note\n' >"$runtime/.cache/node-deps-discard-123/notes.txt"
bash -c '
  set -e
  _pkg_runtime_patch=""
  _install_lock_fd=""
  runtime_git_dir() { printf "%s/.git\n" "$1"; }
  source <(sed -n "/^runtime_clean_or_only_patched()/,/^}/p" "$1")
  ! runtime_clean_or_only_patched "$2" true || exit 1
  ! runtime_clean_or_only_patched "$2" false || exit 1
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" ||
  fail "runtime_clean_or_only_patched must reject unverified .cache/node-deps-discard-* directory"
use_package "$current_release"

# 2. Confirmed removal of a symlinked HERMES_HOME preserves an inactive gateway
#    unit invoking the resolved PM environment directly, while still removing
#    one referencing the symlinked HERMES_HOME path (P2-3).
new_home round92-symlink-home-resolved-slot-gateway
use_package "$current_release"
r92_ext_home="$test_home/external-hermes"
mkdir -p "$r92_ext_home"
ln -s "$r92_ext_home" "$hermes_home"
run_cli --now || fail "round92 symlink-home setup failed" "$(cat "$test_tmp/output")"
r92_rt_real=$(realpath -- "$runtime")
r92_inst_id=$(printf '%s' "$r92_rt_real" | sha256sum | cut -c1-16)
mkdir -p "$r92_ext_home/installs/$r92_inst_id/venv/bin" "$test_home/.config/systemd/user"
: >"$r92_ext_home/installs/$r92_inst_id/venv/pyvenv.cfg"
ln -sf "$(command -v python3)" "$r92_ext_home/installs/$r92_inst_id/venv/bin/python"
cat >"$test_home/.config/systemd/user/hermes-gateway-extslot.service" <<UNIT
[Service]
ExecStart="$r92_ext_home/installs/$r92_inst_id/venv/bin/python" -I -m hermes_cli.main gateway run
UNIT
cat >"$test_home/.config/systemd/user/hermes-gateway-linkslot.service" <<UNIT
[Service]
ExecStart="$hermes_home/installs/$r92_inst_id/venv/bin/python" -I -m hermes_cli.main gateway run
UNIT
touch "$test_tmp/package-installed"
run_confirm_remove all || fail "round92 symlink-home confirmed removal failed" "$(cat "$test_tmp/output")"
[[ ! -L $hermes_home && -d $r92_ext_home/hermes-agent ]] ||
  fail "confirmed removal should unlink symlinked HERMES_HOME while keeping external target"
[[ -f $test_home/.config/systemd/user/hermes-gateway-extslot.service ]] ||
  fail "confirmed removal of symlinked HERMES_HOME must preserve gateway targeting resolved PM slot directly"
[[ ! -e $test_home/.config/systemd/user/hermes-gateway-linkslot.service ]] ||
  fail "confirmed removal of symlinked HERMES_HOME should remove gateway targeting symlinked HERMES_HOME PM slot"

# 3. Legacy Node TUI child `python -m tui_gateway.entry` that outlives its parent
#    by ~0.6s during graceful shutdown stays tracked through reparenting instead
#    of being reported as foreign (P2-4).
new_home round92-tui-gateway-reparent-shutdown
use_package "$legacy_release"
run_cli --now || fail "round92 legacy TUI reparent setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/ui-tui/dist" "$runtime/tui_gateway" "$runtime/venv/bin"
: >"$runtime/venv/pyvenv.cfg"
ln -sf "$(command -v python3)" "$runtime/venv/bin/python"
: >"$runtime/tui_gateway/__init__.py"
cat >"$runtime/tui_gateway/entry.py" <<'PY'
import os, signal, sys, time
def on_term(_s, _f):
    time.sleep(0.6)
    sys.exit(0)
signal.signal(signal.SIGTERM, on_term)
open(sys.argv[1], 'w').write(str(os.getpid()))
while True:
    time.sleep(0.5)
PY
cat >"$runtime/ui-tui/dist/entry.js" <<'JS'
const { spawn } = require('node:child_process');
const child = spawn(process.argv[2], ['-m', 'tui_gateway.entry', process.argv[3]], {
  cwd: process.argv[4],
  stdio: 'ignore',
});
process.on('SIGTERM', () => {
  try { child.kill('SIGTERM'); } catch {}
  process.exit(0);
});
setInterval(() => {}, 1000);
JS
r92_tui_pidfile="$test_tmp/r92-tui-gw.pid"
rm -f "$r92_tui_pidfile"
node "$runtime/ui-tui/dist/entry.js" "$runtime/venv/bin/python" "$r92_tui_pidfile" "$runtime" &
r92_node_pid=$!
for _ in $(seq 1 60); do [[ -s $r92_tui_pidfile ]] && break; sleep 0.05; done
r92_tui_gw_pid=$(cat "$r92_tui_pidfile")
bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  desktop_config_dir="$2/.config/Hermes"
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  hermes_holders stop owned
  hermes_holders verify-empty owned
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" || {
  kill -KILL "$r92_tui_gw_pid" "$r92_node_pid" 2>/dev/null || true; wait "$r92_node_pid" 2>/dev/null || true
  fail "hermes_holders stop must keep verified tui_gateway.entry tracked across parent exit and reparenting"
}
wait "$r92_node_pid" 2>/dev/null || true
use_package "$current_release"

# 4. Upgraded v0.23.5 package in /opt with a v2026.9.7 CLI checkout and NO local
#    Desktop bundle honors HERMES_DATA_DIR_SUFFIX=-canary (matching /opt) (P3-1).
new_home round92-upgraded-pkg-legacy-cli-suffix
use_package "$legacy_release"
run_cli --now || fail "round92 legacy CLI setup failed" "$(cat "$test_tmp/output")"
rm -rf "$runtime/apps/desktop/release"
use_package "$current_release"
mkdir -p "$test_home/.config/Hermes" "$test_home/.config/Hermes-canary"
printf '{"old":"default"}\n' >"$test_home/.config/Hermes/settings.json"
printf '{"active":"opt0235"}\n' >"$test_home/.config/Hermes-canary/settings.json"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/gum"
printf '#!/bin/bash\nprintf "%%s\\n" "$*"\n' >"$test_tmp/bin/omarchy-i18n"
chmod +x "$test_tmp/bin/gum" "$test_tmp/bin/omarchy-i18n"
touch "$test_tmp/package-installed"
python3 - "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$test_tmp/bin:$test_home/.local/bin:$PATH" "$test_tmp/output" <<'PY' || fail "removal with upgraded v0.23.5 package + legacy CLI checkout failed" "$(cat "$test_tmp/output")"
import os, pty, select, subprocess, sys
script, home, path, out_path = sys.argv[1:5]
master, slave = pty.openpty()
env = {k: v for k, v in os.environ.items() if k not in ("HERMES_HOME", "HERMES_DESKTOP_USER_DATA_DIR")}
env.update({"HOME": home, "XDG_CONFIG_HOME": f"{home}/.config", "HERMES_DATA_DIR_SUFFIX": "-canary", "PATH": path})
proc = subprocess.Popen(["bash", script], stdin=slave, stdout=slave, stderr=slave, env=env, close_fds=True)
os.close(slave)
chunks = []
while True:
    r, _, _ = select.select([master], [], [], 1.0)
    if r:
        try:
            data = os.read(master, 4096)
        except OSError:
            break
        if not data:
            break
        chunks.append(data)
    elif proc.poll() is not None:
        break
os.close(master)
rc = proc.wait()
open(out_path, "wb").write(b"".join(chunks))
sys.exit(rc)
PY
[[ ! -d $test_home/.config/Hermes-canary && -f $test_home/.config/Hermes/settings.json ]] ||
  fail "upgraded v0.23.5 package without local Desktop bundle must honor HERMES_DATA_DIR_SUFFIX=-canary"

pass "Round 92 regressions (.cache/node-deps-previous retry & node-deps-discard-* guard, symlinked HERMES_HOME preserves resolved-slot gateway, reparented legacy tui_gateway.entry tracked through shutdown, upgraded v0.23.5 /opt package honors HERMES_DATA_DIR_SUFFIX)"

# Round 93 regressions:
# 1. Stale v2026.9.7 Desktop bundle with missing local CLI under upgraded v0.23.5
#    package follows /opt/hermes-desktop and honors HERMES_DATA_DIR_SUFFIX=-canary (P2-1).
new_home round93-stale-bundle-missing-cli-suffix
use_package "$legacy_release"
run_cli --now || fail "round93 legacy setup failed" "$(cat "$test_tmp/output")"
rm -f "$runtime/venv/bin/hermes" "$runtime/.hermes/bin/hermes"
use_package "$current_release"
mkdir -p "$test_home/.config/Hermes" "$test_home/.config/Hermes-canary"
printf '{"old":"default"}\n' >"$test_home/.config/Hermes/settings.json"
printf '{"active":"opt0235"}\n' >"$test_home/.config/Hermes-canary/settings.json"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/gum"
printf '#!/bin/bash\nprintf "%%s\\n" "$*"\n' >"$test_tmp/bin/omarchy-i18n"
chmod +x "$test_tmp/bin/gum" "$test_tmp/bin/omarchy-i18n"
touch "$test_tmp/package-installed"
python3 - "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$test_tmp/bin:$test_home/.local/bin:$PATH" "$test_tmp/output" <<'PY' || fail "removal with stale bundle + missing CLI + v0.23.5 pkg failed" "$(cat "$test_tmp/output")"
import os, pty, select, subprocess, sys
script, home, path, out_path = sys.argv[1:5]
master, slave = pty.openpty()
env = {k: v for k, v in os.environ.items() if k not in ("HERMES_HOME", "HERMES_DESKTOP_USER_DATA_DIR")}
env.update({"HOME": home, "XDG_CONFIG_HOME": f"{home}/.config", "HERMES_DATA_DIR_SUFFIX": "-canary", "PATH": path})
proc = subprocess.Popen(["bash", script], stdin=slave, stdout=slave, stderr=slave, env=env, close_fds=True)
os.close(slave)
chunks = []
while True:
    r, _, _ = select.select([master], [], [], 1.0)
    if r:
        try:
            data = os.read(master, 4096)
        except OSError:
            break
        if not data:
            break
        chunks.append(data)
    elif proc.poll() is not None:
        break
os.close(master)
rc = proc.wait()
open(out_path, "wb").write(b"".join(chunks))
sys.exit(rc)
PY
[[ ! -d $test_home/.config/Hermes-canary && -f $test_home/.config/Hermes/settings.json ]] ||
  fail "stale legacy bundle without local CLI must follow upgraded v0.23.5 package and honor HERMES_DATA_DIR_SUFFIX=-canary"

# 2. Legacy v2026.9.7 prerequisites refuses when $HERMES_HOME/node/etc/npmrc is
#    a symlink so an external npm config can never be overwritten (P2-2).
new_home round93-legacy-prereq-symlink-npmrc
use_package "$legacy_release"
mkdir -p "$hermes_home/node/etc" "$test_home/ext-npm"
printf 'registry=https://keep.example.invalid/\n' >"$test_home/ext-npm/npmrc"
ln -s "$test_home/ext-npm/npmrc" "$hermes_home/node/etc/npmrc"
! run_cli --now || fail "legacy prerequisites must refuse symlinked \$HERMES_HOME/node/etc/npmrc"
[[ $(cat "$test_home/ext-npm/npmrc") == "registry=https://keep.example.invalid/" ]] ||
  fail "refused legacy prerequisites must leave external npmrc untouched"
use_package "$current_release"

# 3. Launcher rollback skips .hermes/bin when UpdateLock was never acquired (and
#    never overwrites a newer stock launcher with an older stock launcher) (P2-3).
new_home round93-rollback-preserves-updater-stock-launchers
use_package "$current_release"
run_cli --now || fail "round93 rollback setup failed" "$(cat "$test_tmp/output")"
r93_rb="$test_tmp/r93-rb"
mkdir -p "$r93_rb/rt-hermes-bin"
cp -a "$runtime/.hermes/bin/hermes" "$r93_rb/rt-hermes-bin/hermes"
r93_old_pin=$(stat -c '%d:%i:%s:%Y:%Z' "$runtime/.hermes/bin/hermes")
printf '\n# updater-newer-marker\n' >>"$runtime/.hermes/bin/hermes"
r93_newer_content=$(cat "$runtime/.hermes/bin/hermes")
bash -c '
  set -e
  runtime="$2"
  _rt_bin_rollback_dir="$3/rt-hermes-bin"
  _rt_bin_backup_dir=""
  _rt_bin_guard_needs_touch=1
  declare -A _rt_bin_orig_pins=([hermes]="$4")
  declare -A _rt_bin_is_custom=([hermes]=0)
  source <(sed -n "/^launcher_pin_id()/,/^}/p" "$1")
  source <(sed -n "/^restore_runtime_bin_entries()/,/^}/p" "$1")
  restore_runtime_bin_entries rollback
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" "$r93_rb" "$r93_old_pin" ||
  fail "restore_runtime_bin_entries rollback should succeed cleanly when lock was never acquired"
[[ $(cat "$runtime/.hermes/bin/hermes") == "$r93_newer_content" ]] ||
  fail "rollback without acquiring UpdateLock must never overwrite concurrent updater launchers"

# 4. Unlinking a symlinked hermes-agent checkout in owned scope does NOT signal
#    a relaunched session running against the preserved symlink target (P2-4).
new_home round93-symlink-checkout-relaunch-preserved
use_package "$current_release"
r93_ext_rt="$test_home/external-rt"
mkdir -p "$hermes_home/tools/python/bin" "$r93_ext_rt/hermes_cli"
ln -s "$r93_ext_rt" "$runtime"
ln -sf "$(command -v python3)" "$hermes_home/tools/python/bin/python3"
: >"$r93_ext_rt/hermes_cli/__init__.py"
printf 'import time\ntime.sleep(60)\n' >"$r93_ext_rt/hermes_cli/main.py"
r93_relaunch_code=$(python3 - "$r93_ext_rt" <<'PY'
import sys
rt = sys.argv[1]
print(
    f"import sys, runpy\n"
    f"sys.path.insert(0, {rt!r})\n"
    f"sys.argv = ['hermes', 'chat']\n"
    f"sys._hermes_relaunched = True\n"
    f"runpy.run_module('hermes_cli.main', run_name='__main__', alter_sys=True)\n"
)
PY
)
"$hermes_home/tools/python/bin/python3" -I -c "$r93_relaunch_code" >/dev/null 2>&1 &
r93_rl_pid=$!
sleep 0.2
bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  desktop_config_dir="$2/.config/Hermes"
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  ! hermes_holders verify-pids owned "$4" || exit 1
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" "$r93_rl_pid" || {
  kill -TERM "$r93_rl_pid" 2>/dev/null || true; wait "$r93_rl_pid" 2>/dev/null || true
  fail "owned scope on symlinked hermes-agent must not match a relaunched session using the preserved checkout target"
}
kill -TERM "$r93_rl_pid" 2>/dev/null || true
wait "$r93_rl_pid" 2>/dev/null || true

# 5. HERMES_DESKTOP_USER_DATA_DIR beneath a symlinked HERMES_HOME is NOT reported
#    as erased when unlinking HERMES_HOME preserves its target on disk (P2-6).
new_home round93-desktop-data-under-symlink-home
use_package "$current_release"
r93_ext_hh="$test_home/ext-hermes-data"
mkdir -p "$r93_ext_hh/desktop-data"
printf '{"token":"still-on-disk"}\n' >"$r93_ext_hh/desktop-data/settings.json"
ln -s "$r93_ext_hh" "$hermes_home"
run_cli --now || fail "round93 symlink-home desktop-data setup failed" "$(cat "$test_tmp/output")"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/gum"
printf '#!/bin/bash\nprintf "%%s\\n" "$*"\n' >"$test_tmp/bin/omarchy-i18n"
chmod +x "$test_tmp/bin/gum" "$test_tmp/bin/omarchy-i18n"
touch "$test_tmp/package-installed"
python3 - "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$hermes_home/desktop-data" "$test_tmp/bin:$test_home/.local/bin:$PATH" "$test_tmp/output" <<'PY' || fail "removal with Desktop data under symlinked HERMES_HOME failed" "$(cat "$test_tmp/output")"
import os, pty, select, subprocess, sys
script, home, desk_dir, path, out_path = sys.argv[1:6]
master, slave = pty.openpty()
env = {k: v for k, v in os.environ.items() if k not in ("HERMES_HOME", "HERMES_DATA_DIR_SUFFIX")}
env.update({"HOME": home, "XDG_CONFIG_HOME": f"{home}/.config", "HERMES_DESKTOP_USER_DATA_DIR": desk_dir, "PATH": path})
proc = subprocess.Popen(["bash", script], stdin=slave, stdout=slave, stderr=slave, env=env, close_fds=True)
os.close(slave)
chunks = []
while True:
    r, _, _ = select.select([master], [], [], 1.0)
    if r:
        try:
            data = os.read(master, 4096)
        except OSError:
            break
        if not data:
            break
        chunks.append(data)
    elif proc.poll() is not None:
        break
os.close(master)
rc = proc.wait()
open(out_path, "wb").write(b"".join(chunks))
sys.exit(rc)
PY
[[ ! -L $hermes_home && -f $r93_ext_hh/desktop-data/settings.json ]] ||
  fail "unlinking symlinked HERMES_HOME must preserve desktop-data inside its target"
grep -Fq "its target (including $hermes_home/desktop-data) was kept." "$test_tmp/output" ||
  fail "removal output must state Desktop settings under symlinked HERMES_HOME target were kept" "$(cat "$test_tmp/output")"

# 6. verified_gateway_main_pids discovers a loaded legacy gateway unit from
#    $HOME/.config/systemd/user even when shell XDG_CONFIG_HOME points elsewhere (P3-1).
new_home round93-xdg-override-loaded-gateway-preflight
use_package "$legacy_release"
run_cli --now || fail "round93 legacy xdg-override setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/.config/systemd/user" "$test_home/alt-xdg" "$test_tmp/r93-sc"
cat >"$test_home/.config/systemd/user/hermes-gateway.service" <<UNIT
[Service]
ExecStart="$runtime/venv/bin/python" -m hermes_cli.main gateway run
UNIT
mkdir -p "$runtime/venv/bin"
: >"$runtime/venv/pyvenv.cfg"
ln -sf "$(command -v python3)" "$runtime/venv/bin/python"
sleep 30 &
r93_gw_pid=$!
cat >"$test_tmp/r93-sc/systemctl" <<MOCK
#!/bin/bash
if [[ \$1 == "--user" && \$2 == "list-units" ]]; then
  printf 'hermes-gateway.service loaded active running Hermes Gateway\n'
  exit 0
elif [[ \$1 == "--user" && \$2 == "is-active" && \$3 == "hermes-gateway.service" ]]; then
  echo active
  exit 0
elif [[ \$1 == "--user" && \$2 == "show" && \$* == *"hermes-gateway.service"* ]]; then
  printf 'FragmentPath=%s/.config/systemd/user/hermes-gateway.service\n' "$test_home"
  printf 'NeedDaemonReload=no\n'
  printf 'MainPID=%s\n' "$r93_gw_pid"
  printf 'ControlGroup=\n'
  exit 0
fi
exit 0
MOCK
chmod +x "$test_tmp/r93-sc/systemctl"
r93_preflight_pids=$(PATH="$test_tmp/r93-sc:$PATH" XDG_CONFIG_HOME="$test_home/alt-xdg" bash -c '
  set -e
  HOME="$2"
  unit_dir="$XDG_CONFIG_HOME/systemd/user"
  hermes_home="$2/.hermes"
  resolved_home=$(realpath -- "$2/.hermes")
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  _quarantine_runtime=""
  _quarantine_install=""
  source <(sed -n "/^pid_starttime()/,/^}/p" "$1")
  source <(sed -n "/^unit_targets_runtime()/,/^gateway_unit_fingerprint()/p" "$1" | sed "\$d")
  source <(sed -n "/^gateway_unit_roots()/,/^check_holders_with_gateways()/p" "$1" | sed "\$d")
  verified_gateway_main_pids true
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime") || r93_preflight_pids=""
kill -TERM "$r93_gw_pid" 2>/dev/null || true
wait "$r93_gw_pid" 2>/dev/null || true
[[ $r93_preflight_pids == *"$r93_gw_pid:"* ]] ||
  fail "verified_gateway_main_pids must discover loaded gateway unit via FragmentPath despite shell XDG_CONFIG_HOME override" "$r93_preflight_pids"
use_package "$current_release"

pass "Round 93 regressions (stale legacy bundle without CLI follows /opt suffix, legacy prereq refuses symlinked npmrc, rollback preserves concurrent updater stock launchers, owned symlink checkout preserves target relaunch, symlinked HERMES_HOME desktop-data kept message, shell XDG_CONFIG_HOME override discovers loaded gateway MainPID)"

# Hermes 1.0 live-validation regressions:
# 1. pnpm 12 store project back-link under ~/.hermes/cache/pnpm/store/v11/projects/<hex>
#    must not trigger runtime_contains_desktop_config, while a user symlink elsewhere in
#    ~/.hermes still protects the runtime.
new_home hermes10-pnpm-store-backlink
use_package "$current_release"
run_cli --now || fail "hermes10 pnpm backlink setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/cache/pnpm/store/v11/projects"
ln -s "../../../../../hermes-agent" "$hermes_home/cache/pnpm/store/v11/projects/ec504ab20e3ef72a158c831e71fc77b8"
run_remove || fail "remove with pnpm store project back-link failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] ||
  fail "pnpm store project back-link must not block auto-removing hermes-agent" "$(cat "$test_tmp/output")"

new_home hermes10-user-symlink-under-cache
use_package "$current_release"
run_cli --now || fail "hermes10 user symlink setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/cache/user-notes"
ln -s "../../hermes-agent" "$hermes_home/cache/user-notes/link"
run_remove || fail "remove with user symlink under cache failed" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] ||
  fail "non-pnpm user symlink pointing into hermes-agent must still preserve runtime" "$(cat "$test_tmp/output")"

# 2. Stock lefthook pre-commit/pre-push hooks snapshotted after products allow clean
#    auto-removal, while editing a hook keeps the checkout.
new_home hermes10-lefthook-hooks
use_package "$current_release"
run_cli --now || fail "hermes10 lefthook setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/.git/hooks"
h10_pre_hooks=$(mktemp "$test_tmp/h10-pre-hooks.XXXXXX")
cat >"$runtime/.git/hooks/pre-commit" <<'HOOK'
#!/bin/sh
if [ "$LEFTHOOK_VERBOSE" = "1" ]; then set -x; fi
call_lefthook() {
  sh -c 'if test -f scripts/run-lefthook; then exec sh scripts/run-lefthook $0 $*; fi' "$@"
}
HOOK
chmod +x "$runtime/.git/hooks/pre-commit"
bash -c '
  set -e
  _install_lock_fd=""
  source <(sed -n "/^runtime_git_dir()/,/^}/p" "$1")
  source <(sed -n "/^snapshot_hooks_manifest()/,/^}/p" "$1")
  snapshot_hooks_manifest "$2" "$3"
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" "$h10_pre_hooks" || fail "snapshot_hooks_manifest failed"
rm -f "$h10_pre_hooks"
grep -Fq $'\tpre-commit' "$runtime/.git/omarchy-desktop-hooks" ||
  fail "snapshot_hooks_manifest must record stock lefthook hook" "$(cat "$runtime/.git/omarchy-desktop-hooks")"
run_remove || fail "remove with snapshotted lefthook hook failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] ||
  fail "snapshotted stock lefthook hook must allow clean runtime auto-removal" "$(cat "$test_tmp/output")"

new_home hermes10-edited-lefthook-kept
use_package "$current_release"
run_cli --now || fail "hermes10 edited lefthook setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/.git/hooks"
h10_pre_hooks=$(mktemp "$test_tmp/h10-pre-hooks.XXXXXX")
cat >"$runtime/.git/hooks/pre-commit" <<'HOOK'
#!/bin/sh
if [ "$LEFTHOOK_VERBOSE" = "1" ]; then set -x; fi
call_lefthook() {
  sh -c 'if test -f scripts/run-lefthook; then exec sh scripts/run-lefthook $0 $*; fi' "$@"
}
HOOK
chmod +x "$runtime/.git/hooks/pre-commit"
bash -c '
  set -e
  _install_lock_fd=""
  source <(sed -n "/^runtime_git_dir()/,/^}/p" "$1")
  source <(sed -n "/^snapshot_hooks_manifest()/,/^}/p" "$1")
  snapshot_hooks_manifest "$2" "$3"
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" "$h10_pre_hooks" || fail "snapshot_hooks_manifest failed"
printf '# custom user hook line\n' >>"$runtime/.git/hooks/pre-commit"
# Re-running snapshot_hooks_manifest on a retry where pre-hooks already sees the
# edited hook must NOT record the edited hook bytes as safe to delete.
bash -c '
  set -e
  _install_lock_fd=""
  source <(sed -n "/^runtime_git_dir()/,/^}/p" "$1")
  source <(sed -n "/^collect_hooks_state()/,/^}/p" "$1")
  source <(sed -n "/^snapshot_hooks_manifest()/,/^}/p" "$1")
  collect_hooks_state "$2" "$3"
  snapshot_hooks_manifest "$2" "$3"
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" "$h10_pre_hooks" || fail "retry snapshot_hooks_manifest failed"
rm -f "$h10_pre_hooks"
run_remove || fail "remove with edited lefthook hook failed" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] ||
  fail "edited pre-commit hook must keep checkout instead of auto-removing even after retry snapshot" "$(cat "$test_tmp/output")"

# 3. Verified omarchy-desktop-node-modules manifest allows clean auto-removal of
#    node_modules and .bytecode-fingerprint, while tampering rejects auto-removal.
new_home hermes10-verified-node-modules-remove
use_package "$current_release"
run_cli --now || fail "hermes10 node_modules setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/apps/shared/node_modules/.bin" "$runtime/node_modules/.pnpm"
printf '#!/bin/sh\n' >"$runtime/apps/shared/node_modules/.bin/tsc"
printf 'ok\n' >"$runtime/node_modules/.pnpm/pkg.txt"
ln -s "../../../node_modules/.pnpm/pkg.txt" "$runtime/apps/shared/node_modules/pkg.txt"
printf 'git:HEAD:%s\n' "$(git -C "$runtime" rev-parse HEAD)" >"$runtime/.bytecode-fingerprint"
bash -c '
  set -e
  _install_lock_fd=""
  source <(sed -n "/^runtime_git_dir()/,/^}/p" "$1")
  source <(sed -n "/^snapshot_node_modules_manifest()/,/^}/p" "$1")
  snapshot_node_modules_manifest "$2"
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" || fail "snapshot_node_modules_manifest failed"
run_remove || fail "remove with verified node_modules failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime ]] ||
  fail "verified node_modules manifest + .bytecode-fingerprint must allow clean auto-removal" "$(cat "$test_tmp/output")"

new_home hermes10-tampered-node-modules-kept
use_package "$current_release"
run_cli --now || fail "hermes10 tampered node_modules setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$runtime/apps/shared/node_modules/.bin"
printf '#!/bin/sh\n' >"$runtime/apps/shared/node_modules/.bin/tsc"
bash -c '
  set -e
  _install_lock_fd=""
  source <(sed -n "/^runtime_git_dir()/,/^}/p" "$1")
  source <(sed -n "/^snapshot_node_modules_manifest()/,/^}/p" "$1")
  snapshot_node_modules_manifest "$2"
' _ "$test_tmp/bin/omarchy-install-hermes-cli" "$runtime" || fail "snapshot_node_modules_manifest failed"
printf 'user edit\n' >"$runtime/apps/shared/node_modules/.bin/user-note.txt"
run_remove || fail "remove with tampered node_modules failed" "$(cat "$test_tmp/output")"
[[ -d $runtime ]] ||
  fail "extra user file inside snapshotted node_modules must keep checkout" "$(cat "$test_tmp/output")"

# 4. Relocatable uv venv (relocatable = true + activate_this.py) verified via
#    a hash-verified $HERMES_HOME/tools/uv-*/uv passes omarchy-remove-ai-hermes
#    even when PATH uv is unusable, while tampered activate_this.py or an
#    unverified tools/uv-*/uv binary is rejected (and never executed).
mkdir -p "$test_tmp/bad-uv-bin"
cat >"$test_tmp/bad-uv-bin/uv" <<'BADUV'
#!/bin/bash
exit 99
BADUV
chmod +x "$test_tmp/bad-uv-bin/uv"
setup_h10_uv_slot() {
  new_home "$1"
  use_package "$current_release"
  run_cli --now || fail "hermes10 uv relocatable setup ($1) failed" "$(cat "$test_tmp/output")"
  h10_slot_id=$(printf '%s' "$(realpath -- "$runtime")" | sha256sum | cut -c1-16)
  h10_slot="$hermes_home/installs/$h10_slot_id"
  h10_vroot="$h10_slot/pm-runtime/generations/aabbccddeeff00112233445566778899"
  mkdir -p "$hermes_home/tools/uv-0.13.5-linux-x64" "$h10_vroot/bin"
  cat >"$hermes_home/tools/uv-0.13.5-linux-x64/uv" <<'MOCKUV'
#!/bin/bash
reloc=0
py=""
dest=""
while (( $# > 0 )); do
  case "$1" in
    --relocatable) reloc=1; shift ;;
    --python) py="$2"; shift 2 ;;
    --prompt) shift 2 ;;
    venv|--no-project|--no-python-downloads) shift ;;
    *) dest="$1"; shift ;;
  esac
done
mkdir -p "$dest/bin"
ver=$("${py:-python3}" -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}.0")')
minor=${ver%.*}
cat >"$dest/pyvenv.cfg" <<CFG
home = /usr/bin
version_info = $ver
relocatable = $( (( reloc == 1 )) && echo true || echo false )
CFG
if (( reloc == 1 )); then
  printf '# relocatable uv activate\nVIRTUAL_ENV=$(dirname "$0")\n' >"$dest/bin/activate"
  printf 'for lib in "../lib/python%s/site-packages": pass\n' "$minor" >"$dest/bin/activate_this.py"
else
  printf '# non-relocatable uv activate\nVIRTUAL_ENV=%q\n' "$dest" >"$dest/bin/activate"
fi
MOCKUV
  chmod +x "$hermes_home/tools/uv-0.13.5-linux-x64/uv"
  cat >"$h10_vroot/pyvenv.cfg" <<'CFG'
home = /nonexistent/untrusted-home
implementation = CPython
uv = 0.13.5
version_info = 3.14.9
include-system-site-packages = false
relocatable = true
hermes-pm-built = true
CFG
  printf '# relocatable uv activate\nVIRTUAL_ENV=$(dirname "$0")\n' >"$h10_vroot/bin/activate"
  printf 'for lib in "../lib/python3.14/site-packages": pass\n' >"$h10_vroot/bin/activate_this.py"
}
# 4a. Unverified tools/uv-*/uv must NOT be executed (even when placed on PATH!) and must keep the slot.
setup_h10_uv_slot hermes10-uv-unverified
h10_uv_ran="$test_tmp/h10-unverified-uv-ran"
rm -f "$h10_uv_ran"
mkdir -p "$hermes_home/tools/uv-9.9.9-linux-x64"
cat >"$hermes_home/tools/uv-9.9.9-linux-x64/uv" <<UNVERUV
#!/bin/bash
touch "$h10_uv_ran"
exit 0
UNVERUV
chmod +x "$hermes_home/tools/uv-9.9.9-linux-x64/uv"
PATH="$hermes_home/tools/uv-9.9.9-linux-x64:$test_tmp/bad-uv-bin:$PATH" run_remove || fail "remove with unverified tools/uv failed" "$(cat "$test_tmp/output")"
[[ ! -e $h10_uv_ran ]] ||
  fail "omarchy-remove-ai-hermes must never execute an unverified tools/uv-*/uv binary even if on PATH"
[[ -d $h10_slot ]] ||
  fail "slot with unverified tools/uv-*/uv must be kept when PATH uv is unavailable"
# 4b. Once recorded in omarchy-desktop-venv-records, tampered activate_this.py still keeps the slot.
setup_h10_uv_slot hermes10-uv-tampered
h10_uv_sha=$(sha256sum "$hermes_home/tools/uv-0.13.5-linux-x64/uv" | awk '{print $1}')
printf 'uv-bin\t%s\ttools/uv-0.13.5-linux-x64/uv\n' "$h10_uv_sha" >>"$runtime/.git/omarchy-desktop-venv-records"
printf '# tampered\n' >>"$h10_vroot/bin/activate_this.py"
PATH="$test_tmp/bad-uv-bin:$PATH" run_remove || fail "remove with tampered activate_this.py failed" "$(cat "$test_tmp/output")"
[[ -d $h10_slot ]] ||
  fail "tampered activate_this.py in relocatable uv venv must keep install slot"
# 4c. Clean relocatable uv venv verified via fd-pinned snapshotted uv-bin removes runtime and slot cleanly even with unusable PATH uv.
setup_h10_uv_slot hermes10-uv-clean
h10_uv_sha=$(sha256sum "$hermes_home/tools/uv-0.13.5-linux-x64/uv" | awk '{print $1}')
printf 'uv-bin\t%s\ttools/uv-0.13.5-linux-x64/uv\n' "$h10_uv_sha" >>"$runtime/.git/omarchy-desktop-venv-records"
PATH="$test_tmp/bad-uv-bin:$PATH" run_remove || fail "remove with verified relocatable uv venv failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $h10_slot ]] ||
  fail "clean relocatable uv venv verified via snapshotted tools/uv-*/uv must be auto-removed" "$(cat "$test_tmp/output")"
# 4d. Clean reinstall (reusing pre-existing cached uv with NO uv-bin record and NO usable PATH uv)
#     still removes slot cleanly via snapshotted slot-act hashes, while tampering keeps the slot.
setup_h10_uv_slot hermes10-uv-slot-act
h10_act_sha=$(sha256sum "$h10_vroot/bin/activate" | awk '{print $1}')
h10_act_this_sha=$(sha256sum "$h10_vroot/bin/activate_this.py" | awk '{print $1}')
printf 'slot-act\t%s\tpm-runtime/generations/aabbccddeeff00112233445566778899/bin/activate\n' "$h10_act_sha" >>"$runtime/.git/omarchy-desktop-venv-records"
printf 'slot-act\t%s\tpm-runtime/generations/aabbccddeeff00112233445566778899/bin/activate_this.py\n' "$h10_act_this_sha" >>"$runtime/.git/omarchy-desktop-venv-records"
PATH="$test_tmp/bad-uv-bin:$PATH" run_remove || fail "remove with slot-act hashes failed" "$(cat "$test_tmp/output")"
[[ ! -e $runtime && ! -e $h10_slot ]] ||
  fail "clean reinstall with slot-act hashes must auto-remove slot even without uv-bin or PATH uv" "$(cat "$test_tmp/output")"
rm -rf "$test_tmp/bad-uv-bin"

# 5. HERMES_DESKTOP_USER_DATA_DIR pointing to a pre-existing shared directory
#    (e.g. ~/Documents) or path traversal in HERMES_DATA_DIR_SUFFIX is never
#    recursively deleted on confirmed removal.
new_home hermes10-shared-user-data-dir
use_package "$current_release"
run_cli --now || fail "hermes10 shared user-data-dir setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$test_home/Documents"
printf 'tax return\n' >"$test_home/Documents/tax-return.txt"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/gum"
printf '#!/bin/bash\nprintf "%%s\\n" "$*"\n' >"$test_tmp/bin/omarchy-i18n"
chmod +x "$test_tmp/bin/gum" "$test_tmp/bin/omarchy-i18n"
touch "$test_tmp/package-installed"
python3 - "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$test_home/Documents" "$test_tmp/bin:$test_home/.local/bin:$PATH" "$test_tmp/output" <<'PY' || fail "confirmed removal with shared HERMES_DESKTOP_USER_DATA_DIR failed" "$(cat "$test_tmp/output")"
import os, pty, select, subprocess, sys
script, home, desk_dir, path, out_path = sys.argv[1:6]
master, slave = pty.openpty()
env = {k: v for k, v in os.environ.items() if k not in ("HERMES_HOME", "HERMES_DATA_DIR_SUFFIX")}
env.update({"HOME": home, "XDG_CONFIG_HOME": f"{home}/.config", "HERMES_DESKTOP_USER_DATA_DIR": desk_dir, "PATH": path})
proc = subprocess.Popen(["bash", script], stdin=slave, stdout=slave, stderr=slave, env=env, close_fds=True)
os.close(slave)
chunks = []
while True:
    r, _, _ = select.select([master], [], [], 1.0)
    if r:
        try:
            data = os.read(master, 4096)
        except OSError:
            break
        if not data:
            break
        chunks.append(data)
    elif proc.poll() is not None:
        break
os.close(master)
rc = proc.wait()
open(out_path, "wb").write(b"".join(chunks))
sys.exit(rc)
PY
[[ -f $test_home/Documents/tax-return.txt ]] ||
  fail "confirmed removal must NEVER recursively delete a shared HERMES_DESKTOP_USER_DATA_DIR such as ~/Documents" "$(cat "$test_tmp/output")"
# Path traversal in HERMES_DATA_DIR_SUFFIX (even resolving to ~/.config/Hermes)
# must also be rejected by config_dir_deletable.
! HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" HERMES_DATA_DIR_SUFFIX="/../../Documents" bash -c '
  set -e
  _install_lock_fd=""
  desktop_config_dir="$2"
  source <(awk "/^config_dir_deletable\\(\\)/{f=1} f{if (/<<.?PY/) p=1; print; if (p && /^PY\$/) p=0; else if (!p && /^\}\$/) exit}" "$1")
  config_dir_deletable "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home/Documents" ||
  fail "config_dir_deletable must reject path traversal escaping XDG_CONFIG_HOME/Hermes*"
mkdir -p "$test_home/.config/Hermes"
! HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" HERMES_DATA_DIR_SUFFIX="/../Hermes" bash -c '
  set -e
  _install_lock_fd=""
  desktop_config_dir="$2"
  source <(awk "/^config_dir_deletable\\(\\)/{f=1} f{if (/<<.?PY/) p=1; print; if (p && /^PY\$/) p=0; else if (!p && /^\}\$/) exit}" "$1")
  config_dir_deletable "$2"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home/.config/Hermes" ||
  fail "config_dir_deletable must reject suffix traversal normalizing to another Hermes channel"

# 6. Named-profile and root Hermes 1.0 graceful-shutdown files (including
#    gateway.sock, gateway.sock.path, and logs/gateway-shutdown-diag.log) do not
#    invalidate post-stop confirmation fingerprint, while user edits do.
new_home hermes10-profile-shutdown-fp
mkdir -p "$hermes_home/logs" "$hermes_home/gateway" "$hermes_home/state" \
  "$hermes_home/profiles/work/logs" "$hermes_home/profiles/work/gateway" "$hermes_home/profiles/work/state"
printf 'keep\n' >"$hermes_home/profiles/work/notes.txt"
h10_fp_before=$(bash -c '
  set -e
  _install_lock_fd=""
  source <(awk "/^dir_tree_fingerprint\\(\\)/{f=1} f{if (/<<.?PY/) p=1; print; if (p && /^PY\$/) p=0; else if (!p && /^\}\$/) exit}" "$1")
  dir_tree_fingerprint "$2" "" true
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$hermes_home")
printf 'sock\n' >"$hermes_home/gateway.sock.path"
printf '{}\n' >"$hermes_home/.restart_pending.json"
printf '{}\n' >"$hermes_home/gateway/lifecycle_notice_loop.json"
printf 'tick\n' >"$hermes_home/state/gateway.loop-tick.1234.sock"
printf 'diag\n' >"$hermes_home/logs/gateway-shutdown-diag.log"
printf '12345\n' >"$hermes_home/profiles/work/gateway.pid"
printf 'clean\n' >"$hermes_home/profiles/work/.clean_shutdown"
printf '{}\n' >"$hermes_home/profiles/work/.restart_pending.json"
printf '{}\n' >"$hermes_home/profiles/work/gateway/lifecycle_notice_loop.json"
printf 'tick\n' >"$hermes_home/profiles/work/state/gateway.loop-tick.5678.sock"
printf 'wal\n' >"$hermes_home/profiles/work/state.db-wal"
printf 'sock\n' >"$hermes_home/profiles/work/gateway.sock.path"
printf '{}\n' >"$hermes_home/profiles/work/state/gateway.lifecycle.json"
printf 'bye\n' >"$hermes_home/profiles/work/logs/gateway.log"
printf 'diag\n' >"$hermes_home/profiles/work/logs/gateway-shutdown-diag.log"
h10_fp_after=$(bash -c '
  set -e
  _install_lock_fd=""
  source <(awk "/^dir_tree_fingerprint\\(\\)/{f=1} f{if (/<<.?PY/) p=1; print; if (p && /^PY\$/) p=0; else if (!p && /^\}\$/) exit}" "$1")
  dir_tree_fingerprint "$2" "" true
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$hermes_home")
[[ -n $h10_fp_before && $h10_fp_before == "$h10_fp_after" ]] ||
  fail "Hermes 1.0 root/named-profile gateway shutdown files must not invalidate post-stop fingerprint ($h10_fp_before vs $h10_fp_after)"
printf 'user edit\n' >>"$hermes_home/profiles/work/notes.txt"
h10_fp_edited=$(bash -c '
  set -e
  _install_lock_fd=""
  source <(awk "/^dir_tree_fingerprint\\(\\)/{f=1} f{if (/<<.?PY/) p=1; print; if (p && /^PY\$/) p=0; else if (!p && /^\}\$/) exit}" "$1")
  dir_tree_fingerprint "$2" "" true
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$hermes_home")
[[ $h10_fp_edited != "$h10_fp_before" ]] ||
  fail "user edit inside named profile must still invalidate post-stop fingerprint"

# 7. Stdio MCP server child of a verified detached Desktop gateway passes
#    hermes_holders check and stop cleanly (exiting via pipe EOF when gateway stops).
new_home hermes10-detached-gw-mcp-child
use_package "$current_release"
run_cli --now || fail "hermes10 detached-gw-mcp setup failed" "$(cat "$test_tmp/output")"
mkdir -p "$hermes_home/logs" "$hermes_home/tools/python-3.14.9/bin" "$runtime/hermes_cli"
ln -sf "$(command -v python3)" "$hermes_home/tools/python-3.14.9/bin/python3"
cat >"$runtime/hermes_cli/main.py" <<'PY'
import os, signal, subprocess, sys, time
# Spawn a stdio MCP server whose cwd is the checkout root and whose stdin/stdout
# are pipes wired to this detached gateway.
mcp = subprocess.Popen(
    [sys.executable, '-c', 'import sys; sys.stdin.read()'],
    cwd=os.getcwd(),
    stdin=subprocess.PIPE,
    stdout=subprocess.PIPE,
    stderr=subprocess.DEVNULL,
)
with open(os.environ['H10_PID_FILE'], 'w') as fh:
    fh.write(f'{os.getpid()} {mcp.pid}\n')
def on_term(_s, _f):
    try:
        mcp.stdin.close()
    except OSError:
        pass
    try:
        mcp.wait(timeout=3)
    except Exception:
        mcp.kill()
    sys.exit(0)
signal.signal(signal.SIGTERM, on_term)
while True:
    time.sleep(1)
PY
h10_gw_pids="$test_tmp/h10-detached-gw-pids.txt"
rm -f "$h10_gw_pids"
(
  cd "$runtime"
  exec env H10_PID_FILE="$h10_gw_pids" HERMES_GATEWAY_DETACHED=1 HERMES_HOME="$hermes_home" \
    "$hermes_home/tools/python-3.14.9/bin/python3" -m hermes_cli.main --profile default gateway run --quiet \
    </dev/null >"$hermes_home/logs/gateway-stdio.log" 2>&1
) &
h10_gw_sub=$!
for _ in $(seq 1 40); do
  [[ -s $h10_gw_pids ]] && break
  sleep 0.1
done
read -r h10_gw_pid h10_mcp_pid <"$h10_gw_pids"
bash -c '
  set -e
  HOME="$2"
  hermes_home="$2/.hermes"
  desktop_config_dir="$2/.config/Hermes"
  resolved_runtime=$(realpath -- "$3")
  runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
  _install_lock_fd=""
  hermes_home_dedicated() { return 0; }
  source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
  hermes_holders check full
  hermes_holders stop full
  hermes_holders verify-empty full
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" || {
  kill -KILL "$h10_gw_pid" "$h10_mcp_pid" 2>/dev/null || true
  wait "$h10_gw_sub" 2>/dev/null || true
  fail "hermes_holders check/stop must accept and cleanly stop verified detached gateway + stdio MCP child"
}
for _ in $(seq 1 40); do
  kill -0 "$h10_gw_sub" 2>/dev/null || break
  sleep 0.1
done
if kill -0 "$h10_gw_pid" 2>/dev/null || kill -0 "$h10_mcp_pid" 2>/dev/null; then
  kill -KILL "$h10_gw_pid" "$h10_mcp_pid" 2>/dev/null || true
  wait "$h10_gw_sub" 2>/dev/null || true
  fail "detached gateway and its stdio MCP child must both exit cleanly on stop"
fi
wait "$h10_gw_sub" 2>/dev/null || true

# 8. rename_noreplace refuses to overwrite an existing destination file.
h10_rsrc="$test_tmp/h10-rename-src"
h10_rdst="$test_tmp/h10-rename-dst"
printf 'src\n' >"$h10_rsrc"
printf 'dst\n' >"$h10_rdst"
! bash -c '
  set -e
  _install_lock_fd=""
  source <(sed -n "/^rename_noreplace()/,/^}/p" "$1")
  rename_noreplace "$2" "$3"
' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$h10_rsrc" "$h10_rdst" ||
  fail "rename_noreplace must refuse to overwrite an existing destination"
[[ $(cat "$h10_rdst") == "dst" ]] ||
  fail "rename_noreplace must leave existing destination untouched"
rm -f "$h10_rsrc" "$h10_rdst"

# 9. Active Hermes v1.0.1 local Chromium handling (live gateway parent from an
#    external project cwd, persistent profile + external executable override,
#    orphaned Chromium + reparented helper/crashpad via private launch record,
#    shared-profile foreign lease preservation, and unrelated Playwright refusal
#    in both owned and full scopes), plus .hermes-install.lock FD-leak protection
#    against detached installer daemons and per-user .desktop cleanup.
new_home hermes10-local-chromium
use_package "$current_release"
run_cli --now || fail "hermes10 local-chromium setup failed" "$(cat "$test_tmp/output")"
h10_chrome_dir="$hermes_home/tools/chromium-1.0.1/chrome-linux64"
h10_chrome_prof="$hermes_home/cache/browser/chromium/example-ephemeral"
h10_rec_dir="$hermes_home/cache/browser/chromium-records"
h10_shared_lock="$test_home/.local/state/hermes/gateway-locks/browser-shared-profiles/abcd1234abcd1234abcd1234abcd1234"
h10_persist_prof="$test_home/persistent-browser"
h10_proj_dir="$test_home/user-project"
h10_ext_bin_dir="$test_home/sys-browser"
mkdir -p "$h10_chrome_dir" "$h10_chrome_prof" "$h10_rec_dir" "$h10_shared_lock" "$h10_persist_prof" "$h10_proj_dir" "$h10_ext_bin_dir"
chmod 0700 "$h10_rec_dir" "$test_home/.local/state/hermes/gateway-locks/browser-shared-profiles" "$h10_shared_lock"
cp "$(command -v python3)" "$h10_chrome_dir/chrome"
cp "$(command -v python3)" "$h10_chrome_dir/chrome_crashpad_handler"
cp "$(command -v python3)" "$h10_ext_bin_dir/chromium"
chmod +x "$h10_chrome_dir/chrome" "$h10_chrome_dir/chrome_crashpad_handler" "$h10_ext_bin_dir/chromium"

h10_run_holders() {
  local h_mode="$1" h_scope="$2"
  bash -c '
    set -e
    HOME="$2"
    XDG_STATE_HOME="$2/.local/state"
    hermes_home="$2/.hermes"
    desktop_config_dir="$2/.config/Hermes"
    resolved_runtime=$(realpath -- "$3")
    runtime_install_id=$(printf "%s" "$resolved_runtime" | sha256sum | cut -c1-16)
    _install_lock_fd=""
    hermes_home_dedicated() { return 0; }
    source <(sed -n "/^hermes_holders()/,/^runtime_owned=false/p" "$1" | sed "\$d")
    hermes_holders "$4" "$5"
  ' _ "$test_tmp/bin/omarchy-remove-ai-hermes" "$test_home" "$runtime" "$h_mode" "$h_scope"
}

# 9a. Gateway started from external ~/user-project cwd spawns persistent-profile
#     Chromium using an external executable (browser.executable_path) with
#     hermes-chromium.log: owned scope accepts it, signals gateway FIRST so
#     gateway runs its own browser cleanup, and leaves nothing running.
h10_gw_order="$test_tmp/h10-gw-order.log"
: >"$h10_gw_order"
h10_gw_py="$runtime/.venv-fake-gw/bin/python3"
mkdir -p "$(dirname "$h10_gw_py")"
cp "$(command -v python3)" "$h10_gw_py"
chmod +x "$h10_gw_py"
h10_gw_script="$runtime/hermes_cli/main.py"
h10_gw_script_bak=""
if [[ -f $h10_gw_script ]]; then
  h10_gw_script_bak="$test_tmp/h10-main-py.bak"
  cp "$h10_gw_script" "$h10_gw_script_bak"
fi
mkdir -p "$(dirname "$h10_gw_script")"
cat >"$h10_gw_script" <<'PY'
import os, signal, subprocess, sys, time
chrome_bin, prof_dir, order_log, ready_file = sys.argv[2:6]
log_path = os.path.join(prof_dir, "hermes-chromium.log")
child_code = (
    "import signal, sys, time\n"
    "def on_term(*_):\n"
    "    open(sys.argv[1], 'a').write('chrome_term\\n')\n"
    "    sys.exit(0)\n"
    "signal.signal(signal.SIGTERM, on_term)\n"
    "time.sleep(60)\n"
)
with open(log_path, "wb") as lf:
    ch = subprocess.Popen(
        [chrome_bin, "-c", child_code, order_log, "--remote-debugging-port=0", f"--user-data-dir={prof_dir}"],
        stdin=subprocess.DEVNULL, stdout=lf, stderr=lf, start_new_session=True,
    )
def on_gw_term(*_):
    open(order_log, "a").write("gateway_term\n")
    ch.terminate()
    try:
        ch.wait(timeout=5)
    except subprocess.TimeoutExpired:
        ch.kill()
    sys.exit(0)
signal.signal(signal.SIGTERM, on_gw_term)
open(ready_file, "w").write(f"{os.getpid()} {ch.pid}\n")
while True:
    time.sleep(0.5)
PY
h10_gw_ready="$test_tmp/h10-gw-ready"
rm -f "$h10_gw_ready"
(
  cd "$h10_proj_dir"
  exec "$h10_gw_py" "$h10_gw_script" gateway "$h10_ext_bin_dir/chromium" "$h10_persist_prof" "$h10_gw_order" "$h10_gw_ready"
) &
h10_gw_pid=$!
for _ in $(seq 1 40); do [[ -s $h10_gw_ready ]] && break; sleep 0.1; done
[[ -s $h10_gw_ready ]] || { kill -KILL "$h10_gw_pid" 2>/dev/null || true; fail "9a gateway did not start Chromium"; }
read -r _ h10_gw_ch_pid <"$h10_gw_ready"
kill -0 "$h10_gw_ch_pid" 2>/dev/null || { kill -KILL "$h10_gw_pid" 2>/dev/null || true; fail "9a Chromium child died before check"; }
h10_run_holders check owned && h10_run_holders stop owned && h10_run_holders verify-empty owned || {
  kill -KILL "$h10_gw_pid" "$h10_gw_ch_pid" 2>/dev/null || true
  wait "$h10_gw_pid" 2>/dev/null || true
  fail "owned-scope hermes_holders must accept project-cwd gateway + persistent external Chromium"
}
wait "$h10_gw_pid" 2>/dev/null || true
[[ $(head -n1 "$h10_gw_order") == "gateway_term" ]] ||
  fail "Stage 1 must signal gateway before Chromium so gateway cleanup runs first" "$(cat "$h10_gw_order")"
if [[ -n $h10_gw_script_bak ]]; then
  mv -f "$h10_gw_script_bak" "$h10_gw_script"
else
  rm -f "$h10_gw_script"
fi
rm -rf "$runtime/.venv-fake-gw"

# 9b. Orphaned Chromium (owner dead, verified private launch record in
#     chromium-records) plus a live helper (--type=renderer) and live reparented
#     chrome_crashpad_handler (--database under profile), AND an external-exe
#     persistent-profile recorded Chromium whose paths do not touch removal roots:
#     Stage 2 stops main browser parent-first, Stage 3 cleans helpers cleanly.
h10_orph_order="$test_tmp/h10-orph-order.log"
: >"$h10_orph_order"
h10_orph_ready="$test_tmp/h10-orph-ready"
rm -f "$h10_orph_ready"
h10_helper_py="$test_tmp/h10-helper-sleep.py"
cat >"$h10_helper_py" <<'PY'
import signal, sys, time
order_log, tag = sys.argv[1], sys.argv[2]
def on_term(*_):
    open(order_log, "a").write(tag + "\n")
    sys.exit(0)
signal.signal(signal.SIGTERM, on_term)
time.sleep(60)
PY
python3 - "$h10_chrome_dir/chrome" "$h10_chrome_dir/chrome_crashpad_handler" "$h10_chrome_prof" "$h10_rec_dir" "$hermes_home" "$runtime" "$h10_orph_order" "$h10_orph_ready" "$h10_helper_py" "$h10_ext_bin_dir/chromium" "$h10_persist_prof" "$h10_shared_lock" "$h10_proj_dir" <<'PY'
import json, os, pathlib, subprocess, sys
chrome_bin, cp_bin, prof_dir, rec_dir, hh, rt, order_log, ready_file, helper_py, ext_bin, persist_dir, slock, proj_dir = sys.argv[1:14]
log_path = os.path.join(prof_dir, "hermes-chromium.log")
os.makedirs(os.path.join(prof_dir, "Crash Reports"), exist_ok=True)
main_code = (
    "import os, signal, subprocess, sys, time\n"
    "cp_bin, helper_py, prof_dir, order_log, ready_file = sys.argv[1:6]\n"
    "cp = subprocess.Popen([cp_bin, helper_py, order_log, 'crashpad_term', f'--database={prof_dir}/Crash Reports'], start_new_session=True)\n"
    "hlp = subprocess.Popen([sys.executable, helper_py, order_log, 'helper_term', '--type=renderer', f'--crashpad-handler-pid={cp.pid}'], stdin=subprocess.DEVNULL)\n"
    "open(ready_file, 'w').write(f'{os.getpid()} {cp.pid} {hlp.pid}\\n')\n"
    "def on_main_term(*_):\n"
    "    open(order_log, 'a').write('main_term\\n')\n"
    "    sys.exit(0)\n"
    "signal.signal(signal.SIGTERM, on_main_term)\n"
    "time.sleep(60)\n"
)
with open(log_path, "wb") as lf:
    m = subprocess.Popen(
        [chrome_bin, "-c", main_code, cp_bin, helper_py, prof_dir, order_log, ready_file, "--remote-debugging-port=0", f"--user-data-dir={prof_dir}"],
        cwd=rt, stdin=subprocess.DEVNULL, stdout=lf, stderr=lf, start_new_session=True,
    )
# Also spawn an external-exe persistent-profile recorded Chromium from ~/user-project
# (none of its paths touch removal roots) to prove Path 2 recovers it too.
ext_p = subprocess.Popen(
    [ext_bin, helper_py, order_log, "ext_main_term", "--remote-debugging-port=0", f"--user-data-dir={persist_dir}"],
    cwd=proj_dir, stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True,
)
ino = os.stat("/proc/self/ns/pid").st_ino
boot = pathlib.Path("/proc/sys/kernel/random/boot_id").read_text().strip()
def st_of(p):
    raw = pathlib.Path(f"/proc/{p}/stat").read_text()
    return int(raw[raw.rfind(")") + 2:].split()[19])
pathlib.Path(rec_dir, f"0123456789abcdef-{m.pid}.json").write_text(json.dumps({
    "owner_pid": 99999999, "owner_start_time": 1, "pid": m.pid, "start_time": st_of(m.pid),
    "user_data_dir": prof_dir, "home_key": hh, "ephemeral": True,
    "ns": f"{ino}:{boot}", "devtools": "/devtools/browser/test",
}))
pathlib.Path(slock, f"1111222233334444-{ext_p.pid}.json").write_text(json.dumps({
    "owner_pid": 99999999, "owner_start_time": 1, "pid": ext_p.pid, "start_time": st_of(ext_p.pid),
    "user_data_dir": persist_dir, "home_key": hh, "ephemeral": False,
    "ns": f"{ino}:{boot}", "devtools": "/devtools/browser/ext",
}))
pathlib.Path(ready_file + ".ext").write_text(f"{ext_p.pid}\n")
PY
for _ in $(seq 1 40); do [[ -s $h10_orph_ready && -s $h10_orph_ready.ext ]] && break; sleep 0.1; done
[[ -s $h10_orph_ready && -s $h10_orph_ready.ext ]] || fail "9b orphaned Chromium tree did not start"
read -r h10_om h10_ocp h10_ohlp <"$h10_orph_ready"
read -r h10_oext <"$h10_orph_ready.ext"
sleep 0.2
kill -0 "$h10_om" "$h10_ocp" "$h10_ohlp" "$h10_oext" 2>/dev/null || {
  kill -KILL "$h10_om" "$h10_ocp" "$h10_ohlp" "$h10_oext" 2>/dev/null || true
  fail "9b fixture processes must all be alive before hermes_holders runs"
}
h10_run_holders check owned && h10_run_holders stop owned && h10_run_holders verify-empty owned || {
  kill -KILL "$h10_om" "$h10_ocp" "$h10_ohlp" "$h10_oext" 2>/dev/null || true
  fail "owned-scope hermes_holders must accept and stop orphaned recorded Chromium, helpers, and external-exe recorded browser"
}
! kill -0 "$h10_oext" 2>/dev/null || { kill -KILL "$h10_oext" 2>/dev/null || true; fail "external-exe recorded Chromium must be stopped"; }
grep -qxF "main_term" "$h10_orph_order" && grep -qxF "crashpad_term" "$h10_orph_order" && grep -qxF "helper_term" "$h10_orph_order" && grep -qxF "ext_main_term" "$h10_orph_order" ||
  fail "9b must cleanly signal main browser, external browser, crashpad, and helper" "$(cat "$h10_orph_order")"
python3 - "$h10_orph_order" <<'PY' || fail "Stage 2 must signal Chromium main browser before helpers/crashpad" "$(cat "$h10_orph_order")"
import pathlib, sys
lines = pathlib.Path(sys.argv[1]).read_text().splitlines()
assert lines.index("main_term") < lines.index("crashpad_term"), lines
assert lines.index("main_term") < lines.index("helper_term"), lines
PY
rm -f "$h10_rec_dir"/*.json "$h10_shared_lock"/* "$h10_helper_py" "$h10_orph_ready" "$h10_orph_ready.ext"

# 9b-joined. Real Linux Chrome space-joined single-element /proc/<pid>/cmdline
#            with profile paths containing spaces, ` -- `, or literal
#            ` --user-data-dir=` is still matched against its private launch
#            record and cleanly stopped.
cp "$(command -v cat)" "$h10_ext_bin_dir/chrome-joined"
chmod +x "$h10_ext_bin_dir/chrome-joined"
h10_joined_fifo="$test_tmp/h10-joined.fifo"
for h10_joined_sub in "Hermes -- Work/profile" "Hermes --user-data-dir=Work/profile"; do
  h10_joined_prof="$test_home/$h10_joined_sub"
  mkdir -p "$h10_joined_prof"
  rm -f "$h10_joined_fifo" "$h10_shared_lock"/*
  mkfifo "$h10_joined_fifo"
  exec {h10_jfd}<>"$h10_joined_fifo"
  (
    cd "$h10_proj_dir"
    exec -a "$h10_ext_bin_dir/chrome-joined --remote-debugging-port=0 --user-data-dir=$h10_joined_prof --no-first-run --headless=new about:blank" \
      "$h10_ext_bin_dir/chrome-joined" <&"$h10_jfd" >/dev/null 2>&1
  ) &
  h10_jpid=$!
  sleep 0.2
  python3 - "$h10_jpid" "$h10_joined_prof" "$h10_shared_lock" "$hermes_home" <<'PY'
import json, os, pathlib, sys
jpid, prof, slock, hh = int(sys.argv[1]), sys.argv[2], sys.argv[3], sys.argv[4]
raw = pathlib.Path(f"/proc/{jpid}/cmdline").read_bytes()
parts = [a for a in raw.split(b"\x00") if a]
assert len(parts) == 1, f"expected single-element space-joined cmdline, got {parts}"
ino = os.stat("/proc/self/ns/pid").st_ino
boot = pathlib.Path("/proc/sys/kernel/random/boot_id").read_text().strip()
st_raw = pathlib.Path(f"/proc/{jpid}/stat").read_text()
st_val = int(st_raw[st_raw.rfind(")") + 2:].split()[19])
pathlib.Path(slock, f"2222333344445555-{jpid}.json").write_text(json.dumps({
    "owner_pid": 99999999, "owner_start_time": 1, "pid": jpid, "start_time": st_val,
    "user_data_dir": prof, "home_key": hh, "ephemeral": False, "ns": f"{ino}:{boot}",
}))
PY
  h10_run_holders check owned && h10_run_holders stop owned && h10_run_holders verify-empty owned || {
    kill -KILL "$h10_jpid" 2>/dev/null || true
    exec {h10_jfd}>&-
    fail "space-joined single-element Chromium cmdline ($h10_joined_sub) must be stopped"
  }
  ! kill -0 "$h10_jpid" 2>/dev/null || { kill -KILL "$h10_jpid" 2>/dev/null || true; exec {h10_jfd}>&-; fail "joined-cmdline Chromium ($h10_joined_sub) must be stopped"; }
  wait "$h10_jpid" 2>/dev/null || true
  exec {h10_jfd}>&-
done
rm -f "$h10_joined_fifo" "$h10_shared_lock"/*

# 9b-joined-neg. Overridden --user-data-dir (last switch wins, including a bare
#                trailing `--user-data-dir`) and space-joined prefix/suffix
#                collisions (`/other`, ` backup`) must NOT match a record naming
#                the earlier or prefix profile.
h10_neg_prof="$test_home/neg-prof"
h10_neg_other="$test_home/neg-prof/other"
h10_neg_backup="$test_home/neg-prof backup"
h10_neg_actual="$test_home/neg-actual"
mkdir -p "$h10_neg_prof" "$h10_neg_other" "$h10_neg_backup" "$h10_neg_actual"
h10_neg_fifo="$test_tmp/h10-neg.fifo"
for h10_neg_case in nul-override nul-bare-override joined-override joined-bare-override joined-helper-bare-override joined-subdir joined-space-suffix; do
  rm -f "$h10_neg_fifo" "$h10_shared_lock"/*
  mkfifo "$h10_neg_fifo"
  exec {h10_nfd}<>"$h10_neg_fifo"
  case "$h10_neg_case" in
    nul-override)
      (
        cd "$h10_proj_dir"
        exec "$h10_ext_bin_dir/chromium" -c 'import time; time.sleep(60)' \
          "--user-data-dir=$h10_neg_prof" "--user-data-dir=$h10_neg_actual" \
          </dev/null >/dev/null 2>&1
      ) &
      ;;
    nul-bare-override)
      (
        cd "$h10_proj_dir"
        exec "$h10_ext_bin_dir/chromium" -c 'import time; time.sleep(60)' \
          "--user-data-dir=$h10_neg_prof" "--user-data-dir" \
          </dev/null >/dev/null 2>&1
      ) &
      ;;
    joined-override)
      (
        cd "$h10_proj_dir"
        exec -a "$h10_ext_bin_dir/chrome-joined --user-data-dir=$h10_neg_prof --user-data-dir=$h10_neg_actual --headless=new" \
          "$h10_ext_bin_dir/chrome-joined" <&"$h10_nfd" >/dev/null 2>&1
      ) &
      ;;
    joined-bare-override)
      (
        cd "$h10_proj_dir"
        exec -a "$h10_ext_bin_dir/chrome-joined --user-data-dir=$h10_neg_prof --user-data-dir" \
          "$h10_ext_bin_dir/chrome-joined" <&"$h10_nfd" >/dev/null 2>&1
      ) &
      ;;
    joined-helper-bare-override)
      (
        cd "$h10_proj_dir"
        exec -a "$h10_ext_bin_dir/chrome-joined --type=renderer --user-data-dir=$h10_neg_prof --user-data-dir" \
          "$h10_ext_bin_dir/chrome-joined" <&"$h10_nfd" >/dev/null 2>&1
      ) &
      ;;
    joined-subdir)
      (
        cd "$h10_proj_dir"
        exec -a "$h10_ext_bin_dir/chrome-joined --user-data-dir=$h10_neg_other --headless=new" \
          "$h10_ext_bin_dir/chrome-joined" <&"$h10_nfd" >/dev/null 2>&1
      ) &
      ;;
    joined-space-suffix)
      (
        cd "$h10_proj_dir"
        exec -a "$h10_ext_bin_dir/chrome-joined --user-data-dir=$h10_neg_backup --headless=new" \
          "$h10_ext_bin_dir/chrome-joined" <&"$h10_nfd" >/dev/null 2>&1
      ) &
      ;;
  esac
  h10_npid=$!
  sleep 0.2
  python3 - "$h10_npid" "$h10_neg_prof" "$h10_shared_lock" "$hermes_home" <<'PY'
import json, os, pathlib, sys
npid, prof, slock, hh = int(sys.argv[1]), sys.argv[2], sys.argv[3], sys.argv[4]
ino = os.stat("/proc/self/ns/pid").st_ino
boot = pathlib.Path("/proc/sys/kernel/random/boot_id").read_text().strip()
st_raw = pathlib.Path(f"/proc/{npid}/stat").read_text()
st_val = int(st_raw[st_raw.rfind(")") + 2:].split()[19])
pathlib.Path(slock, f"3333444455556666-{npid}.json").write_text(json.dumps({
    "owner_pid": 99999999, "owner_start_time": 1, "pid": npid, "start_time": st_val,
    "user_data_dir": prof, "home_key": hh, "ephemeral": False, "ns": f"{ino}:{boot}",
}))
PY
  h10_run_holders stop owned || {
    kill -KILL "$h10_npid" 2>/dev/null || true
    exec {h10_nfd}>&-
    fail "9b-joined-neg ($h10_neg_case) stop owned should ignore non-matching profile browser cleanly"
  }
  kill -0 "$h10_npid" 2>/dev/null || {
    exec {h10_nfd}>&-
    fail "9b-joined-neg ($h10_neg_case) must NOT signal Chromium whose effective --user-data-dir differs from recorded profile"
  }
  kill -KILL "$h10_npid" 2>/dev/null || true
  wait "$h10_npid" 2>/dev/null || true
  exec {h10_nfd}>&-
done
rm -f "$h10_neg_fifo" "$h10_shared_lock"/*

# 9c. Shared-profile Chromium with a live foreign lease holder MUST be refused
#     (never signaled) in full scope, AND a late lease written during Stage 1
#     gateway shutdown MUST prevent Stage 2 and the fallback loop from signaling
#     the newly leased browser.
h10_lease_ready="$test_tmp/h10-lease-ready"
rm -f "$h10_lease_ready"
python3 - "$h10_chrome_dir/chrome" "$h10_persist_prof" "$h10_shared_lock" "$hermes_home" "$h10_lease_ready" <<'PY'
import json, os, pathlib, subprocess, sys
chrome_bin, prof_dir, slock, hh, ready_file = sys.argv[1:6]
holder = subprocess.Popen([sys.executable, "-c", "import time; time.sleep(60)"], start_new_session=True)
ch = subprocess.Popen(
    [chrome_bin, "-c", "import time; time.sleep(60)", "--remote-debugging-port=0", f"--user-data-dir={prof_dir}"],
    stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True,
)
ino = os.stat("/proc/self/ns/pid").st_ino
boot = pathlib.Path("/proc/sys/kernel/random/boot_id").read_text().strip()
def st_of(p):
    raw = pathlib.Path(f"/proc/{p}/stat").read_text()
    return int(raw[raw.rfind(")") + 2:].split()[19])
st_ch, st_h = st_of(ch.pid), st_of(holder.pid)
stem = f"fedcba9876543210-{ch.pid}"
pathlib.Path(slock, f"{stem}.json").write_text(json.dumps({
    "owner_pid": 99999999, "owner_start_time": 1, "pid": ch.pid, "start_time": st_ch,
    "user_data_dir": prof_dir, "home_key": hh, "ephemeral": False, "ns": f"{ino}:{boot}",
}))
pathlib.Path(slock, f"{stem}@{holder.pid}.lease").write_text(json.dumps({
    "holder_pid": holder.pid, "holder_start_time": st_h, "pid": ch.pid, "start_time": st_ch,
    "user_data_dir": prof_dir, "ns": f"{ino}:{boot}",
}))
pathlib.Path(ready_file).write_text(f"{ch.pid} {holder.pid}\n")
PY
read -r h10_lch h10_lh <"$h10_lease_ready"
! h10_run_holders check full 2>/dev/null || {
  kill -KILL "$h10_lch" "$h10_lh" 2>/dev/null || true
  fail "shared-profile Chromium with a live external lease must be refused rather than signaled"
}
kill -0 "$h10_lch" 2>/dev/null || { kill -KILL "$h10_lh" 2>/dev/null || true; fail "refused leased Chromium must stay alive"; }
kill -KILL "$h10_lch" "$h10_lh" 2>/dev/null || true
rm -f "$h10_shared_lock"/*

# 9c-runtime-lock. Even if browser.executable_path lives inside $runtime, a
#                  shared Chromium record whose .holders.lock is contended must
#                  be refused (never fall back to exe_in_runtime ownership).
h10_rt_chrome="$runtime/.venv-fake-chrome/chromium"
mkdir -p "$(dirname "$h10_rt_chrome")"
cp "$(command -v python3)" "$h10_rt_chrome"
chmod +x "$h10_rt_chrome"
h10_rtlock_ready="$test_tmp/h10-rtlock-ready"
rm -f "$h10_rtlock_ready"
python3 - "$h10_rt_chrome" "$(command -v python3)" "$h10_persist_prof" "$h10_shared_lock" "$hermes_home" "$h10_rtlock_ready" <<'PY'
import json, os, pathlib, subprocess, sys, time
rt_chrome, sys_py, prof_dir, slock, hh, ready_file = sys.argv[1:7]
lready = ready_file + ".locked"
lh = subprocess.Popen(
    [
        sys_py, "-c",
        "import fcntl, os, pathlib, sys, time; "
        "fd = os.open(sys.argv[1], os.O_RDWR | os.O_CREAT, 0o600); "
        "fcntl.flock(fd, fcntl.LOCK_EX); "
        "pathlib.Path(sys.argv[2]).write_text('1'); "
        "time.sleep(60)",
        os.path.join(slock, ".holders.lock"),
        lready,
    ],
    start_new_session=True,
)
for _ in range(50):
    if pathlib.Path(lready).is_file():
        break
    time.sleep(0.05)
ch = subprocess.Popen(
    [rt_chrome, "-c", "import time; time.sleep(60)", "--remote-debugging-port=0", f"--user-data-dir={prof_dir}"],
    stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True,
)
ino = os.stat("/proc/self/ns/pid").st_ino
boot = pathlib.Path("/proc/sys/kernel/random/boot_id").read_text().strip()
raw = pathlib.Path(f"/proc/{ch.pid}/stat").read_text()
st_ch = int(raw[raw.rfind(")") + 2:].split()[19])
pathlib.Path(slock, f"7777888899990000-{ch.pid}.json").write_text(json.dumps({
    "owner_pid": 99999999, "owner_start_time": 1, "pid": ch.pid, "start_time": st_ch,
    "user_data_dir": prof_dir, "home_key": hh, "ephemeral": False, "ns": f"{ino}:{boot}",
}))
pathlib.Path(ready_file).write_text(f"{ch.pid} {lh.pid}\n")
PY
read -r h10_rtch h10_rtlh <"$h10_rtlock_ready"
! h10_run_holders check owned 2>/dev/null || {
  kill -KILL "$h10_rtch" "$h10_rtlh" 2>/dev/null || true
  fail "in-runtime Chromium with contended .holders.lock must be refused rather than classified as ours"
}
kill -0 "$h10_rtch" 2>/dev/null || { kill -KILL "$h10_rtlh" 2>/dev/null || true; fail "contended in-runtime Chromium must stay alive"; }
kill -KILL "$h10_rtch" "$h10_rtlh" 2>/dev/null || true
rm -rf "$(dirname "$h10_rt_chrome")" "$h10_shared_lock"/* "$h10_rtlock_ready" "$h10_rtlock_ready.locked"

# 9c-stale-rec-veto. An older stale unleased record naming the same profile as
#                    a currently leased external Chromium (whether under the
#                    same HERMES_HOME or a different HERMES_HOME) MUST NOT allow
#                    Stage 3 to classify or signal the leased browser's renderer.
h10_veto_ready="$test_tmp/h10-veto-ready"
for h10_veto_home in "$hermes_home" "$test_home/other-hermes-home"; do
  rm -f "$h10_veto_ready" "$h10_shared_lock"/*
  python3 - "$h10_ext_bin_dir/chromium" "$(command -v python3)" "$h10_persist_prof" "$h10_shared_lock" "$hermes_home" "$h10_veto_home" "$h10_veto_ready" <<'PY'
import json, os, pathlib, subprocess, sys
ext_bin, sys_py, prof_dir, slock, stale_hh, live_hh, ready_file = sys.argv[1:8]
holder = subprocess.Popen([sys_py, "-c", "import time; time.sleep(60)"], start_new_session=True)
ch = subprocess.Popen(
    [ext_bin, "-c", "import time; time.sleep(60)", "--remote-debugging-port=0", f"--user-data-dir={prof_dir}"],
    stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True,
)
rnd = subprocess.Popen(
    [ext_bin, "-c", "import time; time.sleep(60)", "--type=renderer", f"--user-data-dir={prof_dir}"],
    stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True,
)
ino = os.stat("/proc/self/ns/pid").st_ino
boot = pathlib.Path("/proc/sys/kernel/random/boot_id").read_text().strip()
def st_of(p):
    raw = pathlib.Path(f"/proc/{p}/stat").read_text()
    return int(raw[raw.rfind(")") + 2:].split()[19])
st_ch, st_h = st_of(ch.pid), st_of(holder.pid)
# Older stale unleased record from this HERMES_HOME for the same profile dir.
pathlib.Path(slock, "0000111122223333-99999998.json").write_text(json.dumps({
    "owner_pid": 99999997, "owner_start_time": 1, "pid": 99999998, "start_time": 1,
    "user_data_dir": prof_dir, "home_key": stale_hh, "ephemeral": False, "ns": f"{ino}:{boot}",
}))
# Current live leased record (same or different HERMES_HOME) for the same profile dir.
stem = f"4444555566667777-{ch.pid}"
pathlib.Path(slock, f"{stem}.json").write_text(json.dumps({
    "owner_pid": 99999999, "owner_start_time": 1, "pid": ch.pid, "start_time": st_ch,
    "user_data_dir": prof_dir, "home_key": live_hh, "ephemeral": False, "ns": f"{ino}:{boot}",
}))
pathlib.Path(slock, f"{stem}@{holder.pid}.lease").write_text(json.dumps({
    "holder_pid": holder.pid, "holder_start_time": st_h, "pid": ch.pid, "start_time": st_ch,
    "user_data_dir": prof_dir, "ns": f"{ino}:{boot}",
}))
pathlib.Path(ready_file).write_text(f"{ch.pid} {rnd.pid} {holder.pid}\n")
PY
  read -r h10_vch h10_vrnd h10_vh <"$h10_veto_ready"
  h10_run_holders stop owned || {
    kill -KILL "$h10_vch" "$h10_vrnd" "$h10_vh" 2>/dev/null || true
    fail "9c-stale-rec-veto ($h10_veto_home) stop owned should leave leased external browser and its renderer untouched"
  }
  kill -0 "$h10_vch" 2>/dev/null && kill -0 "$h10_vrnd" 2>/dev/null || {
    kill -KILL "$h10_vch" "$h10_vrnd" "$h10_vh" 2>/dev/null || true
    fail "9c-stale-rec-veto ($h10_veto_home) must NOT signal a leased browser or its renderer even when an older unleased record names the same profile"
  }
  kill -KILL "$h10_vch" "$h10_vrnd" "$h10_vh" 2>/dev/null || true
done
rm -f "$h10_shared_lock"/* "$h10_veto_ready"

# 9c-late. Late shared-profile lease acquired during Stage 1 gateway shutdown,
#          a contended mid-Stage-2 shared browser (ch2), an uncontended
#          mid-Stage-2 shared browser (ch3) that proves _guard_tracked_browsers
#          locks newly discovered browsers under .holders.lock, and a
#          fallback-loop owned target spawned during Stage 3.
h10_late_ready="$test_tmp/h10-late-ready"
h10_late_term="$test_tmp/h10-late-term"
h10_late_ch2="$test_tmp/h10-late-ch2"
h10_late_ch3="$test_tmp/h10-late-ch3"
h10_late_fb="$test_tmp/h10-late-fb"
h10_shared_lock2="$test_home/.local/state/hermes/gateway-locks/browser-shared-profiles/11112222333344445555666677778888"
h10_shared_lock3="$test_home/.local/state/hermes/gateway-locks/browser-shared-profiles/99998888777766665555444433332222"
h10_persist_prof2="$test_home/persistent-profile-2"
h10_persist_prof3="$test_home/persistent-profile-3"
h10_ephem_prof="$hermes_home/cache/browser/chromium/late-ephem"
mkdir -p "$h10_shared_lock2" "$h10_shared_lock3" "$h10_persist_prof2" "$h10_persist_prof3" "$h10_ephem_prof"
chmod 700 "$h10_shared_lock2" "$h10_shared_lock3"
rm -f "$h10_late_ready" "$h10_late_term" "$h10_late_ch2" "$h10_late_ch3" "$h10_late_ch3.locked" "$h10_late_fb" "$h10_shared_lock3/.holders.lock"
h10_sys_py=$(command -v python3)
h10_late_py="$runtime/.venv-fake-gw/bin/python3"
mkdir -p "$(dirname "$h10_late_py")"
cp "$h10_sys_py" "$h10_late_py"
chmod +x "$h10_late_py"
h10_late_script="$runtime/hermes_cli/main.py"
h10_late_bak=""
if [[ -f $h10_late_script ]]; then
  h10_late_bak="$test_tmp/h10-late-main.bak"
  cp "$h10_late_script" "$h10_late_bak"
fi
mkdir -p "$(dirname "$h10_late_script")"
cat >"$h10_late_script" <<'PY'
import fcntl, json, os, pathlib, signal, subprocess, sys, time
if sys.argv[1] == "fb-sleep":
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
    time.sleep(30)
    sys.exit(0)
ext_bin, cp_bin, sys_py, prof1, prof2, prof3, eprof, slock1, slock2, slock3, rec_dir, hh, ready_file, term_file, ch2_file, ch3_file, fb_file = sys.argv[2:19]
ino = os.stat("/proc/self/ns/pid").st_ino
boot = pathlib.Path("/proc/sys/kernel/random/boot_id").read_text().strip()
def st_of(p):
    raw = pathlib.Path(f"/proc/{p}/stat").read_text()
    return int(raw[raw.rfind(")") + 2:].split()[19])
# External lease holder and .holders.lock holder MUST run system Python outside
# the Hermes runtime so preflight never classifies them as runtime holders.
holder = subprocess.Popen([sys_py, "-c", "import time; time.sleep(60)"], start_new_session=True)
lock_ready = ch2_file + ".lockready"
lock_holder = subprocess.Popen(
    [
        sys_py, "-c",
        "import fcntl, os, pathlib, sys, time; "
        "fd = os.open(sys.argv[1], os.O_RDWR | os.O_CREAT, 0o600); "
        "fcntl.flock(fd, fcntl.LOCK_EX); "
        "pathlib.Path(sys.argv[2]).write_text('locked'); "
        "time.sleep(60)",
        os.path.join(slock2, ".holders.lock"),
        lock_ready,
    ],
    start_new_session=True,
)
for _ in range(50):
    if pathlib.Path(lock_ready).is_file():
        break
    time.sleep(0.05)
ch1 = subprocess.Popen(
    [ext_bin, "-c", "import time; time.sleep(60)", "--remote-debugging-port=0", f"--user-data-dir={prof1}"],
    stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True,
)
# Ephemeral browser: on Stage 2 SIGTERM, spawns both ch2 (contended lock in
# slock2) and ch3 (uncontended in slock3 with no pre-existing .holders.lock),
# sleeps briefly so Stage 2's rescan tracks ch3 and locks slock3/.holders.lock,
# then exits cleanly.
ephem_code = (
    "import json, os, pathlib, signal, subprocess, sys, time\n"
    "ext_bin, prof2, prof3, slock2, slock3, hh, ch2_file, ch3_file, ino, boot = sys.argv[1:11]\n"
    "def on_term(*_):\n"
    "    c2 = subprocess.Popen([ext_bin, '-c', 'import time; time.sleep(60)', '--remote-debugging-port=0', f'--user-data-dir={prof2}'], "
    "        stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True)\n"
    "    raw2 = pathlib.Path(f'/proc/{c2.pid}/stat').read_text()\n"
    "    st2 = int(raw2[raw2.rfind(')') + 2:].split()[19])\n"
    "    pathlib.Path(slock2, f'cccc3333dddd4444-{c2.pid}.json').write_text(json.dumps({"
    "        'owner_pid': 99999999, 'owner_start_time': 1, 'pid': c2.pid, 'start_time': st2, "
    "        'user_data_dir': prof2, 'home_key': hh, 'ephemeral': False, 'ns': f'{ino}:{boot}'"
    "    }))\n"
    "    pathlib.Path(ch2_file).write_text(f'{c2.pid}\\n')\n"
    "    c3_code = ("
    "        'import fcntl, os, pathlib, signal, sys, time\\n'"
    "        'lp, proof = sys.argv[1], sys.argv[2]\\n'"
    "        'def on_t(*_):\\n'"
    "        '    fd = os.open(lp, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)\\n'"
    "        '    try:\\n'"
    "        '        fcntl.flock(fd, fcntl.LOCK_SH | fcntl.LOCK_NB)\\n'"
    "        '        pathlib.Path(proof).write_text(\"unlocked_or_shared_at_term\\\\n\")\\n'"
    "        '    except BlockingIOError:\\n'"
    "        '        pathlib.Path(proof).write_text(\"locked_at_term\\\\n\")\\n'"
    "        '    finally:\\n'"
    "        '        os.close(fd)\\n'"
    "        '    sys.exit(0)\\n'"
    "        'signal.signal(signal.SIGTERM, on_t)\\n'"
    "        'time.sleep(60)\\n'"
    "    )\n"
    "    c3 = subprocess.Popen([ext_bin, '-c', c3_code, os.path.join(slock3, '.holders.lock'), ch3_file + '.locked', '--remote-debugging-port=0', f'--user-data-dir={prof3}'], "
    "        stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True)\n"
    "    raw3 = pathlib.Path(f'/proc/{c3.pid}/stat').read_text()\n"
    "    st3 = int(raw3[raw3.rfind(')') + 2:].split()[19])\n"
    "    pathlib.Path(slock3, f'dddd4444eeee5555-{c3.pid}.json').write_text(json.dumps({"
    "        'owner_pid': 99999999, 'owner_start_time': 1, 'pid': c3.pid, 'start_time': st3, "
    "        'user_data_dir': prof3, 'home_key': hh, 'ephemeral': False, 'ns': f'{ino}:{boot}'"
    "    }))\n"
    "    pathlib.Path(ch3_file).write_text(f'{c3.pid}\\n')\n"
    "    time.sleep(0.6)\n"
    "    sys.exit(0)\n"
    "signal.signal(signal.SIGTERM, on_term)\n"
    "time.sleep(60)\n"
)
ch_eph = subprocess.Popen(
    [ext_bin, "-c", ephem_code, ext_bin, prof2, prof3, slock2, slock3, hh, ch2_file, ch3_file, str(ino), boot, "--remote-debugging-port=0", f"--user-data-dir={eprof}"],
    stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True,
)
# Crashpad supervisor for ch_eph: waits for ch_eph to exit, then during Stage 3
# spawns a fresh owned fallback target so the fallback loop (mine) is actively
# exercised while ch1 and ch2 remain alive.
cp_code = (
    "import os, pathlib, subprocess, sys, time\n"
    "eph_pid, late_py, late_script, fb_file = int(sys.argv[1]), sys.argv[2], sys.argv[3], sys.argv[4]\n"
    "for _ in range(150):\n"
    "    try:\n"
    "        os.kill(eph_pid, 0)\n"
    "    except OSError:\n"
    "        break\n"
    "    time.sleep(0.05)\n"
    "time.sleep(0.2)\n"
    "fb = subprocess.Popen([late_py, late_script, 'fb-sleep'], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True)\n"
    "pathlib.Path(fb_file).write_text(f'{fb.pid}\\n')\n"
    "sys.exit(0)\n"
)
cp_eph = subprocess.Popen(
    [cp_bin, "-c", cp_code, str(ch_eph.pid), sys.executable, __file__, fb_file, f"--database={eprof}/Crash Reports"],
    stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True,
)
st_me, st_ch1, st_h, st_eph = st_of(os.getpid()), st_of(ch1.pid), st_of(holder.pid), st_of(ch_eph.pid)
stem = f"aaaa1111bbbb2222-{ch1.pid}"
pathlib.Path(slock1, f"{stem}.json").write_text(json.dumps({
    "owner_pid": os.getpid(), "owner_start_time": st_me, "pid": ch1.pid, "start_time": st_ch1,
    "user_data_dir": prof1, "home_key": hh, "ephemeral": False, "ns": f"{ino}:{boot}",
}))
pathlib.Path(rec_dir, f"eeee5555ffff6666-{ch_eph.pid}.json").write_text(json.dumps({
    "owner_pid": os.getpid(), "owner_start_time": st_me, "pid": ch_eph.pid, "start_time": st_eph,
    "user_data_dir": eprof, "home_key": hh, "ephemeral": True, "ns": f"{ino}:{boot}",
}))
def on_term(*_):
    pathlib.Path(slock1, f"{stem}@{holder.pid}.lease").write_text(json.dumps({
        "holder_pid": holder.pid, "holder_start_time": st_h, "pid": ch1.pid, "start_time": st_ch1,
        "user_data_dir": prof1, "ns": f"{ino}:{boot}",
    }))
    pathlib.Path(term_file).write_text("signaled\n")
    sys.exit(0)
signal.signal(signal.SIGTERM, on_term)
pathlib.Path(ready_file).write_text(f"{os.getpid()} {ch1.pid} {holder.pid} {ch_eph.pid} {cp_eph.pid} {lock_holder.pid}\n")
while True:
    time.sleep(0.5)
PY
(
  cd "$h10_proj_dir"
  exec "$h10_late_py" "$h10_late_script" gateway \
    "$h10_ext_bin_dir/chromium" "$h10_chrome_dir/chrome_crashpad_handler" "$h10_sys_py" \
    "$h10_persist_prof" "$h10_persist_prof2" "$h10_persist_prof3" "$h10_ephem_prof" \
    "$h10_shared_lock" "$h10_shared_lock2" "$h10_shared_lock3" "$h10_rec_dir" "$hermes_home" \
    "$h10_late_ready" "$h10_late_term" "$h10_late_ch2" "$h10_late_ch3" "$h10_late_fb"
) &
h10_lgw=$!
for _ in $(seq 1 50); do [[ -s $h10_late_ready ]] && break; sleep 0.1; done
[[ -s $h10_late_ready ]] || { kill -KILL "$h10_lgw" 2>/dev/null || true; fail "9c-late gateway did not start"; }
read -r _ h10_lch1 h10_lh1 h10_leph h10_lcp h10_llh <"$h10_late_ready"
h10_run_holders stop owned || {
  h10_lch2=$(cat "$h10_late_ch2" 2>/dev/null || true)
  h10_lch3=$(cat "$h10_late_ch3" 2>/dev/null || true)
  h10_lfb=$(cat "$h10_late_fb" 2>/dev/null || true)
  kill -KILL "$h10_lgw" "$h10_lch1" "$h10_lh1" "$h10_leph" "$h10_lcp" "$h10_llh" ${h10_lch2:+"$h10_lch2"} ${h10_lch3:+"$h10_lch3"} ${h10_lfb:+"$h10_lfb"} 2>/dev/null || true
  fail "9c-late stop must succeed cleanly after handing guarded shared browsers over while stopping owned targets"
}
wait "$h10_lgw" 2>/dev/null || true
h10_lch2=$(cat "$h10_late_ch2" 2>/dev/null || true)
h10_lch3=$(cat "$h10_late_ch3" 2>/dev/null || true)
h10_lfb=$(cat "$h10_late_fb" 2>/dev/null || true)
[[ -s $h10_late_term ]] || {
  kill -KILL "$h10_lch1" "$h10_lh1" "$h10_leph" "$h10_lcp" "$h10_llh" ${h10_lch2:+"$h10_lch2"} ${h10_lch3:+"$h10_lch3"} ${h10_lfb:+"$h10_lfb"} 2>/dev/null || true
  fail "9c-late gateway never received SIGTERM (preflight must not fail before Stage 1 handoff)"
}
[[ -n $h10_lch2 && -n $h10_lch3 ]] || {
  kill -KILL "$h10_lch1" "$h10_lh1" "$h10_leph" "$h10_lcp" "$h10_llh" ${h10_lch2:+"$h10_lch2"} ${h10_lch3:+"$h10_lch3"} ${h10_lfb:+"$h10_lfb"} 2>/dev/null || true
  fail "9c-late mid-Stage-2 shared browsers ch2 and ch3 were not both spawned"
}
[[ -n $h10_lfb ]] || {
  kill -KILL "$h10_lch1" "$h10_lh1" "$h10_leph" "$h10_lcp" "$h10_llh" "$h10_lch2" "$h10_lch3" 2>/dev/null || true
  fail "9c-late fallback target was never spawned during Stage 3"
}
[[ -f "$h10_shared_lock3/.holders.lock" && $(cat "$h10_late_ch3.locked" 2>/dev/null || true) == "locked_at_term" ]] || {
  kill -KILL "$h10_lch1" "$h10_lh1" "$h10_leph" "$h10_lcp" "$h10_llh" "$h10_lch2" "$h10_lch3" "$h10_lfb" 2>/dev/null || true
  fail "9c-late Stage 2 rescan must hold LOCK_EX on .holders.lock via _guard_tracked_browsers at the moment newly discovered ch3 receives SIGTERM" "$(cat "$h10_late_ch3.locked" 2>/dev/null || echo missing)"
}
! kill -0 "$h10_leph" 2>/dev/null && ! kill -0 "$h10_lch3" 2>/dev/null && ! kill -0 "$h10_lfb" 2>/dev/null || {
  kill -KILL "$h10_lch1" "$h10_lh1" "$h10_leph" "$h10_lcp" "$h10_llh" "$h10_lch2" "$h10_lch3" "$h10_lfb" 2>/dev/null || true
  fail "9c-late ephemeral browser, uncontended mid-Stage-2 browser ch3, and fallback target must all be stopped"
}
kill -0 "$h10_lch1" 2>/dev/null || {
  kill -KILL "$h10_lh1" "$h10_llh" "$h10_lch2" 2>/dev/null || true
  fail "Stage 2 and fallback loop must NOT signal a shared-profile Chromium that acquired a late lease"
}
kill -0 "$h10_lch2" 2>/dev/null || {
  kill -KILL "$h10_lch1" "$h10_lh1" "$h10_llh" 2>/dev/null || true
  fail "Stage 2 rescan and fallback loop must NOT signal a newly discovered shared-profile Chromium with a contended .holders.lock"
}
kill -KILL "$h10_lch1" "$h10_lh1" "$h10_llh" "$h10_lch2" 2>/dev/null || true
if [[ -n $h10_late_bak ]]; then
  mv -f "$h10_late_bak" "$h10_late_script"
else
  rm -f "$h10_late_script"
fi
rm -rf "$runtime/.venv-fake-gw" "$h10_shared_lock"/* "$h10_shared_lock2"/* "$h10_shared_lock3"/* "$h10_shared_lock3/.holders.lock" "$h10_rec_dir"/*.json "$h10_late_ready" "$h10_late_term" "$h10_late_ch2" "$h10_late_ch2.lockready" "$h10_late_ch3" "$h10_late_ch3.locked" "$h10_late_fb"

# 9d. Unrelated Playwright run reusing $HERMES_HOME/tools/chromium-* and
#     --user-data-dir=$HERMES_HOME/cache/browser/chromium/... (no Hermes parent,
#     no launch record) MUST be refused as foreign in BOTH owned and full scopes.
(
  cd "$runtime"
  exec "$h10_chrome_dir/chrome" -c 'import time; time.sleep(60)' \
    --remote-debugging-port=0 "--user-data-dir=$h10_chrome_prof" \
    </dev/null >/dev/null 2>&1
) &
h10_pw_pid=$!
sleep 0.3
! h10_run_holders check owned 2>/dev/null || {
  kill -KILL "$h10_pw_pid" 2>/dev/null || true
  wait "$h10_pw_pid" 2>/dev/null || true
  fail "unrelated Playwright process using tools/chromium-* must be refused in owned scope"
}
! h10_run_holders check full 2>/dev/null || {
  kill -KILL "$h10_pw_pid" 2>/dev/null || true
  wait "$h10_pw_pid" 2>/dev/null || true
  fail "unrelated Playwright process using tools/chromium-* must be refused in full scope"
}
kill -KILL "$h10_pw_pid" 2>/dev/null || true
wait "$h10_pw_pid" 2>/dev/null || true

# 9e. Per-user com.nousresearch.hermes.desktop written by `hermes desktop`
#     (including inside a symlinked applications dir and with spaces in HOME) is
#     removed when its Exec targets our removed runtime, while custom wrappers
#     (even one named `python3`) or non-desktop subcommands are preserved.
h10_real_apps_dir="$test_home/.config/my-launchers"
h10_apps_dir="$test_home/.local/share/applications"
mkdir -p "$h10_real_apps_dir" "$(dirname "$h10_apps_dir")"
rm -rf "$h10_apps_dir"
ln -s "$h10_real_apps_dir" "$h10_apps_dir"
h10_exec_quoted=$(python3 -c 'import shlex, sys; print(shlex.quote(sys.argv[1]))' "$test_home/.local/bin/hermes")
cat >"$h10_apps_dir/com.nousresearch.hermes.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Hermes
GenericName=Hermes Desktop
Comment=Launch Hermes Desktop
Exec=$h10_exec_quoted desktop --skip-build
Icon=hermes
Terminal=false
Categories=Utility;
StartupNotify=true
StartupWMClass=com.nousresearch.hermes
EOF
run_remove </dev/null || fail "hermes10 removal with per-user desktop entry failed" "$(cat "$test_tmp/output")"
[[ ! -e "$h10_apps_dir/com.nousresearch.hermes.desktop" ]] ||
  fail "removal must clean up upstream per-user com.nousresearch.hermes.desktop in symlinked applications dir"
# Custom wrappers (including one named python3) and non-desktop subcommands must be preserved.
mkdir -p "$test_home/custom-app"
printf '#!/bin/sh\nexit 0\n' >"$test_home/custom-app/my-hermes-wrapper"
printf '#!/bin/sh\nexit 0\n' >"$test_home/custom-app/python3"
chmod +x "$test_home/custom-app/my-hermes-wrapper" "$test_home/custom-app/python3"
for h10_custom_exec in \
  "$(python3 -c 'import shlex, sys; print(shlex.quote(sys.argv[1]) + " " + shlex.quote(sys.argv[2]) + " desktop")' "$test_home/custom-app/my-hermes-wrapper" "$test_home/.local/bin/hermes")" \
  "$(python3 -c 'import shlex, sys; print(shlex.quote(sys.argv[1]) + " " + shlex.quote(sys.argv[2]) + " desktop")' "$test_home/custom-app/python3" "$test_home/.local/bin/hermes")" \
  "/usr/local/bin/python3 $h10_exec_quoted desktop" \
  "/usr/bin/site/python3 $h10_exec_quoted desktop" \
  "/usr/bin/python3 $h10_exec_quoted unrelated"; do
  cat >"$h10_apps_dir/com.nousresearch.hermes.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Hermes
GenericName=Hermes Desktop
Comment=Launch Hermes Desktop
Exec=$h10_custom_exec
Icon=hermes
Terminal=false
Categories=Utility;
StartupNotify=true
StartupWMClass=com.nousresearch.hermes
EOF
  run_remove </dev/null || fail "hermes10 removal with custom desktop entry ($h10_custom_exec) failed" "$(cat "$test_tmp/output")"
  [[ -f "$h10_apps_dir/com.nousresearch.hermes.desktop" ]] ||
    fail "removal must preserve custom per-user desktop entry: $h10_custom_exec"
done
# Also verify _is_trusted_python against a mocked root-owned ELF fixture at
# nested /usr/bin/site/python3 and /usr/local/bin/python3 so the directory check
# is exercised even when those paths do not exist on the test host.
python3 - "$ROOT/bin/omarchy-remove-ai-hermes" <<'PY' || fail "_is_trusted_python must accept only direct /usr/bin or /bin system ELF Python and reject nested or /usr/local paths"
import ast, io, os, re, stat, sys
from types import SimpleNamespace
src = open(sys.argv[1], encoding="utf-8").read()
idx = src.index("cleanup_user_desktop_entries() {")
start = src.index("<<'PY'\n", idx) + len("<<'PY'\n")
end = src.index("\nPY\n", start)
tree = ast.parse(src[start:end])
fn_node = next(n for n in ast.walk(tree) if isinstance(n, ast.FunctionDef) and n.name == "_is_trusted_python")
realpaths = {}
fake_os = SimpleNamespace(
    path=SimpleNamespace(
        isabs=os.path.isabs,
        basename=os.path.basename,
        dirname=os.path.dirname,
        normpath=os.path.normpath,
        realpath=lambda p: realpaths[p],
    ),
    stat=lambda _p: SimpleNamespace(st_uid=0, st_mode=stat.S_IFREG | 0o755),
)
env = {
    "os": fake_os, "re": re, "stat": stat,
    "_targets_ours": lambda _p: False, "hh_s": "", "rhh_s": "",
    "open": lambda *_a, **_kw: io.BytesIO(b"\x7fELF"),
}
exec(compile(ast.Module(body=[fn_node], type_ignores=[]), sys.argv[1], "exec"), env)
fn = env["_is_trusted_python"]
for cand, resolved, want in (
    ("/usr/bin/python3", "/usr/bin/python3.14", True),
    ("/bin/python3", "/usr/bin/python3.14", True),
    ("/usr/local/bin/python3", "/usr/local/bin/python3", False),
    ("/usr/bin/site/python3", "/usr/bin/site/python3", False),
    ("/usr/bin/site/python3", "/usr/bin/python3.14", False),
    ("/usr/bin/python3", "/usr/bin/site/python3.14", False),
):
    realpaths[cand] = resolved
    assert fn(cand) is want, (cand, resolved, want)
PY

# 9f. Detached background daemon spawned by upstream install.sh (like legacy
#     cua-driver serve) must NEVER inherit .hermes-install.lock.
new_home hermes10-lock-fd-daemon
use_package "$current_release"
h10_daemon_pid_file="$test_tmp/h10-daemon.pid"
rm -f "$h10_daemon_pid_file"
python3 - "$test_tmp/share/install.sh" "$h10_daemon_pid_file" <<'PY'
import pathlib, sys
p = pathlib.Path(sys.argv[1])
pid_file = sys.argv[2]
txt = p.read_text(encoding='utf-8')
marker = 'elif [[ $stage == "python-deps" ]]; then\n'
hook = f'elif [[ $stage == "python-deps" ]]; then\n  python3 -c "import subprocess, sys; c = subprocess.Popen([sys.executable, \'-c\', \'import time; time.sleep(30)\'], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True, close_fds=False); open({pid_file!r}, \'w\').write(str(c.pid))"\n'
assert marker in txt
p.write_text(txt.replace(marker, hook, 1), encoding='utf-8')
PY
run_cli --now || { [[ -f $h10_daemon_pid_file ]] && kill -KILL "$(cat "$h10_daemon_pid_file")" 2>/dev/null || true; fail "9f setup with detached installer daemon failed" "$(cat "$test_tmp/output")"; }
[[ -s $h10_daemon_pid_file ]] || fail "9f mock installer daemon did not start"
h10_dpid=$(cat "$h10_daemon_pid_file")
kill -0 "$h10_dpid" 2>/dev/null || fail "9f mock installer daemon exited early"
run_cli --check || {
  kill -KILL "$h10_dpid" 2>/dev/null || true
  fail "--check must succeed immediately even while a detached daemon spawned by install.sh stays alive (no .hermes-install.lock FD leak)" "$(cat "$test_tmp/output")"
}
kill -KILL "$h10_dpid" 2>/dev/null || true

pass "Hermes 1.0 live-validation and Codex review regressions (pnpm store back-link, lefthook hooks + retry guard, verified node_modules manifest, relocatable uv venv via verified HERMES_HOME/tools, shared HERMES_DESKTOP_USER_DATA_DIR & suffix traversal guard, named-profile shutdown fingerprint, detached gateway stdio MCP child, rename_noreplace, v1.0.1 local Chromium, lock-FD isolation, per-user desktop cleanup)"

# Both the floating/border rule and the titlebar opt-out match the old and new
# Hermes Desktop window classes for the frameless HUD, the main Hermes window
# keeps floating-workspace sizing by default, and a personal float rule for
# ^Hermes$ still excludes Hermes cleanly.
cat >"$test_tmp/hud-rules.lua" <<'LUA'
local root = arg[1]
package.path = root .. "/?.lua;" .. package.path

local rules = {}
local open_rules = {}
local real_open = io.open
io.open = function(path, mode)
  if path == "/usr/lib/omarchy-hyprland-titlebars/titlebars.so" then
    return { close = function() end }
  end
  return real_open(path, mode)
end
hl = {
  config = function() end,
  get_config = function() return nil end,
  get_windows = function() return {} end,
  get_workspace_windows = function() return {} end,
  get_active_workspace = function() return { id = 1 } end,
  dispatch = function() end,
  dsp = { window = { float = function(s) return s end, tag = function(s) return s end } },
  on = function() end,
  timer = function(cb) cb() end,
  window_rule = function(rule)
    if rule and rule.match and rule.match.title == "^Hermes HUD$" and rule.float == true and rule.border_size == 0 then
      table.insert(rules, "apps:" .. rule.match.class)
    end
    if rule and rule.match and rule.match.title == "^Hermes HUD$" and rule["hyprbars:no_bar"] == true then
      table.insert(rules, "titlebars:" .. rule.match.class)
    end
    if rule and type(rule.name) == "string" and rule.name:match("^omarchy%-floating%-open%-") then
      if rule.enabled == false then
        open_rules[rule.name] = nil
      elseif rule.match then
        open_rules[rule.name] = rule.match
      end
    end
  end,
  workspace_rule = function() end,
  plugin = { load = function() end, hyprbars = { add_button = function() end } },
}
package.loaded["default.hypr.paths"] = {
  home = "/nonexistent",
  state_home = "/nonexistent",
  config_home = "/nonexistent",
  workspace_modes = "/nonexistent/workspace-modes.lua",
}
require("default.hypr.helpers")
dofile(root .. "/default/hypr/apps/hermes.lua")
local wm = dofile(root .. "/default/hypr/workspace-modes.lua")
wm.apply()
o.workspace_mode({ workspace = "3", mode = "floating" })

for _, entry in ipairs(rules) do
  print(entry)
end
local m1 = open_rules["omarchy-floating-open-1"]
assert(m1, "expected floating open rule")
print("before_class:" .. tostring(m1.class or ""))
print("before_title:" .. tostring(m1.title or ""))

-- A personal float rule for ^Hermes$ must still exclude Hermes cleanly.
o.window("^Hermes$", { float = true })
local m2 = open_rules["omarchy-floating-open-1"]
assert(m2, "expected refreshed floating open rule")
print("after_class:" .. tostring(m2.class or ""))
print("after_title:" .. tostring(m2.title or ""))
LUA
hud_rules=$(OMARCHY_PATH="$ROOT" lua "$test_tmp/hud-rules.lua" "$ROOT") ||
  fail "Hermes HUD Lua rules load cleanly"
python3 - "$hud_rules" <<'PY' || fail "Hermes HUD window rules match both classes without breaking personal float exclusions" "$hud_rules"
import re, sys

entries = dict(line.split(":", 1) for line in sys.argv[1].splitlines() if ":" in line)
assert set(entries) == {"apps", "titlebars", "before_class", "before_title", "after_class", "after_title"}, entries
for name in ("apps", "titlebars"):
    pattern = entries[name]
    assert re.search(pattern, "Hermes"), (name, pattern)
    assert re.search(pattern, "com.nousresearch.hermes"), (name, pattern)
    assert not re.search(pattern, "comXnousresearchXhermes"), (name, pattern)
    assert not re.search(pattern, "Hermes2"), (name, pattern)

def match_hypr(pat: str, value: str) -> bool:
    if not pat:
        return True
    if pat.startswith("negative:"):
        return re.search(pat[len("negative:"):], value) is None
    return re.search(pat, value) is not None

assert match_hypr(entries["before_class"], "Hermes") and match_hypr(entries["before_title"], "Hermes")
assert match_hypr(entries["before_class"], "com.nousresearch.hermes") and match_hypr(entries["before_title"], "Hermes")
assert not match_hypr(entries["before_title"], "Hermes HUD")
assert not match_hypr(entries["after_class"], "Hermes")
assert match_hypr(entries["after_class"], "com.nousresearch.hermes")
PY
pass "Hermes HUD floating and titlebar rules match both Hermes and com.nousresearch.hermes without excluding the main window or overriding personal float rules"
