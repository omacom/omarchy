#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The credential flow runs as root for the active session, so it is exercised
# against stubs rather than the host Docker: docker records its arguments,
# setpriv verifies privilege dropping before executing the command, chown
# records any root ownership changes (there must be none), and getent maps the
# caller to a scratch home. The functions under test come straight from the
# setup script.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
home="$tmp/home with space"
mkdir -p "$home" "$tmp/bin" "$tmp/outside"

printf '#!/bin/bash\nprintf "docker" >>"%s/calls"\nprintf " %%q" "$@" >>"%s/calls"\nprintf "\\n" >>"%s/calls"\nexit "${DOCKER_STUB_RESULT:-0}"\n' "$tmp" "$tmp" "$tmp" >"$tmp/bin/docker"
printf '#!/bin/bash\nprintf "chown" >>"%s/calls"\nprintf " %%q" "$@" >>"%s/calls"\nprintf "\\n" >>"%s/calls"\n' "$tmp" "$tmp" "$tmp" >"$tmp/bin/chown"
cat >"$tmp/bin/setpriv" <<EOF
#!/bin/bash
printf "setpriv" >>"$tmp/calls"
printf " %q" "\$@" >>"$tmp/calls"
printf "\n" >>"$tmp/calls"
while (( \$# > 0 )); do
  if [[ \$1 == -- ]]; then
    shift
    break
  fi
  shift
done
export OMARCHY_TEST_DROPPED=1
exec "\$@"
EOF
# Publication moves and chmods the env file. Those commands fail unless
# setpriv actually ran, so a publish that calls bash -c directly cannot pass.
cat >"$tmp/bin/mv" <<EOF
#!/bin/bash
[[ \${OMARCHY_TEST_DROPPED:-} == 1 ]] || { echo "mv ran without dropping privileges" >&2; exit 1; }
exec $(command -v mv) "\$@"
EOF
cat >"$tmp/bin/chmod" <<EOF
#!/bin/bash
if [[ \$1 != +x ]]; then
  [[ \${OMARCHY_TEST_DROPPED:-} == 1 ]] || { echo "chmod ran without dropping privileges" >&2; exit 1; }
fi
exec $(command -v chmod) "\$@"
EOF
printf '#!/bin/bash\n[[ $1 == passwd && $2 == 1000 ]] && echo "sam:x:1000:1000::%s:"\n' "$home" >"$tmp/bin/getent"
chmod +x "$tmp/bin"/*

creds=$(mkdir -p "$home/.config/omarchy/docker-dbs" && realpath "$home/.config/omarchy/docker-dbs")
env_file="$creds/mysql.env"

run_function() {
  env -u SUDO_UID PKEXEC_UID=1000 HOME="$home" PATH="$tmp/bin:$PATH" bash -euo pipefail -c '
    source <(sed -n "/^caller_home()/,/^}/p; /^run_as_caller()/,/^}/p; /^database_creds_dir()/,/^}/p; /^stage_database_creds()/,/^}/p; /^publish_database_creds()/,/^}/p; /^run_database()/,/^}/p; /^start_database()/,/^}/p" "$1/bin/omarchy-apply-app-setup")
    "${@:2}"
  ' _ "$ROOT" "$@" 2>&1
}

file_mode() {
  stat -c %a "$1" 2>/dev/null || stat -f %Lp "$1"
}

# A successful container start publishes the generated credentials, and only
# then: Docker sees them through an env file, never as arguments.
: >"$tmp/calls"
run_function start_database mysql "MYSQL_ROOT_PASSWORD=s3cret-value" "MYSQL_HOST=127.0.0.1" >/dev/null ||
  fail "database setup completes when the container starts"
grep -q -- '--env-file' "$tmp/calls" ||
  fail "docker receives the credentials through an env file" "$(<"$tmp/calls")"
grep -qF s3cret-value "$tmp/calls" &&
  fail "the generated password never reaches a docker argument" "$(<"$tmp/calls")"
[[ -f $env_file ]] || fail "credentials are published under the caller's config"
[[ $(file_mode "$env_file") == 600 ]] || fail "published credentials stay private" "$(file_mode "$env_file")"
[[ $(<"$env_file") == "MYSQL_ROOT_PASSWORD=s3cret-value
MYSQL_HOST=127.0.0.1" ]] || fail "the env file holds the generated credentials" "$(<"$env_file")"
shopt -s nullglob
stages=("$creds"/.mysql.env.*)
(( ${#stages[@]} == 0 )) || fail "the staging file is gone once published" "${stages[*]}"
shopt -u nullglob
pass "database setup hands Docker a private env file and publishes it after the container starts"

# Credential directory and file operations drop to the caller's UID/GID rather
# than running chown as root on caller-controlled paths.
if grep -q '^chown ' "$tmp/calls"; then
  fail "root must not chown caller-controlled credential paths" "$(grep '^chown ' "$tmp/calls")"
fi
grep -q '^setpriv --reuid=1000 --regid=1000 --clear-groups -- ' "$tmp/calls" ||
  fail "credential operations drop privileges to the caller" "$(<"$tmp/calls")"
while IFS= read -r line; do
  [[ $line == "setpriv --reuid=1000 --regid=1000 --clear-groups -- "* ]] ||
    fail "setpriv always drops to the caller's uid and gid" "$line"
done < <(grep '^setpriv ' "$tmp/calls")
pass "credential operations drop to the caller's UID/GID without root chown"

# Directory creation and staging already log setpriv, so publication is run
# on its own. The mv/chmod stubs refuse to run unless setpriv dropped
# privileges for that command.
rm -f "$env_file"
run_function stage_database_creds mysql "MYSQL_ROOT_PASSWORD=s3cret-value" >/dev/null ||
  fail "credentials can be staged again for a publication check"
shopt -s nullglob
stages=("$creds"/.mysql.env.*)
shopt -u nullglob
(( ${#stages[@]} == 1 )) || fail "staging leaves one candidate file" "${stages[*]:-none}"
: >"$tmp/calls"
run_function publish_database_creds "${stages[0]}" "$env_file" >/dev/null ||
  fail "publication completes when privileges are dropped"
grep -q '^setpriv --reuid=1000 --regid=1000 --clear-groups -- bash -c ' "$tmp/calls" ||
  fail "publication itself drops privileges through setpriv" "$(<"$tmp/calls")"
[[ -f $env_file ]] || fail "publication writes the env file after dropping privileges"
[[ $(file_mode "$env_file") == 600 ]] || fail "published credentials stay private after the privilege drop"
pass "publication drops privileges before moving and chmodding the env file"

# Replacing a staged file with a symlink before publication is refused.
printf 'secret-target\n' >"$tmp/outside/target"
ln -s "$tmp/outside/target" "$creds/.mysql.env.symlink"
if output=$(run_function publish_database_creds "$creds/.mysql.env.symlink" "$env_file"); then
  fail "a symlinked staging file is refused during publication" "$output"
fi
rm -f "$creds/.mysql.env.symlink" "$tmp/outside/target"
pass "publication refuses a symlinked staging file"

# A container that does not start fails the setup and keeps the candidates for
# recovery, without publishing them.
rm -f "$env_file"
: >"$tmp/calls"
if output=$(DOCKER_STUB_RESULT=1 run_function start_database mysql "MYSQL_ROOT_PASSWORD=s3cret-value"); then
  fail "a container that does not start fails the setup" "$output"
fi
[[ $output == *"retained at"* ]] || fail "the failure says where the candidates are" "$output"
[[ ! -e $env_file ]] || fail "a failed setup publishes no credentials"
shopt -s nullglob
stages=("$creds"/.mysql.env.*)
(( ${#stages[@]} == 1 )) || fail "candidate credentials are retained for recovery" "${stages[*]:-none}"
[[ $(file_mode "${stages[0]}") == 600 ]] || fail "retained candidates stay private"
shopt -u nullglob
pass "a failed container start keeps the candidate credentials and publishes nothing"

# A credential write that fails after mktemp (a full filesystem, say) aborts
# the setup instead of handing Docker an empty or partial env file: mktemp is
# stubbed to hand back a path nothing can write to.
printf '#!/bin/bash\nmkdir -- "$1"\necho "$1"\n' >"$tmp/bin/mktemp"
chmod +x "$tmp/bin/mktemp"
rm -f "$env_file" "$creds"/.mysql.env.*
if output=$(run_function stage_database_creds mysql "MYSQL_ROOT_PASSWORD=s3cret-value"); then
  fail "a failed credential write aborts the setup" "$output"
fi
[[ $output == *"could not write credentials"* ]] || fail "the failure says the credentials were not written" "$output"
[[ ! -e $env_file ]] || fail "nothing is published when the write fails"
pass "a failed credential write aborts the setup before Docker runs"

# A caller who points part of the credentials path at the rest of the
# filesystem through a symlink is refused: root would otherwise chown and
# write through it.
rm -f "$tmp/bin/mktemp"
rm -rf "$home/.config"
mkdir -p "$home/.config/omarchy"
ln -s "$tmp/outside" "$creds"
if output=$(run_function stage_database_creds mysql "MYSQL_ROOT_PASSWORD=s3cret-value"); then
  fail "a symlinked credentials directory is refused" "$output"
fi
[[ $output == *"refusing credentials outside the caller's home"* ]] || fail "the refusal says why" "$output"
[[ -z $(ls -A "$tmp/outside") ]] || fail "nothing is written through the symlink" "$(ls -A "$tmp/outside")"
rm "$creds"

rm -rf "$home/.config"
mkdir -p "$home/.config"
ln -s "$tmp/outside" "$home/.config/omarchy"
if output=$(run_function stage_database_creds mysql "MYSQL_ROOT_PASSWORD=s3cret-value"); then
  fail "a symlinked config path is refused" "$output"
fi
[[ $output == *"refusing credentials under a symlink"* ]] || fail "the refusal names the symlink" "$output"
[[ -z $(ls -A "$tmp/outside") ]] || fail "nothing is written through the symlink" "$(ls -A "$tmp/outside")"
pass "credential paths that leave the caller's home through a symlink are refused"

pass "database setup generates private credentials instead of empty or fixed passwords"
