#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
mise_log="$test_tmp/mise"
mkdir -p "$mock_bin" "$test_home/.local/bin" "$test_home/.cargo/bin"

cat >"$mock_bin/mise" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_MISE_LOG"
SH
chmod +x "$mock_bin/mise"

export HOME="$test_home"
export OMARCHY_TEST_MISE_LOG="$mise_log"
export PATH="$mock_bin:$ROOT/bin:$PATH"

touch "$test_home/.local/bin/uv" "$test_home/.local/bin/uvx" "$test_home/.cargo/bin/uv"
: >"$mise_log"
bash "$ROOT/bin/omarchy-remove-dev-env" python >/dev/null
grep -Fx 'uninstall python --all' "$mise_log" >/dev/null || fail "Python removal uninstalls mise Python"
grep -Fx 'rm -g python' "$mise_log" >/dev/null || fail "Python removal removes the global Python declaration"
grep -q 'uv' "$mise_log" && fail "Python removal does not remove the independent uv tool"
[[ -e $test_home/.local/bin/uv && -e $test_home/.local/bin/uvx && -e $test_home/.cargo/bin/uv ]] ||
  fail "Python removal preserves uv commands"
pass "Python removal preserves the default uv tool"

printf '#!/bin/bash\n' >"$mock_bin/omarchy-pkg-add-curated"
chmod +x "$mock_bin/omarchy-pkg-add-curated"
profile_skills="$test_home/.hermes/profiles/work/skills"
mkdir -p "$test_home/.claude/skills" "$test_home/.agents/skills" "$profile_skills"
ln -s /custom/skill "$test_home/.agents/skills/blood"
bash "$ROOT/bin/omarchy-install-dev-env" blood >/dev/null
[[ -L $test_home/.claude/skills/blood && -L $profile_skills/blood ]] ||
  fail "Blood install links its skill into every harness, Hermes profiles included"
bash "$ROOT/bin/omarchy-remove-dev-env" blood >/dev/null
[[ ! -L $test_home/.claude/skills/blood && ! -L $profile_skills/blood ]] || fail "Blood removal removes the skill links Omarchy made"
[[ $(readlink "$test_home/.agents/skills/blood") == "/custom/skill" ]] || fail "Blood removal preserves the user's own skill"
pass "Blood links its skill into every harness, and removal takes only those links"
