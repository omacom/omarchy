#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Root never resolves a program name through the caller's PATH, and this check
# enforces that.
#
# The session PATH puts directories the user can write to (the agent wrapper
# directory, mise shims, ~/.local/bin) ahead of the system ones. pkexec looks a
# bare program name up in the caller's PATH before it asks, so
#
#   pkexec tailscale set --operator="$USER"
#
# runs as root whichever `tailscale` comes first, and the password the user
# types authorizes that. sudo is safe from this because secure_path replaces
# the caller's PATH, unless the caller hands its PATH back:
#
#   sudo env PATH="$PATH" bash -c '...'
#
# #24654 fixed this for omarchy-sudo-prompt, which now takes bare names from
# /usr/bin:/usr/sbin only. This check keeps the rest of the tree to the same
# rule. It flags:
#
#   1. pkexec followed by a literal bare program name, in shell or in a
#      QML/JS command array. An absolute path is fine, and so is a variable,
#      which this scan cannot judge.
#   2. An AUR helper told to elevate with pkexec (`--sudo pkexec`). yay hands
#      its elevator the bare word pacman. Use omarchy-sudo-prompt instead.
#   3. sudo (or another elevator) given the caller's PATH through env.
#
# Fix, in order of preference: name the program by its absolute path, or go
# through omarchy-sudo-prompt, or drop PATH="$PATH" so secure_path applies.

SCAN_DIRS=(bin install migrations default shell)

# Sites that fall back to a bare name only on a development checkout, where the
# packaged program or policy is missing and the checkout on PATH is the program
# meant. Each entry is "path|program". Keep this list short and say why.
ALLOWED_BARE=(
  # A dev checkout without the packaged policy runs the checkout's copy; a
  # normal install takes the /usr/bin path on the line above it.
  "shell/plugins/panels/disklock/Panel.qml|omarchy-security-tpm"
)

# Migrations written before this check still pass the caller's PATH to sudo.
# Changing them needs testing on linked checkouts, so they are grandfathered
# here and handled separately. Anything newer must not add the pattern.
CALLER_PATH_MIGRATION_CUTOFF=1798763355

FINDINGS=()

allowed_bare() {
  local file="$1" program="$2" entry

  for entry in "${ALLOWED_BARE[@]}"; do
    [[ $entry == "$file|$program" ]] && return 0
  done

  return 1
}

# Print the program a pkexec invocation on LINE runs, one per invocation, or
# nothing when the line runs none. pkexec's own options come first and are
# skipped; --user takes a value.
pkexec_programs() {
  local line="$1" forms="$2" rest word skip_next
  local -a words=()

  # QML/JS arrays: ["pkexec", "tailscale", ...] or ['pkexec', '--user', 'x', 'prog']
  rest=$line
  [[ " $forms " == *" array "* ]] || rest=""
  while [[ -n $rest && $rest =~ [\"\']pkexec[\"\'][[:space:]]*,(.*)$ ]]; do
    rest=${BASH_REMATCH[1]}
    local tail=$rest
    skip_next=1
    while [[ $tail =~ ^[[:space:]]*[\"\']([^\"\']*)[\"\'][[:space:]]*,?(.*)$ ]]; do
      word=${BASH_REMATCH[1]}
      tail=${BASH_REMATCH[2]}
      if ((skip_next == 0)); then
        skip_next=1
        continue
      fi
      case $word in
        --user | -u) skip_next=0 ;;
        -*) ;;
        *)
          printf '%s\n' "$word"
          break
          ;;
      esac
    done
  done

  # Shell, including shell held in a QML/JS string: ... pkexec [opts] prog ...
  rest=$line
  [[ " $forms " == *" shell "* ]] || rest=""
  while [[ -n $rest && $rest =~ (^|[[:space:];\&\|\(\`\'\"])pkexec[[:space:]]+(.*)$ ]]; do
    rest=${BASH_REMATCH[2]}
    read -r -a words <<<"$rest"
    skip_next=1
    for word in "${words[@]}"; do
      if ((skip_next == 0)); then
        skip_next=1
        continue
      fi
      case $word in
        --user | -u) skip_next=0 ;;
        --*) ;;
        *)
          printf '%s\n' "$word"
          break
          ;;
      esac
    done
  done
}

# Is WORD a literal bare program name, as opposed to a path, a variable, or
# something that is not a program at all (a redirect, the end of a string)?
bare_program() {
  local word="$1"

  word=${word#[\"\']}
  word=${word%%[\"\',;)]*}

  [[ -n $word ]] || return 1
  [[ $word == /* || $word == \$* || $word == \`* ]] && return 1
  [[ $word =~ ^[A-Za-z_][A-Za-z0-9_+-]*([.][A-Za-z0-9_+-]+)*$ ]]
}

migration_grandfathered() {
  local file="$1" stamp

  [[ $file =~ ^migrations/([0-9]+)\.sh$ ]] || return 1
  stamp=${BASH_REMATCH[1]}
  ((stamp <= CALLER_PATH_MIGRATION_CUTOFF))
}

CALLER_PATH_RE='(^|[^A-Za-z0-9_-])(sudo|doas|run0|pkexec)([[:space:]]+[^[:space:]]+)*[[:space:]]+env([[:space:]]+[^[:space:]]+)*[[:space:]]+PATH=["'"'"']?\$\{?PATH([^A-Za-z0-9_]|$)'
AUR_PKEXEC_RE='--sudo(=|[[:space:]]+)["'"'"']?pkexec([^A-Za-z0-9_-]|$)'

# Which forms a file can hold: "shell" (a shell command, also inside a QML/JS
# string), "array" (a QML/JS/Python argument list), or nothing for prose such
# as polkit policies.
file_forms() {
  local file="$1" first=""

  case $file in
    *.qml | *.js) printf 'shell array' ;;
    *.py) printf 'array' ;;
    *.sh | *.hook | bin/* | migrations/* | install/*) printf 'shell' ;;
    *)
      IFS= read -r first <"$ROOT/$file" 2>/dev/null || true
      [[ $first =~ ^#!.*[[:space:]/](bash|sh)$ ]] && printf 'shell'
      ;;
  esac
  return 0
}

scan_line() {
  local file="$1" lineno="$2" line="$3" forms="${4:-shell array}" program

  # Comments are prose, not commands.
  [[ $line =~ ^[[:space:]]*(#|//|\*) ]] && return 0

  if [[ $line == *pkexec* ]]; then
    while IFS= read -r program; do
      [[ -n $program ]] || continue
      bare_program "$program" || continue
      program=${program#[\"\']}
      program=${program%%[\"\',;)]*}
      allowed_bare "$file" "$program" && continue
      FINDINGS+=("$file:$lineno: pkexec runs the bare name '$program', which resolves through the caller's PATH
    $line
    Fix: name it by absolute path (/usr/bin/$program), or run it through omarchy-sudo-prompt.")
    done < <(pkexec_programs "$line" "$forms")

    if [[ $line =~ $AUR_PKEXEC_RE ]]; then
      FINDINGS+=("$file:$lineno: an AUR helper elevates with pkexec, which looks up the bare 'pacman' it is handed in the caller's PATH
    $line
    Fix: --sudo omarchy-sudo-prompt, as omarchy-pkg-aur-install does.")
    fi
  fi

  if [[ " $forms " == *" shell "* && $line =~ $CALLER_PATH_RE ]] && ! migration_grandfathered "$file"; then
    FINDINGS+=("$file:$lineno: an elevated command is given the caller's PATH, which undoes sudo's secure_path
    $line
    Fix: drop PATH=\"\$PATH\" and call programs by absolute path.")
  fi
}

# The scan must catch what it exists to catch, and leave alone what is safe.
self_test() {
  local line expect label
  local -a cases=(
    'bad|pkexec usermod -aG input "$USER"'
    'bad|  exec pkexec --user root tailscale up'
    'bad|    operatorProcess.command = ["pkexec", "tailscale", "set", "--operator=" + userName]'
    "bad|    command: ['pkexec', '--user', 'root', 'tailscale', 'login']"
    "bad|      'exec pkexec omarchy-example panel',"
    'bad|  [[ -t 0 ]] || elevate=(--sudo pkexec --sudoflags "")'
    'bad|sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '"'"
    'bad|sudo -n env FOO=1 PATH=$PATH omarchy-apply-gpu-memory'
    'good|pkexec /usr/bin/usermod -aG input "$USER"'
    'good|    operatorProcess.command = ["pkexec", "/usr/bin/tailscale", "set", "--operator=" + userName]'
    'good|  pkexec "${install[@]}" || exit'
    'good|    exec pkexec "$PACKAGED_PATH" "$@"'
    'good|  [[ -t 0 ]] || elevate=(--sudo omarchy-sudo-prompt --sudoflags "")'
    'good|# pkexec tailscale would look the name up in PATH'
    'good|  // running via pkexec with --operator creates the profile'
    'good|command -v pkexec >/dev/null'
    'good|sudo env -i PATH=/usr/bin:/usr/sbin bash -c true'
  )

  for line in "${cases[@]}"; do
    expect=${line%%|*}
    line=${line#*|}
    FINDINGS=()
    scan_line "self-test.sh" 1 "$line"
    if [[ $expect == bad ]]; then
      ((${#FINDINGS[@]} > 0)) || fail "the scan flags: $line"
    else
      ((${#FINDINGS[@]} == 0)) || fail "the scan leaves alone: $line" "$(printf '%s\n' "${FINDINGS[@]}")"
    fi
  done
  FINDINGS=()
}

require_command git

self_test
pass "the scan flags bare pkexec names, pkexec as an AUR elevator, and a caller PATH handed to sudo"

declare -A FORMS=()
scanned=0
while IFS= read -r -d '' file; do
  scanned=$((scanned + 1))
done < <(git -C "$ROOT" ls-files -z -- "${SCAN_DIRS[@]}")

((scanned > 100)) || fail "the scan reaches bin/, install/, migrations/, default/ and shell/" \
  "only $scanned files found"
pass "the scan reaches bin/, install/, migrations/, default/ and shell/ ($scanned files)"

# Only lines that mention pkexec or set PATH can match, so let git find them.
set +e
scan_output=$(git -C "$ROOT" grep -n -I -E -e 'pkexec' -e 'PATH=' -- "${SCAN_DIRS[@]}")
scan_status=$?
set -e
# git grep: 0=matches, 1=no matches (both fine); >=2 real error
if (( scan_status > 1 )); then
  echo "FAIL: source scan errored (git grep exit $scan_status) - results incomplete" >&2
  exit 1
fi
while IFS= read -r match; do
  [[ $match =~ ^([^:]+):([0-9]+):(.*)$ ]] || continue
  file=${BASH_REMATCH[1]}
  lineno=${BASH_REMATCH[2]}
  line=${BASH_REMATCH[3]}
  [[ -v FORMS[$file] ]] || FORMS["$file"]=$(file_forms "$file")
  [[ -n ${FORMS[$file]} ]] || continue
  scan_line "$file" "$lineno" "$line" "${FORMS[$file]}"
done <<< "$scan_output"

if ((${#FINDINGS[@]} > 0)); then
  fail "root never resolves a program name through the caller's PATH" \
    "$(printf '%s\n\n' "${FINDINGS[@]}")"
fi
pass "root never resolves a program name through the caller's PATH"
