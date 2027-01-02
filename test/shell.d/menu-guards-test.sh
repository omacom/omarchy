#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const menu = requireFromRoot('shell/plugins/menu/MenuModel.js')

const items = {
  'setup.default.browser.brave': { id: 'setup.default.browser.brave', when: 'omarchy-pkg-present brave-bin', checked: '[[ "$(omarchy-default-browser)" == "brave" ]]' },
  'setup.default.browser.zen': { id: 'setup.default.browser.zen', when: 'omarchy-pkg-present zen-browser-bin', checked: '[[ "$(omarchy-default-browser)" == "zen" ]]' },
  'install.browser.zen': { id: 'install.browser.zen', disabled: 'omarchy-pkg-present zen-browser-bin' },
  'plain': { id: 'plain', label: 'No guards' }
}
const script = menu.guardScript(items)
const browserSlot = `\${__omarchy_read_${menu.guardReaders.indexOf('omarchy-default-browser')}}`

// Each guard answers as <id>:<w|c|d>:<0|1>, and an item with nothing to
// evaluate gives no row at all.
const answers = require('child_process').execFileSync('bash', ['-c', menu.guardScript({
  shown: { id: 'shown', when: 'true' },
  unchecked: { id: 'unchecked', checked: 'false' },
  disabled: { id: 'disabled', disabled: 'true' },
  plain: items.plain
})], { encoding: 'utf8', env: { ...process.env, XDG_RUNTIME_DIR: '' } }).trim().split('\n').sort()
assertDeepEqual(
  answers,
  ['disabled:d:1', 'shown:w:1', 'unchecked:c:0'],
  'guard script reports when:, checked: and disabled: per item and skips items with nothing to evaluate'
)
assertEqual(menu.guardScript({ plain: items.plain }), '', 'guard script is empty when no item carries a guard')

// The cost the menu is paying is per fork, not per expression, so what makes
// the batch fast is asking each command once however many rows want it.
assertEqual(
  (script.match(/^exec \{__omarchy_read_fd_\d+\}< <\(omarchy-default-browser /gm) || []).length,
  1,
  'guard script reads a value command once for the whole batch'
)
assert(
  script.includes(`[[ "${browserSlot}" == "brave" ]]`) && !script.includes('"$(omarchy-default-browser)"'),
  'guard script substitutes the captured answer into the expression'
)
assert(
  script.indexOf('__omarchy_read_') < script.indexOf('if { omarchy-pkg-present'),
  'guard script captures readers before any guard runs, since $() would trap a lazy memo in its subshell'
)

// Substitution is confined to the plain `$(reader)` form on purpose. A
// function shadowing the name would also catch these, and answer them wrong.
const untouched = menu.guardScript({
  a: { id: 'a', when: 'command -v omarchy-dns' },
  b: { id: 'b', when: '[[ "$(OMARCHY_PATH=/usr/share/omarchy omarchy-channel-current)" == "stable" ]]' },
  c: { id: 'c', when: '(( $(omarchy-default-browser | wc -l) == 1 ))' }
})
assert(
  untouched.includes('command -v omarchy-dns')
    && untouched.includes('$(OMARCHY_PATH=/usr/share/omarchy omarchy-channel-current)')
    && untouched.includes('$(omarchy-default-browser | wc -l)'),
  'guard script leaves every form but the plain substitution to run the real command'
)
assert(
  !/^__omarchy_read_/m.test(untouched),
  'guard script captures nothing when no guard uses the plain substitution'
)

// A command several guards run first starts once too, and each of them tests
// the status it left. Anywhere else it runs as written: inside [[ ]], quotes
// or a piped group it is not a command of the guard's own shell, after a `cd`
// it may answer differently, and `$?`, `$_` or PIPESTATUS read more than
// whether it was zero.
const kept = [
  '[[ -n $HOME && omarchy-hw-x86 && -n $HOME ]]',
  "bash -c 'true && omarchy-hw-x86 && true'",
  '{ omarchy-hw-x86; } | grep -q x86',
  'cd / && omarchy-hw-x86',
  'omarchy-hw-x86 || (( $? == 2 ))',
  'omarchy-hw-x86 || (( PIPESTATUS[0] == 2 ))',
  'omarchy-hw-x86 && [[ $_ == omarchy-hw-x86 ]]'
]
const probed = menu.guardScript(Object.assign({
  a: { id: 'a', when: 'omarchy-hw-x86 && omarchy-pkg-missing steam' },
  b: { id: 'b', when: '! omarchy-hw-x86' },
  c: { id: 'c', disabled: 'omarchy-hw-x86 || omarchy-hw-laptop' }
}, Object.fromEntries(kept.map((when, i) => [`k${i}`, { id: `k${i}`, when }]))))
assertEqual(
  (probed.match(/^exec \{__omarchy_probe_fd_\d+\}< <\(omarchy-hw-x86 /gm) || []).length,
  1,
  'guard script runs a command several guards test once for the whole batch'
)
assert(
  /^if \{ ! \[\[ \$\{__omarchy_probe_\d+-\} == 0 \]\]; \}/m.test(probed)
    && (probed.match(/^if \{[^\n]*omarchy-hw-x86/gm) || []).length === kept.length
    && kept.every(when => probed.includes(`if { ${when}; }`)),
  'guard script tests the status in every guard that runs the command first, and leaves every other form as written'
)

// Only a command some guard runs unconditionally is started early: one that
// every guard puts behind another condition may never have run at all. And
// only the bare form is taken; a pipe, a redirection, a quoted argument or a
// capture is left to run as written, as are the helpers answered inside bash.
const unprobed = menu.guardScript({
  a: { id: 'a', when: 'omarchy-hw-x86 && omarchy-hw-touchpad' },
  b: { id: 'b', when: 'omarchy-hw-laptop && omarchy-hw-touchpad' },
  c: { id: 'c', when: 'omarchy-dns | grep -q Cloudflare' },
  d: { id: 'd', when: 'omarchy-dns | grep -q Google' },
  e: { id: 'e', when: 'omarchy-hyprland-corners >/dev/null' },
  f: { id: 'f', when: 'omarchy-hyprland-corners >/dev/null' },
  g: { id: 'g', when: 'omarchy-toggle-enabled "bar off"' },
  h: { id: 'h', when: 'omarchy-toggle-enabled "bar off"' },
  i: { id: 'i', when: 'omarchy-pkg-present steam' },
  j: { id: 'j', when: 'omarchy-pkg-present steam' },
  k: { id: 'k', when: 'cd / && [[ -d etc ]]' },
  l: { id: 'l', when: 'cd / && [[ -d usr ]]' }
})
assert(
  !/__omarchy_probe_/.test(unprobed),
  'guard script starts nothing early that a guard does not run unconditionally in its bare form'
)

// Every reader named in the shipped menu has to be listed, or it silently
// keeps forking once per row that reads it.
const fs = require('fs')
const defaultItems = menu.parseMenuJsonc(fs.readFileSync(path.join(root, 'default/omarchy/omarchy-menu.jsonc'), 'utf8'))
const guardText = defaultItems.map(item => `${item.when}\n${item.checked}\n${item.disabled}`).join('\n')
const repeated = [...new Set(
  (guardText.match(/\$\((omarchy-[a-z0-9-]+(?: [a-z0-9-]+)*)\)/g) || []).map(match => match.slice(2, -1))
)].filter(command => guardText.split(`$(${command})`).length > 2)
assertDeepEqual(
  repeated.filter(command => !menu.guardReaders.includes(command)),
  [],
  'guard readers cover every command the shipped menu reads from more than one row'
)
JS

# Runs a JS function body with the menu model in scope and prints what it
# returns.
menu_js() {
  node -e '
    const fs = require("fs")
    const path = require("path")
    const menu = require(path.join(process.env.ROOT, "shell/plugins/menu/MenuModel.js"))
    process.stdout.write(String(new Function("menu", "fs", "path", process.argv[1])(menu, fs, path)))
  ' "$1"
}

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

prelude() {
  menu_js 'return menu.guardScript({ probe: { id: "probe", when: "true" } })' | command sed '/^__omarchy_groups=()$/,$d'
}

# The prelude shadows the real commands for the length of the batch, so it has
# to answer exactly as they do -- including for arguments no shipped guard
# passes today, which an extension is free to write tomorrow.
stub_dir="$test_tmp/stubs"
mkdir -p "$stub_dir"

# `pacman -Q` resolves a name through what installed packages provide, so gvim
# answers for vim and bash answers for sh. A set built from `pacman -Qq` alone
# would miss both and offer to install what is already there.
#
# `-Qi` wraps a long list onto indented continuation lines whenever COLUMNS is
# set, so gvim's provides arrive the way a wrapped terminal would emit them.
cat >"$stub_dir/pacman" <<'STUB'
#!/bin/bash
case "$1" in
-Qq)
  printf '%s\n' bash gvim
  ;;
-Qi)
  cat <<'INFO'
Name            : bash
Provides        : sh
Version         : 5.3.0-1
Name            : gvim
Provides        : vim=9.2.0849-1
                  xxd
Version         : 9.2-1
INFO
  ;;
-Q)
  if [[ $2 == "--" ]]; then
    shift 2
  else
    shift
  fi
  for want in "$@"; do
    case "${want%%[<>=]*}" in bash | gvim | sh | vim | xxd) ;; *) exit 1 ;; esac
  done
  ;;
esac
exit 0
STUB
chmod +x "$stub_dir/pacman"
printf '#!/bin/bash\nexit 0\n' >"$stub_dir/gvim"
chmod +x "$stub_dir/gvim"

guard_prelude=$(prelude)

# Arguments reach both sides as argv. Interpolating them into the shadow's
# script text would let `bash>=1` parse as a redirection, so the case that
# exists to prove constraints work would quietly test `bash` instead.
assert_helper_agrees() {
  local description="$1" helper="$2"
  shift 2

  local real=0 shadowed=0
  PATH="$stub_dir:$PATH" "$ROOT/bin/$helper" "$@" >/dev/null 2>&1 || real=$?
  # No runtime dir, so the stub's set is built fresh rather than read from the
  # machine's stored one (or stored in its place).
  XDG_RUNTIME_DIR="" PATH="$stub_dir:$PATH" bash -c "$guard_prelude"$'\n'"$helper \"\$@\"" "$helper" "$@" >/dev/null 2>&1 || shadowed=$?
  ((real == shadowed)) || fail "$description" "$helper $*: real=$real shadowed=$shadowed"
}

# vim, sh and xxd are provided rather than installed, and xxd only appears on a
# wrapped continuation line; bash>=1 is a version constraint no set can answer.
pkg_cases=("bash" "vim" "sh" "xxd" "absent" "bash vim" "bash absent" "bash>=1" "vim>=1" "")
for helper in omarchy-pkg-present omarchy-pkg-missing; do
  for case in "${pkg_cases[@]}"; do
    read -r -a argv <<<"$case"
    assert_helper_agrees "guard prelude resolves packages as pacman does" "$helper" "${argv[@]}"
  done
done
pass "guard prelude resolves packages through provides, wrapping, and constraints as pacman does"

# cd is a shell builtin `command -v` finds and a PATH search does not.
cmd_cases=("gvim" "cd" "absent" "gvim absent" "gvim cd" "")
for helper in omarchy-cmd-present omarchy-cmd-missing; do
  for case in "${cmd_cases[@]}"; do
    read -r -a argv <<<"$case"
    assert_helper_agrees "guard prelude resolves commands as the real helper does" "$helper" "${argv[@]}"
  done
done
pass "guard prelude resolves commands as omarchy-cmd-present and omarchy-cmd-missing do"

# A reader is replaced by what it printed, which has to compare identically to
# the substitution it stood in for -- including the trailing newline $() drops.
reader_script=$(menu_js '
  return menu.guardScript({
    hit: { id: "hit", checked: "[[ \"$(omarchy-dns)\" == \"Cloudflare\" ]]" },
    miss: { id: "miss", checked: "[[ \"$(omarchy-dns)\" == \"Google\" ]]" }
  })
')
reader_result=$(XDG_RUNTIME_DIR="" bash -c '
omarchy-dns() { printf "Cloudflare\n"; }
export -f omarchy-dns
'"$reader_script" | sort)
[[ $reader_result == $'hit:c:1\nmiss:c:0' ]] ||
  fail "guard prelude compares a captured reader as the substitution did" "got: $reader_result"
pass "guard prelude compares a captured reader exactly as the substitution it replaced"

# The batch inherits whatever a login shell left set. A reader that exits
# nonzero must not take the rest of the menu's rows down with it.
errexit_result=$(XDG_RUNTIME_DIR="" bash -e -c '
omarchy-dns() { printf "Cloudflare\n"; return 3; }
export -f omarchy-dns
'"$reader_script"'
printf "survived\n"' 2>/dev/null)
# Rows arrive in any order, but only once every group is done.
[[ $(head -n 2 <<<"$errexit_result" | sort) == $'hit:c:1\nmiss:c:0' && $(tail -n 1 <<<"$errexit_result") == "survived" ]] ||
  fail "guard batch survives a failing reader under errexit" "got: $errexit_result"
pass "guard batch survives a reader that exits nonzero under errexit"

# Guards and readers run side by side. Each pair below only finishes if both
# halves run at once: one leaves its mark and waits for the other's, so a
# batch that ran them one after another would time out instead of answering.
rendezvous_script=$(menu_js '
  const meet = (mine, theirs) => `touch "$MEET/${mine}"; for _ in {1..40}; do [[ -e "$MEET/${theirs}" ]] && exit 0; sleep 0.05; done; exit 1`
  return menu.guardScript({
    a: { id: "a", when: `(${meet("a", "b")})` },
    b: { id: "b", when: `(${meet("b", "a")})` },
    dns: { id: "dns", checked: "[[ \"$(omarchy-dns)\" == \"Cloudflare\" ]]" },
    google: { id: "google", checked: "[[ \"$(omarchy-dns)\" == \"Google\" ]]" },
    corners: { id: "corners", checked: "[[ \"$(omarchy-hyprland-corners)\" == \"round\" ]]" }
  })
')

# The DNS reader also prints extra trailing newlines, which `$(...)` drops and
# the captured answer has to drop too.
mkdir -p "$test_tmp/meet"
rendezvous_result=$(MEET="$test_tmp/meet" bash -e -c '
omarchy-dns() { touch "$MEET/dns"; for _ in {1..40}; do [[ -e $MEET/corners ]] && break; sleep 0.05; done; [[ -e $MEET/corners ]] && printf "Cloudflare\n\n"; }
omarchy-hyprland-corners() { touch "$MEET/corners"; for _ in {1..40}; do [[ -e $MEET/dns ]] && break; sleep 0.05; done; [[ -e $MEET/dns ]] && printf "round\n"; }
export -f omarchy-dns omarchy-hyprland-corners
'"$rendezvous_script" | sort | tr '\n' ' ')
[[ $rendezvous_result == "a:w:1 b:w:1 corners:c:1 dns:c:1 google:c:0 " ]] ||
  fail "guard batch runs guards and readers side by side and reports every row once" "got: $rendezvous_result"
pass "guard batch runs guards and readers side by side and reports every row once"

# A reader's output arrives exactly as `$(...)` would have left it: leading
# and inner whitespace kept, every trailing newline dropped, and nothing at all
# when it prints only newlines or nothing.
shape_script=$(menu_js '
  return menu.guardScript({
    shape: { id: "shape", checked: "[[ \"$(omarchy-dns)\" == \"  two  words\"$'"'"'\\n'"'"'\"line\" ]]" },
    blank: { id: "blank", checked: "[[ -z \"$(omarchy-hyprland-corners)\" ]]" }
  })
')
shape_result=$(bash -c '
omarchy-dns() { printf "  two  words\nline\n\n\n"; }
omarchy-hyprland-corners() { printf "\n\n"; }
export -f omarchy-dns omarchy-hyprland-corners
'"$shape_script" | sort | tr '\n' ' ')
[[ $shape_result == "blank:c:1 shape:c:1 " ]] ||
  fail "a captured reader keeps exactly what \$(...) keeps" "got: $shape_result"
pass "a captured reader keeps exactly what \$(...) keeps"

# A command several guards run first runs once, and each of them answers from
# the status it left, negated, chained or alone, exactly as running it again
# would. A guard that hands it to another shell, pipes its output or reads
# `$?` after it runs its own.
probe_script=$(menu_js '
  return menu.guardScript({
    alone: { id: "alone", when: "omarchy-test-yes" },
    negated: { id: "negated", when: "! omarchy-test-yes" },
    either: { id: "either", when: "omarchy-test-no || true" },
    failed: { id: "failed", checked: "omarchy-test-no" },
    both: { id: "both", disabled: "omarchy-test-yes && false" },
    quoted: { id: "quoted", when: "bash -c '"'"'true && omarchy-test-yes && true'"'"'" },
    grouped: { id: "grouped", when: "{ omarchy-test-yes; } | grep -qx yes" },
    status: { id: "status", when: "omarchy-test-no || (( $? == 3 ))" }
  })
')
probe_log="$test_tmp/probe.log"
probe_result=$(PROBE_LOG="$probe_log" bash -c '
omarchy-test-yes() { echo yes >>"$PROBE_LOG"; echo yes; }
omarchy-test-no() { echo no >>"$PROBE_LOG"; return 3; }
export -f omarchy-test-yes omarchy-test-no
'"$probe_script" | sort | tr '\n' ' ')
[[ $probe_result == "alone:w:1 both:d:0 either:w:1 failed:c:0 grouped:w:1 negated:w:0 quoted:w:1 status:w:1 " ]] ||
  fail "a probed command answers every guard as running it would" "got: $probe_result"
[[ $(sort "$probe_log" | tr '\n' ' ') == "no no yes yes yes " ]] ||
  fail "a command several guards run first runs once per batch" "ran: $(tr '\n' ' ' <"$probe_log")"
pass "a command several guards run first runs once per batch and answers each of them"

# The batch is done only when every group is: a slow guard's line still
# arrives before it exits.
slow_script=$(menu_js '
  const items = {}
  for (let i = 0; i < 20; i++) items[`row${i}`] = { id: `row${i}`, when: i === 7 ? "sleep 0.3" : "true" }
  return menu.guardScript(items)
')
slow_output=$(bash -c "$slow_script")
(($(sort -u <<<"$slow_output" | wc -l) == 20)) || fail "guard batch waits for its slowest group" "got: $slow_output"
grep -qx 'row7:w:1' <<<"$slow_output" || fail "guard batch waits for its slowest group" "row7 missing"
pass "guard batch exits only after its slowest group has answered"

# A group that dies part way leaves its remaining rows unanswered, and the
# menu keeps its last complete answers only when the batch fails. Under a
# login shell's `set -u` an unset variable kills the group mid-guard.
nounset_script=$(menu_js '
  const items = {}
  for (let i = 0; i < 20; i++) items[`row${i}`] = { id: `row${i}`, when: i === 3 ? "[[ -n $OMARCHY_TEST_UNSET ]]" : "true" }
  return menu.guardScript(items)
')
nounset_status=0
env -u OMARCHY_TEST_UNSET bash -u -c "$nounset_script" >/dev/null 2>&1 || nounset_status=$?
((nounset_status != 0)) || fail "a guard group that dies part way fails the batch"
bash -c "$nounset_script" >/dev/null 2>&1 || fail "a batch whose groups all finish succeeds"
OMARCHY_TEST_UNSET=set bash -u -c "$nounset_script" >/dev/null 2>&1 ||
  fail "the batch itself runs under set -u when no guard trips it"
pass "a guard group that dies part way fails the whole batch, so the menu keeps its last answers"

# Appearance > Theme > Update runs omarchy-theme-update, which pulls the themes that
# came from a git clone and skips everything else, so the guard has to answer
# for the same set: a row that appears over a symlinked theme or a worktree's
# `.git` file opens a terminal that prints nothing and closes. Both sides ask
# omarchy-theme-extras today; the shapes below are what would tell us if one
# of them stopped.
themes_guard=$(menu_js '
  const items = menu.parseMenuJsonc(fs.readFileSync(path.join(process.env.ROOT, "default/omarchy/omarchy-menu.jsonc"), "utf8"))
  return items.find(item => item.id === "appearance.theme.update").when
')

cat >"$stub_dir/git" <<'STUB'
#!/bin/bash
: "${GIT_CALLS:=/dev/null}"
{ printf '<%s>' "$@"; printf '\n'; } >>"$GIT_CALLS"
STUB
chmod +x "$stub_dir/git"

# The updater names each theme it pulls, so what it printed is what the row
# would have been for. Run the guard the way the batch does, braces and all,
# and say which shapes are meant to show it rather than only that the two
# agree: they read the same command now, and agreement alone would hold even
# if both went wrong together.
assert_themes_guard_agrees() {
  local description="$1" home="$2" expected="$3"
  local guarded=0 updated=0

  HOME="$home" PATH="$ROOT/bin:$PATH" bash -e -c "{ $themes_guard; } >/dev/null 2>&1" || guarded=$?
  [[ -n $(HOME="$home" PATH="$ROOT/bin:$stub_dir:$PATH" "$ROOT/bin/omarchy-theme-update" 2>/dev/null) ]] || updated=1
  ((guarded == expected)) || fail "$description" "$home: guard=$guarded expected=$expected"
  ((updated == expected)) || fail "$description" "$home: update=$updated expected=$expected"
}

themes_home="$test_tmp/themes"

# A theme copied by hand has nothing to pull, a symlinked one is someone's
# working copy, and a `.git` file is a worktree living elsewhere.
mkdir -p "$themes_home/missing"
mkdir -p "$themes_home/empty/.config/omarchy/themes"
mkdir -p "$themes_home/copied/.config/omarchy/themes/handmade"
mkdir -p "$themes_home/cloned/.config/omarchy/themes/tokyo-night/.git"
mkdir -p "$themes_home/linked/.config/omarchy/themes" "$themes_home/checkout/.git"
ln -s "$themes_home/checkout" "$themes_home/linked/.config/omarchy/themes/in-progress"
mkdir -p "$themes_home/worktree/.config/omarchy/themes/branch"
printf 'gitdir: /elsewhere\n' >"$themes_home/worktree/.config/omarchy/themes/branch/.git"

for shape in missing:1 empty:1 copied:1 cloned:0 linked:1 worktree:1; do
  assert_themes_guard_agrees \
    "Theme > Update shows exactly when omarchy-theme-update has something to pull" \
    "$themes_home/${shape%:*}" "${shape#*:}"
done
pass "Theme > Update shows exactly when omarchy-theme-update has something to pull"

# Which themes get pulled, not just that something did: a name with a space in
# it is the one that goes missing the moment a path is split rather than passed
# whole, and it would still print an Updating: line on its way to the wrong
# directory.
many="$themes_home/many/.config/omarchy/themes"
mkdir -p "$many/tokyo night/.git" "$many/zen/.git" "$many/handmade"
ln -s "$themes_home/checkout" "$many/in-progress"

listed=$(HOME="$themes_home/many" LC_ALL=C "$ROOT/bin/omarchy-theme-extras")
[[ $listed == "$many/tokyo night"$'\n'"$many/zen" ]] ||
  fail "omarchy-theme-extras lists every clone and nothing else" "got: $listed"
pass "omarchy-theme-extras lists every clone and nothing else"

git_calls="$test_tmp/git-calls"
: >"$git_calls"
HOME="$themes_home/many" LC_ALL=C GIT_CALLS="$git_calls" PATH="$ROOT/bin:$stub_dir:$PATH" \
  "$ROOT/bin/omarchy-theme-update" >/dev/null 2>&1
pulled=$(<"$git_calls")
[[ $pulled == "<-C><$many/tokyo night><pull>"$'\n'"<-C><$many/zen><pull>" ]] ||
  fail "omarchy-theme-update pulls each clone by its whole path" "got: $pulled"
pass "omarchy-theme-update pulls each clone by its whole path"

# The package set is cached across batches, keyed on the local database
# directory. Each case gets its own runtime dir and database, and a pacman
# that logs every query, so what is checked is when the set gets rebuilt and
# whether a stale one could ever answer.
cache_root="$test_tmp/cache"

cache_bin="$cache_root/bin"
mkdir -p "$cache_bin"
cat >"$cache_bin/pacman" <<'STUB'
#!/bin/bash
echo "$1" >>"$PACMAN_LOG"
case "$1" in
-Qq)
  ls "$FIXTURE_DB/local" | sed 's/-[^-]*-[^-]*$//'
  ;;
-Qi)
  [[ -z ${PACMAN_QI_FAILS:-} ]] || exit 1
  # A transaction landing while the set is being read.
  case "${PACMAN_DURING_QI:-}" in
  install) mkdir -p "$FIXTURE_DB/local/zen-browser-bin-1.0-1" ;;
  lock) touch "$FIXTURE_DB/db.lck" ;;
  esac
  if [[ -d $FIXTURE_DB/local/gvim-9.2-1 ]]; then
    printf 'Name            : gvim\nProvides        : vim=9.2-1\n'
  fi
  ;;
*)
  exit 1
  ;;
esac
STUB
# pacman.conf's DBPath, which pacman-conf prints with a trailing slash.
cat >"$cache_bin/pacman-conf" <<'STUB'
#!/bin/bash
[[ $1 == "DBPath" ]] || exit 1
echo "$FIXTURE_DB/"
STUB
chmod +x "$cache_bin/pacman" "$cache_bin/pacman-conf"

cache_script=$(menu_js '
  return menu.guardScript({
    bash: { id: "bash", when: "omarchy-pkg-present bash" },
    vim: { id: "vim", when: "omarchy-pkg-present vim" },
    zen: { id: "zen", when: "omarchy-pkg-present zen-browser-bin" }
  })
')

cache_case() {
  local dir="$cache_root/$1"
  mkdir -p "$dir/runtime" "$dir/db/local/bash-5.3-1" "$dir/db/local/gvim-9.2-1"
  echo "$dir"
}

# Runs the batch for a case, printing its answers on one line and leaving the
# pacman queries it made in $dir/pacman.log.
batch() {
  local dir=$1
  shift
  : >"$dir/pacman.log"
  env PATH="$cache_bin:$PATH" PACMAN_LOG="$dir/pacman.log" FIXTURE_DB="$dir/db" OMARCHY_PACMAN_DB_PATH="$dir/db" \
    XDG_RUNTIME_DIR="$dir/runtime" "$@" bash -e -c "$cache_script" | sort | tr '\n' ' '
}

queried() {
  [[ -s $1/pacman.log ]]
}

dir=$(cache_case reuse)
[[ $(batch "$dir") == "bash:w:1 vim:w:1 zen:w:0 " ]] || fail "a first batch answers from pacman" "$(batch "$dir")"
queried "$dir" || fail "a first batch asks pacman"
[[ -f $dir/runtime/omarchy-menu-packages ]] || fail "a first batch stores the package set"
[[ $(batch "$dir") == "bash:w:1 vim:w:1 zen:w:0 " ]] || fail "a cached batch answers as pacman did, provides included"
! queried "$dir" || fail "a batch over an unchanged database does not ask pacman" "$(<"$dir/pacman.log")"
pass "a batch over an unchanged package database answers from the stored set without asking pacman"

# Upgrades rename an entry, installs add one and removals drop one; each has
# to be seen by the very next batch.
mkdir "$dir/db/local/zen-browser-bin-1.0-1"
[[ $(batch "$dir") == "bash:w:1 vim:w:1 zen:w:1 " ]] || fail "an install shows on the next batch" "$(batch "$dir")"
queried "$dir" || fail "an install makes the next batch ask pacman"
rmdir "$dir/db/local/gvim-9.2-1"
[[ $(batch "$dir") == "bash:w:1 vim:w:0 zen:w:1 " ]] || fail "a removal shows on the next batch, provides included" "$(batch "$dir")"
mv "$dir/db/local/bash-5.3-1" "$dir/db/local/bash-5.3-2"
batch "$dir" >/dev/null
queried "$dir" || fail "an upgrade makes the next batch ask pacman"
pass "installs, removals and upgrades reach the very next batch"

# Without the test seam the database is wherever pacman.conf puts it, so a
# DBPath away from /var/lib/pacman still moves the stamp the batch reads.
dir=$(cache_case dbpath)
batch "$dir" OMARCHY_PACMAN_DB_PATH= >/dev/null
[[ -f $dir/runtime/omarchy-menu-packages ]] || fail "the database pacman-conf names is cached"
mkdir "$dir/db/local/zen-browser-bin-1.0-1"
[[ $(batch "$dir" OMARCHY_PACMAN_DB_PATH=) == "bash:w:1 vim:w:1 zen:w:1 " ]] ||
  fail "an install in the database pacman-conf names reaches the next batch" "$(batch "$dir" OMARCHY_PACMAN_DB_PATH=)"
queried "$dir" || fail "an install in the database pacman-conf names makes the next batch ask pacman"
pass "the stamp follows the database pacman.conf's DBPath names"

# A database pacman is still writing must not be remembered: the entry can
# exist before its desc does, and nothing would move the stamp afterwards.
dir=$(cache_case locked)
touch "$dir/db/db.lck"
[[ $(batch "$dir") == "bash:w:1 vim:w:1 zen:w:0 " ]] || fail "a batch during a transaction still answers" "$(batch "$dir")"
[[ ! -e $dir/runtime/omarchy-menu-packages ]] || fail "a batch during a transaction stores nothing"
rm "$dir/db/db.lck"
batch "$dir" >/dev/null
queried "$dir" || fail "the batch after a transaction asks pacman"
[[ -f $dir/runtime/omarchy-menu-packages ]] || fail "the batch after a transaction stores the set"
pass "a set read while pacman holds its lock is used once and never stored"

# A transaction that starts or finishes while the set is read leaves a set
# that may be missing its packages; the checks after the queries catch both.
for during in install lock; do
  dir=$(cache_case "during-$during")
  batch "$dir" PACMAN_DURING_QI="$during" >/dev/null
  queried "$dir" || fail "a batch asks pacman before a transaction lands mid-read ($during)"
  [[ ! -e $dir/runtime/omarchy-menu-packages ]] || fail "a set read across a transaction is never stored ($during)"
  rm -f "$dir/db/db.lck"
  [[ $(batch "$dir") == "bash:w:1 vim:w:1 zen:w:$([[ $during == "install" ]] && echo 1 || echo 0) " ]] ||
    fail "the batch after a mid-read transaction answers from a fresh set ($during)" "$(batch "$dir")"
  queried "$dir" || fail "the batch after a mid-read transaction asks pacman again ($during)"
done
pass "a set read across a transaction that lands mid-read is used once and never stored"

# A failed query answers for its own batch, as before, but an empty or
# provide-less set stored now would hide rows until the next transaction.
dir=$(cache_case failed)
[[ $(batch "$dir" PACMAN_QI_FAILS=1) == "bash:w:1 vim:w:0 zen:w:0 " ]] || fail "a failed query answers for its own batch" "$(batch "$dir" PACMAN_QI_FAILS=1)"
[[ ! -e $dir/runtime/omarchy-menu-packages ]] || fail "a failed query is never stored"
[[ $(batch "$dir") == "bash:w:1 vim:w:1 zen:w:0 " ]] || fail "the batch after a failed query asks again" "$(batch "$dir")"
pass "a set from a failed pacman query is never stored"

# A set stored under another stamp is never believed.
dir=$(cache_case stale)
printf '%s\n' "0:0:0:0" bash gvim vim zen-browser-bin >"$dir/runtime/omarchy-menu-packages"
[[ $(batch "$dir") == "bash:w:1 vim:w:1 zen:w:0 " ]] || fail "a set stored under another stamp is ignored" "$(batch "$dir")"
queried "$dir" || fail "a set stored under another stamp makes the batch ask pacman"
pass "a set stored under another database stamp is ignored and replaced"

dir=$(cache_case no-runtime)
[[ $(batch "$dir" XDG_RUNTIME_DIR=) == "bash:w:1 vim:w:1 zen:w:0 " ]] || fail "a batch without a runtime dir still answers"
[[ -z $(ls -A "$dir/runtime") ]] || fail "a batch without a runtime dir stores nothing"
pass "a batch without a runtime dir asks pacman and stores nothing"
