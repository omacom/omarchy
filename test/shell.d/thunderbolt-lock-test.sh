#!/bin/bash

set -euo pipefail
source "$(dirname "$0")/base-test.sh"
export PATH="$ROOT/bin:$PATH"
source "$ROOT/install/helpers/thunderbolt-lock.sh"
source "$ROOT/install/helpers/thunderbolt-lock-setup.sh"
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
TB_STATE=$T/state.json TB_CONFIG=$T/boltd.conf TB_MARKER=$T/enabled TB_APPROVAL=$T/approval
TB_RUNTIME=$T/runtime TB_LOCK=$T/root.lock TB_SYSFS=$T/routers
printf '%s\n' '{"version":1,"enabled":true,"trusted":{},"enrolled":{},"original_authmode":"enabled"}' >"$TB_STATE"
touch "$TB_MARKER"
tb_runtime_prepare
cat >"$T/inventory" <<'JSON'
{"owner":":1.5","manager":{"AuthMode":"disabled"},"domains":[{"Uid":"host","SecurityLevel":"user","IOMMU":true,"SysfsPath":"domain","path":"/domain","BootACL":["",""]}],"devices":[]}
JSON
edit() { jq "$@" "$T/inventory" >"$T/next"; mv "$T/next" "$T/inventory"; }
check() { jq -e "$1" "$2" >/dev/null || fail "$1"; }
reject() { if ("$@") >"$T/output" 2>"$T/error"; then fail "unexpected success: $*"; fi; }
plug() {
  mkdir -p "$TB_SYSFS/0-$1"
  printf '%s\n' "$2" >"$TB_SYSFS/0-$1/unique_id"
}
add() {
  local number path
  number=$(jq '.devices | length+1' "$T/inventory")
  plug "$number" "$1"
  path=$TB_SYSFS/0-$number
  edit --arg uid "$1" --arg path "$path" --arg inode "$(stat -Lc '%i' "$path")" \
    '.devices += [{Uid:$uid,Name:"Dock",Vendor:"Example",Parent:"host",SysfsPath:$path,ConnectTime:1,Status:"connected",Stored:false,Secure:false,Key:"missing",Policy:"default",AuthFlags:"",path:("/devices/"+$uid),inode:$inode}]'
}
tb_inventory() { jq '. + {stored:[.devices[] | select(.Stored)]} | .devices |= map(select(.Status!="disconnected"))' "$T/inventory"; }
tb_properties() { jq -c --arg path "$2" '(.devices + .domains)[] | select(.path==$path)' "$T/inventory"; }
tb_bus() {
  local path=$3 member=$5
  printf '%s\n' "$member" >>"$T/operations"
  case $member in
    Get)
      [[ ! -e $T/manager-failure ]] || return 1
      jq -c '{data:[{type:"s",data:.manager.AuthMode}]}' "$T/inventory" ;;
    GetConnectionUnixProcessID)
      jq -cn --argjson pid "${bolt_pid:-$$}" '{data:[$pid]}' ;;
    Authorize)
      if [[ -e $T/dispatch-lost ]]; then return 1; fi
      if [[ -e $T/auth-failure ]]; then
        edit --arg path "$path" '(.devices[] | select(.path==$path)).Status="auth-error"'
        return 1
      fi
      if [[ -e $T/slow-auth || -e $T/crash ]]; then
        edit --arg path "$path" '(.devices[] | select(.path==$path)).Status="authorizing"'
        if [[ -e $T/crash ]]; then exit 70; fi
        return 1
      fi
      edit --arg path "$path" '(.devices[] | select(.path==$path)).Status="authorized"' ;;
    EnrollDevice)
      edit --arg uid "$7" '(.devices[] | select(.Uid==$uid)) |= (.Stored=true | .Policy="manual" | .StoreTime=100)' ;;
    Policy)
      edit --arg path "$path" --arg value "$7" '(.devices[] | select(.path==$path)).Policy=$value' ;;
    *) return 1 ;;
  esac
}
systemctl() {
  [[ ! -e $T/service-failure ]] || return 1
  if [[ $1 == "show" ]]; then printf 'ActiveState=active\nUnitFileState=enabled\n'; fi
  if [[ $* == "--no-block try-restart bolt.service" ]]; then echo restart >>"$T/restarts"; fi
}
add initial
tb_lock_publish
check 'all(.devices[]; .Status=="authorized")' "$T/inventory"
check '.trusted=={}' "$TB_STATE"
pass 'boot/unlocked devices are allowed without permanent consent'
(
  mkdir "$T/slow"
  cp "$T/inventory" "$T/slow/inventory"
  cp "$TB_STATE" "$T/slow/state.json"
  T=$T/slow
  TB_STATE=$T/state.json TB_RUNTIME=$T/runtime TB_MARKER=$T/enabled TB_LOCK=$T/root.lock TB_SYSFS=$T/routers TB_APPROVAL=$T/approval
  edit '.devices=[]'
  add initial
  touch "$TB_MARKER"
  tb_runtime_prepare
  tb_watch_publish
  add queued
  # Stop the watcher in the revalidation scan for an unlocked admission.
  # The controller must still be able to lock, without its own device scan.
  mkfifo "$T/busy" "$T/release"
  exec {busy}<>"$T/busy" {release}<>"$T/release"
  preempt_scan() {
    local stage=$1 watcher result=0
    (
      tb_inventory() {
        local scan
        scan=$(jq . "$T/inventory")
        if [[ $stage == "initial" || ( $stage == "revalidation" && -f $T/scanned ) ]] ||
          { [[ $stage == "completion" ]] && jq -e '.devices[-2].Status=="authorized"' <<<"$scan" >/dev/null; }; then
          echo scanning >&"$busy"
          read -rt 5 <&"$release" || return 1
        fi
        touch "$T/scanned"
        printf '%s\n' "$scan"
      }
      tb_watch_publish
    ) &
    watcher=$!
    read -rt 5 <&"$busy" || fail "watcher never started $stage scan"
    (
      flock -n -x 9 || fail 'a slow Bolt inventory blocked the suspend lock'
      tb_inventory() { return 1; }
      tb_lock_change lock
      tb_lock_confirm
    ) 9>"$TB_LOCK"
    echo continue >&"$release"
    wait "$watcher" || result=$?
    (( result == 75 )) || fail 'superseded watcher scan did not request fresh reconciliation'
  }
  preempt_scan revalidation
  check '.mode=="locked" and .trusted.initial!=null and .trusted.queued==null' "$TB_RUNTIME/policy.json"
  check '.mode=="locked" and .available' "$TB_RUNTIME/snapshot.json"
  tb_watch_publish
  check '.devices[1].Status=="connected"' "$T/inventory"
  pass 'lock preempts a slow scan and the stale unlocked decision cannot authorize a queued dock'

  touch "$TB_APPROVAL"
  tb_lock_change unlock
  add denied
  tb_watch_publish
  touch "$T/service-failure"
  tb_lock_change lock
  reject tb_lock_confirm
  reject tb_watch_publish
  check '.available==false' "$TB_RUNTIME/snapshot.json"
  check '.mode=="locked" and .trusted.initial!=null and .denied.denied!=null and .admit==[]' "$TB_RUNTIME/policy.json"
  rm "$T/service-failure"
  touch "$T/manager-failure"
  reject tb_lock_confirm
  rm "$T/manager-failure"
  edit '.manager.AuthMode="enabled"'
  reject tb_lock_confirm
  add arrival
  edit '.manager.AuthMode="disabled" | .devices[0].Status="connected"'
  tb_lock_change lock
  tb_lock_confirm
  tb_watch_publish
  check '.available and .mode=="locked"' "$TB_RUNTIME/snapshot.json"
  check '.devices[0].Status=="authorized" and .devices[2].Status=="connected" and .devices[3].Status=="connected"' "$T/inventory"
  tb_lock_change unlock
  check '.devices[2].Status=="connected" and .devices[3].Status=="authorized"' "$T/inventory"
  pass 'Bolt outages freeze trust without confirming protection; recovery preserves prior denials'

  add pending
  mkdir "$TB_SYSFS"/{0-1.0,0-1:1.0,0-1-port2,domain0}
  mv "$TB_SYSFS/0-5" "$TB_SYSFS/12-a0f"
  edit --arg path "$TB_SYSFS/12-a0f" '.devices[4].SysfsPath=$path'
  preempt_scan initial
  add later
  tb_watch_publish
  tb_lock_change lock
  tb_lock_change unlock
  check '.devices[4].Status=="connected" and .devices[5].Status=="authorized"' "$T/inventory"
  check '.trusted.pending==null and .trusted.later!=null and all(.admit[]; .Uid!="pending")' "$TB_RUNTIME/policy.json"
  pass 'kernel snapshot includes hex routes and ignores xdomain services and ports without widening admission'

  add uncertain
  : >"$TB_SYSFS/0-7/unique_id"
  tb_lock_change lock
  plug 7 uncertain
  tb_lock_change unlock
  check '.devices[6].Status=="connected"' "$T/inventory"
  check '.trusted.uncertain==null and .trusted.later!=null' "$TB_RUNTIME/policy.json"
  pass 'an incomplete lock inventory preserves existing trust but grants no uncertain admission'

  rm "$TB_APPROVAL"
  tb_lock_change unlock
  add completed
  add unprocessed
  preempt_scan completion
  check '.mode=="locked" and .trusted.completed!=null and .trusted.unprocessed==null' "$TB_RUNTIME/policy.json"
  edit '.devices[-2] |= (.Status="connected" | .ConnectTime+=1)'
  tb_watch_publish
  check '.devices[-2].Status=="authorized" and .devices[-1].Status=="connected"' "$T/inventory"
  pass 'a completed automatic admission survives lock preemption of the next scan without trusting queued docks'
)
(
  mkdir "$T/late"
  T=$T/late
  TB_STATE=$T/state.json TB_RUNTIME=$T/runtime TB_MARKER=$T/enabled TB_APPROVAL=$T/approval TB_LOCK=$T/root.lock TB_SYSFS=$T/routers
  printf '%s\n' '{"version":1,"enabled":true,"trusted":{},"enrolled":{}}' >"$TB_STATE"
  printf '%s\n' '{"owner":":1.5","manager":{"AuthMode":"disabled"},"domains":[],"devices":[]}' >"$T/inventory"
  touch "$TB_MARKER"
  tb_runtime_prepare
  add delayed
  touch "$T/slow-auth"
  reject tb_watch_publish
  flock -n "$TB_LOCK" true || fail 'the timed-out client retained the transition mutex'
  tb_lock_change lock
  reject tb_lock_confirm
  cat /proc/sys/kernel/random/uuid >"$TB_RUNTIME/generation"
  reject tb_watch_publish
  reject tb_lock_confirm
  check '.mode=="locked" and .trusted=={}' "$TB_RUNTIME/policy.json"
  rm "$T/slow-auth"
  edit '.devices[0].Status="authorized"'
  tb_watch_publish
  tb_lock_confirm
  edit '.devices[0] |= (.Status="connected" | .ConnectTime+=1)'
  tb_watch_publish
  check '.devices[0].Status=="connected"' "$T/inventory"
  pass 'an outstanding Bolt worker prevents lock confirmation across watcher restarts; late success grants no trust'

  tb_lock_change unlock
  touch "$TB_APPROVAL"
  tb_lock_change unlock
  tb_lock_change lock
  add interrupted
  touch "$T/crash"
  result=0
  (tb_lock_change unlock) || result=$?
  (( result == 70 )) || fail 'authorization did not interrupt the unlock'
  rm "$T/crash"
  tb_lock_change lock
  reject tb_lock_confirm
  cat /proc/sys/kernel/random/uuid >"$TB_RUNTIME/generation"
  reject tb_watch_publish
  edit '.devices[1].Status="auth-error"'
  tb_watch_publish
  tb_lock_confirm
  check '.trusted.interrupted==null and .trusted.delayed!=null' "$TB_RUNTIME/policy.json"
  tb_lock_change unlock
  check '.devices[1].Status=="auth-error"' "$T/inventory"
  pass 'a killed unlock cannot grant advance consent; terminal failure clears the barrier without replaying the request'

  # An abandoned request in Bolt's Polkit dispatch can still be "connected".
  # Model its process separately from the owner of the well-known bus name.
  mkfifo "$T/stop"
  exec {stop}<>"$T/stop"
  (read -rt 10 <&"$stop") &
  bolt_pid=$!
  rm "$TB_APPROVAL"
  touch "$T/dispatch-lost"
  reject tb_lock_change unlock
  tb_lock_change lock
  reject tb_lock_confirm
  edit '.devices[1] |= (.Status="authorized" | .ConnectTime+=1)'
  reject tb_watch_publish
  reject tb_lock_confirm
  [[ $(<"$T/restarts") == restart ]] || fail 'ambiguous dispatch did not fence the worker exactly once'
  edit '.owner=":1.8"'
  reject tb_watch_publish
  reject tb_lock_confirm
  echo stop >&"$stop"
  wait "$bolt_pid"
  tb_watch_publish
  tb_lock_confirm
  check '.trusted.interrupted==null and .mode=="locked"' "$TB_RUNTIME/policy.json"
  pass 'an inconclusive dispatch recovers only after the original Bolt worker is gone'

  unset bolt_pid
  rm "$T/dispatch-lost"
  tb_lock_change unlock
  add failed
  touch "$T/auth-failure"
  tb_watch_publish
  rm "$T/auth-failure"
  add abandoned
  (read -rt 10 <&"$stop") &
  bolt_pid=$!
  touch "$T/dispatch-lost"
  reject tb_watch_publish
  echo stop >&"$stop"
  wait "$bolt_pid"
  unset bolt_pid
  rm "$T/dispatch-lost"
  edit '.owner=":1.9"'
  tb_watch_publish
  check '.devices[-2].Status=="auth-error" and .devices[-1].Status=="connected"' "$T/inventory"
  pass 'a later recovery cannot retrigger an earlier failed dock on the same connection'

  add replaced
  tb_properties() {
    edit '.devices[-1].ConnectTime+=1'
    jq -c --arg path "$2" '.devices[] | select(.path==$path)' "$T/inventory"
  }
  tb_watch_publish
  tb_watch_publish
  check '.devices[-1].Status=="authorized"' "$T/inventory"
  check '.trusted.replaced==null and .trusted.interrupted==null' "$TB_RUNTIME/policy.json"
  pass 'neither a replacement at the same Bolt path nor an observed late success can acquire trust'
)
(
  mkdir "$T/default"
  cp "$T/inventory" "$T/default/inventory"
  cp "$TB_STATE" "$T/default/state.json"
  T=$T/default
  TB_SYSFS=$T/routers
  TB_STATE=$T/state.json TB_RUNTIME=$T/runtime TB_MARKER=$T/enabled TB_APPROVAL=$T/approval
  touch "$TB_MARKER"
  tb_runtime_prepare
  tb_lock_change lock
  add dock
  tb_lock_publish
  check '.devices[1].Status=="connected"' "$T/inventory"
  tb_lock_change unlock
  check '.devices[1].Status=="authorized"' "$T/inventory"
  check '.trusted.dock=={Uid:"dock",Name:"Dock",Vendor:"Example",Secure:false}' "$TB_RUNTIME/policy.json"
  check '.trusted=={}' "$TB_STATE"
  edit '.devices[1].Status="disconnected"'
  tb_lock_change lock
  tb_lock_change unlock
  tb_lock_change lock
  edit '.devices[1] |= (.Status="connected" | .ConnectTime=2)'
  tb_lock_publish
  check '.devices[1].Status=="authorized"' "$T/inventory"
  edit '.devices[1] |= (.Status="connected" | .Name="Different dock")'
  tb_lock_publish
  check '.devices[1].Status=="connected"' "$T/inventory"
  edit '.devices[1] |= (.Status="disconnected" | .Name="Dock")'
  rm "$TB_RUNTIME/policy.json"
  tb_runtime_prepare
  tb_lock_change lock
  edit '.devices[1].Status="connected"'
  tb_lock_publish
  check '.devices[1].Status=="connected"' "$T/inventory"
  pass 'default admission survives disconnected locks, keeps identity checks and expires at reboot'

  touch "$T/auth-failure"
  tb_lock_change unlock
  check '.devices[1].Status=="auth-error"' "$T/inventory"
  check '.trusted.dock==null' "$TB_RUNTIME/policy.json"
  add manual
  edit '.devices[2] |= (.Stored=true | .Policy="manual" | .StoreTime=200)'
  rm "$T/auth-failure"
  edit '.devices[1].ConnectTime+=1'
  tb_lock_publish
  check '.devices[1].Status=="authorized" and .devices[2].Status=="connected"' "$T/inventory"
  check '.trusted.dock!=null and .trusted.manual==null' "$TB_RUNTIME/policy.json"
  edit '.devices[2].Status="authorized"'
  tb_lock_publish
  tb_lock_change lock
  edit '.devices[2] |= (.Status="connected" | .ConnectTime=2)'
  tb_lock_publish
  check '.devices[2].Status=="connected"' "$T/inventory"
  tb_lock_change unlock
  pass 'default runtime trust requires successful admission and preserves independent manual restrictions'

  edit '.devices[2].Status="authorized"'
  tb_watch_publish
  touch "$TB_APPROVAL"
  tb_lock_change unlock
  check '.trusted.manual==null and all(.admit[]; .Uid!="manual")' "$TB_RUNTIME/policy.json"
  tb_lock_change lock
  edit '.devices[2] |= (.Status="connected" | .ConnectTime+=1)'
  tb_watch_publish
  check '.devices[2].Status=="connected"' "$T/inventory"
  rm "$TB_APPROVAL"
  tb_lock_change unlock
  check '.devices[2].Status=="connected"' "$T/inventory"
  pass 'external one-time authorization of a manual dock grants no reusable access in either mode'

  add restricted
  edit '.devices[3] |= (.Domain="host" | .Stored=true | .Policy="iommu") | .domains[0].IOMMU=false'
  tb_lock_publish
  check '.devices[3].Status=="connected"' "$T/inventory"
  edit '.domains[0].IOMMU=true'
  tb_lock_publish
  check '.devices[3].Status=="authorized"' "$T/inventory"
  tb_lock_change lock
  edit '.devices[3].Status="connected" | .domains[0].IOMMU=false'
  tb_lock_publish
  check '.devices[3].Status=="connected"' "$T/inventory"
  pass 'IOMMU consent requires protection on the current domain even for a known dock'
)
(
  mkdir "$T/secure-temporary"
  T=$T/secure-temporary
  TB_SYSFS=$T/routers
  TB_STATE=$T/state.json TB_RUNTIME=$T/runtime TB_MARKER=$T/enabled TB_APPROVAL=$T/approval
  printf '%s\n' '{"version":1,"enabled":true,"trusted":{},"enrolled":{}}' >"$TB_STATE"
  printf '%s\n' '{"owner":":1.5","manager":{"AuthMode":"disabled"},"domains":[],"devices":[]}' >"$T/inventory"
  touch "$TB_MARKER"
  tb_runtime_prepare
  add input
  ln -s "$TB_SYSFS/0-1" "$T/device"
  printf '0\n' >"$T/device/authorized"
  : >"$T/device/key"
  edit --arg path "$T/device" --arg inode "$(stat -Lc '%i' "$T/device")" '.devices[0] |= (.Secure=true | .SysfsPath=$path | .inode=$inode)'
  tb_lock_publish
  [[ $(cat "$T/device/authorized") == "1" && $(cat "$T/device/key") =~ ^[0-9a-f]{64}$ ]] || fail 'temporary secure admission did not provision a key'
  key=$(cat "$T/device/key")
  edit '.devices[0].Status="authorized"'
  tb_lock_change lock
  printf '0\n' >"$T/device/authorized"
  : >"$T/device/key"
  edit '.devices[0] |= (.Status="connected" | .ConnectTime=2)'
  tb_lock_publish
  [[ $(cat "$T/device/authorized") == "2" && $(cat "$T/device/key") == $key ]] || fail 'locked temporary reconnect did not challenge with the original key'
  check '.trusted=={} and .enrolled=={}' "$TB_STATE"
  printf '0\n' >"$T/device/authorized"
  edit '.devices[0].Name="Different dock"'
  tb_lock_publish
  [[ $(cat "$T/device/authorized") == "0" ]] || fail 'temporary key admitted a changed identity'
  edit '.devices[0] |= (.Name="Dock" | .Secure=false)'
  tb_lock_publish
  [[ $(cat "$T/device/authorized") == "0" ]] || fail 'temporary key permitted a capability downgrade'
  edit '.devices[0].Secure=true'
  rm -r "$TB_RUNTIME/keys"
  tb_lock_publish
  [[ $(cat "$T/device/authorized") == "0" && ! -e $TB_RUNTIME/keys ]] || fail 'locked reconnect initialized a missing temporary key'
  pass 'temporary secure input reconnects with its boot key without permanent enrollment or key replacement'

  # Simulate an inactive service at unlock: its generation changes only after
  # the transition gives up the lock. A new connection must challenge, never
  # initialize again, even though the earlier admission identity has expired.
  touch "$TB_APPROVAL"
  systemctl() {
    case "$*" in
      "is-active --quiet $TB_SERVICE") [[ -e $T/active ]] ;;
      "start $TB_SERVICE") touch "$T/active" ;;
    esac
  }
  tb_lock_change unlock
  [[ $(<"$T/device/authorized") == "1" ]] || fail 'unlock did not provision the secure dock'
  key=$(<"$T/device/key")
  cat /proc/sys/kernel/random/uuid >"$TB_RUNTIME/generation"
  printf '0\n' >"$T/device/authorized"
  : >"$T/device/key"
  edit '.devices[0].ConnectTime=3'
  tb_watch_publish
  [[ $(<"$T/device/authorized") == "2" && $(<"$T/device/key") == "$key" ]] || fail 'daemon restart lost the admitted boot key'
  check '.trusted=={} and .enrolled=={}' "$TB_STATE"
  pass 'secure unlock admission survives a watcher generation change without permanent enrollment'

  # Kernel not ready on the first attempt. Only a new generation or explicit
  # admission may retry; a changed connection cannot initialize this key.
  for connection in same replacement; do
    TB_RUNTIME=$T/$connection
    mv "$TB_SYSFS/0-1" "$T/unplugged"
    tb_lock_change lock
    mv "$T/unplugged" "$TB_SYSFS/0-1"
    : >"$T/device/key"
    printf '1\n' >"$T/device/authorized"
    tb_lock_change unlock
    check '.failed[0].Uid=="input"' "$TB_RUNTIME/policy.json"
    printf '0\n' >"$T/device/authorized"
    tb_watch_publish
    [[ $(<"$T/device/authorized") == "0" ]] || fail 'failed key provisioning retried on its own event'
    cat /proc/sys/kernel/random/uuid >"$TB_RUNTIME/generation"
    if [[ $connection == "replacement" ]]; then edit '.devices[0].ConnectTime=4'; fi
    tb_watch_publish
    if [[ $connection == "replacement" ]]; then
      [[ $(<"$T/device/authorized") == "0" ]] || fail 'a replacement inherited pending key provisioning'
    else
      [[ $(<"$T/device/authorized") == "1" ]] || fail 'same connection could not retry after a watcher restart'
    fi
  done
  pass 'generation retries are limited to the admitted connection and do not spin'
)
tb_lock_change lock
add locked
tb_lock_publish
check '.devices[1].Status=="connected"' "$T/inventory"
tb_lock_change lock
check '.trusted.locked==null' "$TB_RUNTIME/policy.json"
pass 'lock freezes trust; repeated lock and reconciliation never learn arrivals'
touch "$TB_APPROVAL"
tb_lock_change unlock
check '.devices[1].Status=="authorized"' "$T/inventory"
check '.trusted=={}' "$TB_STATE"
add denied
tb_lock_change unlock
check '.devices[2].Status=="connected"' "$T/inventory"
add pending
# No watcher scan before locking. The last published denial is briefly
# unplugged, and both it and the unseen dock move to new ports while locked.
mv "$TB_SYSFS/0-3" "$T/unplugged"
edit '.devices[2].Status="disconnected"'
tb_lock_change lock
mv "$T/unplugged" "$TB_SYSFS/0-8"
mv "$TB_SYSFS/0-4" "$TB_SYSFS/0-9"
edit --arg root "$TB_SYSFS" '.devices[2] |= (.Status="connected" | .SysfsPath=($root+"/0-8")) |
  .devices[3].SysfsPath=($root+"/0-9")'
add later
tb_lock_change unlock
check '.devices[2].Status=="connected" and .devices[3].Status=="connected" and .devices[4].Status=="authorized"' "$T/inventory"
check '.trusted.pending==null and .trusted.denied==null and .trusted.later!=null' "$TB_RUNTIME/policy.json"
pass 'optional mode admits locked arrivals but not unprocessed or previously denied docks moved to new ports'
edit '.devices[1].Status="disconnected"'
tb_lock_change lock
tb_lock_change unlock
edit '.devices[1] |= (.Status="connected" | .ConnectTime=2)'
tb_lock_publish
check '.devices[1].Status=="authorized"' "$T/inventory"
tb_lock_change lock
tb_lock_change unlock
check '.devices[1].Status=="authorized"' "$T/inventory"
check '.trusted=={}' "$TB_STATE"
pass 'temporary approval survives disconnecting across another lock and unlock'
edit '.devices[1] |= (.Status="connected" | .Name="Different dock")'
tb_lock_publish
check '.devices[1].Status=="connected"' "$T/inventory"
edit '.devices[1].Name="Dock"'
tb_lock_publish
check '.devices[1].Status=="authorized"' "$T/inventory"
pass 'retained temporary approval still requires the same device identity'
identity=$(tb_snapshot | jq -c '.devices[2].identity')
reject tb_lock_approve "$(jq '.inode="reconnected"' <<<"$identity")"
reject tb_lock_approve "$(jq '.owner=":1.6"' <<<"$identity")"
tb_lock_change lock
reject tb_lock_approve "$identity"
tb_lock_change unlock
tb_lock_approve "$identity" >/dev/null
check '.trusted.denied=={Uid:"denied",Name:"Dock",Vendor:"Example",Secure:false}' "$TB_STATE"
check '.enrolled.denied.StoreTime==100' "$TB_STATE"
check '.devices[2].Stored and .devices[2].Status=="authorized" and .devices[2].Policy=="manual"' "$T/inventory"
pass 'permanent approval binds connection/generation and records manual enrollment ownership'
# Secure challenges cannot initialize a replacement key implicitly.
edit '(.devices[2] | .Status="connected" | .Secure=true | .Key="missing") as $d | .devices[2]=$d'
tb_lock_publish
check '.devices[2].Status=="connected"' "$T/inventory"
jq '.trusted.denied.Secure=true' "$TB_STATE" | tb_json_write "$TB_STATE"
edit '.devices[2].Key="have"'
touch "$T/auth-failure"
tb_lock_publish
count=$(wc -l <"$T/operations")
tb_lock_publish
[[ $(wc -l <"$T/operations") == "$count" ]] || fail 'failed authorization loops on its own events'
rm "$T/auth-failure"
edit '.devices[2].ConnectTime+=1'
tb_lock_publish
check '.devices[2].Status=="authorized"' "$T/inventory"
edit '.devices[2].Status="connected" | .devices[2].Secure=false'
tb_lock_publish
check '.devices[2].Status=="connected"' "$T/inventory"
edit '.devices[2].Secure=true'
tb_lock_publish
pass 'secure reconnect requires its saved key and capability; failed challenges do not spin'
saved=$(jq -c .trusted.denied "$TB_STATE")
tb_lock_forget "$saved" >/dev/null
check '.devices[2].Status=="authorized" and .devices[2].Key=="have"' "$T/inventory"
check '.trusted.denied==null' "$TB_STATE"
tb_lock_change lock
check '.trusted.denied==null' "$TB_RUNTIME/policy.json"
tb_lock_change unlock
edit '.devices[2].Status="connected" | .devices[2].inode="another-connection"'
tb_lock_publish
check '.devices[2].Status=="connected"' "$T/inventory"
tb_lock_change lock
tb_lock_change unlock
check '.devices[2].Status=="connected"' "$T/inventory"
reject tb_lock_forget "$saved"
pass 'forget retains the active PCIe connection and keys, but revokes future trust'
# Owned manual records can return to automatic policy only when consent and
# the exact store generation match. Forgotten, external and replaced stay put.
state='{"trusted":{"denied":{"Uid":"denied","Name":"Dock","Vendor":"Example"}},"enrolled":{"denied":{"Uid":"denied","Name":"Dock","Vendor":"Example","StoreTime":100}}}'
handoff=$(tb_inventory | tb_handoff_policies "$state")
jq -e '.policies.denied=="auto"' <<<"$handoff" >/dev/null || fail 'owned record handoff'
edit '.devices[2].StoreTime=101'
handoff=$(tb_inventory | tb_handoff_policies "$state")
[[ $handoff == '{"policies":{},"acls":{}}' ]] || fail 'replacement manual policy changed'
pass 'disable handoff preserves recreated and manually managed Bolt records'
add manual
edit '(.devices[] | select(.Uid=="manual")) |= (.Stored=true | .Policy="manual" | .StoreTime=200)'
rm "$TB_APPROVAL"
tb_lock_change unlock
check 'any(.devices[]; .Uid=="manual" and .Status=="connected")' "$T/inventory"
touch "$TB_APPROVAL"
tb_lock_change unlock
check '.trusted.manual==null' "$TB_RUNTIME/policy.json"
pass 'automatic admission preserves independently restricted manual devices'
tb_lock_change lock
tb_config_write "$TB_CONFIG" disabled
mkdir -p "$TB_RUNTIME/keys"
key_file=$TB_RUNTIME/keys/$(printf recovery | sha256sum)
key_file=${key_file%% *}.json
printf '{"key":"boot-secret"}\n' >"$key_file"
chmod 600 "$key_file"
tb_config_checkpoint
cp "$TB_RUNTIME/policy.json" "$T/frozen"
cp "$key_file" "$T/key-before-recovery"
rm -r "$TB_RUNTIME/keys"
jq '.mode="unlocked" | .trusted={}' "$TB_RUNTIME/policy.json" | tb_json_write "$TB_RUNTIME/policy.json"
rm "$TB_MARKER"
tb_config_restore
cmp -s "$TB_RUNTIME/policy.json" "$T/frozen" || fail 'rollback widened the frozen runtime policy'
cmp -s "$key_file" "$T/key-before-recovery" || fail 'rollback lost the boot key for trusted input'
[[ $(stat -c %a "$TB_RUNTIME/keys") == "700" ]] || fail 'recovered boot keys are not private'
[[ -e $TB_MARKER && ! -e ${TB_STATE%/*}/setup-recovery.json ]] || fail 'rollback did not restore ownership'
pass 'setup/removal recovery restores the frozen policy along with configuration'
tb_config_checkpoint
jq '.boot_id="previous-boot"' "${TB_STATE%/*}/setup-recovery.json" | tb_json_write "${TB_STATE%/*}/setup-recovery.json"
tb_config_restore
tb_runtime_prepare
check '.mode=="unlocked" and .trusted=={}' "$TB_RUNTIME/policy.json"
[[ ! -e $TB_RUNTIME/keys ]] || fail 'recovery revived keys from another boot'
pass 'recovery after reboot expires temporary consent and keys'
(
  tb_runtime_prepare() {
    if ! flock -n "$TB_LOCK" true; then touch "$T/startup-serialized"; fi
    return 1
  }
  reject tb_lock_daemon
  [[ -e $T/startup-serialized ]] || fail 'daemon startup can overwrite a concurrent lock transition'
)
pass 'daemon initialization holds the same real lock as policy transitions'
(
  export TB_TEST_DIR=$T XDG_RUNTIME_DIR=$T/session
  cat >"$T/notify-fixture" <<'BASH'
TB_MARKER=$TB_TEST_DIR/enabled
omarchy-shell() { cat "$TB_TEST_DIR/status"; }
omarchy-notification-wait() {
  [[ ! -e $TB_TEST_DIR/offline ]] || return 1
  if [[ -e $TB_TEST_DIR/lock-during-wait ]]; then echo '{"locked":true}' >"$TB_TEST_DIR/status"; fi
}
omarchy-notification-send() { printf '%s\n' "$*" >>"$TB_TEST_DIR/sent"; }
omarchy-notification-dismiss() { :; }
tb_public_snapshot() {
  [[ -e $TB_TEST_DIR/snapshot ]] || return 1
  cat "$TB_TEST_DIR/snapshot"
}
BASH
  sed "s|source .*thunderbolt-lock.sh.*|source $T/notify-fixture|" "$ROOT/bin/omarchy-thunderbolt-lock-notify" >"$T/notify"
  echo '{"locked":false}' >"$T/status"
  reject bash "$T/notify"
  reject bash "$T/notify"
  [[ $(wc -l <"$T/sent") == 1 ]] || fail 'outage warning absent or repeated'
  printf '%s\n' '{"mode":"approval","devices":[],"warnings":[],"error":""}' >"$T/snapshot"
  bash "$T/notify"
  [[ ! -e $XDG_RUNTIME_DIR/omarchy-thunderbolt-lock-notices/warning ]] || fail 'recovery left a stale warning'
  rm "$T/snapshot"
  reject bash "$T/notify"
  [[ $(wc -l <"$T/sent") == 2 ]] || fail 'subsequent outage was hidden'

  mkdir "$T/notify-bin"
  export PATH="$T/notify-bin:$PATH"
  ln -s "$T/notify" "$T/notify-bin/omarchy-thunderbolt-lock-notify"
  cat >"$T/notify-bin/gdbus" <<'BASH'
#!/bin/bash
echo 'The name org.freedesktop.Notifications is owned by :1.7'
echo 'The name org.freedesktop.Notifications is owned by :1.8'
BASH
  cat >"$T/notify-bin/sleep" <<'BASH'
#!/bin/bash
echo retry >>"$TB_TEST_DIR/retries"
BASH
  chmod +x "$T/notify" "$T/notify-bin/gdbus" "$T/notify-bin/sleep"
  reject "$T/notify" --retry
  [[ $(wc -l <"$T/retries") == 1 && $(wc -l <"$T/sent") == 2 ]] || fail 'persistent outages must stop retrying without duplicate warnings'
  sed -e "s|/etc/omarchy/thunderbolt-lock|$T/bolt|g" -e "s|/etc/omarchy/usb-lock|$T/usb|g" \
    "$ROOT/bin/omarchy-usb-lock-watch" >"$T/watch"
  touch "$T/bolt.enabled" "$T/offline"
  echo '{"mode":"approval","devices":[{"status":"connected","flags":"","identity":"dock"}],"warnings":["controller-unknown"],"error":""}' >"$T/snapshot"
  bash "$T/notify"
  rm "$T/offline"
  sed -i 's/controller-unknown/firmware-open/' "$T/snapshot"
  export OMARCHY_PATH="$T/localized" OMARCHY_LANGUAGE_FILE="$T/language"
  mkdir -p "$OMARCHY_PATH/default/i18n/da"
  ln -s "$ROOT"/default/i18n/{en,locales.json,plural.jq} "$OMARCHY_PATH/default/i18n/"
  echo da >"$OMARCHY_LANGUAGE_FILE"
  jq -n '{"thunderbolt.firmwareOpen":"FIRMWARE-DA"}' >"$OMARCHY_PATH/default/i18n/da/cli.json"
  touch "$T/lock-during-wait"
  bash "$T/watch" --notifications
  [[ $(wc -l <"$T/sent") == 2 ]] || fail 'late Thunderbolt notices appeared over the lock'
  rm "$T/lock-during-wait"
  echo '{"locked":false}' >"$T/status"
  bash "$T/watch" --notifications
  [[ $(wc -l <"$T/sent") == 4 ]] && grep -q 'FIRMWARE-DA' "$T/sent" &&
    grep -q omarchy-thunderbolt-lock-review "$T/sent" || fail 'Notifications return must deliver the latest warning and pending dock once'
  touch "$T/offline"
  sed -i 's/"dock"/"other dock"/' "$T/snapshot"
  bash "$T/notify"
  rm "$T/offline"
  bash "$T/watch" --notifications
  [[ $(wc -l <"$T/sent") == 5 ]] || fail 'a pending-only snapshot missed during reload must be rescanned on owner return'
  pass 'Thunderbolt rescans firmware warnings and approvals when Notifications returns'
)
pass 'notification outages warn once, retry, and clear on recovery'
for entry in omarchy-thunderbolt-lock-admin omarchy-thunderbolt-lock-approve omarchy-thunderbolt-lock-daemon; do
  sed -e "s|source /usr/bin/omarchy-security-functions|source $ROOT/bin/omarchy-security-functions|" \
    -e 's|source /usr/share/omarchy/install/helpers/thunderbolt-lock.sh|exit 126|' "$ROOT/bin/$entry" >"$T/entry"
  chmod 755 "$T/entry"
  printf 'set -p\n' >"$T/decoy"
  reject env BASH_ENV="$T/decoy" /usr/bin/bash "$T/entry" -p
  printf 'touch "%s"\n' "$T/injected" >"$T/startup"
  reject env BASH_ENV="$T/startup" "$T/entry"
  [[ ! -e $T/injected ]] || fail 'privileged startup injection'
done
pass 'all Bolt root entrypoints reject unsafe Bash startup'
