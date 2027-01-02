#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

unset "${!MISE_@}" "${!__MISE_@}" XDG_DATA_HOME ROCM_PATH

run_bootstrap() {
  local shell_bin="$1"
  local bootstrap="$2"
  local home="$3"
  local path_value="$4"

  shell_bin=$(command -v "$shell_bin")
  HOME="$home" PATH="$path_value" "$shell_bin" -c '
    . "$1"
    printf "%s\n%s\n" "$OMARCHY_PATH" "$PATH"
  ' sh "$bootstrap"
}

assert_path_first() {
  local path_value="$1"
  local entry="$2"
  local description="$3"

  [[ ${path_value%%:*} == "$entry" ]] || fail "$description" "expected first PATH entry: $entry\nactual PATH: $path_value"
  pass "$description"
}

assert_path_present() {
  local path_value="$1"
  local entry="$2"
  local description="$3"

  case ":$path_value:" in
    *":$entry:"*) pass "$description" ;;
    *) fail "$description" "PATH does not contain $entry in $path_value" ;;
  esac
}

tmpdir=$(mktemp -d)
trap 'chmod -R u+rwx "$tmpdir" 2>/dev/null || true; rm -rf "$tmpdir"' EXIT

home="$tmpdir/home"
mkdir -p "$tmpdir/active/bin" "$tmpdir/active/default/bash" "$tmpdir/active/default/hypr" "$tmpdir/unrelated/bin"
: >"$tmpdir/active/default/bash/env-bootstrap"
: >"$tmpdir/active/default/hypr/bootstrap.lua"
: >"$tmpdir/active/default/hypr/omarchy.lua"

# Test against a copy so the test controls /etc/omarchy.conf and /opt/rocm without mutating
# or reading the host's, since every AMD install has /opt/rocm/bin.
bootstrap="$tmpdir/env-bootstrap"
sed "s#/etc/omarchy.conf#$tmpdir/omarchy.conf#g; s#/opt/rocm#$tmpdir/rocm#g" "$ROOT/default/bash/env-bootstrap" >"$bootstrap"

printf 'export OMARCHY_PATH="/usr/share/omarchy"\n' >"$tmpdir/omarchy.conf"
mapfile -t default_result < <(run_bootstrap bash "$bootstrap" "$home" "$tmpdir/unrelated/bin:/usr/bin")
default_path=${default_result[1]}

[[ ${default_result[0]} == /usr/share/omarchy ]] || fail "env-bootstrap resolves default OMARCHY_PATH" "actual: ${default_result[0]}"
pass "env-bootstrap resolves default OMARCHY_PATH"
assert_path_present "$default_path" "$tmpdir/unrelated/bin" "env-bootstrap preserves PATH entries in default mode"
[[ :$default_path: == *":$tmpdir/unrelated/bin:$home/.local/share/mise/shims:$home/.local/bin:/usr/bin:"* ]] ||
  fail "env-bootstrap puts mise shims and ~/.local/bin just ahead of system binaries" "actual PATH: $default_path"
pass "env-bootstrap puts mise shims and ~/.local/bin just ahead of system binaries, behind what the parent put first"
assert_path_first "$default_path" "$home/.local/state/omarchy/agent-accounts/bin" "env-bootstrap puts the account dispatchers ahead of inherited tool binaries"

printf 'export OMARCHY_PATH="%s"\n' "$tmpdir/active" >"$tmpdir/omarchy.conf"
mapfile -t linked_result < <(run_bootstrap bash "$bootstrap" "$home" "$tmpdir/unrelated/bin:/usr/bin")
linked_path=${linked_result[1]}

[[ ${linked_result[0]} == "$tmpdir/active" ]] || fail "env-bootstrap resolves linked OMARCHY_PATH" "actual: ${linked_result[0]}"
pass "env-bootstrap resolves linked OMARCHY_PATH"
assert_path_first "$linked_path" "$home/.local/state/omarchy/agent-accounts/bin" "env-bootstrap keeps account dispatchers first in linked mode"
assert_path_present "$linked_path" "$tmpdir/active/bin" "env-bootstrap includes the active checkout bin in linked mode"
assert_path_present "$linked_path" "$tmpdir/unrelated/bin" "env-bootstrap preserves unrelated PATH entries in linked mode"

mapfile -t linked_duplicate_result < <(run_bootstrap bash "$bootstrap" "$home" "$tmpdir/active/bin:/usr/bin:$home/.local/share/mise/shims:$home/.local/bin")
linked_duplicate_path=${linked_duplicate_result[1]}
[[ $linked_duplicate_path == "$home/.local/state/omarchy/agent-accounts/bin:$tmpdir/active/bin:$home/.local/share/mise/shims:$home/.local/bin:/usr/bin" ]] || fail "env-bootstrap does not duplicate PATH entries" "actual PATH: $linked_duplicate_path"
pass "env-bootstrap does not duplicate PATH entries"

# An empty PATH must not produce empty entries (a bare ":" means the cwd)
mapfile -t empty_path_result < <(run_bootstrap bash "$bootstrap" "$home" "")
empty_path=${empty_path_result[1]}
[[ $empty_path == "$home/.local/state/omarchy/agent-accounts/bin:$tmpdir/active/bin:$home/.local/share/mise/shims:$home/.local/bin" ]] || fail "env-bootstrap builds a clean PATH from an empty one" "actual PATH: $empty_path"
pass "env-bootstrap builds a clean PATH from an empty one"

if command -v zsh >/dev/null 2>&1; then
  mapfile -t zsh_result < <(run_bootstrap zsh "$bootstrap" "$home" "$tmpdir/unrelated/bin:/usr/bin")
  zsh_path=${zsh_result[1]}
  assert_path_first "$zsh_path" "$home/.local/state/omarchy/agent-accounts/bin" "env-bootstrap works when sourced by zsh"
  assert_path_present "$zsh_path" "$tmpdir/unrelated/bin" "env-bootstrap zsh mode preserves unrelated PATH entries"
  [[ :$zsh_path: == *":$home/.local/share/mise/shims:$home/.local/bin:/usr/bin:"* ]] || fail "env-bootstrap puts mise shims and ~/.local/bin ahead of system binaries under zsh" "actual PATH: $zsh_path"
fi

mapfile -t repeated_result < <(run_bootstrap bash "$bootstrap" "$home" "$linked_duplicate_path")
[[ ${repeated_result[1]} == "$linked_duplicate_path" ]] || fail "repeated bootstrap leaves the dispatcher path unchanged"
pass "repeated bootstrap leaves the dispatcher path unchanged"

# mise's command wrappers did the dispatch once; a session from then still has
# their directory on PATH, and it goes.
mapfile -t retired_result < <(run_bootstrap bash "$bootstrap" "$home" "$home/.local/share/mise/command-wrappers/bin:/usr/bin")
[[ :${retired_result[1]}: != *":$home/.local/share/mise/command-wrappers/bin:"* ]] ||
  fail "env-bootstrap drops mise's old command wrappers" "${retired_result[1]}"
pass "env-bootstrap drops mise's old command wrappers"

# A parent agent or mise activation may have put real tool bins before the
# dispatcher directory when it was already present. Move the existing entry rather than skip it.
inherited_path="$tmpdir/managed/bin:$home/.local/state/omarchy/agent-accounts/bin:/usr/bin"
mapfile -t reordered_result < <(run_bootstrap bash "$bootstrap" "$home" "$inherited_path")
[[ ${reordered_result[1]} == "$home/.local/state/omarchy/agent-accounts/bin:$tmpdir/active/bin:$tmpdir/managed/bin:$home/.local/share/mise/shims:$home/.local/bin:/usr/bin" ]] ||
  fail "bootstrap moves existing dispatchers ahead of inherited managed tool paths without duplication" "${reordered_result[1]}"
pass "bootstrap moves existing dispatchers ahead of inherited managed tool paths without duplication"

# Once ROCm is installed, its commands' directory is appended, once,
# with ROCM_PATH set as rocm-core's login-shell profile script sets it.
mkdir -p "$tmpdir/rocm/bin"
rocm_expected="$home/.local/state/omarchy/agent-accounts/bin:$tmpdir/active/bin:$home/.local/share/mise/shims:$home/.local/bin:/usr/bin:$tmpdir/rocm/bin"
mapfile -t rocm_result < <(run_bootstrap bash "$bootstrap" "$home" "/usr/bin")
[[ ${rocm_result[1]} == "$rocm_expected" ]] || fail "env-bootstrap appends /opt/rocm/bin when ROCm is installed" "actual PATH: ${rocm_result[1]}"
pass "env-bootstrap appends /opt/rocm/bin when ROCm is installed"
mapfile -t rocm_duplicate_result < <(run_bootstrap bash "$bootstrap" "$home" "/usr/bin:$tmpdir/rocm/bin")
[[ ${rocm_duplicate_result[1]} == "$rocm_expected" ]] || fail "env-bootstrap does not duplicate /opt/rocm/bin" "actual PATH: ${rocm_duplicate_result[1]}"
pass "env-bootstrap does not duplicate /opt/rocm/bin"
rocm_path=$(HOME="$home" PATH=/usr/bin bash -c '. "$1"; printf "%s" "$ROCM_PATH"' sh "$bootstrap")
[[ $rocm_path == "$tmpdir/rocm" ]] || fail "env-bootstrap sets ROCM_PATH when ROCm is installed" "actual: $rocm_path"
pass "env-bootstrap sets ROCM_PATH when ROCm is installed"
rm -rf "$tmpdir/rocm"

# A dev-linked checkout that is missing, incomplete, or inside another user's
# 0700 home directory must fall back to /usr/share/omarchy rather than breaking
# login, and must drop any inherited stale checkout bin from PATH.
printf 'export OMARCHY_PATH="%s"\n' "$tmpdir/missing" >"$tmpdir/omarchy.conf"
mapfile -t missing_result < <(run_bootstrap bash "$bootstrap" "$home" "$tmpdir/missing/bin:/usr/bin")
[[ ${missing_result[0]} == /usr/share/omarchy ]] ||
  fail "env-bootstrap falls back to /usr/share/omarchy when linked checkout is missing" "actual: ${missing_result[0]}"
[[ :${missing_result[1]}: != *":$tmpdir/missing/bin:"* ]] ||
  fail "env-bootstrap strips an inherited missing checkout bin from PATH" "actual PATH: ${missing_result[1]}"
mapfile -t missing_sh_result < <(run_bootstrap /bin/sh "$bootstrap" "$home" "$tmpdir/missing/bin:/usr/bin")
[[ ${missing_sh_result[0]} == /usr/share/omarchy && :${missing_sh_result[1]}: != *":$tmpdir/missing/bin:"* ]] ||
  fail "env-bootstrap falls back and strips stale PATH under /bin/sh" "actual: ${missing_sh_result[*]}"
if "$ROOT/bin/omarchy-cmd-present" dash; then
  mapfile -t missing_dash_result < <(run_bootstrap dash "$bootstrap" "$home" "$tmpdir/missing/bin:/usr/bin")
  [[ ${missing_dash_result[0]} == /usr/share/omarchy && :${missing_dash_result[1]}: != *":$tmpdir/missing/bin:"* ]] ||
    fail "env-bootstrap falls back and strips stale PATH under dash" "actual: ${missing_dash_result[*]}"
fi
pass "env-bootstrap falls back to /usr/share/omarchy and strips stale PATH when linked checkout is missing"

# Partial checkout missing default/hypr/bootstrap.lua must also fall back.
mkdir -p "$tmpdir/partial/bin" "$tmpdir/partial/default/bash"
: >"$tmpdir/partial/default/bash/env-bootstrap"
printf 'export OMARCHY_PATH="%s"\n' "$tmpdir/partial" >"$tmpdir/omarchy.conf"
mapfile -t partial_result < <(run_bootstrap bash "$bootstrap" "$home" "$tmpdir/partial/bin:/usr/bin")
[[ ${partial_result[0]} == /usr/share/omarchy && :${partial_result[1]}: != *":$tmpdir/partial/bin:"* ]] ||
  fail "env-bootstrap falls back when default/hypr/bootstrap.lua is missing" "actual: ${partial_result[*]}"
pass "env-bootstrap falls back when essential checkout startup files are missing"

# omarchy-dev-status mirrors env-bootstrap fallback and handles unreadable conf.
dev_status="$tmpdir/omarchy-dev-status"
sed "s#/etc/omarchy.conf#$tmpdir/omarchy.conf#g" "$ROOT/bin/omarchy-dev-status" >"$dev_status"
chmod +x "$dev_status"

printf 'export OMARCHY_PATH="%s"\n' "$tmpdir/partial" >"$tmpdir/omarchy.conf"
status_partial=$(OMARCHY_PATH=/usr/share/omarchy "$dev_status")
[[ $status_partial == *"falling back to /usr/share/omarchy"* && $status_partial != *"Reboot to settle it."* ]] ||
  fail "omarchy-dev-status reports fallback without mismatch when checkout is incomplete" "$status_partial"
pass "omarchy-dev-status reports fallback for inaccessible or incomplete checkouts"

# Empty /etc/omarchy.conf resets any inherited checkout and strips its bin/.
: >"$tmpdir/omarchy.conf"
mapfile -t empty_conf_result < <(OMARCHY_PATH="$tmpdir/active" run_bootstrap bash "$bootstrap" "$home" "$tmpdir/active/bin:/usr/bin")
status_empty=$(OMARCHY_PATH=/usr/share/omarchy "$dev_status")
[[ ${empty_conf_result[0]} == /usr/share/omarchy && :${empty_conf_result[1]}: != *":$tmpdir/active/bin:"* ]] ||
  fail "env-bootstrap resets inherited OMARCHY_PATH and strips stale bin when omarchy.conf is empty" "actual: ${empty_conf_result[*]}"
[[ $status_empty == *"dev-link: inactive"* && $status_empty != *"Reboot to settle it."* ]] ||
  fail "omarchy-dev-status treats empty omarchy.conf as inactive packaged default" "$status_empty"
pass "empty omarchy.conf consistently falls back to /usr/share/omarchy and strips inherited bin"

if (( EUID != 0 )); then
  mkdir -p "$tmpdir/private/checkout/bin" "$tmpdir/private/checkout/default/bash" "$tmpdir/private/checkout/default/hypr"
  : >"$tmpdir/private/checkout/default/bash/env-bootstrap"
  : >"$tmpdir/private/checkout/default/hypr/bootstrap.lua"
  : >"$tmpdir/private/checkout/default/hypr/omarchy.lua"
  chmod 000 "$tmpdir/private"
  printf 'export OMARCHY_PATH="%s"\n' "$tmpdir/private/checkout" >"$tmpdir/omarchy.conf"
  mapfile -t private_result < <(run_bootstrap bash "$bootstrap" "$home" "$tmpdir/private/checkout/bin:/usr/bin")
  [[ ${private_result[0]} == /usr/share/omarchy ]] ||
    fail "env-bootstrap falls back to /usr/share/omarchy when linked checkout is unreachable" "actual: ${private_result[0]}"
  [[ :${private_result[1]}: != *":$tmpdir/private/checkout/bin:"* ]] ||
    fail "env-bootstrap strips an unreachable checkout bin from PATH" "actual PATH: ${private_result[1]}"
  if "$ROOT/bin/omarchy-cmd-present" zsh; then
    mapfile -t private_zsh_result < <(run_bootstrap zsh "$bootstrap" "$home" "$tmpdir/private/checkout/bin:/usr/bin")
    [[ ${private_zsh_result[0]} == /usr/share/omarchy && :${private_zsh_result[1]}: != *":$tmpdir/private/checkout/bin:"* ]] ||
      fail "env-bootstrap falls back to /usr/share/omarchy under zsh when linked checkout is unreachable" "actual: ${private_zsh_result[*]}"
  fi
  chmod 700 "$tmpdir/private"

  # Inaccessible bin/, unreadable env-bootstrap, or unreadable bootstrap.lua must also fall back.
  chmod 000 "$tmpdir/private/checkout/bin"
  mapfile -t nobin_result < <(run_bootstrap bash "$bootstrap" "$home" "$tmpdir/private/checkout/bin:/usr/bin")
  chmod 700 "$tmpdir/private/checkout/bin"
  [[ ${nobin_result[0]} == /usr/share/omarchy && :${nobin_result[1]}: != *":$tmpdir/private/checkout/bin:"* ]] ||
    fail "env-bootstrap falls back when checkout bin/ is not traversable" "actual: ${nobin_result[*]}"

  chmod 000 "$tmpdir/private/checkout/default/bash/env-bootstrap"
  mapfile -t noboot_result < <(run_bootstrap bash "$bootstrap" "$home" "$tmpdir/private/checkout/bin:/usr/bin")
  chmod 644 "$tmpdir/private/checkout/default/bash/env-bootstrap"
  [[ ${noboot_result[0]} == /usr/share/omarchy && :${noboot_result[1]}: != *":$tmpdir/private/checkout/bin:"* ]] ||
    fail "env-bootstrap falls back when default/bash/env-bootstrap is unreadable" "actual: ${noboot_result[*]}"

  chmod 000 "$tmpdir/private/checkout/default/hypr/bootstrap.lua"
  mapfile -t nolua_result < <(run_bootstrap bash "$bootstrap" "$home" "$tmpdir/private/checkout/bin:/usr/bin")
  chmod 644 "$tmpdir/private/checkout/default/hypr/bootstrap.lua"
  [[ ${nolua_result[0]} == /usr/share/omarchy && :${nolua_result[1]}: != *":$tmpdir/private/checkout/bin:"* ]] ||
    fail "env-bootstrap falls back when default/hypr/bootstrap.lua is unreadable" "actual: ${nolua_result[*]}"

  # Unreadable /etc/omarchy.conf must fall back cleanly and strip any inherited checkout bin from PATH.
  chmod 000 "$tmpdir/omarchy.conf"
  mapfile -t unconf_result < <(OMARCHY_PATH="$tmpdir/active" run_bootstrap bash "$bootstrap" "$home" "$tmpdir/active/bin:/usr/bin")
  mapfile -t unconf_sh_result < <(OMARCHY_PATH="$tmpdir/active" run_bootstrap /bin/sh "$bootstrap" "$home" "$tmpdir/active/bin:/usr/bin")
  status_unconf=$(OMARCHY_PATH=/usr/share/omarchy "$dev_status")
  chmod 644 "$tmpdir/omarchy.conf"
  [[ ${unconf_result[0]} == /usr/share/omarchy && :${unconf_result[1]}: != *":$tmpdir/active/bin:"* ]] ||
    fail "env-bootstrap falls back and strips inherited checkout bin when /etc/omarchy.conf is unreadable" "actual: ${unconf_result[*]}"
  [[ ${unconf_sh_result[0]} == /usr/share/omarchy && :${unconf_sh_result[1]}: != *":$tmpdir/active/bin:"* ]] ||
    fail "env-bootstrap falls back and strips inherited checkout bin under /bin/sh when /etc/omarchy.conf is unreadable" "actual: ${unconf_sh_result[*]}"
  [[ $status_unconf == *"not readable by this user; falling back to /usr/share/omarchy"* ]] ||
    fail "omarchy-dev-status reports unreadable /etc/omarchy.conf without aborting" "$status_unconf"

  pass "env-bootstrap and omarchy-dev-status handle unreadable checkout, startup files, and config"
fi

# Interactive shell startup caches static starship/zoxide init output keyed by
# binary fingerprint (invalidating on both newer and older-timestamp replacements)
# and lazy-loads bash_completion on first completion request.
init_bin="$tmpdir/init-bin"
init_cache="$tmpdir/init-cache"
init_calls="$tmpdir/init-calls"
mkdir -p "$init_bin"
cat >"$init_bin/starship" <<'SH'
#!/bin/bash
echo "starship $*" >>"$OMARCHY_TEST_INIT_CALLS"
if [[ $1 == "prompt" && $2 == "--continuation" ]]; then
  printf '%s' "${OMARCHY_TEST_PS2:-.. }"
  exit 0
fi
if [[ $1 == "time" ]]; then
  echo 1234567890000
  exit 0
fi
cat <<EOF
OMARCHY_TEST_STARSHIP=v1
starship_preexec() { STARSHIP_START_TIME=\$($0 time); }
starship_precmd() { STARSHIP_END_TIME=\$($0 time); }
if [[ "\${PS0-}" != *"starship_preexec_ps0"* ]]; then
    PS0='\${STARSHIP_START_TIME:\$((STARSHIP_START_TIME="\$(starship_preexec_ps0)",STARSHIP_PREEXEC_READY=0,0)):0}'"\${PS0-}"
fi
STARSHIP_START_TIME=\$($0 time)
PS2="\$($0 prompt --continuation)"
EOF
SH
cat >"$init_bin/zoxide" <<'SH'
#!/bin/bash
echo "zoxide $*" >>"$OMARCHY_TEST_INIT_CALLS"
echo 'OMARCHY_TEST_ZOXIDE=v1'
SH
cat >"$init_bin/mise" <<'SH'
#!/bin/bash
echo "mise $*" >>"$OMARCHY_TEST_INIT_CALLS"
esc_sq() {
  local s="$1" sq="'" esc="'\\''"
  printf "'%s'" "${s//"$sq"/$esc}"
}
shims_dir="${MISE_SHIMS_DIR:-${XDG_DATA_HOME:+$XDG_DATA_HOME/mise/shims}}"
shims_dir="${shims_dir:-$OMARCHY_TEST_MISE_TOOL_BIN}"
if [[ $1 == "activate" ]]; then
  cnf_auto_install=1
  cfg_dir="${MISE_CONFIG_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/mise}"
  cfg_dir="${cfg_dir/#\~\//$HOME/}"
  sys_dir="${MISE_SYSTEM_CONFIG_DIR:-}"
  sys_dir="${sys_dir/#\~\//$HOME/}"
  global_cfg="${MISE_GLOBAL_CONFIG_FILE:-}"
  global_cfg="${global_cfg/#\~\//$HOME/}"
  cfg_files=()
  if [[ -n ${MISE_CONFIG_FILE:-} ]]; then
    cfg_files+=("${MISE_CONFIG_FILE/#\~\//$HOME/}")
  elif [[ -n $global_cfg ]]; then
    cfg_files+=("$global_cfg")
  else
    cfg_files+=(
      "$cfg_dir/config.toml"
      "$cfg_dir/config.local.toml"
      "$cfg_dir/mise.toml"
      "$cfg_dir/mise.local.toml"
    )
    if [[ -d $cfg_dir/conf.d ]]; then
      shopt -s nullglob
      cfg_files+=("$cfg_dir/conf.d"/*.toml)
      shopt -u nullglob
    fi
    if [[ -f $cfg_dir/miserc.toml ]] && grep -q 'env = \["prod"\]' "$cfg_dir/miserc.toml"; then
      cfg_files+=("$cfg_dir/config.prod.toml")
    fi
    if [[ -n ${MISE_ENV:-} ]]; then
      IFS=, read -ra envs <<<"$MISE_ENV"
      for env_name in "${envs[@]}"; do
        cfg_files+=("$cfg_dir/config.${env_name}.toml")
      done
    fi
  fi
  if [[ -n $sys_dir && -d $sys_dir ]]; then
    shopt -s nullglob
    cfg_files+=("$sys_dir"/*.toml)
    if [[ -d $sys_dir/conf.d ]]; then
      cfg_files+=("$sys_dir/conf.d"/*.toml)
    fi
    shopt -u nullglob
  fi
  for cfg_file in "${cfg_files[@]}"; do
    if [[ -f $cfg_file ]] && grep -q 'not_found_auto_install = false' "$cfg_file"; then
      cnf_auto_install=0
    fi
  done
  printf 'export __MISE_ORIG_PATH=%s\n' "$(esc_sq "$PATH")"
  if [[ :$PATH: == *":$shims_dir:"* ]]; then
    if [[ $PATH == "$shims_dir":* || $PATH == "$shims_dir" ]]; then
      printf 'export PATH=%s\n' "$(esc_sq "$PATH")"
    else
      p=":$PATH:"
      p="${p//":$shims_dir:"/:}"
      p="${p#:}"
      p="${p%:}"
      printf 'export PATH=%s\n' "$(esc_sq "$shims_dir${p:+:$p}")"
    fi
  else
    printf 'export PATH=%s\n' "$(esc_sq "$shims_dir${PATH:+:$PATH}")"
  fi
  cat <<'EOF'
_mise_hook() {
  eval "$(mise hook-env -s bash "$@")"
}
if [[ "$(declare -p PROMPT_COMMAND 2>/dev/null)" == "declare -a"* ]]; then
  PROMPT_COMMAND=(_mise_hook "${PROMPT_COMMAND[@]}")
else
  PROMPT_COMMAND="_mise_hook${PROMPT_COMMAND:+;$PROMPT_COMMAND}"
fi
_mise_hook --force
EOF
  if (( cnf_auto_install )); then
    cat <<'EOF'
if [ -n "$(declare -f command_not_found_handle)" ]; then
  :
fi
command_not_found_handle() { return 127; }
EOF
  fi
elif [[ $1 == "hook-env" ]]; then
  if [[ -n ${OMARCHY_TEST_MISE_HOOK_PREPEND-1} ]]; then
    if [[ :$PATH: != *":$OMARCHY_TEST_MISE_TOOL_BIN:"* ]]; then
      printf 'export PATH=%s\n' "$(esc_sq "$OMARCHY_TEST_MISE_TOOL_BIN${PATH:+:$PATH}")"
    fi
  fi
  if [[ -n ${OMARCHY_TEST_MISE_STARSHIP_CONFIG:-} ]]; then
    printf 'export STARSHIP_CONFIG=%s\n' "$(esc_sq "$OMARCHY_TEST_MISE_STARSHIP_CONFIG")"
  fi
fi
SH
chmod +x "$init_bin/starship" "$init_bin/zoxide" "$init_bin/mise"
mkdir -p "$tmpdir/mise-tool/bin"
starship_cfg="$tmpdir/starship.toml"
printf 'add_newline = true\n' >"$starship_cfg"

run_init() {
  HOME="$home" TERM=xterm-256color XDG_CACHE_HOME="$init_cache" OMARCHY_PATH="$ROOT" \
    STARSHIP_CONFIG="$starship_cfg" OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" \
    OMARCHY_TEST_INIT_CALLS="$init_calls" PATH="$home/.local/state/omarchy/agent-accounts/bin:$init_bin:/usr/bin" \
    bash --norc -ic 'source "$OMARCHY_PATH/default/bash/init"; printf "%s:%s:%s:%s\n" "${OMARCHY_TEST_STARSHIP:-}" "${OMARCHY_TEST_ZOXIDE:-}" "$PS2" "${PATH%%:*}"' 2>/dev/null
}

mkdir -p "$home"
cd "$home"

[[ $(run_init) == "v1:v1:.. :$home/.local/state/omarchy/agent-accounts/bin" ]] ||
  fail "first interactive shell populates starship and zoxide init caches and preserves agent-accounts precedence" "$(run_init)"
: >"$init_calls"
[[ $(run_init) == "v1:v1:.. :$home/.local/state/omarchy/agent-accounts/bin" ]] ||
  fail "subsequent interactive shell loads cached init scripts with baked PS2 and agent-accounts first on PATH"
! grep -q '^starship ' "$init_calls" || fail "cached starship init avoids re-executing starship (including time and continuation)" "$(<"$init_calls")"
! grep -q '^zoxide ' "$init_calls" || fail "cached zoxide init avoids re-executing zoxide" "$(<"$init_calls")"
! grep -q '^mise activate' "$init_calls" || fail "cached mise init avoids re-executing mise activate" "$(<"$init_calls")"

# Cached mise init preserves each shell's own PATH and __MISE_ORIG_PATH, and bypasses cache when __MISE_DIFF is set
: >"$init_calls"
extra_path_out=$(HOME="$home" TERM=xterm-256color XDG_CACHE_HOME="$init_cache" OMARCHY_PATH="$ROOT" \
  STARSHIP_CONFIG="$starship_cfg" OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" \
  OMARCHY_TEST_INIT_CALLS="$init_calls" \
  PATH="$home/.local/state/omarchy/agent-accounts/bin:$tmpdir/extra/bin:$init_bin:/usr/bin" \
  bash --norc -ic 'source "$OMARCHY_PATH/default/bash/init"; printf "%s|%s\n" "$__MISE_ORIG_PATH" "$PATH"' 2>/dev/null)
[[ $extra_path_out == *":$tmpdir/extra/bin:"*"|"*":$tmpdir/extra/bin:"* ]] ||
  fail "cached mise init preserves caller PATH and __MISE_ORIG_PATH" "$extra_path_out"
! grep -q '^mise activate' "$init_calls" ||
  fail "cached mise init serves different PATH without re-running mise activate" "$(<"$init_calls")"

: >"$init_calls"
__MISE_DIFF=active run_init >/dev/null
grep -q '^mise activate bash$' "$init_calls" ||
  fail "nested shell with __MISE_DIFF bypasses mise init cache" "$(<"$init_calls")"

# Inherited __MISE_ORIG_PATH without __MISE_DIFF also bypasses mise init cache
: >"$init_calls"
__MISE_ORIG_PATH="/usr/bin" run_init >/dev/null
grep -q '^mise activate bash$' "$init_calls" ||
  fail "inherited __MISE_ORIG_PATH without __MISE_DIFF bypasses mise init cache" "$(<"$init_calls")"

# Newline in PATH bypasses mise init cache cleanly without corrupting cache
: >"$init_calls"
nl_path=$'/tmp/bad\nline:'"$home/.local/state/omarchy/agent-accounts/bin:$init_bin:/usr/bin"
nl_out=$(HOME="$home" TERM=xterm-256color XDG_CACHE_HOME="$init_cache" OMARCHY_PATH="$ROOT" \
  STARSHIP_CONFIG="$starship_cfg" OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" \
  OMARCHY_TEST_INIT_CALLS="$init_calls" PATH="$nl_path" \
  bash --norc -ic 'source "$OMARCHY_PATH/default/bash/init"; printf "%s" "${__MISE_ORIG_PATH:-}"' 2>/dev/null)
[[ $nl_out == "$nl_path" ]] ||
  fail "newline in PATH preserves __MISE_ORIG_PATH on bypass" "$nl_out"
grep -q '^mise activate bash$' "$init_calls" ||
  fail "newline in PATH bypasses mise init cache" "$(<"$init_calls")"

# Project-local mise.toml in PWD or ancestor directory bypasses global mise cache
local_proj="$tmpdir/local-proj/sub"
mkdir -p "$local_proj"
printf '[tools]\n' >"$tmpdir/local-proj/mise.toml"
: >"$init_calls"
(cd "$local_proj" && run_init >/dev/null)
grep -q '^mise activate bash$' "$init_calls" ||
  fail "project-local mise.toml in ancestor directory bypasses mise init cache" "$(<"$init_calls")"

# Shell 1 populating cache with shims already first on PATH -> Shell 2 without shims (and vice-versa)
shims_cache="$tmpdir/shims-cache"
shims_dir="$tmpdir/shims-test/bin"
mkdir -p "$shims_dir"
: >"$init_calls"
s1_path=$(HOME="$home" XDG_CACHE_HOME="$shims_cache" OMARCHY_PATH="$ROOT" \
  MISE_SHIMS_DIR="$shims_dir" OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" \
  OMARCHY_TEST_MISE_HOOK_PREPEND="" OMARCHY_TEST_INIT_CALLS="$init_calls" \
  PATH="$shims_dir:$init_bin:/usr/bin" \
  bash --norc -c 'source "$OMARCHY_PATH/default/bash/init"; printf "%s\n" "$PATH"' 2>/dev/null)
grep -q '^mise activate bash$' "$init_calls" ||
  fail "shell 1 populates mise cache when shims are already first on PATH" "$(<"$init_calls")"
[[ $s1_path == "$home/.local/state/omarchy/agent-accounts/bin:$shims_dir:$init_bin:/usr/bin" ]] ||
  fail "shell 1 does not duplicate shims already first on PATH" "$s1_path"

: >"$init_calls"
s2_path=$(HOME="$home" XDG_CACHE_HOME="$shims_cache" OMARCHY_PATH="$ROOT" \
  MISE_SHIMS_DIR="$shims_dir" OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" \
  OMARCHY_TEST_MISE_HOOK_PREPEND="" OMARCHY_TEST_INIT_CALLS="$init_calls" \
  PATH="$init_bin:/usr/bin" \
  bash --norc -c 'source "$OMARCHY_PATH/default/bash/init"; printf "%s\n" "$PATH"' 2>/dev/null)
! grep -q '^mise activate' "$init_calls" ||
  fail "shell 2 reuses mise cache populated by shell 1" "$(<"$init_calls")"
[[ $s2_path == "$home/.local/state/omarchy/agent-accounts/bin:$shims_dir:$init_bin:/usr/bin" ]] ||
  fail "shell 2 without shims still receives shims from cache populated by shell 1" "$s2_path"

rm -rf "$shims_cache"
: >"$init_calls"
s3_path=$(HOME="$home" XDG_CACHE_HOME="$shims_cache" OMARCHY_PATH="$ROOT" \
  MISE_SHIMS_DIR="$shims_dir" OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" \
  OMARCHY_TEST_MISE_HOOK_PREPEND="" OMARCHY_TEST_INIT_CALLS="$init_calls" \
  PATH="$init_bin:/usr/bin" \
  bash --norc -c 'source "$OMARCHY_PATH/default/bash/init"; printf "%s\n" "$PATH"' 2>/dev/null)
[[ $s3_path == "$home/.local/state/omarchy/agent-accounts/bin:$shims_dir:$init_bin:/usr/bin" ]] ||
  fail "shell 3 without shims populates cache cleanly" "$s3_path"
: >"$init_calls"
s4_path=$(HOME="$home" XDG_CACHE_HOME="$shims_cache" OMARCHY_PATH="$ROOT" \
  MISE_SHIMS_DIR="$shims_dir" OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" \
  OMARCHY_TEST_MISE_HOOK_PREPEND="" OMARCHY_TEST_INIT_CALLS="$init_calls" \
  PATH="$init_bin:$shims_dir:/usr/bin" \
  bash --norc -c 'source "$OMARCHY_PATH/default/bash/init"; printf "%s\n" "$PATH"' 2>/dev/null)
! grep -q '^mise activate' "$init_calls" ||
  fail "shell 4 with shims already on PATH reuses mise cache" "$(<"$init_calls")"
[[ $s4_path == "$home/.local/state/omarchy/agent-accounts/bin:$shims_dir:$init_bin:/usr/bin" ]] ||
  fail "shell 4 deduplicates existing shims entry without duplicating it" "$s4_path"

# Single quote and space in caller PATH, XDG_DATA_HOME, and MISE_SHIMS_DIR
sq_cache="$tmpdir/sq-cache"
sq_caller_bin="$tmpdir/caller's dir/bin"
sq_data_home="$tmpdir/data's home"
sq_shims_dir="$tmpdir/shims's dir/bin"
mkdir -p "$sq_caller_bin" "$sq_data_home/mise/shims" "$sq_shims_dir"
: >"$init_calls"
sq_xdg_out=$(HOME="$home" XDG_CACHE_HOME="$sq_cache" XDG_DATA_HOME="$sq_data_home" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" OMARCHY_TEST_MISE_HOOK_PREPEND="" \
  OMARCHY_TEST_INIT_CALLS="$init_calls" PATH="$sq_caller_bin:$init_bin:/usr/bin" \
  bash --norc -c 'source "$OMARCHY_PATH/default/bash/init"; printf "%s|%s\n" "$__MISE_ORIG_PATH" "$PATH"' 2>/dev/null)
[[ $sq_xdg_out == "$sq_caller_bin:$init_bin:/usr/bin|$home/.local/state/omarchy/agent-accounts/bin:$sq_data_home/mise/shims:$sq_caller_bin:$init_bin:/usr/bin" ]] ||
  fail "single quote and space in caller PATH and XDG_DATA_HOME are preserved cleanly" "$sq_xdg_out"
: >"$init_calls"
sq_shims_out=$(HOME="$home" XDG_CACHE_HOME="$sq_cache" XDG_DATA_HOME="$sq_data_home" \
  MISE_SHIMS_DIR="$sq_shims_dir" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" OMARCHY_TEST_MISE_HOOK_PREPEND="" \
  OMARCHY_TEST_INIT_CALLS="$init_calls" PATH="$sq_caller_bin:$init_bin:/usr/bin" \
  bash --norc -c 'source "$OMARCHY_PATH/default/bash/init"; printf "%s|%s\n" "$__MISE_ORIG_PATH" "$PATH"' 2>/dev/null)
grep -q '^mise activate bash$' "$init_calls" ||
  fail "changing MISE_SHIMS_DIR invalidates mise init cache" "$(<"$init_calls")"
[[ $sq_shims_out == "$sq_caller_bin:$init_bin:/usr/bin|$home/.local/state/omarchy/agent-accounts/bin:$sq_shims_dir:$sq_caller_bin:$init_bin:/usr/bin" ]] ||
  fail "single quote and space in MISE_SHIMS_DIR are preserved cleanly" "$sq_shims_out"
: >"$init_calls"
sq_shims_hit=$(HOME="$home" XDG_CACHE_HOME="$sq_cache" XDG_DATA_HOME="$sq_data_home" \
  MISE_SHIMS_DIR="$sq_shims_dir" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" OMARCHY_TEST_MISE_HOOK_PREPEND="" \
  OMARCHY_TEST_INIT_CALLS="$init_calls" PATH="$sq_shims_dir:$sq_caller_bin:$init_bin:/usr/bin" \
  bash --norc -c 'source "$OMARCHY_PATH/default/bash/init"; printf "%s\n" "$PATH"' 2>/dev/null)
! grep -q '^mise activate' "$init_calls" ||
  fail "cached mise init with single quote and space in MISE_SHIMS_DIR hits cache" "$(<"$init_calls")"
[[ $sq_shims_hit == "$home/.local/state/omarchy/agent-accounts/bin:$sq_shims_dir:$sq_caller_bin:$init_bin:/usr/bin" ]] ||
  fail "cached mise init deduplicates single-quoted MISE_SHIMS_DIR on PATH" "$sq_shims_hit"

# Mise global config invalidation: conf.d/*.toml, config.local.toml, mise.toml, mise.local.toml,
# miserc.toml, MISE_SYSTEM_CONFIG_DIR, MISE_CONFIG_DIR, MISE_GLOBAL_CONFIG_FILE (including ~/),
# MISE_ENV bypass, and shopt/variable hygiene.
mise_cfg_home="$tmpdir/mise-cfg-home"
mise_cfg_cache="$tmpdir/mise-cfg-cache"
mise_sys_dir="$tmpdir/mise-sys-cfg"
mkdir -p "$mise_cfg_home/.config/mise/conf.d" "$mise_sys_dir/conf.d"
: >"$mise_cfg_home/.config/mise/config.toml"

run_mise_cfg() {
  HOME="$mise_cfg_home" XDG_CACHE_HOME="$mise_cfg_cache" MISE_SYSTEM_CONFIG_DIR="$mise_sys_dir" \
    OMARCHY_PATH="$ROOT" OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" \
    OMARCHY_TEST_MISE_HOOK_PREPEND="" OMARCHY_TEST_INIT_CALLS="$init_calls" \
    PATH="$init_bin:/usr/bin" \
    "$@" \
    bash --norc -c '
      source "$OMARCHY_PATH/default/bash/init"
      cnf=no; declare -F command_not_found_handle >/dev/null && cnf=yes
      printf "%s\n" "$cnf"
    ' 2>/dev/null
}

: >"$init_calls"
[[ $(run_mise_cfg) == "yes" ]] || fail "baseline empty config.toml defines command_not_found_handle"
grep -q '^mise activate bash$' "$init_calls" || fail "baseline empty config.toml populates mise cache"
: >"$init_calls"
[[ $(run_mise_cfg) == "yes" ]] || fail "warm cache hit preserves command_not_found_handle"
! grep -q '^mise activate' "$init_calls" || fail "unchanged mise config hits cache" "$(<"$init_calls")"

# Adding, updating, and removing conf.d/no-cnf.toml invalidates cached mise.bash
printf '[settings]\nnot_found_auto_install = false\n' >"$mise_cfg_home/.config/mise/conf.d/no-cnf.toml"
: >"$init_calls"
[[ $(run_mise_cfg) == "no" ]] || fail "adding conf.d/no-cnf.toml invalidates cached mise.bash"
grep -q '^mise activate bash$' "$init_calls" || fail "adding conf.d/no-cnf.toml re-runs mise activate"
: >"$init_calls"
[[ $(run_mise_cfg) == "no" ]] || fail "cached conf.d/no-cnf.toml keeps command_not_found_handle disabled"
! grep -q '^mise activate' "$init_calls" || fail "unchanged conf.d/no-cnf.toml hits cache" "$(<"$init_calls")"
printf '[settings]\nnot_found_auto_install = true\n' >"$mise_cfg_home/.config/mise/conf.d/no-cnf.toml"
: >"$init_calls"
[[ $(run_mise_cfg) == "yes" ]] || fail "editing conf.d/no-cnf.toml invalidates cached mise.bash"
printf '[settings]\nnot_found_auto_install = false\n' >"$mise_cfg_home/.config/mise/conf.d/no-cnf.toml"
[[ $(run_mise_cfg) == "no" ]] || fail "re-disabling via conf.d/no-cnf.toml invalidates cached mise.bash"
rm -f "$mise_cfg_home/.config/mise/conf.d/no-cnf.toml"
: >"$init_calls"
[[ $(run_mise_cfg) == "yes" ]] || fail "removing conf.d/no-cnf.toml invalidates cached mise.bash"
grep -q '^mise activate bash$' "$init_calls" || fail "removing conf.d/no-cnf.toml re-runs mise activate"

# Adding, updating, and removing config.local.toml and mise.toml invalidates cached mise.bash
for cfg_rel in config.local.toml mise.toml mise.local.toml; do
  printf '[settings]\nnot_found_auto_install = false\n' >"$mise_cfg_home/.config/mise/$cfg_rel"
  : >"$init_calls"
  [[ $(run_mise_cfg) == "no" ]] || fail "adding $cfg_rel invalidates cached mise.bash"
  grep -q '^mise activate bash$' "$init_calls" || fail "adding $cfg_rel re-runs mise activate"
  rm -f "$mise_cfg_home/.config/mise/$cfg_rel"
  : >"$init_calls"
  [[ $(run_mise_cfg) == "yes" ]] || fail "removing $cfg_rel invalidates cached mise.bash"
  grep -q '^mise activate bash$' "$init_calls" || fail "removing $cfg_rel re-runs mise activate"
done

# MISE_CONFIG_DIR and MISE_GLOBAL_CONFIG_FILE overrides do not serve stale default cache
alt_mise_dir="$tmpdir/alt-mise-cfg"
mkdir -p "$alt_mise_dir"
printf '[settings]\nnot_found_auto_install = false\n' >"$alt_mise_dir/config.toml"
: >"$init_calls"
[[ $(run_mise_cfg env MISE_CONFIG_DIR="$alt_mise_dir") == "no" ]] ||
  fail "MISE_CONFIG_DIR override does not serve stale default mise.bash"
grep -q '^mise activate bash$' "$init_calls" || fail "MISE_CONFIG_DIR override re-runs mise activate"

# miserc.toml activating config.prod.toml without MISE_ENV invalidates cached mise.bash
[[ $(run_mise_cfg) == "yes" ]] || fail "repopulating default cache before miserc.toml test succeeds"
printf 'env = ["prod"]\n' >"$mise_cfg_home/.config/mise/miserc.toml"
printf '[settings]\nnot_found_auto_install = false\n' >"$mise_cfg_home/.config/mise/config.prod.toml"
: >"$init_calls"
[[ $(run_mise_cfg) == "no" ]] ||
  fail "miserc.toml activating config.prod.toml invalidates cached mise.bash"
grep -q '^mise activate bash$' "$init_calls" || fail "miserc.toml re-runs mise activate"
printf '[settings]\nnot_found_auto_install = true\n' >"$mise_cfg_home/.config/mise/config.prod.toml"
: >"$init_calls"
[[ $(run_mise_cfg) == "yes" ]] ||
  fail "editing config.prod.toml referenced by miserc.toml invalidates cached mise.bash"
rm -f "$mise_cfg_home/.config/mise/miserc.toml" "$mise_cfg_home/.config/mise/config.prod.toml"

# MISE_SYSTEM_CONFIG_DIR (including conf.d/*.toml and alongside MISE_GLOBAL_CONFIG_FILE) invalidates cache
[[ $(run_mise_cfg) == "yes" ]] || fail "repopulating default cache before MISE_SYSTEM_CONFIG_DIR test succeeds"
printf '[settings]\nnot_found_auto_install = false\n' >"$mise_sys_dir/conf.d/omarchy.toml"
: >"$init_calls"
[[ $(run_mise_cfg) == "no" ]] ||
  fail "adding MISE_SYSTEM_CONFIG_DIR/conf.d/omarchy.toml invalidates cached mise.bash"
grep -q '^mise activate bash$' "$init_calls" || fail "system conf.d addition re-runs mise activate"
rm -f "$mise_sys_dir/conf.d/omarchy.toml"
: >"$init_calls"
[[ $(run_mise_cfg) == "yes" ]] ||
  fail "removing MISE_SYSTEM_CONFIG_DIR/conf.d/omarchy.toml invalidates cached mise.bash"

# Leading ~/ in MISE_CONFIG_DIR, MISE_GLOBAL_CONFIG_FILE, and MISE_SYSTEM_CONFIG_DIR is normalized
mkdir -p "$mise_cfg_home/tilde-mise" "$mise_cfg_home/tilde-sys/conf.d"
printf '[settings]\nnot_found_auto_install = false\n' >"$mise_cfg_home/tilde-mise/config.toml"
: >"$init_calls"
[[ $(run_mise_cfg env MISE_CONFIG_DIR="~/tilde-mise") == "no" ]] ||
  fail "leading ~/ in MISE_CONFIG_DIR is normalized and fingerprinted"
printf '[settings]\nnot_found_auto_install = true\n' >"$mise_cfg_home/tilde-mise/config.toml"
[[ $(run_mise_cfg env MISE_CONFIG_DIR="~/tilde-mise") == "yes" ]] ||
  fail "editing ~/tilde-mise/config.toml invalidates cached mise.bash"

printf '[settings]\nnot_found_auto_install = false\n' >"$mise_cfg_home/tilde-global.toml"
[[ $(run_mise_cfg env MISE_GLOBAL_CONFIG_FILE="~/tilde-global.toml") == "no" ]] ||
  fail "leading ~/ in MISE_GLOBAL_CONFIG_FILE is normalized and fingerprinted"
printf '[settings]\nnot_found_auto_install = true\n' >"$mise_cfg_home/tilde-global.toml"
[[ $(run_mise_cfg env MISE_GLOBAL_CONFIG_FILE="~/tilde-global.toml") == "yes" ]] ||
  fail "editing ~/tilde-global.toml invalidates cached mise.bash"

printf '[settings]\nnot_found_auto_install = false\n' >"$mise_cfg_home/tilde-sys/conf.d/sys.toml"
[[ $(run_mise_cfg env MISE_GLOBAL_CONFIG_FILE="~/tilde-global.toml" MISE_SYSTEM_CONFIG_DIR="~/tilde-sys") == "no" ]] ||
  fail "leading ~/ in MISE_SYSTEM_CONFIG_DIR is fingerprinted alongside MISE_GLOBAL_CONFIG_FILE"
rm -f "$mise_cfg_home/tilde-sys/conf.d/sys.toml"
[[ $(run_mise_cfg env MISE_GLOBAL_CONFIG_FILE="~/tilde-global.toml" MISE_SYSTEM_CONFIG_DIR="~/tilde-sys") == "yes" ]] ||
  fail "removing file from ~/tilde-sys/conf.d invalidates cached mise.bash"

alt_global_file="$tmpdir/alt-global.toml"
printf '[settings]\nnot_found_auto_install = false\n' >"$alt_global_file"
: >"$init_calls"
[[ $(run_mise_cfg env MISE_GLOBAL_CONFIG_FILE="$alt_global_file") == "no" ]] ||
  fail "MISE_GLOBAL_CONFIG_FILE override does not serve stale default mise.bash"
grep -q '^mise activate bash$' "$init_calls" || fail "MISE_GLOBAL_CONFIG_FILE override re-runs mise activate"
printf '[settings]\nnot_found_auto_install = true\n' >"$alt_global_file"
: >"$init_calls"
[[ $(run_mise_cfg env MISE_GLOBAL_CONFIG_FILE="$alt_global_file") == "yes" ]] ||
  fail "editing MISE_GLOBAL_CONFIG_FILE invalidates cached mise.bash"

# Repopulate default cache with config.prod.toml present before testing MISE_ENV and MISE_CONFIG_FILE bypass
printf '[settings]\nnot_found_auto_install = false\n' >"$mise_cfg_home/.config/mise/config.prod.toml"
[[ $(run_mise_cfg) == "yes" ]] || fail "repopulating default mise cache succeeds"

# MISE_ENV=prod (and comma-separated MISE_ENV) bypasses cache without poisoning default cache
: >"$init_calls"
[[ $(run_mise_cfg env MISE_ENV=prod) == "no" ]] ||
  fail "MISE_ENV=prod bypasses default cache and reflects config.prod.toml"
grep -q '^mise activate bash$' "$init_calls" || fail "MISE_ENV=prod runs mise activate directly"
: >"$init_calls"
[[ $(run_mise_cfg env MISE_ENV=dev,prod) == "no" ]] ||
  fail "comma-separated MISE_ENV bypasses default cache and reflects config.prod.toml"
grep -q '^mise activate bash$' "$init_calls" || fail "comma-separated MISE_ENV runs mise activate directly"

# MISE_CONFIG_FILE also bypasses default cache without poisoning it
printf '[settings]\nnot_found_auto_install = false\n' >"$alt_global_file"
: >"$init_calls"
[[ $(run_mise_cfg env MISE_CONFIG_FILE="$alt_global_file") == "no" ]] ||
  fail "MISE_CONFIG_FILE bypasses default cache"
grep -q '^mise activate bash$' "$init_calls" || fail "MISE_CONFIG_FILE runs mise activate directly"

: >"$init_calls"
[[ $(run_mise_cfg) == "yes" ]] || fail "default shell after MISE_ENV/MISE_CONFIG_FILE still sees default cache"
! grep -q '^mise activate' "$init_calls" ||
  fail "MISE_ENV and MISE_CONFIG_FILE do not poison the default mise cache" "$(<"$init_calls")"
rm -f "$mise_cfg_home/.config/mise/config.prod.toml"

# Sourcing default/bash/init preserves nullglob/failglob shopts and cleans up internal variables
hygiene_off=$(HOME="$mise_cfg_home" XDG_CACHE_HOME="$mise_cfg_cache" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" OMARCHY_TEST_MISE_HOOK_PREPEND="" \
  OMARCHY_TEST_INIT_CALLS="$init_calls" PATH="$init_bin:/usr/bin" \
  bash --norc -ic '
    shopt -u nullglob failglob
    source "$OMARCHY_PATH/default/bash/init"
    ng=off; shopt -q nullglob && ng=on
    fg=off; shopt -q failglob && fg=on
    leaked=$(compgen -v _omarchy_ || true)
    printf "%s:%s:%s\n" "$ng" "$fg" "$leaked"
  ' 2>/dev/null)
[[ $hygiene_off == "off:off:" ]] ||
  fail "default/bash/init leaves nullglob/failglob off and leaks no _omarchy_ variables" "$hygiene_off"

hygiene_on=$(HOME="$mise_cfg_home" XDG_CACHE_HOME="$mise_cfg_cache" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" OMARCHY_TEST_MISE_HOOK_PREPEND="" \
  OMARCHY_TEST_INIT_CALLS="$init_calls" PATH="$init_bin:/usr/bin" \
  bash --norc -ic '
    shopt -s nullglob failglob
    source "$OMARCHY_PATH/default/bash/init"
    ng=off; shopt -q nullglob && ng=on
    fg=off; shopt -q failglob && fg=on
    leaked=$(compgen -v _omarchy_ || true)
    printf "%s:%s:%s\n" "$ng" "$fg" "$leaked"
  ' 2>/dev/null)
[[ $hygiene_on == "on:on:" ]] ||
  fail "default/bash/init preserves pre-enabled nullglob/failglob and leaks no _omarchy_ variables" "$hygiene_on"
pass "mise cache invalidates on conf.d, local/mise configs, and MISE_CONFIG_DIR/MISE_GLOBAL_CONFIG_FILE, bypasses on MISE_ENV, and preserves shell hygiene"

# Verify PS0/preexec/precmd timing uses EPOCHREALTIME (dot or comma decimal) without calling starship time
: >"$init_calls"
time_check=$(HOME="$home" TERM=xterm-256color XDG_CACHE_HOME="$init_cache" OMARCHY_PATH="$ROOT" \
  STARSHIP_CONFIG="$starship_cfg" OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" \
  OMARCHY_TEST_INIT_CALLS="$init_calls" PATH="$home/.local/state/omarchy/agent-accounts/bin:$init_bin:/usr/bin" \
  bash --norc -ic 'source "$OMARCHY_PATH/default/bash/init"; : "${PS0@P}"; ps0_t="$STARSHIP_START_TIME"; starship_preexec; starship_precmd; printf "%s:%s:%s\n" "$ps0_t" "$STARSHIP_START_TIME" "$STARSHIP_END_TIME"' 2>/dev/null)
[[ $time_check =~ ^[0-9]{13}:[0-9]{13}:[0-9]{13}$ ]] || fail "rewritten starship time produces 13-digit epoch milliseconds" "$time_check"
! grep -q '^starship time' "$init_calls" || fail "starship preexec/precmd do not fork starship time" "$(<"$init_calls")"

# Updating starship.toml invalidates cached PS2, including same-size edits within the same second
printf 'continuation_prompt = ">> "\n' >"$starship_cfg"
touch -d '@1795600000.100' "$starship_cfg"
out_after_cfg=$(OMARCHY_TEST_PS2=">> " run_init)
[[ $out_after_cfg == "v1:v1:>> :$home/.local/state/omarchy/agent-accounts/bin" ]] ||
  fail "editing STARSHIP_CONFIG invalidates cached starship PS2" "$out_after_cfg"

printf 'continuation_prompt = "!! "\n' >"$starship_cfg"
touch -d '@1795600000.900' "$starship_cfg"
out_same_sec=$(OMARCHY_TEST_PS2="!! " run_init)
[[ $out_same_sec == "v1:v1:!! :$home/.local/state/omarchy/agent-accounts/bin" ]] ||
  fail "same-size edit to STARSHIP_CONFIG within the same second invalidates cached PS2" "$out_same_sec"

# Project STARSHIP_CONFIG set during mise activation invalidates cached PS2
starship_proj_cfg="$tmpdir/starship-project.toml"
printf 'continuation_prompt = "## "\n' >"$starship_proj_cfg"
out_mise_cfg=$(OMARCHY_TEST_MISE_STARSHIP_CONFIG="$starship_proj_cfg" OMARCHY_TEST_PS2="## " run_init)
[[ $out_mise_cfg == "v1:v1:## :$home/.local/state/omarchy/agent-accounts/bin" ]] ||
  fail "STARSHIP_CONFIG exported by mise activation invalidates cached starship PS2" "$out_mise_cfg"

# Static continuation_prompt containing the letter 'r' still bakes PS2 into cache
printf 'continuation_prompt = "more> "\n' >"$starship_cfg"
: >"$init_calls"
out_more=$(OMARCHY_TEST_PS2="more> " run_init)
[[ $out_more == "v1:v1:more> :$home/.local/state/omarchy/agent-accounts/bin" ]] ||
  fail "static continuation_prompt containing 'r' bakes PS2" "$out_more"
: >"$init_calls"
[[ $(run_init) == "v1:v1:more> :$home/.local/state/omarchy/agent-accounts/bin" ]] &&
  ! grep -q '^starship ' "$init_calls" ||
  fail "cached static continuation_prompt containing 'r' avoids re-running starship" "$(<"$init_calls")"

# Dynamic continuation_prompt (bare or quoted TOML key) is evaluated per shell rather than baked
for dyn_line in 'continuation_prompt = "$directory> "' '"continuation_prompt" = "$directory> "'; do
  starship_dyn_cfg="$tmpdir/starship-dynamic.toml"
  printf '%s\n' "$dyn_line" >"$starship_dyn_cfg"
  out_dyn_a=$(STARSHIP_CONFIG="$starship_dyn_cfg" OMARCHY_TEST_PS2="dirA> " \
    HOME="$home" TERM=xterm-256color XDG_CACHE_HOME="$init_cache" OMARCHY_PATH="$ROOT" \
    OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" OMARCHY_TEST_INIT_CALLS="$init_calls" \
    PATH="$home/.local/state/omarchy/agent-accounts/bin:$init_bin:/usr/bin" \
    bash --norc -ic 'source "$OMARCHY_PATH/default/bash/init"; printf "%s" "$PS2"' 2>/dev/null)
  out_dyn_b=$(STARSHIP_CONFIG="$starship_dyn_cfg" OMARCHY_TEST_PS2="dirB> " \
    HOME="$home" TERM=xterm-256color XDG_CACHE_HOME="$init_cache" OMARCHY_PATH="$ROOT" \
    OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" OMARCHY_TEST_INIT_CALLS="$init_calls" \
    PATH="$home/.local/state/omarchy/agent-accounts/bin:$init_bin:/usr/bin" \
    bash --norc -ic 'source "$OMARCHY_PATH/default/bash/init"; printf "%s" "$PS2"' 2>/dev/null)
  [[ $out_dyn_a == "dirA> " && $out_dyn_b == "dirB> " ]] ||
    fail "dynamic continuation_prompt ($dyn_line) is evaluated live per shell" "$out_dyn_a | $out_dyn_b"
done

# Non-interactive shell with set -eu completes init cleanly with unset or uninitialized-array PROMPT_COMMAND
errexit_out=$(HOME="$home" XDG_CACHE_HOME="$init_cache" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" OMARCHY_TEST_INIT_CALLS="$init_calls" \
  PATH="$home/.local/state/omarchy/agent-accounts/bin:$init_bin:/usr/bin" \
  bash -euc 'unset PROMPT_COMMAND; source "$OMARCHY_PATH/default/bash/init"; printf "unset:%s\n" "$PROMPT_COMMAND"' 2>/dev/null)
[[ $errexit_out == "unset:_mise_hook" ]] ||
  fail "init succeeds under set -eu with unset PROMPT_COMMAND" "$errexit_out"

nounset_arr_out=$(HOME="$home" XDG_CACHE_HOME="$init_cache" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" OMARCHY_TEST_INIT_CALLS="$init_calls" \
  PATH="$home/.local/state/omarchy/agent-accounts/bin:$init_bin:/usr/bin" \
  bash -euc 'unset PROMPT_COMMAND; declare -a PROMPT_COMMAND; source "$OMARCHY_PATH/default/bash/init"; printf "array:%s\n" "${PROMPT_COMMAND[0]}"' 2>/dev/null)
[[ $nounset_arr_out == "array:_mise_hook" ]] ||
  fail "init succeeds under set -eu with uninitialized declare -a PROMPT_COMMAND" "$nounset_arr_out"

# Interactive shell with set -e + inherit_errexit survives when PROMPT_COMMAND is unset and optional tools are absent
absent_bin="$tmpdir/absent-bin"
absent_cache="$tmpdir/absent-cache"
mkdir -p "$absent_bin"
inherit_errexit_out=$(HOME="$home" XDG_CACHE_HOME="$absent_cache" OMARCHY_PATH="$ROOT" \
  PATH="$absent_bin" \
  "$BASH" --norc -ic 'set -e; shopt -s inherit_errexit; unset PROMPT_COMMAND; source "$OMARCHY_PATH/default/bash/init"; echo OK' 2>/dev/null)
[[ $inherit_errexit_out == "OK" && ! -e $absent_cache ]] ||
  fail "init succeeds under set -e and inherit_errexit with unset PROMPT_COMMAND and absent tools" "$inherit_errexit_out"
pass "init succeeds under set -e and inherit_errexit with unset PROMPT_COMMAND and absent tools"

# Interactive shell with set -e + inherit_errexit also survives cached mise PROMPT_COMMAND check when PROMPT_COMMAND is unset
: >"$init_calls"
inherit_errexit_mise_out=$(HOME="$home" XDG_CACHE_HOME="$init_cache" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" OMARCHY_TEST_INIT_CALLS="$init_calls" \
  PATH="$home/.local/state/omarchy/agent-accounts/bin:$init_bin:/usr/bin" \
  "$BASH" --norc -ic 'set -e; shopt -s inherit_errexit; unset PROMPT_COMMAND; source "$OMARCHY_PATH/default/bash/init"; echo OK' 2>/dev/null)
[[ $inherit_errexit_mise_out == "OK" ]] ||
  fail "init succeeds under set -e and inherit_errexit with mise active and unset PROMPT_COMMAND" "$inherit_errexit_mise_out"
! grep -q '^mise activate' "$init_calls" ||
  fail "inherit_errexit mise subtest reuses warm mise init cache" "$(<"$init_calls")"
pass "init succeeds under set -e and inherit_errexit with mise active and unset PROMPT_COMMAND"

cat >"$init_bin/starship" <<'SH'
#!/bin/bash
echo "starship $*" >>"$OMARCHY_TEST_INIT_CALLS"
echo 'OMARCHY_TEST_STARSHIP=v2'
SH
chmod +x "$init_bin/starship"
touch -d "2020-01-01 00:00:00" "$init_bin/starship"
[[ $(run_init) == "v2:v1:"* ]] || fail "replacement starship binary with older timestamp invalidates its cached init script" "$(run_init)"

cat >"$init_bin/mise" <<'SH'
#!/bin/bash
echo "mise $*" >>"$OMARCHY_TEST_INIT_CALLS"
if [[ $1 == "activate" ]]; then
  echo 'OMARCHY_TEST_MISE=v2'
fi
SH
chmod +x "$init_bin/mise"
touch -d "2020-01-01 00:00:00" "$init_bin/mise"
mise_v2_out=$(HOME="$home" TERM=xterm-256color XDG_CACHE_HOME="$init_cache" OMARCHY_PATH="$ROOT" \
  STARSHIP_CONFIG="$starship_cfg" OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" \
  OMARCHY_TEST_INIT_CALLS="$init_calls" PATH="$home/.local/state/omarchy/agent-accounts/bin:$init_bin:/usr/bin" \
  bash --norc -ic 'source "$OMARCHY_PATH/default/bash/init"; printf "%s" "${OMARCHY_TEST_MISE:-}"' 2>/dev/null)
[[ $mise_v2_out == "v2" ]] ||
  fail "replacement mise binary with older timestamp invalidates its cached init script" "$mise_v2_out"
pass "mise, starship (zero-fork time + PS2), and zoxide init scripts cache across shells, invalidate on changes, and keep agent-accounts first on PATH"

if [[ -f /usr/share/bash-completion/bash_completion ]]; then
  TERM=xterm-256color OMARCHY_PATH="$ROOT" bash --norc -ic '
    source "$OMARCHY_PATH/default/bash/shell"
    [[ ! -v BASH_COMPLETION_VERSINFO ]] || exit 1
    _omarchy_lazy_bash_completion git || rc=$?
    [[ ${rc:-0} == 124 && -v BASH_COMPLETION_VERSINFO ]]
  ' 2>/dev/null || fail "bash_completion lazy-loads on first completion request"
  pass "bash_completion lazy-loads on first completion request"
fi

title_out=$(HOME="$home" TERM=xterm-256color XDG_CACHE_HOME="$init_cache" OMARCHY_PATH="$ROOT" \
  STARSHIP_CONFIG="$starship_cfg" OMARCHY_TEST_MISE_TOOL_BIN="$tmpdir/mise-tool/bin" \
  OMARCHY_TEST_INIT_CALLS="$init_calls" PATH="$home/.local/state/omarchy/agent-accounts/bin:$init_bin:/usr/bin" \
  bash --norc -ic 'source "$OMARCHY_PATH/default/bash/init"; history -s "/usr/bin/agy --continue"; printf "%s" "${PS0@P}"' 2>/dev/null)
[[ $title_out == $'\033]2;agy\007' ]] ||
  fail "interactive bash PS0 emits OSC 2 title for the running program" "$title_out"
pass "interactive bash sets OSC 2 terminal title via PS0"

# zoxide add runs asynchronously so directory changes do not block the prompt or leave shell jobs
zoxide_async_bin="$tmpdir/zoxide-async-bin"
zoxide_async_cache="$tmpdir/zoxide-async-cache"
zoxide_add_log="$tmpdir/zoxide-add-log"
zoxide_target="$tmpdir/zoxide-target"
mkdir -p "$zoxide_async_bin" "$zoxide_target"
cat >"$zoxide_async_bin/zoxide" <<'SH'
#!/bin/bash
if [[ $1 == "init" ]]; then
  cat <<'EOF'
function __zoxide_pwd() { \builtin pwd -L; }
__zoxide_oldpwd="$(__zoxide_pwd)"
function __zoxide_hook() {
    \builtin local -r retval="$?"
    \builtin local pwd_tmp
    pwd_tmp="$(__zoxide_pwd)"
    if [[ ${__zoxide_oldpwd} != "${pwd_tmp}" ]]; then
        __zoxide_oldpwd="${pwd_tmp}"
        if [[ -o history ]]; then
            \command zoxide add -- "${__zoxide_oldpwd}"
        fi
    fi
    return "${retval}"
}
EOF
elif [[ $1 == "add" ]]; then
  sleep 0.3
  printf '%s\n' "$*" >"$OMARCHY_TEST_ZOXIDE_ADD_LOG"
fi
SH
chmod +x "$zoxide_async_bin/zoxide"

zoxide_async_res=$(HOME="$home" TERM=xterm-256color XDG_CACHE_HOME="$zoxide_async_cache" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_ZOXIDE_ADD_LOG="$zoxide_add_log" PATH="$zoxide_async_bin:/usr/bin" \
  bash --norc -ic '
    source "$OMARCHY_PATH/default/bash/init"
    builtin cd "$1"
    t0="${EPOCHREALTIME/[.,]/}"
    __zoxide_hook
    t1="${EPOCHREALTIME/[.,]/}"
    printf "%d:%d\n" $(( (t1 - t0) / 1000 )) "$(jobs -p | wc -l)"
  ' bash "$zoxide_target" 2>/dev/null)
zoxide_ms="${zoxide_async_res%%:*}"
zoxide_jobs="${zoxide_async_res#*:}"
(( zoxide_ms < 200 && zoxide_jobs == 0 )) ||
  fail "zoxide add hook runs asynchronously without blocking or registering a shell job" "$zoxide_async_res"
for _ in {1..20}; do
  [[ -s $zoxide_add_log ]] && break
  sleep 0.05
done
[[ $(<"$zoxide_add_log") == "add -- $zoxide_target" ]] ||
  fail "backgrounded zoxide add records the new directory" "$(cat "$zoxide_add_log" 2>/dev/null)"
pass "zoxide add runs asynchronously without blocking the prompt"

# _herdr_tab_name runs asynchronously when inside herdr, preserves $?, leaves no shell jobs,
# and prevents an older slow rename from overwriting a newer directory change
herdr_async_bin="$tmpdir/herdr-async-bin"
herdr_state_home="$tmpdir/herdr-state"
herdr_label_file="$tmpdir/herdr-label"
herdr_target="$tmpdir/project-alpha"
herdr_target_next="$tmpdir/project-beta"
mkdir -p "$herdr_async_bin" "$herdr_target" "$herdr_target_next"
printf '1\n' >"$herdr_label_file"
cat >"$herdr_async_bin/herdr" <<'SH'
#!/bin/bash
if [[ $1 == "tab" && $2 == "get" ]]; then
  [[ -f $OMARCHY_TEST_HERDR_SLOW_MARKER ]] && rm -f "$OMARCHY_TEST_HERDR_SLOW_MARKER" && sleep 0.3
  printf '{"result":{"tab":{"label":"%s"}}}\n' "$(<"$OMARCHY_TEST_HERDR_LABEL_FILE")"
elif [[ $1 == "tab" && $2 == "rename" ]]; then
  printf '%s\n' "$4" >"$OMARCHY_TEST_HERDR_LABEL_FILE"
fi
SH
chmod +x "$herdr_async_bin/herdr"

herdr_slow_marker="$tmpdir/herdr-slow-once"
: >"$herdr_slow_marker"
herdr_async_res=$(HOME="$home" XDG_STATE_HOME="$herdr_state_home" HERDR_TAB_ID="w1:t1" \
  OMARCHY_TEST_HERDR_LABEL_FILE="$herdr_label_file" OMARCHY_TEST_HERDR_SLOW_MARKER="$herdr_slow_marker" \
  PATH="$herdr_async_bin:/usr/bin" \
  bash --norc -ic '
    source "$1/default/bash/fns/herdr"
    builtin cd "$2"
    t0="${EPOCHREALTIME/[.,]/}"
    (exit 7)
    _herdr_tab_name
    rc=$?
    t1="${EPOCHREALTIME/[.,]/}"
    sleep 0.05
    builtin cd "$3"
    _herdr_tab_name
    printf "%d:%d:%d\n" $(( (t1 - t0) / 1000 )) "$rc" "$(jobs -p | wc -l)"
  ' bash "$ROOT" "$herdr_target" "$herdr_target_next" 2>/dev/null)
IFS=: read -r herdr_ms herdr_rc herdr_jobs <<<"$herdr_async_res"
(( herdr_ms < 200 && herdr_rc == 7 && herdr_jobs == 0 )) ||
  fail "_herdr_tab_name runs asynchronously, preserves exit status, and leaves no shell jobs" "$herdr_async_res"
for _ in {1..30}; do
  [[ $(<"$herdr_label_file") == "project-beta" ]] && break
  sleep 0.05
done
# Wait long enough for any racing older worker to finish if serialization were broken
sleep 0.35
[[ $(<"$herdr_label_file") == "project-beta" ]] ||
  fail "newer directory wins when consecutive _herdr_tab_name updates overlap" "$(cat "$herdr_label_file" 2>/dev/null)"
[[ $(<"$herdr_state_home/omarchy/herdr/tabs/w1:t1") == "project-beta" ]] ||
  fail "backgrounded _herdr_tab_name records the latest automatic tab name" "$(cat "$herdr_state_home/omarchy/herdr/tabs/w1:t1" 2>/dev/null)"
pass "_herdr_tab_name runs asynchronously and serializes overlapping directory changes"

HOME="$home" XDG_STATE_HOME="$herdr_state_home" HERDR_TAB_ID="w1:t1" \
  OMARCHY_TEST_HERDR_LABEL_FILE="$herdr_label_file" PATH="$herdr_async_bin:/usr/bin" \
  bash --norc -c '
    set -o noclobber
    source "$1/default/bash/fns/herdr"
    _herdr_tab_rename project-alpha
    [[ -o noclobber ]]
  ' bash "$ROOT" || fail "_herdr_tab_rename preserves noclobber"
[[ $(<"$herdr_label_file") == "project-alpha" && $(<"$herdr_state_home/omarchy/herdr/tabs/w1:t1") == "project-alpha" ]] ||
  fail "_herdr_tab_rename updates the label and existing state with noclobber enabled"
pass "_herdr_tab_rename updates the label and existing state with noclobber enabled"
