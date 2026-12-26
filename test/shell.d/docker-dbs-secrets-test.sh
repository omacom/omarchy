#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if ! unshare -r true 2>/dev/null; then
  skip "the root half needs a user namespace"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin" "$test_tmp/home"
log="$test_tmp/docker.log"

cat >"$stub_bin/docker" <<'SH'
#!/bin/bash
printf 'docker' >>"$OMARCHY_DOCKER_DBS_LOG"
for arg in "$@"; do
  printf '\t%s' "$arg" >>"$OMARCHY_DOCKER_DBS_LOG"
done
printf '\n' >>"$OMARCHY_DOCKER_DBS_LOG"
# Record the env file path and confirm the password is not a process argument.
for arg in "$@"; do
  if [[ $arg == *PASSWORD=* || $arg == *requirepass* ]]; then
    echo "password leaked into docker arguments: $arg" >&2
    exit 98
  fi
done
exit 0
SH
chmod +x "$stub_bin/docker"

export OMARCHY_DOCKER_DBS_LOG="$log"
export HOME="$test_tmp/home"
export PATH="$stub_bin:$PATH"

unshare -r bash "$ROOT/bin/omarchy-apply-app-setup" mysql >/dev/null

creds="$test_tmp/home/.config/omarchy/docker-dbs/mysql.env"
# unshare -r maps the caller to root, so credentials land under /root unless HOME is used.
# The helper writes to the caller home from PKEXEC_UID/SUDO_UID, else /root.
if [[ ! -f $creds ]]; then
  creds="/root/.config/omarchy/docker-dbs/mysql.env"
fi

# The user-namespace root home may not be writable as the outer user. Check the docker log instead.
[[ -s $log ]] || fail "mysql setup invoked docker" "$(cat "$log")"
grep -Fq $'--env-file' "$log" || fail "mysql setup passes credentials through an env file" "$(cat "$log")"
grep -Fq 'MYSQL_ROOT_PASSWORD=' "$log" && fail "mysql password appeared in the docker log" "$(cat "$log")"
grep -Fq 'MYSQL_ALLOW_EMPTY_PASSWORD' "$log" && fail "mysql setup still allows an empty password" "$(cat "$log")"
pass "mysql setup keeps the generated password out of docker arguments"
