#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const U = requireFromRoot('shell/plugins/update/UpdateModel.js')

const feedAll = (chunks) => chunks.reduce((s, c) => U.feed(s, c), U.create())
const view = (s) => JSON.stringify({ step: s.step, packages: s.packages, tools: s.tools, ask: s.ask, exit: s.exit, errors: s.errors, reboot: s.reboot })

// What omarchy update says comes from the catalog its scripts read, which the
// window hands the model: a heading as it prints one, or a notice with its holes filled.
const cli = JSON.parse(require('fs').readFileSync(path.join(root, 'default/i18n/en/cli.json'), 'utf8'))
U.localize(cli)
const heading = (key) => `\x1b[32m\r\n${cli[key]}\x1b[0m\r\n`
const said = (key, ...args) => args.reduce((text, arg, i) => text.replace(`%${i + 1}`, arg), cli[key])

// A transcript in the shape omarchy update -y prints: colour codes, OSC 3008
// bookkeeping, pacman redrawing its progress lines with \r, and the markers.
const bar = (name, i, n) => [0, 40, 100].map((p) => `(${String(i).padStart(String(n).length)}/${n}) upgrading ${name.padEnd(30)} [${'#'.repeat(p / 10).padEnd(10, '-')}] ${String(p).padStart(3)}%`).join('\r')
const names = ['claude-code', 'google-chrome', 'ttf-jetbrains-mono-nerd-basic', 'spotifast-bin']
const parts = [
  heading('update.pruneCache') + 'Identifying face...\r\n',
  '\x1b]3008;start=abc;user=u;hostname=h\x1b\\' + heading('update.systemPackages') + ':: Retrieving packages...\r\n',
  ' Total ( 0/4)   0.0   B  0.00   B/s 00:00 [--------]   0%\r Total ( 2/4)  12.3 MiB  23.0 MiB/s 00:02 [###-----]  40%\r Total ( 4/4)  40.1 MiB  22.9 MiB/s 00:00 [########] 100%\r\n',
  ':: Processing package changes...\r\n',
  ...names.slice(0, 3).map((n, i) => bar(n, i + 1, 3) + '\r\n'),
  ':: Running post-transaction hooks...\r\n(1/2) Arming ConditionNeedsUpdate...\r\n\x1b]3008;end=abc\x1b\\',
  heading('update.orphans') + '  libfoo\r\n\r\n' + heading('update.removingOrphans'),
  heading('update.restartingShell') + 'All plugins have been reloaded\r\n',
  heading('update.mise') + 'Upgraded 2 tools:\r\n  claude 2.1.296 → 2.1.299\r\n  pi 1.1.0 → 1.2.0\r\n',
  heading('update.aur') + '==>\x1b(B Making package: spotifast-bin 0.13.1-1 (Wed)\x1b(B\r\n', bar(names[3], 1, 1) + '\r\n',
  '\r\n' + said('update.rebootLater', cli['update.kernelReboot'], 'omarchy-system reboot') + '\r\n\x1b]5150;exit;0\x07'
]
const transcript = parts.join('')

const whole = feedAll([transcript])
let stable = true
for (let round = 0; round < 50 && stable; round++) {
  const pieces = []
  for (let i = 0; i < transcript.length; ) { const n = 1 + Math.floor(Math.random() * 40); pieces.push(transcript.slice(i, i + n)); i += n }
  stable = view(feedAll(pieces)) === view(whole)
}
assert(stable, 'splitting the stream anywhere lands on the same picture')
assertEqual(JSON.stringify(Object.keys(whole.packages)), JSON.stringify(names), 'every upgraded package gets a tile, in order')
assert(names.every((n) => whole.packages[n] === 'done'), 'every package ends done')
assertEqual(whole.tools.map((t) => t.name).join(','), 'claude,pi', 'mise upgrades become developer tools')
assertEqual([whole.step, whole.exit, whole.errors.length].join(','), 'apps,0,0', 'a clean run ends in apps with exit 0')
assertEqual(whole.reboot, cli['update.kernelReboot'], 'the unattended reboot notice becomes a restart offer')
assertEqual(U.progress(whole), 1, 'a finished update is all the way there')
// The heading omarchy-update-keyring prints today; the step was renamed upstream once already.
assertEqual(U.feed(U.create(), heading('update.signingKeys')).activity, 'keyring', 'the signing keys heading is noticed')
let last = 0
for (const [i, part] of parts.entries()) {
  const p = U.progress(feedAll(parts.slice(0, i + 1)))
  assert(p >= last, `progress never moves backward (${last} -> ${p} at part ${i})`)
  last = p
}

// Questions are pending until output follows them.
let s = U.create()
U.feed(s, 'Identifying face...\n')
assertEqual(s.auth, 'Identifying face...', 'face authentication shows while sudo waits')
U.feed(s, '\x1b]5150;pass')
assertEqual(s.ask, null, 'half a marker is held back')

// A read can end on the first byte of an OSC sequence's ESC \ ending. The
// sequence is held back whole, so its bookkeeping never shows as transcript text.
const cut = feedAll(['\x1b]3008;start=abc;user=u;hostname=h\x1b', '\\' + heading('update.systemPackages')])
assertEqual(cut.lines.concat([cut.tail]).join('|').replace(/\|+$/, ''), cli['update.systemPackages'], 'a marker ending cut after its escape leaves no bookkeeping in the transcript')
assertEqual(cut.step, 'packages', 'the heading after a split marker ending still moves the step along')
U.feed(s, 'word\x07')
assertEqual(s.ask && s.ask.kind, 'password', 'the sudo prompt marker asks for the password')
U.feed(s, '\nSorry, try again.\n\x1b]5150;password\x07')
assert(s.ask.retry, 'a second password prompt after a failure is a retry')
U.feed(s, '\n' + heading('update.systemPackages'))
assertEqual([s.ask, s.step].join(','), ',packages', 'output after a question answers it')

U.feed(s, ':: Proceed with installation? [Y/n] ')
assertEqual([s.ask.kind, s.ask.question, s.ask.yes].join(','), 'pacman,Proceed with installation?,true', 'a pacman prompt left on the last line is a question')
U.feed(s, 'y\n(1/2) removing python-foo  [####] 100%\n')
assertEqual(s.ask, null, 'answering clears the question')
assert(!('python-foo' in s.packages), 'removals are not tiles')

// Other PAM modules, and prompts nobody planned for.
s = U.create()
U.feed(s, 'Please touch the device.\n')
assertEqual(s.auth, 'Please touch the device.', 'security keys show while sudo waits')
U.feed(s, '( 3/9) Updating fontconfig cache...\n')
assertEqual(s.auth, '', 'the next line clears the sign-in hint')
U.feed(s, "Enter PIN for 'YubiKey': ")
assertEqual([s.ask.kind, s.ask.secret, s.ask.question].join(','), "input,true,Enter PIN for 'YubiKey':", 'a PIN prompt is a secret input')
U.feed(s, ' Total ( 1/9)  1.2 MiB  3.4 MiB/s 00:01 [###---]  12%')
assertEqual(s.ask, null, 'download progress is not a question')
U.feed(s, '\n## Where should it be installed ? [/usr/local/bin] ')
assertEqual([s.ask.kind, s.ask.secret, s.ask.question].join(','), 'input,false,## Where should it be installed ? [/usr/local/bin]', 'a question with its default in brackets is a prompt')

// One-click installs: what is being installed and what the installer said last.
s = U.create()
U.feed(s, 'Installing Chrome...\r\nresolving dependencies...\r\nPackages (2) libfoo-1-1 google-chrome-155-1\r\n:: Processing package changes...\r\n')
U.feed(s, bar('libfoo', 1, 2) + '\r\n' + bar('google-chrome', 2, 2) + '\r\nwarning: something\r\n\r\nChrome browser installed. Make it the default via Setup > Defaults > Browser.\r\n')
assertEqual(s.subject, 'Chrome', 'the installer names what it installs')
assertEqual(s.note, 'Chrome browser installed. Make it the default via Setup > Defaults > Browser.', "the installer's last word is kept")
assert(!s.opened && U.transfer(s) > 0.9, 'a finished transaction is nearly done')
assert(U.namesSubject('google-chrome', 'Chrome') && !U.namesSubject('libfoo', 'Chrome'), 'the app tile follows the package named like it')
const installed = U.installedAtListed('spotifast-bin 0.14.0-1\ncursor-bin 1.7.38-1\n', { 'spotifast-bin': '0.14.0-1', 'cursor-bin': '1.7.44-1', 'slack-desktop': '4.46.101-1' })
assertEqual(JSON.stringify(installed), '{"spotifast-bin":true}', 'only packages installed at the listed version count as updated')
U.feed(s, '\x1b]5150;opened;google-chrome\x07\x1b]5150;input;no;Icon URL/name> ;Could not fetch favicon\x07')
assertEqual(s.opened, 'google-chrome', 'an installer that opens the app itself names its package')
assertEqual([s.ask.kind, s.ask.secret, s.ask.question, s.ask.hint].join(','), 'input,false,Icon URL/name> ,Could not fetch favicon', 'the gum input marker carries its prompt')
U.feed(s, '\n\x1b]5150;confirm;no;Remove 2 packages?\x07')
assertEqual([s.ask.kind, s.ask.yes, s.ask.question].join(','), 'confirm,false,Remove 2 packages?', 'the gum confirm marker carries its default')

// Plugins the window takes along: its own step marker stands in for a heading,
// and omarchy-plugin-update names each plugin it looked at.
s = U.create()
U.feed(s, '\x1b]5150;step;prepare;plugins\x07acme.weather is up to date.\nUpdated acme.clock.\nomarchy-plugin-update: cannot fast-forward \'acme.vpn\'; you have local changes\n')
assertEqual([s.step, s.activity].join(','), 'prepare,plugins', 'the step marker moves the step along')
assertEqual(JSON.stringify(s.plugins), '{"acme.weather":"done","acme.clock":"done"}', 'each plugin omarchy-plugin-update reports is done')
assertEqual(s.errors.length, 1, 'a plugin that could not be updated is an error')

// omarchy update goes on when mise or the AUR fails and still exits 0; the
// notice it prints instead is the hiccup the window reports.
s = U.create()
U.feed(s, '\x1b[33m\n' + said('update.aurFailed', "'omarchy update aur pkgs'") + '\x1b[0m\n\x1b]5150;exit;0\x07')
assertEqual([s.exit, s.errors.length].join(','), '0,1', 'a failed optional update is an error even when the run exits 0')

// omarchy update prints its headings through omarchy-i18n, so a session in
// another language gets them translated; the model matches the catalog's strings.
s = U.create()
U.localize({ 'update.systemPackages': 'Systempakete aktualisieren', 'update.migration': 'Migration (%1) läuft', 'update.rebootLater': 'Führe %2 aus, wenn bereit: %1' })
U.feed(s, '\x1b[32m\nSystempakete aktualisieren\x1b[0m\n\x1b[32m\nMigration (1700000000) läuft\x1b[0m\n')
assertEqual(s.step, 'configure', 'translated headings move the steps along')
U.feed(s, 'Führe omarchy-system reboot aus, wenn bereit: Der Kernel wurde aktualisiert.\n')
assertEqual(s.reboot, 'Der Kernel wurde aktualisiert.', 'the translated reboot notice still gives its reason, wherever the translation puts it')
U.localize(cli)
U.feed(s, heading('update.aur'))
assertEqual(s.step, 'apps', 'the session catalog put back, its headings match again')
JS

# The gum stand-in turns confirm into a marker and reads the answer back.
output=$(printf 'y\n' | script -qec "$ROOT/shell/plugins/update/shims/gum confirm --default=false --affirmative Yes 'Install it?' && echo yes" /dev/null 2>&1 | tr -d '\r')
[[ $output == *$'\e]5150;confirm;no;Install it?\a'* && $output == *yes ]] || fail 'gum confirm becomes a window question' "$output"
pass 'gum confirm becomes a window question'

# sudo, pacman, yay and omarchy-pkg-add-curated speak English for the window to read, by their own name.
probe=$(mktemp -d)
ln -s "$ROOT/shell/plugins/update/shims/english" "$probe/env"
output=$(LC_ALL=C "$probe/env" | grep '^LC_ALL=')
rm -rf "$probe"
[[ $output == "LC_ALL=C.UTF-8" ]] || fail 'the tools the window reads run in English' "$output"
[[ $(readlink "$ROOT/shell/plugins/update/shims/sudo") == "english" && $(readlink "$ROOT/shell/plugins/update/shims/pacman") == "english" && $(readlink "$ROOT/shell/plugins/update/shims/yay") == "english" && $(readlink "$ROOT/shell/plugins/update/shims/omarchy-pkg-add-curated") == "english" ]] ||
  fail 'the tools the window reads run in English' 'sudo, pacman, yay and omarchy-pkg-add-curated should link to shims/english'
pass 'the tools the window reads run in English'

# The real tool is the next on PATH past the stand-ins: the checkout's own
# omarchy-pkg-add-curated under omarchy dev link, before the package's.
probe=$(mktemp -d)
printf '#!/bin/bash\necho "real:$LC_ALL"\n' >"$probe/omarchy-pkg-add-curated"
chmod +x "$probe/omarchy-pkg-add-curated"
output=$(PATH="$ROOT/shell/plugins/update/shims:$probe:$PATH" omarchy-pkg-add-curated 2>&1)
rm -rf "$probe"
[[ $output == "real:C.UTF-8" ]] || fail "the English stand-in hands over to the checkout's own copy" "$output"
pass "the English stand-in hands over to the checkout's own copy"

# An app the installer launches gets the caller's environment back, so its
# terminals ask sudo and gum questions on screen and open a window for a nested install.
probe=$(mktemp -d)
ln -s "$ROOT/shell/plugins/update/shims/launch" "$probe/env"
output=$(PATH="$ROOT/shell/plugins/update/shims:$PATH" OMARCHY_UPDATE_WINDOW=1 SUDO_PROMPT=marker TERM=dumb "$probe/env" | grep -E '^(PATH|OMARCHY_UPDATE_WINDOW|SUDO_PROMPT|TERM)=')
rm -rf "$probe"
[[ $output == "PATH=$PATH" ]] || fail 'a launched app gets the environment back' "$output"
[[ $(readlink "$ROOT/shell/plugins/update/shims/setsid") == "launch" && $(readlink "$ROOT/shell/plugins/update/shims/omarchy-launch-app") == "launch" && $(readlink "$ROOT/shell/plugins/update/shims/gtk-launch") == "launch" ]] ||
  fail 'a launched app gets the environment back' 'setsid, omarchy-launch-app and gtk-launch should link to shims/launch'
pass 'a launched app gets the environment back'

# The launch tells the window first, on the terminal, since the installer's
# launch line sends the app's output to /dev/null. It names the package the
# program belongs to, so a folder opened after the install is not the app.
probe=$(mktemp -d)
ln -s "$ROOT/shell/plugins/update/shims/launch" "$probe/true"
output=$(script -qec "$probe/true omarchy-launch-app -- /usr/bin/bash -c :" /dev/null 2>&1)
[[ $output == *$'\e]5150;opened;bash\a'* ]] || fail 'the window hears which app the installer launches' "$output"
pass 'the window hears which app the installer launches'
output=$(script -qec "$probe/true gtk-launch not.Installed" /dev/null 2>&1)
rm -rf "$probe"
[[ $output == *$'\e]5150;opened;not.Installed\a'* ]] || fail 'a launch no package owns is named as it is' "$output"
pass 'a launch no package owns is named as it is'

# omarchy-launch-app is handed to Omarchy's own copy, which a development
# checkout links in place of the packaged one.
probe=$(mktemp -d)
mkdir -p "$probe/bin"
printf '#!/bin/bash\necho "real:$*"\n' >"$probe/bin/omarchy-launch-app"
chmod +x "$probe/bin/omarchy-launch-app"
ln -s "$ROOT/shell/plugins/update/shims/launch" "$probe/omarchy-launch-app"
output=$(OMARCHY_PATH=$probe script -qec "$probe/omarchy-launch-app -- gtk-launch not.Installed" /dev/null 2>&1)
rm -rf "$probe"
[[ $output == *'real:-- gtk-launch not.Installed'* ]] || fail "the launch stand-in hands omarchy-launch-app to Omarchy's own copy" "$output"
pass "the launch stand-in hands omarchy-launch-app to Omarchy's own copy"

# Inside the window, an installer handing over to another one runs in place.
output=$(OMARCHY_UPDATE_WINDOW=1 "$ROOT/bin/omarchy-launch-install" 'echo inline')
[[ $output == "inline" ]] || fail 'a nested install runs inside the window' "$output"
pass 'a nested install runs inside the window'

# A shell that had the request but ran out of time answering may be running the
# install already: the launcher reports that rather than start a second copy in
# a terminal, which only a shell that is not running gets.
mock=$(mktemp -d)
printf '#!/bin/bash\necho "omarchy-shell is $IPC_SAYS" >&2\nexit 1\n' >"$mock/omarchy-shell"
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >"$TERMINAL_RAN"\n' >"$mock/omarchy-launch-floating-terminal-with-presentation"
chmod +x "$mock"/*
output=$(IPC_SAYS="not responding" TERMINAL_RAN="$mock/ran" PATH="$mock:$PATH" "$ROOT/bin/omarchy-launch-install" 'omarchy-install-browser chrome' 2>&1) && status=0 || status=$?
[[ $status != 0 && ! -e $mock/ran && $output == *"not responding"* ]] || fail 'an install the shell may have taken is not started again' "status=$status output=$output ran=$(cat "$mock/ran" 2>/dev/null)"
IPC_SAYS="not running" TERMINAL_RAN="$mock/ran" PATH="$mock:$PATH" "$ROOT/bin/omarchy-launch-install" 'omarchy-install-browser chrome' 2>/dev/null
[[ $(cat "$mock/ran" 2>/dev/null) == "omarchy-install-browser chrome" ]] || fail 'an install the shell may have taken is not started again' "without a shell the terminal should run it: $(cat "$mock/ran" 2>/dev/null)"
rm -rf "$mock"
pass 'an install the shell may have taken is not started again'

# The window can answer gum confirm and input, not draw a picker, an editor or
# a full-screen wizard, so an install it runs must not open one, nor any helper
# the install calls. Nor can it show a sign-in URL: tailscale up and hey setup
# print one and wait, and once ends in a TUI, so those three stay in the terminal.
# The rows that go through omarchy-install-app, omarchy-install-and-launch and
# omarchy-install-font open the window too, and are read by those helpers' names.
declare -A scanned
interactive() {
  local command=$1 depth=$2 script="$ROOT/bin/$1" next
  [[ -f $script && -z ${scanned[$command]:-} ]] || return 1
  scanned[$command]=1
  grep -v '^\s*#' "$script" | grep -qE 'gum (choose|filter|file|write)|\bfzf\b|[^-]onboard\b|tailscale up\b|\bhey setup\b|^\s*sudo once\s*$' && { echo "$command"; return 0; }
  (( depth < 4 )) || return 1
  # omarchy-install-gaming-epic asks omarchy-boot-switch --available, which neither
  # switches nor asks; the units the switch enables and the resume step it
  # schedules for the next boot are not run by the install, so they are not followed.
  [[ $command != "omarchy-boot-switch" ]] || return 1
  # A unit the script enables (omarchy-boot-notify.service) is not a call.
  for next in $(grep -v '^\s*#' "$script" | grep -oE '\bomarchy-[a-z0-9-]+(\.[a-z]+)?' | grep -v '\.' | sort -u); do
    interactive "$next" $((depth + 1)) && return 0
  done
  return 1
}
while IFS= read -r command; do
  scanned=()
  if culprit=$(interactive "${command%% *}" 0); then
    fail "installs opened in the update window ask nothing it cannot show" "${command%% *} reaches $culprit, which draws a picker, a wizard or a TUI, or waits for a sign-in; leave it in the terminal"
  fi
  # The window reads the exit status, so an installer that ends in
  # `gum confirm ... && reboot` reports a declined reboot as a failed install.
  script="$ROOT/bin/${command%% *}"
  if [[ -f $script && $(grep -vE '^\s*(#|$)' "$script" | tail -1) =~ ^[[:space:]]*gum\ confirm.*\&\& ]]; then
    fail 'declining an optional reboot does not fail an install' "${command%% *} ends in a gum confirm chained with &&; put the reboot in an if"
  fi
  # Likewise an installer that carries on after a package it adds fails: the
  # window would call the install done. set -e, or check the result.
  if [[ -f $script ]] && ! grep -qE '^set -e' "$script" && grep -vE '^\s*#' "$script" | grep -qE '^\s*omarchy-pkg-(aur-)?add\b[^|]*$'; then
    fail 'a failed package fails an install opened in the update window' "${command%% *} ignores what omarchy-pkg-add returns; run it under set -e or check the result"
  fi
done < <(grep -oE '"action":"(omarchy-launch-install |omarchy-install-(app|and-launch|font) )[^"]*"' "$ROOT/default/omarchy/omarchy-menu.jsonc" | sed -E "s/^\"action\":\"(omarchy-launch-install )?//; s/\"\$//; s/'//g")
pass 'installs opened in the update window ask nothing it cannot show'
pass 'declining an optional reboot does not fail an install'
pass 'a failed package fails an install opened in the update window'

# The window reads the exit status, so an installer whose package fails to
# install must fail with it, or the window calls the install done.
probe=$(mktemp -d)
printf '#!/bin/bash\nexit 1\n' >"$probe/omarchy-pkg-add"
chmod +x "$probe/omarchy-pkg-add"
output=$(HOME=$probe PATH="$probe:$PATH" "$ROOT/bin/omarchy-install-terminal" kitty 2>&1) && code=0 || code=$?
rm -rf "$probe"
(( code != 0 )) || fail 'a failed package fails the terminal install' "exit $code: $output"
pass 'a failed package fails the terminal install'

# A run that ends while the shell restarts would end unseen: run.sh leaves its
# exit status behind, and the next shell shows the result.
state=$(mktemp -d)
bash "$ROOT/shell/plugins/update/run.sh" "$state" 'exit 3' >/dev/null 2>&1 || true
[[ ! -e $state/active && $(<"$state/finished") == 3 ]] || fail 'a finished run leaves its exit status for the next shell' "$(ls "$state")"
rm -rf "$state"
pass 'a finished run leaves its exit status for the next shell'

# An installer that puts the app's launch in the background and exits straight
# after would hang its terminal up on the launch while the app is still being
# looked up; the run stays until the launch is in its own session. A slow
# package lookup makes sure the installer's exit comes first.
mock=$(mktemp -d)
printf '#!/bin/bash\nsleep 0.3\necho bash\n' >"$mock/pacman"
chmod +x "$mock/pacman"
state=$(mktemp -d)
PATH="$mock:$PATH" bash "$ROOT/shell/plugins/update/run.sh" "$state" "(setsid sh -c ': >$state/launched' >/dev/null 2>&1 &)" >/dev/null 2>&1 || true
for _ in {1..20}; do [[ -e $state/launched ]] && break; sleep 0.1; done
[[ -e $state/launched ]] || fail 'a launch outlives the installer that made it' "$(tr -d '\r' <"$state/out" 2>/dev/null)"
rm -rf "$state" "$mock"
pass 'a launch outlives the installer that made it'

# What the window runs gets the session's environment, not the shell's own
# jemalloc, Qt theme and portal settings, so an app the installer launches
# looks like one launched from the menu.
state=$(mktemp -d)
MALLOC_CONF=narenas:2 QT_NO_XDG_DESKTOP_PORTAL=1 QT_QPA_PLATFORMTHEME= OMARCHY_CHILD_QT_QPA_PLATFORMTHEME=qtengine \
  bash "$ROOT/shell/plugins/update/run.sh" "$state" 'env' >/dev/null 2>&1 || true
output=$(grep -E '^(MALLOC_CONF|QT_NO_XDG_DESKTOP_PORTAL|QT_QPA_PLATFORMTHEME|OMARCHY_CHILD_QT_QPA_PLATFORMTHEME)=' "$state/out" | tr -d '\r')
rm -rf "$state"
[[ $output == "QT_QPA_PLATFORMTHEME=qtengine" ]] || fail 'the run gets the session environment back' "$output"
pass 'the run gets the session environment back'

# A preview that could not ask the AUR says so, as one that could not ask the
# repositories does, instead of passing for up to date.
mock=$(mktemp -d)
printf '#!/bin/bash\nexit 2\n' >"$mock/checkupdates"
printf '#!/bin/bash\nexit 1\n' >"$mock/pacman"
printf '#!/bin/bash\n[[ $1 == --pending ]] && echo foreign-pkg\n' >"$mock/omarchy-update-aur-pkgs"
printf '#!/bin/bash\nexit 1\n' >"$mock/omarchy-pkg-aur-accessible"
printf '#!/bin/bash\necho "foreign-pkg 1.0-1 -> 1.1-1"\necho "repo-origin-pkg 2.0-1 -> 2.1-1"\n' >"$mock/yay"
chmod +x "$mock"/*
output=$(HOME=$mock OMARCHY_PATH=/usr/share/omarchy PATH="$mock:$PATH" "$ROOT/shell/plugins/update/pending.sh")
[[ $output == "unknown" ]] || fail 'an unreachable AUR is no answer' "$output"
printf '#!/bin/bash\nexit 0\n' >"$mock/omarchy-pkg-aur-accessible"
output=$(HOME=$mock OMARCHY_PATH=/usr/share/omarchy PATH="$mock:$PATH" "$ROOT/shell/plugins/update/pending.sh")
rm -rf "$mock"
[[ $output == $'aur\tforeign-pkg\t1.0-1\t1.1-1\t' ]] || fail 'an unreachable AUR is no answer' "a reachable AUR lists the updates the AUR step would make: $output"
pass 'an unreachable AUR is no answer'

# A development checkout behind its upstream is the update the bar's icon
# announced, so the preview lists it instead of passing for up to date. One
# whose upstream cannot be reached is no answer either.
mock=$(mktemp -d)
printf '#!/bin/bash\nexit 2\n' >"$mock/checkupdates"
printf '#!/bin/bash\nexit 1\n' >"$mock/pacman"
printf '#!/bin/bash\nexit 1\n' >"$mock/omarchy-update-aur-pkgs"
chmod +x "$mock"/*
git -c init.defaultBranch=main init -q "$mock/upstream"
commit() { git -C "$1" -c user.name=t -c user.email=t@example.com -c commit.gpgsign=false commit -q --allow-empty -m "$2"; }
commit "$mock/upstream" one
git clone -q "$mock/upstream" "$mock/checkout"
commit "$mock/upstream" two
output=$(HOME=$mock OMARCHY_PATH="$mock/checkout" PATH="$mock:$PATH" "$ROOT/shell/plugins/update/pending.sh")
expected=$'checkout\tomarchy-dev-checkout\t'$(git -C "$mock/upstream" rev-parse --short=7 HEAD~1)$'\t'$(git -C "$mock/upstream" rev-parse --short=7 HEAD)$'\t'
[[ $output == "$expected" ]] || fail 'a checkout behind its upstream is listed' "expected $expected, got $output"
git -C "$mock/checkout" pull -q --ff-only
git -C "$mock/checkout" remote set-url origin "$mock/gone"
output=$(HOME=$mock OMARCHY_PATH="$mock/checkout" PATH="$mock:$PATH" "$ROOT/shell/plugins/update/pending.sh")
[[ $output == "unknown" ]] || fail 'a checkout behind its upstream is listed' "an upstream it cannot reach is no answer: $output"
output=$(HOME=$mock OMARCHY_PATH=/usr/share/omarchy PATH="$mock:$PATH" "$ROOT/shell/plugins/update/pending.sh")
[[ -z $output ]] || fail 'a checkout behind its upstream is listed' "a packaged install has no checkout to list: $output"
rm -rf "$mock"
pass 'a checkout behind its upstream is listed'

# A plugin added from git with new commits upstream is offered with the rest;
# one that is current, or not a git checkout at all, is not.
mock=$(mktemp -d)
printf '#!/bin/bash\nexit 2\n' >"$mock/checkupdates"
printf '#!/bin/bash\nexit 1\n' >"$mock/pacman"
printf '#!/bin/bash\nexit 1\n' >"$mock/omarchy-update-aur-pkgs"
chmod +x "$mock"/*
plugins="$mock/home/.config/omarchy/plugins"
mkdir -p "$plugins/local.notes"
git -c init.defaultBranch=main init -q "$mock/upstream"
commit "$mock/upstream" one
git clone -q "$mock/upstream" "$plugins/acme.weather"
commit "$mock/upstream" two
git clone -q "$mock/upstream" "$plugins/acme.current"
output=$(HOME="$mock/home" OMARCHY_PATH=/usr/share/omarchy PATH="$mock:$PATH" "$ROOT/shell/plugins/update/pending.sh")
expected=$'plugin\tacme.weather\t'$(git -C "$mock/upstream" rev-parse --short=7 HEAD~1)$'\t'$(git -C "$mock/upstream" rev-parse --short=7 HEAD)$'\t'
rm -rf "$mock"
[[ $output == "$expected" ]] || fail 'a plugin behind its upstream is listed' "expected $expected, got $output"
pass 'a plugin behind its upstream is listed'
