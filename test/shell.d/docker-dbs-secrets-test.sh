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

creds="$HOME/.config/omarchy/docker-dbs/mysql.env"
[[ -f $creds ]] || fail "mysql setup writes a credential file" "$creds"
grep -Eq '^MYSQL_ROOT_PASSWORD=.+$' "$creds" ||
  fail "mysql credential file contains a generated password" "$(cat "$creds")"
[[ $(stat -c '%a' "$creds") == 600 ]] ||
  fail "mysql credential file is mode 600" "$(stat -c '%a' "$creds")"
[[ -s $log ]] || fail "mysql setup invoked docker" "$(cat "$log")"
grep -Fq -- '--env-file' "$log" || fail "mysql setup passes credentials through an env file" "$(cat "$log")"
grep -Fq 'MYSQL_ALLOW_EMPTY_PASSWORD' "$log" && fail "mysql setup still allows an empty password" "$(cat "$log")"
pass "mysql setup keeps the generated password out of docker arguments"
