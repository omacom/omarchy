echo "Move development containers to rootless Docker"

# Only the explicit preflight decisions below may release the updater with a
# pending transfer. EX_TEMPFAIL from a tool (especially after claim) is fatal.
set -E
trap 'if (( $? == 75 )); then exit 1; fi' ERR
preflight() {
  "$@" || exit "$?"
}

preflight bash "$OMARCHY_PATH/default/once/check-legacy.sh"

migration_uid=$(id -u)
migration_user=$(id -un)
if (( migration_uid == 0 )); then
  echo "Run this migration as the desktop user" >&2
  exit 1
fi

export XDG_RUNTIME_DIR="/run/user/$migration_uid"
export DBUS_SESSION_BUS_ADDRESS="unix:path=$XDG_RUNTIME_DIR/bus"
if ! systemctl --user show-environment >/dev/null; then
  manager_state=$(systemctl show "user@$migration_uid.service" --property=ActiveState --value)
  if [[ $manager_state == "inactive" ]]; then
    echo "Log in as $migration_user and rerun omarchy-migrate. Rootful Docker has not been changed." >&2
    exit 75
  fi
  echo "Could not contact $migration_user's systemd user manager. Check the session before retrying." >&2
  exit 1
fi

remove_legacy_docker_group() {
  local groups
  groups=$(id -nG "$migration_user") || return 1
  if [[ " $groups " == *" docker "* ]]; then
    sudo /usr/bin/gpasswd -d "$migration_user" docker >/dev/null
    omarchy-state set reboot-required
  fi
}

# A second invocation by the same account could otherwise race destination
# creation and let one rollback disturb the other's transfer.
exec {migration_lock_fd}>"$XDG_RUNTIME_DIR/omarchy-rootless-docker-migration.lock"
/usr/bin/flock -n -E 99 "$migration_lock_fd" || {
  (( $? == 99 )) || exit 1
  echo "Another rootless Docker migration is running for $migration_user. Let it finish, then rerun omarchy-migrate." >&2
  exit 75
}

# Check ownership before touching either engine. Repeat under the same root
# lock at claim time, since another account may finish preflight first. An
# authenticated, positive result is required even for an absent marker.
machine_migration_state() {
  local state
  state=$(sudo /usr/bin/python3 - "$1" "$migration_uid" "$migration_user" <<'PY'
import fcntl
import os
from pathlib import Path
import re
import stat
import sys


def trusted(path, kind):
    try:
        metadata = path.lstat()
    except FileNotFoundError:
        return False
    if not kind(metadata.st_mode) or metadata.st_uid != 0 or metadata.st_mode & 0o022:
        raise SystemExit(f"unsafe rootless Docker machine state: {path}")
    return True


def migration_state(action, uid, name):
    root = Path("/var/lib/omarchy/rootless-docker")
    root.parent.mkdir(mode=0o755, exist_ok=True)
    if not trusted(root.parent, stat.S_ISDIR):
        raise SystemExit("missing rootless Docker machine-state parent")
    parent_fd = os.open(root.parent, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
    try:
        root.mkdir(mode=0o755, exist_ok=True)
        os.fsync(parent_fd)
    finally:
        os.close(parent_fd)
    if not trusted(root, stat.S_ISDIR):
        raise SystemExit("missing rootless Docker machine-state directory")
    lock_fd = os.open("/run/lock/omarchy-rootless-docker-owner.lock",
                      os.O_CREAT | os.O_RDWR | os.O_NOFOLLOW, 0o600)
    with os.fdopen(lock_fd, "w") as lock:
        metadata = os.fstat(lock.fileno())
        if not stat.S_ISREG(metadata.st_mode) or metadata.st_uid != 0 or metadata.st_mode & 0o022:
            raise SystemExit("unsafe rootless Docker owner lock")
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            return "busy"
        if trusted(root / "enabled", stat.S_ISREG):
            return "complete"
        owner = root / "migration-owner"
        expected = f"{uid}:{name}\n"
        if trusted(owner, stat.S_ISREG):
            recorded = owner.read_text()
            if not re.fullmatch(r"[1-9][0-9]*:[^:\n\0]+\n", recorded):
                raise SystemExit("invalid rootless Docker migration owner")
            if recorded != expected:
                return "other"
        elif action == "claim":
            temporary = root / f".migration-owner.{os.getpid()}"
            fd = os.open(temporary, os.O_CREAT | os.O_EXCL | os.O_WRONLY | os.O_NOFOLLOW, 0o600)
            with os.fdopen(fd, "w") as output:
                output.write(expected)
                output.flush()
                os.fsync(output.fileno())
            temporary.replace(owner)
        if action == "claim":
            directory_fd = os.open(root, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
            try:
                os.fsync(directory_fd)
            finally:
                os.close(directory_fd)
        return "pending"


print(migration_state(*sys.argv[1:]))
PY
  ) || exit 1
  case "$state" in
    complete)
      if [[ $1 == "claim" ]]; then
        echo "Another account finished the shared transfer. Rerun omarchy-migrate to initialize this account." >&2
        exit 75
      fi
      machine_migration_complete=1
      ;;
    pending) machine_migration_complete=0 ;;
    other)
      echo "Another account owns the rootful Docker transfer. Finish omarchy-migrate there, then rerun omarchy-migrate here." >&2
      exit 75
      ;;
    busy)
      echo "Another Docker transfer is checking the shared store. Let it finish, then rerun omarchy-migrate." >&2
      exit 75
      ;;
    *) echo "Could not verify rootless Docker machine state." >&2; exit 1 ;;
  esac
}

machine_migration_state check
target_was_active=0
if systemctl --user is-active --quiet docker.service; then
  target_was_active=1
else
  # Inactive, or not installed yet. Never start or stop an unverified unit
  # when the connection to the account manager itself has failed.
  active_status=$?
  if (( active_status != 3 && active_status != 4 )); then
    echo "Could not determine the current rootless Docker service state." >&2
    exit 1
  fi
fi

omarchy-pkg-add docker-rootless-extras rootlesskit slirp4netns fuse-overlayfs

# Allocate a nonoverlapping subordinate-ID range before the rootless daemon can
# open its store. The root lock also serializes simultaneous user migrations.
sudo /usr/bin/bash -euo pipefail -c '
  # This absolute path is intentional: privileged migration code must come
  # from the root-owned package tree, never a caller-controlled checkout.
  source /usr/share/omarchy/install/helpers/rootless-docker.sh
  rootless_docker_ensure_subids "$1"
' bash "$migration_user"

rootless_state="$HOME/.local/state/omarchy/rootless-docker"
migrator="$OMARCHY_PATH/default/docker/rootless/migrate.py"
mkdir -p "$HOME/.config/docker" "$rootless_state"
if [[ ! -e $HOME/.config/docker/daemon.json ]]; then
  install -m 0644 "$OMARCHY_PATH/config/docker/daemon.json" "$HOME/.config/docker/daemon.json"
fi

check_target_policy() {
  local status=0
  /usr/bin/python3 "$migrator" --check-target-policy || status=$?
  (( status )) || return 0

  if (( target_was_active )); then
    echo "The active rootless daemon and its workloads were left running." >&2
  else
    systemctl --user stop docker.service || return 1
  fi
  if (( status == 75 )); then
    echo "Rootful Docker is unchanged. Restore Omarchy's rootless daemon policy and rerun omarchy-migrate." >&2
  fi
  return "$status"
}

# An active rootless daemon can already host unrelated development workloads.
# Prove its live policy before touching the unit when this account will migrate
# the shared rootful store; a rejected migration must not restart those apps.
if (( target_was_active == 1 && machine_migration_complete == 0 )); then
  preflight check_target_policy
fi

systemctl --user daemon-reload
# A global user-unit enablement would start this daemon for secondary accounts
# before their subordinate IDs and per-user daemon config exist. Enable only
# this initialized account and clear any early start-limit failure. Preserve an
# existing daemon and its workloads; only start a daemon that was inactive.
if systemctl --user is-failed --quiet docker.service; then
  systemctl --user reset-failed docker.service
fi
if (( target_was_active == 0 )); then
  systemctl --user start docker.service
fi
target_host="unix://$XDG_RUNTIME_DIR/docker.sock"
if ! /usr/bin/docker --host "$target_host" info >/dev/null; then
  if (( target_was_active == 0 )); then
    systemctl --user stop docker.service >/dev/null 2>&1 || true
  fi
  echo "Rootless Docker did not start. Rootful Docker has not been changed." >&2
  exit 1
fi

enable_rootless_docker() {
  systemctl --user enable docker.service
  export DOCKER_HOST="$target_host"
  systemctl --user set-environment DOCKER_HOST="$DOCKER_HOST"
  dbus-update-activation-environment --systemd DOCKER_HOST
  install -m 0600 /dev/null "$rootless_state/enabled"
}

# Completion of the shared rootful-store migration is machine-wide. Later
# accounts only need their own rootless daemon and marker; they must never
# inspect or claim the retained recovery copies owned by the first account.
if (( machine_migration_complete == 1 )); then
  remove_legacy_docker_group
  enable_rootless_docker
  echo "Rootless Docker is ready for $migration_user. The machine-wide rootful recovery store was left untouched."
  exit 0
fi

# Recheck after any start and before the first rootful source operation. If this
# invocation started an incompatible daemon, restore its original inactive
# lifecycle rather than leaving an unexpected user service behind.
preflight check_target_policy

listener_verifier=/usr/share/omarchy/default/docker/rootless/rootful-listeners.py

restrict_rootful_socket() {
  local main_pid socket_owner socket_path
  main_pid=$(sudo /usr/bin/systemctl show docker.service --property MainPID --value) || return 1
  [[ $main_pid =~ ^[1-9][0-9]*$ ]] || return 1
  socket_path="/proc/$main_pid/root/run/docker.sock"
  sudo /usr/bin/test -S "$socket_path" || return 1
  sudo /usr/bin/setfacl -b "$socket_path" || return 1
  sudo /usr/bin/chown root:root "$socket_path" || return 1
  sudo /usr/bin/chmod 0600 "$socket_path" || return 1
  socket_owner=$(sudo /usr/bin/stat -Lc '%u:%g:%a' "$socket_path") || return 1
  if [[ $socket_owner != "0:0:600" ]]; then
    echo "The rootful Docker socket could not be restricted to root. This migration remains pending." >&2
    return 1
  fi
}

verify_rootful_listeners() {
  local main_pid verifier_mode verified_host
  sudo /usr/bin/test -f "$listener_verifier" || return 1
  # Do not dereference symlinks: their mode cannot match the packaged 0644.
  verifier_mode=$(sudo /usr/bin/stat -c '%u:%g:%a' "$listener_verifier") || return 1
  if [[ $verifier_mode != "0:0:644" ]]; then
    echo "The packaged rootful Docker listener verifier is not trusted. This migration remains pending." >&2
    return 1
  fi
  main_pid=$(sudo /usr/bin/systemctl show docker.service --property MainPID --value) || return 1
  [[ $main_pid =~ ^[1-9][0-9]*$ ]] || return 1
  verified_host=$(sudo /usr/bin/python3 "$listener_verifier" "$main_pid") || {
    # Once socket restriction starts, a changed policy is a cutover failure.
    if (( $? == 75 )) && [[ ${1:-} == "--preflight" ]]; then
      echo "Rootless Docker transfer remains pending. Resolve the rootful daemon policy above and rerun omarchy-migrate." >&2
      return 75
    fi
    return 1
  }
  if [[ $verified_host != "unix:///proc/$main_pid/root/run/docker.sock" ]]; then
    echo "The packaged rootful Docker listener verifier returned an invalid endpoint." >&2
    return 1
  fi
  source_host=$verified_host
  export OMARCHY_ROOTFUL_DOCKER_HOST="$source_host"
}

verify_rootful_socket_unit() {
  local socket_group socket_listen socket_mode socket_user
  socket_user=$(sudo /usr/bin/systemctl show docker.socket --property=SocketUser --value) || return 1
  socket_group=$(sudo /usr/bin/systemctl show docker.socket --property=SocketGroup --value) || return 1
  socket_mode=$(sudo /usr/bin/systemctl show docker.socket --property=SocketMode --value) || return 1
  socket_listen=$(sudo /usr/bin/systemctl show docker.socket --property=Listen --value) || return 1
  [[ -n $socket_user && -n $socket_group && $socket_mode =~ ^[0-7]{4}$ && -n $socket_listen ]] || return 1
  if [[ $socket_user != "root" || $socket_group != "root" || $socket_mode != "0600" ||
    $socket_listen != "/run/docker.sock (Stream)" ]]; then
    echo "The rootful Docker socket has custom overrides. Review the root-only socket policy and rerun omarchy-migrate." >&2
    if [[ ${1:-} == "--preflight" ]]; then return 75; fi
    return 1
  fi
}

# Inspect through the verified endpoint before changing the live socket, group
# or Windows VM. A rejected project must keep its existing access and lifecycle.
sudo /usr/bin/systemctl daemon-reload
preflight verify_rootful_socket_unit --preflight
sudo /usr/bin/systemctl start docker.socket docker.service
preflight verify_rootful_listeners --preflight
sudo /usr/bin/docker --host "$source_host" info >/dev/null

# A killed runtime-limit probe is journaled before it starts and uses a bounded,
# auto-removing container. Clear any such verified probe before taking the
# machine-wide source inventory so it can never be mistaken for a workload.
preflight /usr/bin/python3 "$migrator" --cleanup-probes
docker_inventory=$(sudo /usr/bin/docker --host "$source_host" ps -a --no-trunc --format '{{.ID}} {{.Names}}' | sort)
container_names=()
windows_id=""
while read -r container_id container_name; do
  [[ -n $container_id ]] || continue
  if [[ $container_name == "omarchy-windows" ]]; then
    windows_id=$container_id
  else
    container_names+=("$container_name")
  fi
done <<<"$docker_inventory"

if (( ${#container_names[@]} )); then
  preflight /usr/bin/python3 "$migrator" --preflight "${container_names[@]}"
fi

# Confirm the existing VM belongs to this account, including a legacy Compose
# definition, before claiming the machine or changing anybody's socket access.
preflight /usr/bin/omarchy-windows-vm __migration-preflight "${windows_id:--}"
machine_migration_state claim
verify_rootful_socket_unit
verify_rootful_listeners
claimed_inventory=$(sudo /usr/bin/docker --host "$source_host" ps -a --no-trunc --format '{{.ID}} {{.Names}}' | sort)
if [[ $claimed_inventory != "$docker_inventory" ]]; then
  echo "The rootful Docker inventory changed before cutover. Review both stores before retrying." >&2
  exit 1
fi

# Prevent new unprivileged clients. The daemon restart below revokes accepted
# connections only after we have quiesced and journaled the complete batch.
restrict_rootful_socket
verify_rootful_listeners
remove_legacy_docker_group

# Securing a legacy VM can recreate it with a new ID. No other member of the
# inventory may change, and a name alone never establishes the VM exemption.
/usr/bin/omarchy-windows-vm __migration-secure
secured_inventory=$(sudo /usr/bin/docker --host "$source_host" ps -a --no-trunc --format '{{.ID}} {{.Names}}' | sort)
if [[ $(sed '/ omarchy-windows$/d' <<<"$secured_inventory") != "$(sed '/ omarchy-windows$/d' <<<"$docker_inventory")" ]]; then
  echo "Rootful Docker containers changed after preflight. Review the inventory and rerun omarchy-migrate." >&2
  exit 1
fi
docker_inventory=$secured_inventory
windows_id=$(awk '$2 == "omarchy-windows" {print $1}' <<<"$docker_inventory")
if [[ -n $windows_id ]]; then
  /usr/bin/python3 "$migrator" --check-windows "$windows_id"
fi

if [[ -n $windows_id ]]; then
  windows_arg=$windows_id
else
  windows_arg="-"
fi

# A systemd restart invalidates the namespace-bound endpoint, even if a
# subsequent command fails before we get a chance to query the new daemon.
rebind_rootful_docker() {
  restrict_rootful_socket || return 1
  verify_rootful_socket_unit || return 1
  verify_rootful_listeners || return 1
}

quiesced_recovery_pending=1
recover_quiesced_on_failure() {
  local status=$?
  trap - EXIT
  # No failure after cutover starts is a safe preflight deferral.
  if (( status == 75 )); then
    status=1
  fi
  if (( status != 0 && quiesced_recovery_pending == 1 )); then
    unset source_host OMARCHY_ROOTFUL_DOCKER_HOST
    if ! verify_rootful_socket_unit || ! sudo /usr/bin/systemctl start docker.socket docker.service ||
      ! rebind_rootful_docker; then
      echo "Rootful Docker could not be verified for recovery. Workloads remain journaled; inspect Docker before retrying." >&2
    elif ! /usr/bin/python3 "$migrator" --restore-quiesced-all "$windows_arg" "${container_names[@]}"; then
      echo "Some rootful workloads could not be restored; their recovery journals were retained." >&2
    fi
  fi
  exit "$status"
}
trap recover_quiesced_on_failure EXIT
/usr/bin/python3 "$migrator" --quiesce-all "$windows_arg" "${container_names[@]}"

# All source restart policies and lifecycle intent are durable before this
# restart. Stopping the daemon closes rootful connections accepted before the
# socket became root-only; those clients cannot reconnect afterward.
verify_rootful_listeners
unset source_host OMARCHY_ROOTFUL_DOCKER_HOST
sudo /usr/bin/systemctl restart docker.service
sudo /usr/bin/systemctl start docker.socket
rebind_rootful_docker

revoked_inventory=$(sudo /usr/bin/docker --host "$source_host" ps -a --no-trunc --format '{{.ID}} {{.Names}}' | sort)
if [[ $revoked_inventory != "$docker_inventory" ]]; then
  echo "Rootful Docker containers changed while access was being revoked. Workloads remain journaled for recovery." >&2
  exit 1
fi

if [[ -n $windows_id ]]; then
  /usr/bin/python3 "$migrator" --check-windows "$windows_id"
  /usr/bin/python3 "$migrator" --restore-windows "$windows_id"
fi

if (( ${#container_names[@]} )); then
  /usr/bin/python3 "$migrator" --check "${container_names[@]}"
  # The transfer process repeats preflight before its own rollback handler.
  # Keep the shell safety net until that process has returned successfully.
  /usr/bin/python3 "$migrator" "${container_names[@]}"
fi
quiesced_recovery_pending=0
if (( ${#container_names[@]} )); then
  /usr/bin/python3 "$migrator" --check-completed "${container_names[@]}"
fi

latest_inventory=$(sudo /usr/bin/docker --host "$source_host" ps -a --no-trunc --format '{{.ID}} {{.Names}}' | sort)
if [[ $latest_inventory != "$docker_inventory" ]]; then
  echo "Rootful Docker containers changed during migration. Both stores were retained; review them and rerun." >&2
  exit 1
fi

# Only now are all development sources verified recovery copies. Retire
# always-on startup without stopping Windows, including on a later retry
# after a deferred Quattro upgrade. Keep authenticated socket activation.
sudo /usr/bin/systemctl enable docker.socket
sudo /usr/bin/systemctl disable docker.service

sudo /usr/bin/touch /var/lib/omarchy/rootless-docker/enabled
sudo /usr/bin/chown root:root /var/lib/omarchy/rootless-docker/enabled
sudo /usr/bin/chmod 0644 /var/lib/omarchy/rootless-docker/enabled
sudo /usr/bin/python3 - <<'PY'
import os


path = "/var/lib/omarchy/rootless-docker/enabled"
descriptor = os.open(path, os.O_RDONLY | os.O_NOFOLLOW)
try:
    os.fsync(descriptor)
finally:
    os.close(descriptor)
directory = os.open(os.path.dirname(path), os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
try:
    os.fsync(directory)
finally:
    os.close(directory)
PY
enable_rootless_docker

echo "Rootless Docker is ready. Rootful development containers remain stopped as recovery copies; Windows stays on authenticated rootful Docker."
