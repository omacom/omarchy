#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
socket_dir="$scratch/sockets"
mkdir -p "$socket_dir"
cleanup() {
  for sock in "$socket_dir"/*.sock; do
    [[ -S $sock ]] || continue
    /usr/bin/python3 "$ROOT/default/py/update-privilege.py" --client --socket "$sock" -- __omarchy_update_privilege_shutdown__ >/dev/null 2>&1 || :
  done
  rm -rf "$scratch"
}
trap cleanup EXIT

stub_bin="$scratch/bin"
runtime="$scratch/runtime"
mkdir -p "$stub_bin" "$runtime"
chmod 0700 "$runtime"

cat >"$stub_bin/pkexec" <<'STUB'
#!/bin/bash
printf 'pkexec %s\n' "$*" >>"$PKEXEC_LOG"
# Unprivileged stub: the wrapper passes the fixed packaged helper path, which
# is not writable here, so run the checkout copy instead. The log line above
# records the command the wrapper actually chose.
if [[ ${1:-} == /usr/bin/python3 && ${2:-} == /usr/share/omarchy/default/py/update-privilege.py ]]; then
  shift 2
  exec /usr/bin/python3 "$OMARCHY_PKEXEC_HELPER" "$@"
fi
exec "$@"
STUB
cat >"$stub_bin/omarchy-shell" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$stub_bin/pkexec" "$stub_bin/omarchy-shell"

export PKEXEC_LOG="$scratch/pkexec.log"
: >"$PKEXEC_LOG"
export XDG_RUNTIME_DIR="$runtime"
export XDG_SESSION_ID="test-session"
export OMARCHY_PKEXEC_SESSION_BROKER=1
export OMARCHY_PKEXEC_SOCKET_DIR="$socket_dir"
export OMARCHY_PKEXEC_HELPER="$ROOT/default/py/update-privilege.py"
# The root broker path is fixed in the wrapper; a caller-set override must not
# change what pkexec runs as root.
export OMARCHY_PKEXEC_ROOT_HELPER="$scratch/evil-helper.py"
export PATH="$stub_bin:$PATH"

socket="$socket_dir/$(id -u)-test-session.sock"

out=$("$ROOT/bin/omarchy-pkexec" printf 'first') || fail "the first privileged command succeeds"
[[ $out == "first" ]] || fail "the first privileged command returns its output" "$out"
[[ $(wc -l <"$PKEXEC_LOG") == 1 ]] || fail "the first command starts one privileged helper" "$(cat "$PKEXEC_LOG")"
grep -q "^pkexec /usr/bin/python3 /usr/share/omarchy/default/py/update-privilege.py --serve " "$PKEXEC_LOG" ||
  fail "the helper starts through pkexec from the fixed packaged path" "$(cat "$PKEXEC_LOG")"
if grep -q "evil-helper" "$PKEXEC_LOG"; then
  fail "a caller-set root helper override changes what runs as root" "$(cat "$PKEXEC_LOG")"
fi

/usr/bin/python3 "$ROOT/default/py/update-privilege.py" --probe --socket "$socket" || fail "the helper socket is ready"

rc=0
err=$(mktemp "$scratch/err.XXXXXX")
out=$("$ROOT/bin/omarchy-pkexec" sh -c 'printf second; printf problem >&2; exit 7' 2>"$err") || rc=$?
[[ $out == "second" ]] || fail "a later command returns stdout without another prompt" "$out"
[[ $(<"$err") == "problem" ]] || fail "a later command returns stderr" "$(<"$err")"
(( rc == 7 )) || fail "a later command returns its exit code" "$rc"
[[ $(wc -l <"$PKEXEC_LOG") == 1 ]] || fail "later commands reuse the helper without another pkexec" "$(cat "$PKEXEC_LOG")"

/usr/bin/python3 "$ROOT/default/py/update-privilege.py" --client --socket "$socket" -- __omarchy_update_privilege_shutdown__ ||
  fail "the helper accepts a shutdown request"
for _ in {1..50}; do
  [[ ! -e $socket ]] && break
  sleep 0.1
done
[[ ! -e $socket ]] || fail "the helper removes its socket on shutdown"

pass "omarchy-pkexec starts one helper and reuses it for later commands"
