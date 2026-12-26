#!/bin/bash
set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
task_tmp=$(mktemp -d)
trap 'rm -rf "$task_tmp"' EXIT
export HOME="$task_tmp/home" OMARCHY_PATH="$ROOT" OMARCHY_LAB_DATA_DIR="$task_tmp/state"
mkdir -p "$HOME"

(
  source "$ROOT/bin/omarchy-lab-action"
  require_running_lab() { :; }
  session_lab() { bash -c "$1" >"$task_tmp/argv"; }
  run_action run printf '%s\0' 'hello world' 'literal $(false); $HOME' $'first\nsecond'
  python3 - "$task_tmp/argv" <<'PY'
from pathlib import Path
import sys
assert Path(sys.argv[1]).read_bytes().split(b'\0') == [b'hello world', b'literal $(false); $HOME', b'first\nsecond', b'']
PY
)
pass "action run preserves spaces, multiline arguments and literal shell punctuation"

(
  source "$ROOT/bin/omarchy-lab-scenario"
  mkdir -p "$task_tmp/fixture/bin"
  cat >"$task_tmp/fixture/bin/omarchy-lab-transfer" <<'EOF'
#!/bin/bash
printf '%s\0' "$@" >"$ARGV_FILE"
EOF
  chmod +x "$task_tmp/fixture/bin/omarchy-lab-transfer"
  export ARGV_FILE="$task_tmp/scenario-argv"
  encoded=$(jq -cn '["transfer","clipboard-to","first\nsecond"]' | base64 -w0)
  OMARCHY_PATH="$task_tmp/fixture" LAB_ROOT="$task_tmp/fixture" run_command_array "$encoded" >/dev/null
  python3 - "$ARGV_FILE" <<'PY'
from pathlib import Path
import sys
assert Path(sys.argv[1]).read_bytes().split(b'\0') == [b'clipboard-to', b'first\nsecond', b'']
PY
  jq -cn '{schemaVersion:1,name:"bad",steps:[{command:["transfer","clipboard-to","contains\u0000nul"]}]}' >"$task_tmp/nul.json"
  if scenario_valid "$task_tmp/nul.json"; then fail "scenario accepts an unrepresentable NUL argument"; fi
)
pass "scenario dispatch preserves multiline arguments and rejects NUL data"

(
  source "$ROOT/bin/omarchy-lab-checkout"
  DEPLOYMENT_FILE="$task_tmp/deployment.json"
  printf '%s\n' '{"sourceKind":"worktree","path":"/fixture","destination":"/home/lab/fixture"}' >"$DEPLOYMENT_FILE"
  deploy_checkout() { printf '%s\n' '{"commit":"abc","branch":"feature"}'; }
  session_lab() { return 17; }
  if sync_checkout --json >"$task_tmp/sync-output"; then fail "sync hid a shell restart failure"; fi
  [[ ! -s $task_tmp/sync-output ]] || fail "sync reported successful restart JSON"
)
pass "checkout sync propagates restart failure after copying"

(
  source "$ROOT/bin/omarchy-lab-gold"
  IMAGES="$task_tmp/images" CHECKPOINT_DIR="$task_tmp/absent-checkpoints"
  mkdir -p "$IMAGES"
  require_lab() { :; }
  find_pool() { echo fixture; }
  volume_info_json() { echo '{}'; }
  domain_running() { return 1; }
  touch "$IMAGES"/omarchy-{4.0.2,4.5.0-x86,4.5.1-aarch64}.iso
  omarchy-hw-aarch64() { return 0; }
  gold_status_json | jq -e '.checkpointCount == 0 and .newestCachedIso == "omarchy-4.5.1-aarch64.iso"' >/dev/null ||
    fail "fresh ARM gold status did not report the newest compatible ISO and zero checkpoints"
  omarchy-hw-aarch64() { return 1; }
  gold_status_json | jq -e '.newestCachedIso == "omarchy-4.5.0-x86.iso"' >/dev/null ||
    fail "x86 gold status included an ARM ISO"
)
pass "gold status reports a compatible ISO and works without a checkpoint directory"

(
  source "$ROOT/bin/omarchy-lab-gold"
  IMAGES="$task_tmp/removal images"
  mkdir -p "$(dirname "$KEY")" "$(dirname "$DESKTOP_FILE")" "$STATE_DIR" "$IMAGES"
  printf 'private fixture key\n' >"$KEY"
  touch "$KEY.pub" "$KNOWN_HOSTS" "$IMAGES/cached.iso"
  (
    is_tty() { return 0; }
    prompt_or_default() {
      INSTALL_USER=fixture INSTALL_PASSWORD=fixture INSTALL_HOSTNAME=fixture INSTALL_TIMEZONE=UTC INSTALL_KEYBOARD=us
      INSTALL_DISK=48G INSTALL_RAM=4G INSTALL_CORES=2
    }
    check_space() { :; }
    close_viewers() { :; }
    gum() { :; }
    ensure_hypervisor() { :; }
    ensure_ssh_key() { :; }
    ensure_iso() { echo "$IMAGES/cached.iso"; }
    run_virsh() {
      case $1 in
        pool-list) [[ $fault != "pool-list" ]] && echo fixture ;;
        pool-dumpxml) printf '<path>%s</path>\n' "$IMAGES" ;;
        pool-start) [[ $fault != "pool-start" && $2 == "fixture" ]] && touch "$task_tmp/install-pool" ;;
        pool-refresh) [[ $fault != "pool-refresh" && -e $task_tmp/install-pool ]] ;;
        list | vol-delete | vol-create-as) : ;;
        *) fail "unexpected install operation: $*" ;;
      esac
    }
    sudo() { :; }
    install_cidata() { :; }
    virt_install_args() { printf 'fixture\0'; }
    run_virt_install() { touch "$task_tmp/domain"; return 1; }
    ensure_viewer() { fail "failed installation opened the viewer"; }
    for fault in pool-list pool-start pool-refresh; do
      if install_lab --yes >"$task_tmp/install-output"; then fail "install ignored failed $fault"; fi
      [[ ! -e $task_tmp/domain && ! -e $CONFIG_FILE ]] || fail "install changed the guest after failed $fault"
    done
    rm -f "$task_tmp/install-pool"
    fault=none
    if install_lab --yes >"$task_tmp/install-output"; then fail "failed domain creation reported success"; fi
    [[ -e $task_tmp/install-pool ]] || fail "install did not activate the existing pool"
    [[ -e $task_tmp/domain && ! -e $DESKTOP_FILE && $(guest_user) == fixture ]] || fail "interrupted setup lost its recovery state"
    if [[ -f $ROOT/default/omarchy/omarchy-menu.jsonc ]]; then
      run_node_test <<'JS'
const menu = requireFromRoot('shell/plugins/menu/MenuModel.js')
const items = menu.parseMenuJsonc(require('fs').readFileSync(path.join(root, 'default/omarchy/omarchy-menu.jsonc'), 'utf8'))
const lab = items.filter(item => ['install.lab', 'remove.lab'].includes(item.id))
const guards = menu.guardScript(Object.fromEntries(lab.map(item => [item.id, item])))
const answers = require('child_process').execFileSync('bash', ['-c', guards], { encoding: 'utf8', env: { ...process.env, XDG_RUNTIME_DIR: '' } })
assertDeepEqual(answers.trim().split('\n').sort(), ['install.lab:d:1', 'remove.lab:w:1'], 'interrupted setup offers Remove rather than Install without a launcher')
JS
    fi
  )
  touch "$DESKTOP_FILE" "$task_tmp/remove-running"
  previous="${BASE_VOL%.qcow2}.previous.qcow2" next="${BASE_VOL%.qcow2}.next.qcow2"
  touch "$IMAGES/$OVERLAY_VOL" "$IMAGES/$BASE_VOL" "$IMAGES/$CIDATA_VOL"
  touch "$IMAGES/$previous" "$IMAGES/$next" "$IMAGES/other.previous.qcow2"
  disable_lab_controls() { touch "$task_tmp/disabled"; }
  close_viewers() { :; }
  update-desktop-database() { :; }
  sudo() { fail "removal unexpectedly invoked sudo"; }
  find_pool() { [[ $fault != pool ]] && echo fixture; }
  stop_guest() { rm "$task_tmp/remove-running"; }
  run_virsh() {
    local file
    case $1 in
    vcpucount) echo 2 ;;
    dominfo) echo 'Max memory: 4194304 KiB' ;;
    pool-list) if [[ ! -f $task_tmp/pool-running ]]; then echo fixture; fi ;;
    pool-start) [[ $fault != pool-start && $2 == fixture ]] && touch "$task_tmp/pool-running" ;;
    pool-refresh) [[ $fault != "pool-refresh" && -e $task_tmp/pool-running ]] ;;
    vol-list)
      [[ $fault != vol-list ]] || return 1
      printf ' Name   Path\n--------------\n'
      for file in "$IMAGES"/*; do printf ' %-32s   %s\n' "${file##*/}" "$file"; done ;;
    list)
      [[ $fault != list ]] || return 1
      if [[ $2 == --all && -f $task_tmp/domain || $2 == --name && $fault == active || $2 == --state-running && -f $task_tmp/remove-running ]]; then echo "$NAME"; fi ;;
    undefine)
      [[ $fault != undefine ]] || return 1
      rm "$task_tmp/domain" ;;
    vol-delete)
      [[ ! -e $task_tmp/domain ]] || fail "deleted a disk before undefining the guest"
      [[ $fault != "$4" ]] || return 1
      rm "$IMAGES/$4" ;;
    *) fail "unexpected removal operation: $*" ;;
    esac
  }
  (
    write_state fixture 80G
    is_tty() { return 0; }
    sudo() { [[ $1 == "-v" ]]; }
    timedatectl() { echo UTC; }
    gum() { :; }
    ensure_hypervisor() { :; }
    df() {
      local available=100
      if [[ $fault == "space" ]]; then available=64; fi
      printf 'Filesystem blocks used available\nfixture 0 0 %s\n' "$((available * 1024 * 1024))"
    }
    ensure_iso() {
      touch "$task_tmp/iso-attempt"
      echo "$IMAGES/cached.iso"
      return 1
    }
    for fault in space iso; do
      if rebuild_gold --yes --json >"$task_tmp/rebuild-output" 2>"$task_tmp/rebuild-error"; then fail "rebuild ignored failed $fault"; fi
      [[ ! -s $task_tmp/rebuild-output ]] || fail "failed $fault emitted a rebuilt response"
      [[ -f $task_tmp/domain && -f $task_tmp/remove-running && -f $IMAGES/$BASE_VOL && -f $IMAGES/$OVERLAY_VOL && -f $IMAGES/$CIDATA_VOL ]] ||
        fail "failed $fault disturbed the working Lab"
      [[ -f $CONFIG_FILE && -f $DESKTOP_FILE && -f $KEY && ! -e $task_tmp/disabled ]] || fail "failed $fault discarded local state"
      if [[ $fault == "space" ]]; then
        [[ ! -e $task_tmp/iso-attempt ]] && rg -q '88G needed' "$task_tmp/rebuild-error" || fail "rebuild skipped the configured disk space check"
      else
        [[ -e $task_tmp/iso-attempt ]] || fail "rebuild did not attempt ISO verification"
      fi
    done
    rm -f "$task_tmp/pool-running"
  )
  pass "rebuild keeps the running guest and disks on space and ISO failures"
  fault=none
  if remove_lab --yes --keep-keys >"$task_tmp/removal-output" 2>&1; then fail "unknown removal option was accepted"; fi
  [[ -f $task_tmp/domain && -f $task_tmp/remove-running && -f $KEY ]] || fail "bad removal arguments changed the running Lab"
  for fault in list pool pool-start pool-refresh vol-list active undefine "$OVERLAY_VOL" "$BASE_VOL" "$CIDATA_VOL" "$previous" "$next"; do
    if remove_lab --yes >"$task_tmp/removal-output" 2>&1; then fail "removal succeeded despite failed $fault"; fi
    [[ -f $DESKTOP_FILE && -f $CONFIG_FILE && -f $KEY && -f $KNOWN_HOSTS && ! -e $task_tmp/disabled ]] ||
      fail "failed $fault discarded the removal entry point, settings or SSH identity"
    case $fault in
    pool | pool-start | pool-refresh | vol-list)
      [[ -f $task_tmp/domain && -f $task_tmp/remove-running && -f $IMAGES/$OVERLAY_VOL && -f $IMAGES/$BASE_VOL ]] ||
        fail "failed $fault disturbed the running guest or its disks" ;;
    "$OVERLAY_VOL" | "$BASE_VOL" | "$CIDATA_VOL" | "$previous" | "$next") [[ -f $IMAGES/$fault ]] || fail "lost failed volume $fault" ;;
    *) [[ -f $task_tmp/domain && -f $IMAGES/$OVERLAY_VOL && -f $IMAGES/$BASE_VOL && -f $IMAGES/$CIDATA_VOL ]] ||
      fail "failed $fault removed the guest or its disks" ;;
    esac
  done
  fault=none
  remove_lab --keep-key --yes >/dev/null
  [[ ! -e $task_tmp/domain && ! -e $IMAGES/$OVERLAY_VOL && ! -e $IMAGES/$BASE_VOL && ! -e $IMAGES/$CIDATA_VOL && -f $IMAGES/cached.iso ]] ||
    fail "retry did not remove exactly the Lab VM and its disks"
  [[ ! -e $IMAGES/$previous && ! -e $IMAGES/$next && -f $IMAGES/other.previous.qcow2 ]] || fail "incorrect promotion disk cleanup"
  [[ ! -e $DESKTOP_FILE && ! -e $STATE_DIR && -f $task_tmp/disabled ]] || fail "successful removal left local installation state"
  [[ $(<"$KEY") == "private fixture key" && -f $KEY.pub && ! -e $KNOWN_HOSTS ]] || fail "rebuild removal lost the checkpoint SSH identity"
  remove_lab --yes --keep-key >/dev/null
  OMARCHY_LAB_FORCE=1 remove_lab --keep-key >/dev/null
  [[ -f $KEY && -f $KEY.pub ]] || fail "repeated removal ignored --keep-key"
)
pass "failed removal keeps local state for retry; rebuild cleans up without losing checkpoint SSH identity"

for fault in ssh preparation update; do
  (
    source "$ROOT/bin/omarchy-lab-network"
    printf 'down\n' >"$task_tmp/live-link"
    printf 'down\n' >"$task_tmp/config-link"
    printf 'default\n' >"$task_tmp/source"
    rm -f "$task_tmp/profile-prepared"
    lab_mac() { echo 52:54:00:00:00:01; }
    domain_running() { return 0; }
    sleep() { :; }
    lab_ssh() { [[ $fault != "ssh" ]]; }
    prepare_guest_network() { touch "$task_tmp/profile-prepared"; [[ $fault != "preparation" ]]; }
    stop_guest() { fail "a failed network preparation stops the running guest"; }
    run_virsh() {
      case $1 in
      domif-getlink)
        if [[ ${4:-} == "--config" ]]; then cat "$task_tmp/config-link"; else cat "$task_tmp/live-link"; fi ;;
      domif-setlink)
        if [[ ${5:-} == "--config" ]]; then printf '%s\n' "$4" >"$task_tmp/config-link"; else printf '%s\n' "$4" >"$task_tmp/live-link"; fi ;;
      dumpxml) printf "<interface type='network'>\n<source network='%s'/>\n</interface>\n" "$(<"$task_tmp/source")" ;;
      update-device)
        [[ $fault != "update" ]] || return 9
        sed -n "s/.*<source network='\([^']*\)'.*/\1/p" >"$task_tmp/source" ;;
      *) fail "failure cleanup unexpectedly changed network source: $*" ;;
      esac
    }
    if switch_source omarchy-lab-isolated >/dev/null 2>&1; then fail "failed network change was reported as success"; fi
    [[ $(<"$task_tmp/live-link") == "down" && $(<"$task_tmp/config-link") == "down" ]] || fail "failed isolation left NAT connected"
    [[ $(<"$task_tmp/source") == "default" ]] || fail "failed preparation keeps a mismatched boot network"
    if [[ $fault == "update" && -e $task_tmp/profile-prepared ]]; then fail "rejected libvirt update changed the guest profile"; fi
  )
done
pass "failed network switches preserve the boot network, guest profile and both offline link states"

(
  source "$ROOT/bin/omarchy-lab-checkpoint"
  CHECKPOINT_DIR="$task_tmp/checkpoints"
  printf 'omarchy-lab-isolated\n' >"$task_tmp/network-source"
  printf 'up\n' >"$task_tmp/network-link"
  touch "$task_tmp/running"
  printf 'checkpoint disk\n' >"$task_tmp/current-disk"
  require_lab() { :; }
  find_pool() { echo fixture; }
  domain_running() { [[ -e $task_tmp/running ]]; }
  stop_guest() { rm -f "$task_tmp/running"; }
  lab_mac() { echo 52:54:00:00:00:01; }
  lab_ssh() { echo fixture-version; }
  wait_ssh() { [[ $(<"$task_tmp/network-source") == "omarchy-lab-isolated" ]]; }
  wait_hypr() { :; }
  flatten_checkpoint_image() { :; }
  qemu-img() { printf '%s\n' '{"virtual-size":4096}'; }
  run_virsh() {
    case $1 in
    dumpxml) printf "<interface type='network'>\n<source network='%s'/>\n</interface>\n" "$(<"$task_tmp/network-source")" ;;
    domif-getlink) cat "$task_tmp/network-link" ;;
    domif-setlink) printf '%s\n' "$4" >"$task_tmp/network-link" ;;
    vol-download) cp "$task_tmp/current-disk" "$3" ;;
    vol-upload) cp "$3" "$task_tmp/restored-disk" ;;
    update-device) sed -n "s/.*<source network='\([^']*\)'.*/\1/p" >"$task_tmp/network-source" ;;
    start) touch "$task_tmp/running" ;;
    vol-list) printf ' %s   %s/%s\n' "$OVERLAY_VOL" "$IMAGES" "$OVERLAY_VOL" ;;
    vol-delete | vol-create-as | pool-refresh) : ;;
    *) fail "unexpected checkpoint command: $*" ;;
    esac
  }
  create_checkpoint network --json >/dev/null
  jq -e '.network == {sourceNetwork:"omarchy-lab-isolated",link:"up"}' "$CHECKPOINT_DIR/network.json" >/dev/null || fail "checkpoint lost its network source"
  printf 'default\n' >"$task_tmp/network-source"
  if restore_checkpoint network --json </dev/null >/dev/null 2>&1; then fail "refused restore reported success"; fi
  if delete_checkpoint network --json </dev/null >/dev/null 2>&1; then fail "refused deletion reported success"; fi
  [[ -e $task_tmp/running && ! -e $task_tmp/restored-disk && -f $CHECKPOINT_DIR/network.qcow2 ]] || fail "refusal changed guest or checkpoint"
  restore_checkpoint network --yes --json >/dev/null
  [[ $(<"$task_tmp/restored-disk") == "checkpoint disk" && $(<"$task_tmp/network-source") == "omarchy-lab-isolated" ]] || fail "restore did not restore matching disk and network"
)
pass "checkpoint metadata restores the disk's matching network before waiting for SSH"

(
  source "$ROOT/bin/omarchy-lab-viewer"
  enqueue_launch_service() { :; }
  viewer_client() { return 1; }
  sleep() { :; }
  if launch_viewer >"$task_tmp/viewer-output" 2>&1; then fail "an enqueued failed launch was reported as ready"; fi
  rg -q 'viewer did not reopen' "$task_tmp/viewer-output" || fail "startup failure has no bounded error"
)
pass "console launch waits for an actual viewer and exposes startup failure"

python3 - "$ROOT/bin/omarchy-lab-operation-lock" "$task_tmp" <<'PY'
import os
from pathlib import Path
import subprocess
import sys
import time
helper, temporary = sys.argv[1:]
p = Path(temporary)
entered, release, started = (p / name for name in ['entered', 'release', 'started'])
env = dict(os.environ, HELPER=helper, ENTERED=str(entered), RELEASE=str(release), STARTED=str(started))
holder = subprocess.Popen(['bash','-c', 'source "$HELPER"; lab_with_operation_lock bash -c \'touch "$ENTERED"; until [[ -f $RELEASE ]]; do sleep .05; done\''],env=env,stdout=subprocess.DEVNULL,stderr=subprocess.PIPE)
try:
    deadline = time.monotonic() + 5
    while not entered.exists() and time.monotonic() < deadline:
        time.sleep(.03)
    assert entered.exists(), 'disk operation never acquired lock'
    launch = subprocess.Popen(['bash','-c','source "$HELPER"; lab_with_operation_lock touch "$STARTED"'],env=env,stdout=subprocess.DEVNULL,stderr=subprocess.PIPE)
    resource_read = p / 'resource-read'
    env['RESOURCE_READ'] = str(resource_read)
    resource = subprocess.Popen(['bash','-c','source "$OMARCHY_PATH/bin/omarchy-lab-resource"; require_lab(){ :; }; resource_status_json(){ touch "$RESOURCE_READ"; return 17; }; set_resource_profile full'],env=env,stdout=subprocess.DEVNULL,stderr=subprocess.PIPE)
    time.sleep(.2)
    assert not resource_read.exists(), 'resource configuration was read outside the shared operation lock'
    assert not started.exists(), 'launch ran while the disk operation held the lock'
    release.touch()
    assert holder.wait(timeout=5) == 0
    assert launch.wait(timeout=5) == 0 and started.exists()
    assert resource.wait(timeout=5) != 0 and resource_read.exists()
finally:
    release.touch()
    holder.wait(timeout=5)
print('ok - an independent start process waits until the disk-operation lock is released')
PY

python3 - "$ROOT" "$task_tmp" <<'PY'
import os
from pathlib import Path
import re
import signal
import subprocess
import sys
import time
root, temporary = map(Path, sys.argv[1:])
helper = root / 'bin/omarchy-lab-operation-lock'
p = temporary / 'lock-children'
p.mkdir()
setup = re.search(r'  source omarchy-sudo-keepalive[^\n]*\n  trap [^\n]+', (root / 'bin/omarchy-lab-vm').read_text()).group(0)
fixture = p / 'bin'
fixture.mkdir()
(fixture / 'omarchy-sudo-keepalive').write_text('''(sleep 30 >/dev/null 2>&1 & printf '%s' "$!" >"$CHILD_FILE"; wait) >/dev/null 2>&1 &
SUDO_KEEPALIVE_PID=$!
trap "kill $SUDO_KEEPALIVE_PID 2>/dev/null" EXIT
''')
for kind in ['normal', 'failure', 'keepalive']:
    child_file = p / (kind + '-child')
    state = p / (kind + '-state')
    env = dict(os.environ, HELPER=str(helper), OMARCHY_LAB_DATA_DIR=str(state), CHILD_FILE=str(child_file), PATH=str(fixture)+':'+os.environ['PATH'])
    if kind == 'keepalive':
        body = 'setup_keepalive(){\n'+setup+'\n}; setup_keepalive; until [[ -s $CHILD_FILE ]]; do sleep .01; done; exit 17'
    else:
        body = 'sleep 30 >/dev/null 2>&1 & printf "%s" "$!" >"$CHILD_FILE"; exit '+('17' if kind == 'failure' else '0')
    parent = subprocess.run(['bash','-c','source "$HELPER"; lab_operation_lock; '+body],env=env,capture_output=True,text=True,timeout=5)
    try:
        assert parent.returncode == (0 if kind == 'normal' else 17), (kind,parent.stderr,parent.returncode)
        assert child_file.exists()
        child = int(child_file.read_text())
        os.kill(child,0)
        assert subprocess.run(['flock','-n',str(state/'operation.lock'),'true']).returncode == 0, kind+' background child retained the completed operation lock'
    finally:
        if child_file.exists():
            try:os.kill(int(child_file.read_text()),signal.SIGTERM)
            except ProcessLookupError:pass
print('ok - successful, failed and keepalive operations explicitly unlock despite surviving children and preserve failure status')
entered, release = p/'nested-entered', p/'nested-release'
env = dict(os.environ, HELPER=str(helper), OMARCHY_LAB_DATA_DIR=str(p/'nested-state'), ENTERED=str(entered), RELEASE=str(release))
owner = subprocess.Popen(['bash','-c','source "$HELPER"; lab_operation_lock; lab_with_operation_lock true; touch "$ENTERED"; until [[ -f $RELEASE ]]; do sleep .03; done'],env=env,stdout=subprocess.DEVNULL,stderr=subprocess.PIPE)
try:
    deadline = time.monotonic()+5
    while not entered.exists() and time.monotonic()<deadline:time.sleep(.02)
    assert entered.exists()
    assert subprocess.run(['flock','-n',str(p/'nested-state/operation.lock'),'true']).returncode == 1, 'a nested operation unlocked its active owner'
finally:
    release.touch()
    assert owner.wait(timeout=5)==0
print('ok - nested operations keep their owners lock until the owning operation exits')
PY

(
  source "$ROOT/bin/omarchy-lab-vm"
  have_domain() { return 0; }
  wait_ssh() { :; }
  wait_hypr() { :; }
  session_env=""
  lab_ssh() { bash -c "$1"; }
  result=$(session_lab 'printf "%s\n" "hello world"; printf "%s" "second command"')
  [[ $result == $'hello world\nsecond command' ]] || fail "session command string lost arguments or shell syntax"
)
pass "the workbench session interface executes arguments and intentional shell syntax"

(
  source "$ROOT/bin/omarchy-lab-vm"
  have_domain() { return 1; }
  wait_ssh() { touch "$task_tmp/unexpected-ssh-wait"; }
  wait_hypr() { touch "$task_tmp/unexpected-hypr-wait"; }
  lab_ssh() { touch "$task_tmp/unexpected-guest-command"; }
  if session_lab 'printf hello' >"$task_tmp/missing-output" 2>"$task_tmp/missing-error"; then fail "an uninstalled Lab accepts a workbench session"; fi
  [[ ! -e $task_tmp/unexpected-ssh-wait && ! -e $task_tmp/unexpected-hypr-wait && ! -e $task_tmp/unexpected-guest-command ]] || fail "an uninstalled Lab entered a wait or ran the command"
  rg -q 'install first' "$task_tmp/missing-error" || fail "missing Lab session did not explain how to install"
)
pass "an uninstalled Lab rejects command strings before any startup or wait"

(
  source "$ROOT/bin/omarchy-lab-gold"
  IMAGES="$task_tmp/offline-gold"
  mkdir -p "$IMAGES"
  printf 'old gold\n' >"$IMAGES/$BASE_VOL"
  printf 'current disk\n' >"$IMAGES/$OVERLAY_VOL"
  mkdir -p "$(dirname "$CONFIG_FILE")"
  printf 'DISK=1G\n' >"$CONFIG_FILE"
  touch "$task_tmp/gold-running"
  is_tty() { return 0; }
  confirm_destructive() { return 0; }
  sudo() { return 0; }
  require_lab() { :; }
  find_pool() { echo fixture; }
  preserve_checkpoints() { :; }
  domain_running() { [[ -e $task_tmp/gold-running ]]; }
  stop_guest() { rm -f "$task_tmp/gold-running"; }
  lab_mac() { echo 52:54:00:00:00:01; }
  lab_ssh() { touch "$task_tmp/offline-ssh"; return 1; }
  wait_ssh() { touch "$task_tmp/offline-ssh"; return 1; }
  wait_hypr() { touch "$task_tmp/offline-ssh"; return 1; }
  gold_status_json() { echo '{}'; }
  run_as_root() {
    case $1 in
    qemu-img) cp "$IMAGES/$OVERLAY_VOL" "$IMAGES/${BASE_VOL%.qcow2}.next.qcow2" ;;
    chown) : ;;
    *) "$@" ;;
    esac
  }
  run_virsh() {
    case $1 in
    dumpxml) printf "<interface type='network'>\n<source network='default'/>\n</interface>\n" ;;
    domif-getlink) echo down ;;
    start) touch "$task_tmp/gold-running" ;;
    pool-refresh | vol-delete | vol-create-as) : ;;
    *) fail "unexpected offline promotion command: $*" ;;
    esac
  }
  promote_gold --yes --json >"$task_tmp/offline-gold-result"
  [[ ! -e $task_tmp/offline-ssh && -e $task_tmp/gold-running ]] || fail "offline promotion attempts SSH or fails to restart"
  [[ $(<"$IMAGES/$BASE_VOL") == "current disk" ]] || fail "offline promotion does not publish the current disk"
  jq -e '.promoted == true' "$task_tmp/offline-gold-result" >/dev/null || fail "offline promotion does not report completion"
)
pass "offline gold promotion restarts the guest without waiting for SSH"

(
  source "$ROOT/bin/omarchy-lab-checkpoint"
  export OMARCHY_LAB_DATA_DIR="$task_tmp/rename-lock"
  CHECKPOINT_DIR="$task_tmp/checkpoints"
  mkdir -p "$CHECKPOINT_DIR" "$OMARCHY_LAB_DATA_DIR"
  for name in a b; do
    printf '%s\n' "$name" >"$(checkpoint_image "$name")"
    jq -cn --arg name "$name" '{name:$name}' >"$(checkpoint_metadata "$name")"
  done
  exec 8>"$OMARCHY_LAB_DATA_DIR/operation.lock"
  flock 8
  ( exec 8>&-; touch "$task_tmp/a-ready"; rename_checkpoint a target ) >"$task_tmp/a-result" 2>&1 &
  first=$!
  ( exec 8>&-; touch "$task_tmp/b-ready"; rename_checkpoint b target ) >"$task_tmp/b-result" 2>&1 &
  second=$!
  for ((waited=0; waited<100; waited++)); do
    [[ -e $task_tmp/a-ready && -e $task_tmp/b-ready ]] && break
    sleep .02
  done
  [[ -e $task_tmp/a-ready && -e $task_tmp/b-ready ]] || fail "rename workers did not start"
  sleep .2
  [[ ! -e $(checkpoint_image target) ]] || fail "rename changed a checkpoint while the operation was locked"
  flock -u 8
  successful=0
  if wait "$first"; then ((++successful)); fi
  if wait "$second"; then ((++successful)); fi
  ((successful == 1)) || fail "two renames claimed the same destination"
  winner=$(<"$(checkpoint_image target)")
  [[ $(jq -r .name "$(checkpoint_metadata target)") == "target" ]] || fail "renamed metadata was not saved"
  if [[ $winner == "a" ]]; then
    [[ $(<"$(checkpoint_image b)") == "b" ]] || fail "concurrent rename lost checkpoint b"
  else
    [[ $winner == "b" && $(<"$(checkpoint_image a)") == "a" ]] || fail "concurrent rename lost checkpoint a"
  fi
)
pass "checkpoint rename waits for the disk lock and preserves the losing source"

(
  source "$ROOT/bin/omarchy-lab-checkout"
  export OMARCHY_LAB_DATA_DIR="$task_tmp/deploy-lock"
  mkdir -p "$OMARCHY_LAB_DATA_DIR"
  deploy_source() { printf 'deploy\n' >>"$task_tmp/operation-trace"; }
  sync_checkout() { printf 'sync\n' >>"$task_tmp/operation-trace"; }
  exec 8>"$OMARCHY_LAB_DATA_DIR/operation.lock"
  flock 8
  ( exec 8>&-; touch "$task_tmp/deploy-ready"; main deploy ) &
  deploy_pid=$!
  ( exec 8>&-; touch "$task_tmp/sync-ready"; main sync ) &
  sync_pid=$!
  for ((waited=0; waited<100; waited++)); do
    [[ -e $task_tmp/deploy-ready && -e $task_tmp/sync-ready ]] && break
    sleep .02
  done
  [[ -e $task_tmp/deploy-ready && -e $task_tmp/sync-ready ]] || fail "deployment workers did not start"
  sleep .2
  [[ ! -e $task_tmp/operation-trace ]] || fail "deploy or sync bypassed the operation lock"
  flock -u 8
  wait "$deploy_pid"
  wait "$sync_pid"
  [[ $(sort "$task_tmp/operation-trace") == $'deploy\nsync' ]] || fail "serialized deployment was lost"
)
pass "deploy and sync hold the Lab operation lock before executing their transactions"

(
  source "$ROOT/bin/omarchy-lab-vm"
  default_wan() { echo enp4s0; }
  sudo() {
    case "$*" in
      'ufw status') printf '%s\n' 'libvirt dhcp' 'libvirt dns' ;;
      'ufw show added') printf '%s\n' \
        "ufw route allow in on virbr0 out on wlp2s0 comment 'libvirt nat'" \
        "ufw route allow in on virbr7 out on wg0 comment 'libvirt nat'" \
        "ufw route allow in on virbr0 out on wg0 comment 'manual forward'" ;;
      *) printf '%s\n' "$*" >>"$task_tmp/ufw-actions" ;;
    esac
  }
  ensure_ufw
  [[ $(<"$task_tmp/ufw-actions") == $'ufw route allow in on virbr0 out on enp4s0 comment libvirt nat\nufw --force route delete allow in on virbr0 out on wlp2s0 comment libvirt nat' ]] ||
    fail "changed uplink does not replace only the stale Lab forwarding rule after adding the current rule"
)
pass "Lab reconciles forwarding after an uplink change and preserves custom rules"

(
  source "$ROOT/bin/omarchy-lab-transfer"
  export XDG_RUNTIME_DIR="$task_tmp/runtime"
  mkdir -p "$XDG_RUNTIME_DIR"
  require_running_lab() { :; }
  timeout() { shift; "$@"; }
  systemctl() { :; }
  pkill() { :; }
  systemd-run() { cat "${!#}" >"$task_tmp/clipboard-guest"; }
  sleep() { :; }
  wl-paste() { cat "$task_tmp/clipboard-${side:-host}"; }
  wl-copy() { cat >"$task_tmp/clipboard-host"; }
  session_lab() (
    side=guest
    export WAYLAND_DISPLAY=wayland-test
    export DBUS_SESSION_BUS_ADDRESS="unix:path=$XDG_RUNTIME_DIR/bus"
    eval "$1"
  )
  printf 'a multibyte é\n\n' >"$task_tmp/clipboard-expected"
  cp "$task_tmp/clipboard-expected" "$task_tmp/clipboard-host"
  clipboard_to_guest --host --json >"$task_tmp/to-guest"
  cmp "$task_tmp/clipboard-expected" "$task_tmp/clipboard-guest" || fail "host clipboard lost trailing newlines"
  clipboard_to_guest --json <"$task_tmp/clipboard-expected" >"$task_tmp/to-guest"
  cmp "$task_tmp/clipboard-expected" "$task_tmp/clipboard-guest" || fail "stdin clipboard lost trailing newlines"
  clipboard_from_guest >"$task_tmp/clipboard-output"
  cmp "$task_tmp/clipboard-expected" "$task_tmp/clipboard-output" || fail "guest stdout lost trailing newlines"
  : >"$task_tmp/clipboard-host"
  clipboard_from_guest --copy --json >"$task_tmp/from-guest"
  cmp "$task_tmp/clipboard-expected" "$task_tmp/clipboard-host" || fail "guest clipboard lost trailing newlines"
  jq -e --argjson bytes "$(wc -c <"$task_tmp/clipboard-expected")" '.bytes == $bytes and (.text | endswith("\n\n"))' "$task_tmp/from-guest" >/dev/null
)
pass "clipboard input, output, JSON and byte counts preserve trailing blank lines"

(
  source "$ROOT/bin/omarchy-lab-vm"
  export TMPDIR="$task_tmp/downloads" IMAGES="$task_tmp/images" OMARCHY_LAB_ISO_VERSION=4.5.0
  mkdir -p "$TMPDIR" "$IMAGES"
  omarchy-hw-aarch64() { return 0; }
  expected=omarchy-4.5.0-aarch64.iso
  urls="$task_tmp/iso-urls"
  curl() {
    local target="${@: -2:1}" url="${@: -1}"
    printf '%s\n' "${url##*/}" >>"$urls"
    case "$url" in
      *.sha256)
        [[ $failure != manifest && $url == "https://iso.omarchy.org/$expected.sha256" ]] || return 1
        local filename=$expected
        if [[ $failure == wrong-name ]]; then filename=omarchy-4.5.0-x86.iso; fi
        printf '%s  %s\n' "$(printf verified | sha256sum | cut -d ' ' -f1)" "$filename" >"$target"
        ;;
      *.iso)
        if [[ $failure == download ]]; then printf partial >"$target"; return 1; fi
        if [[ $failure == checksum ]]; then printf corrupt >"$target"; else printf verified >"$target"; fi
        ;;
    esac
  }
  sudo() {
    [[ $failure != install ]] || return 1
    cp -- "${@: -2}"
  }
  for failure in manifest wrong-name download checksum install; do
    if downloaded=$(ensure_iso 2>/dev/null); then fail "ISO setup accepted a failed $failure"; fi
    [[ -z $downloaded && ! -e "$IMAGES/$expected" ]] || fail "a failed $failure published an ISO"
  done
  if rg -qv '^omarchy-4\.5\.0-aarch64\.iso(\.sha256)?$' "$urls"; then fail "ARM attempted to use x86 media"; fi
  failure=none
  downloaded=$(ensure_iso 2>/dev/null)
  [[ $downloaded == "$IMAGES/$expected" && $(<"$downloaded") == verified ]] || fail "a verified ARM ISO was not published"
  failure=download
  [[ $(ensure_iso 2>/dev/null) == "$downloaded" ]] || fail "a verified cached ISO was not reused"
  [[ -z $(ls -A -- "$TMPDIR") ]] || fail "an ISO download left staging files"

  omarchy-hw-aarch64() { return 1; }
  failure=none
  expected=omarchy-4.5.0-x86.iso
  [[ $(ensure_iso 2>/dev/null) == "$IMAGES/$expected" ]] || fail "current x86 ISO was not selected"
  OMARCHY_LAB_ISO_VERSION=4.0.2
  expected=omarchy-4.0.2.iso
  : >"$urls"
  [[ $(ensure_iso 2>/dev/null) == "$IMAGES/$expected" ]] || fail "legacy x86 ISO did not fall back"
  [[ $(paste -sd ' ' "$urls") == 'omarchy-4.0.2-x86.iso.sha256 omarchy-4.0.2.iso.sha256 omarchy-4.0.2.iso' ]] ||
    fail "x86 did not prefer the architecture-specific filename"
)
pass "Lab publishes only verified ISOs for the host architecture and supports older x86 releases"
