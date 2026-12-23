#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

for command in git jq; do require_command "$command"; done

test_tmp=$(mktemp -d)
trap 'rm -rf -- "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin" "$test_tmp/package/resources" "$test_tmp/share" "$test_tmp/seed"

# Upstream as a setup finds it: the packaged release, then a newer main.
commit() {
  git -C "$1" -c user.name=Test -c user.email=test@example.invalid commit -q --allow-empty -m "$2"
}
git -C "$test_tmp/seed" init -q -b main
commit "$test_tmp/seed" release
release_commit=$(git -C "$test_tmp/seed" rev-parse HEAD)
commit "$test_tmp/seed" newer-main
printf '{"branch":"main","commit":"%s"}\n' "$release_commit" >"$test_tmp/package/resources/install-stamp.json"
touch "$test_tmp/share/runtime.patch"

# Upstream's installer only records that it was reached, and with what. It sets
# nothing up, so a run that reaches it still ends without a runtime.
cat >"$test_tmp/share/install.sh" <<'MOCK'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_ROOT/install-args"
MOCK
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/omarchy-pkg-present"
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/bin/omarchy-hw-aarch64"
chmod +x "$test_tmp/bin/"*

# The actual script, with only the package's system paths pointed at the fixture.
sed -e "s|/opt/hermes-desktop|$test_tmp/package|g" -e "s|/usr/share/hermes-desktop|$test_tmp/share|g" \
  "$ROOT/bin/omarchy-install-hermes-cli" >"$test_tmp/install-hermes-cli"

# What a setup that stopped after cloning leaves: a clean checkout of upstream's
# main and nothing else, last touched long enough ago that no setup is at work.
stopped_setup() {
  test_home="$test_tmp/$1"
  runtime="$test_home/.hermes/hermes-agent"
  mkdir -p "$test_home/.hermes"
  git clone -q "file://$test_tmp/seed" "$runtime"
  rm -f "$test_tmp/install-args"
}
settle() {
  find "$runtime/.git" -exec touch -d '10 minutes ago' {} +
}
run_cli() {
  HOME="$test_home" HERMES_HOME="$test_home/.hermes" OMARCHY_TEST_ROOT="$test_tmp" PATH="$test_tmp/bin:$PATH" \
    bash "$test_tmp/install-hermes-cli" --now >"$test_tmp/output" 2>&1
}

stopped_setup abandoned
settle
run_cli || true
[[ -f $test_tmp/install-args ]] || fail "a clean checkout left by a stopped setup reaches the installer" "$(cat "$test_tmp/output")"
grep -qxF -- "$release_commit" "$test_tmp/install-args" && grep -qxF -- --force-commit "$test_tmp/install-args" ||
  fail "the stopped setup's checkout is set up from the packaged release" "$(cat "$test_tmp/install-args")"
pass "a clean checkout left by a stopped setup is set up from the packaged release"

stopped_setup own-commit
commit "$runtime" mine
own_commit=$(git -C "$runtime" rev-parse HEAD)
settle
run_cli && fail "a checkout holding the user's own commit is refused"
[[ ! -e $test_tmp/install-args ]] || fail "the user's own commit never reaches the installer" "$(cat "$test_tmp/install-args")"
grep -q "Hermes setup is incomplete" "$test_tmp/output" || fail "the refusal says the setup is incomplete" "$(cat "$test_tmp/output")"
[[ $(git -C "$runtime" rev-parse HEAD) == "$own_commit" ]] || fail "the user's own commit is left checked out"
pass "a checkout holding the user's own commit is still refused"
