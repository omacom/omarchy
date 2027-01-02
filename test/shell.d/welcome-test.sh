#!/bin/bash
# omarchy:exclusive

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# --- Welcome model: guards, themes, dictation sub-options, plans, and Ready finale ---

run_node_test <<'JS'
const fs = require('fs')
const MenuModel = requireFromRoot('shell/plugins/menu/MenuModel.js')
const Welcome = requireFromRoot('shell/plugins/welcome/WelcomeModel.js')

const shippedRows = MenuModel.parseMenuJsonc(fs.readFileSync(path.join(root, 'default/omarchy/omarchy-menu.jsonc'), 'utf8'))
const withRows = (rows) => MenuModel.mergeMenuSources(shippedRows, MenuModel.parseMenuJsonc(JSON.stringify(rows)), '')
const shipped = withRows({})
const twoThemes = Welcome.parseThemes(
  '===THEME===tokyo-night\nmode = "dark"\naccent = "#7aa2f7"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\nred = "#f7768e"\n' +
  '===THEME===catppuccin-latte\nmode = "light"\naccent = "#1e66f5"\nbackground = "#eff1f5"\nforeground = "#4c4f69"\n'
)
const stepsFor = (guards, themes = twoThemes, menu = shipped, dictationMode = '') =>
  Welcome.tourSteps(menu.items, Welcome.directOrder(menu, MenuModel.altVariantIds), guards, themes, dictationMode, null)
const nothing = { when: {}, checked: {}, disabled: {} }

// Theme parsing: user overrides, missing colours dropped, folder name formatted.
const parsedThemes = Welcome.parseThemes(
  '===THEME===tokyo-night\nmode = "dark"\naccent = "#7aa2f7"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\nred = "#f7768e"\ngreen = "#9ece6a"\n' +
  '===THEME===broken-theme\nmode = "dark"\naccent = "#112233"\n' +
  '===THEME===tokyo-night\nmode = "dark"\naccent = "#ff0000"\nbackground = "#000000"\nforeground = "#ffffff"\n' +
  '===THEME===my-custom-look\nmode = "light"\naccent = "#123456"\nbackground = "#fafafa"\nforeground = "#111111"\n'
)
assertDeepEqual(parsedThemes.map((t) => [t.id, t.name, t.accent]), [
  ['tokyo-night', 'Tokyo Night', '#ff0000'],
  ['my-custom-look', 'My Custom Look', '#123456']
], 'parseThemes formats names, overrides duplicate ids, and drops palettes missing colours')
assert(!stepsFor(nothing, [twoThemes[0]]).some((s) => s.id === 'theme'), 'Theme step omitted with fewer than two themes')

// Menu guards: hidden ancestor, Alt stand-ins, unsequenced actions, partial batches, parseGuards.
const asked = Welcome.guardEntries(shipped.items, Welcome.directOrder(shipped, MenuModel.altVariantIds))
assert(!('setup.security' in asked) && !('setup.network' in asked), 'unrelated Setup menu entries are not queried')

const hiddenSubmenu = withRows({ 'install.service': { label: 'Service', when: 'false' } })
assert(!stepsFor({ when: { 'install.service': false }, checked: {}, disabled: {} }, twoThemes, hiddenSubmenu).some((s) => s.id === 'tailscale'),
  'a hidden ancestor submenu omits Tailscale')

const altMenu = withRows({
  'setup.dictation.engine.quick': { label: 'Quick', alt: 'setup.dictation.engine.slow', ctrl: 'setup.dictation.engine.local', action: 'omarchy-default-dictation quick' },
  'setup.dictation.engine.local': { label: 'Local', action: 'omarchy-default-dictation local' },
  'setup.dictation.engine.slow': { label: 'Slow', action: 'omarchy-default-dictation slow' },
  'setup.dictation.engine.custom': { label: 'Custom', action: 'my-dictation --start; echo done' }
})
const dictIds = stepsFor(nothing, twoThemes, altMenu).find((s) => s.id === 'dictation').options.map((o) => o.id)
assert(dictIds.includes('setup.dictation.engine.quick') && !dictIds.includes('setup.dictation.engine.slow'), 'Alt stand-ins are excluded')
assert(!dictIds.includes('setup.dictation.engine.local'), 'Ctrl stand-ins are excluded')
assert(!dictIds.includes('setup.dictation.engine.custom'), 'menu rows whose action cannot be sequenced are excluded')

const partial = stepsFor({ when: {}, checked: {}, disabled: {}, partial: true }, twoThemes)
assert(!partial.some((s) => s.id === 'tailscale'), 'unanswered disabled guard omits Tailscale on a partial batch')
assertEqual(Welcome.currentOption(partial.find((s) => s.id === 'layout')), null, 'unanswered checked guard stays unknown')

const some = { when: Object.fromEntries(Object.keys(asked).filter((id) => asked[id].when).map((id) => [id, true])), checked: {}, disabled: {} }
assert(!Welcome.answeredAll(asked, some), 'missing disabled guard marks batch incomplete')
some.disabled = Object.fromEntries(Object.keys(asked).filter((id) => asked[id].disabled).map((id) => [id, false]))
assert(Welcome.answeredAll(asked, some), 'answering every when and disabled guard completes the batch')

assertDeepEqual(Welcome.parseGuards('setup.input:w:0\nsetup.a:b:c:1\ngarbage\ninstall.service.tailscale:d:1\n'),
  { when: { 'setup.input': false }, checked: { 'setup.a:b': true }, disabled: { 'install.service.tailscale': true } },
  'guard answers parse from the end of each line')

// Pick semantics, unmatched current setting, Superwhisper sub-options, and plan.
const current = { when: {}, checked: { 'appearance.workspace-layout.dwindle': true, 'setup.dictation.engine.superwhisper': true }, disabled: {} }
const tour = stepsFor(current, twoThemes, shipped, Welcome.parseSuperwhisperMode('{"processing":"cloud"}'))
assertDeepEqual(Welcome.tourPlan(tour, {}).argv, [], 'an untouched tour runs nothing')
assertDeepEqual(Welcome.tourPlan(tour, { keys: 'keys.terminal', layout: 'appearance.workspace-layout.dwindle', dictation: 'setup.dictation.engine.superwhisper', tailscale: false }).argv, [],
  'keys preview, current settings, and off toggles run nothing')

const layoutStep = tour.find((s) => s.id === 'layout')
assert(layoutStep.options.find((o) => o.id === 'appearance.workspace-layout.dwindle').standard, 'Tiling is marked as Omarchy default')
assert(!layoutStep.options.find((o) => o.id === 'appearance.workspace-layout.floating').standard, 'non-default layouts are not marked standard')

const swArgs = (mode) => ['omarchy-welcome-apply', '--dictation', 'superwhisper', '--dictation-mode', mode]
const swPick = (steps) => Welcome.pick(steps.find((s) => s.id === 'dictation'), {})
const swUnknown = stepsFor(current, twoThemes, shipped, Welcome.parseSuperwhisperMode('not json'))
assertEqual(Welcome.pickSubOption(swPick(swUnknown), ''), null, 'an unreadable probe leaves both processing modes unchecked')
assertEqual(swPick(swUnknown).place, '', 'an unknown mode gives the preview no processing location')
assertDeepEqual(Welcome.tourPlan(swUnknown, {}).argv, [], 'untouched unknown processing stays a no-op')
for (const mode of ['cloud', 'offline']) {
  assertDeepEqual(Welcome.tourPlan(swUnknown, {}, { dictation: mode }).argv, swArgs(mode), 'explicit ' + mode + ' stages on an unknown mode')
}
const chooseSw = { dictation: 'setup.dictation.engine.superwhisper' }
assertDeepEqual(Welcome.tourPlan(stepsFor(nothing), chooseSw).argv, swArgs('cloud'), 'new Superwhisper selection still defaults to Cloud')

const preparing = Welcome.parseSuperwhisperMode(JSON.stringify({
  processing: 'offline', processingModes: [{ value: 'offline', missing: [] }], selectionModels: [{ id: 'transcription', ready: false }]
}))
assertDeepEqual(Welcome.tourPlan(stepsFor(current, twoThemes, shipped, preparing), {}, { dictation: 'offline' }).argv,
  swArgs('offline'), 'a selected model can need repair even with an empty download list')

const swCloudToLocal = Welcome.tourPlan(tour, {}, { dictation: 'offline' })
assertDeepEqual(swCloudToLocal.argv, swArgs('offline'),
  'switching current Superwhisper from Cloud to On-device stages --dictation-mode offline')
assertEqual(swCloudToLocal.changes[0].label, 'Superwhisper \u00b7 On-device', 'summary shows Superwhisper sub-option label')
assertDeepEqual(Welcome.tourPlan(tour, {}, { dictation: 'cloud' }).argv, [], 'selecting current Cloud sub-option stays a no-op')

for (const processing of ['offline', 'offline_lite']) {
  const other = processing === 'offline' ? 'offline_lite' : 'offline'
  const probe = (missing) => Welcome.parseSuperwhisperMode(JSON.stringify({
    processing, processingModes: [{ value: other, missing: ['unused'] }, { value: processing, missing }]
  }))
  const ready = stepsFor(current, twoThemes, shipped, probe([]))
  assertEqual(Welcome.pickSubOption(swPick(ready), '').id, 'offline', processing + ' selects On-device when its own models are ready')
  assertDeepEqual(Welcome.tourPlan(ready, {}, { dictation: 'offline' }).argv, [], 'reselecting ready ' + processing + ' stays a no-op')
  assertDeepEqual(Welcome.tourPlan(ready, {}, { dictation: 'cloud' }).argv, swArgs('cloud'), processing + ' can switch to Cloud')

  const missing = probe(['vocabulary'])
  const incomplete = stepsFor(current, twoThemes, shipped, missing)
  assertEqual(Welcome.pickSubOption(swPick(incomplete), ''), null, processing + ' with missing models is not checked as ready')
  assertDeepEqual(Welcome.tourPlan(incomplete, {}).argv, [], 'untouched ' + processing + ' never starts a repair')
  assertDeepEqual(Welcome.tourPlan(incomplete, {}, { dictation: 'offline' }).argv, swArgs('offline'), 'reselecting ' + processing + ' stages repair')
  assertDeepEqual(Welcome.tourPlan(stepsFor(nothing, twoThemes, shipped, missing), chooseSw).argv, swArgs('offline'),
    'switching to Superwhisper preserves the ' + processing + ' preference even with missing models')
}

// Distinct menu-entry icons on Ready summary rows across Layout, Dictation, Tailscale.
const allThree = Welcome.tourPlan(tour, {
  layout: 'appearance.workspace-layout.scrolling',
  dictation: 'setup.dictation.engine.dictate',
  tailscale: true
})
assertEqual(new Set(allThree.changes.map((c) => c.icon)).size, 3, 'summary rows carry distinct step icons')

// Unmatched saved choice starts unstaged and supports returning to "" (keep current).
const unmatched = stepsFor(nothing, twoThemes)
const unmatchedLayout = unmatched.find((s) => s.id === 'layout')
assertEqual(Welcome.pick(unmatchedLayout, {}), null, 'choice step with no matched current starts unstaged')
assertDeepEqual(Welcome.tourPlan(unmatched, {}).argv, [], 'unstaged choice step runs nothing')
assertEqual(Welcome.pick(unmatchedLayout, { layout: 'appearance.workspace-layout.floating' }).id, 'appearance.workspace-layout.floating', 'staging a choice picks it')
assertEqual(Welcome.pick(unmatchedLayout, { layout: '' }), null, 'keeping current clears back to unstaged')
assertEqual(Welcome.pick(layoutStep, { layout: 'appearance.workspace-layout.gone' }).id, 'appearance.workspace-layout.dwindle', 'stale id falls back to current')

// Ready finale across all 4 combinations of changes x agentsAvailable.
const emptyPlan = { changes: [], argv: [], hasInstalls: false }
const layoutPlan = Welcome.tourPlan(tour, { layout: 'appearance.workspace-layout.floating' })
const installPlan = Welcome.tourPlan(tour, { tailscale: true })

const f1 = Welcome.finale(installPlan, true)
assertDeepEqual(f1.primary.argv, ['omarchy-welcome-apply', '--tailscale', '--agent'], 'changes + agents primary appends --agent')
assertEqual(f1.secondary.label, 'Apply & finish', 'changes + agents secondary applies without agent')
assertDeepEqual(f1.secondary.argv, ['omarchy-welcome-apply', '--tailscale'], 'changes + agents secondary omits --agent')
assert(f1.subtitle.includes('password'), 'installs mention password prompt in Ready subtitle')

const f2 = Welcome.finale(layoutPlan, false)
assertEqual(f2.primary.label, 'Apply & finish', 'changes without agents primary is Apply & finish')
assertEqual(f2.secondary, null, 'changes without agents has no secondary button')
assert(!f2.subtitle.includes('password'), 'layout-only change does not mention password prompt')

const f3 = Welcome.finale(emptyPlan, true)
assertDeepEqual(f3.primary.argv, ['omarchy-welcome-apply', '--agent'], 'no changes + agents primary opens Agents')
assertEqual(f3.secondary.label, 'Start using Omarchy', 'no changes + agents secondary closes cleanly')
assertDeepEqual(f3.secondary.argv, [], 'no changes + agents secondary runs nothing')

const f4 = Welcome.finale(emptyPlan, false)
assertEqual(f4.primary.label, 'Start using Omarchy', 'no changes without agents closes cleanly')
assertDeepEqual(f4.primary.argv, [], 'no changes without agents runs nothing')
assertEqual(f4.secondary, null, 'no changes without agents has no secondary button')
JS

# --- Theme discovery and swatches ---

(
  work=$(mktemp -d)
  trap 'rm -rf "$work"' EXIT
  user="$work/.config/omarchy/themes"
  stock="$work/themes"
  mkdir -p "$user"/{single,both,broken,overlay,legacy} "$stock"/{both,bundled,overlay} "$work/.local/state/omarchy"
  echo dark >"$work/.local/state/omarchy/theme-mode"
  printf '[colors]\nbackground = "#ffffff"\nforeground = "#222222"\nblue = "#abcdef"\n' >"$stock/overlay/theme.toml"
  cp "$stock/overlay/theme.toml" "$stock/both/theme.toml"
  cp "$stock/overlay/theme.toml" "$stock/bundled/theme.toml"
  cp "$stock/overlay/theme.toml" "$user/single/theme.toml"
  printf '[dark.colors]\naccent = "rgb(123456)"\n' >>"$user/single/theme.toml"
  cp "$user/single/theme.toml" "$user/both/theme.toml"
  echo '[' >"$user/broken/theme.toml"
  mkdir -p "$user/linked/.git" "$stock/linked"
  cp "$stock/overlay/theme.toml" "$stock/linked/theme.toml"
  ln -s ../single/theme.toml "$user/linked/theme.toml"
  for id in both broken overlay legacy linked; do
    printf 'background = "#111111"\nforeground = "#eeeeee"\naccent = "#aaaaaa"\n' >"$user/$id/colors.toml"
  done

  themes=$(HOME="$work" OMARCHY_PATH="$work" PATH="$ROOT/bin:$PATH" bash "$ROOT/shell/plugins/welcome/themes.sh")
  THEMES="$themes" run_node_test <<'JS'
const themes = requireFromRoot('shell/plugins/welcome/WelcomeModel.js').parseThemes(process.env.THEMES)
assertDeepEqual(themes.map(t => [t.id, t.accent]), [
  ['both', '#123456'], ['bundled', '#abcdef'], ['legacy', '#aaaaaa'], ['linked', '#abcdef'], ['overlay', '#aaaaaa'], ['single', '#123456']
], 'Welcome respects user palettes over bundled themes, honors the selected mode and skips broken themes')
JS
)

# --- Off-screen QML Welcome card interactions ---

if command -v quickshell >/dev/null 2>&1; then
  require_command jq
  (
    unset WAYLAND_DISPLAY HYPRLAND_INSTANCE_SIGNATURE DISPLAY
    qml_fixture_scratch
    mkdir -m 700 "$QML_FIXTURE_TMP/runtime"
    mkdir -p "$QML_FIXTURE_TMP/home/.local/state/omarchy/current"
    echo catppuccin >"$QML_FIXTURE_TMP/home/.local/state/omarchy/current/theme.name"
    theme_trace="$QML_FIXTURE_TMP/theme-trace"
    cat >"$QML_FIXTURE_TMP/bin/omarchy-theme-set" <<SH
#!/bin/bash
printf 'start:%s\n' "\$1" >>"$theme_trace"
if [[ \$1 == "gruvbox" ]]; then exit 1; fi
if [[ \$1 == "kanagawa" ]]; then sleep 0.45; fi
printf 'done:%s\n' "\$1" >>"$theme_trace"
SH
    chmod +x "$QML_FIXTURE_TMP/bin/omarchy-theme-set"
    XDG_RUNTIME_DIR="$QML_FIXTURE_TMP/runtime" QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software QT_QPA_PLATFORMTHEME= \
      run_qml_fixture welcome-tour "Welcome card handles Keys, Layout, debounced Theme, Escape guard, Tailscale, Ready, and scroll stability" Ui Commons plugins

    # Both the in-flight switch (setsid --fork --wait) and the queued switch
    # handed off by detachPendingTheme() must finish after WelcomeData unloads.
    for _ in {1..40}; do
      if [[ -f $theme_trace ]] && grep -Fxq 'done:kanagawa' "$theme_trace" && grep -Fxq 'done:nord' "$theme_trace"; then
        break
      fi
      sleep 0.1
    done
    [[ $(sed -n '/^start:kanagawa$/q; s/^start://p' "$theme_trace") == $'gruvbox\ntokyo-night\ngruvbox\ngruvbox\neverforest' ]] ||
      fail "Welcome debounces themes and skips repeated and superseded picks" "$(<"$theme_trace")"
    grep -Fxq 'done:kanagawa' "$theme_trace" || fail "in-flight omarchy-theme-set survives Welcome unload" "$(cat "$theme_trace" 2>/dev/null || true)"
    grep -Fxq 'done:nord' "$theme_trace" || fail "queued omarchy-theme-set hands off on Welcome unload" "$(cat "$theme_trace" 2>/dev/null || true)"
    pass "in-flight and queued live theme switches survive closing Welcome"
  )
else
  skip "quickshell not installed; skipping Welcome card fixture"
fi

# --- Presentation launcher --after and omarchy-welcome-apply ---

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
stubs="$work/bin"
calls="$work/calls"
mkdir -p "$stubs" "$work/home" "$work/run"

stub() {
  printf '#!/bin/bash\necho "%s $*" >>"$OMARCHY_TEST_CALLS"\nexit ${%s:-0}\n' "$1" "${2:-OMARCHY_TEST_NO_FAILURE}" >"$stubs/$1"
  chmod +x "$stubs/$1"
}

for name in omarchy-done omarchy-notification-dismiss omarchy-notification-send omarchy-install-dictation-dictate omarchy-dictation-use omarchy-show-logo; do
  stub "$name"
done
stub omarchy-install-dictation-superwhisper OMARCHY_TEST_SW_INSTALL_STATUS
stub omarchy-restart-hyprctl
stub omarchy-hyprland-workspace-layout-default OMARCHY_TEST_LAYOUT_STATUS
stub omarchy-install-service-tailscale OMARCHY_TEST_TAILSCALE_STATUS
stub omarchy-shell OMARCHY_TEST_PANEL_STATUS
stub omarchy-show-done OMARCHY_TEST_DONE_STATUS
printf '#!/bin/bash\necho "$1"\n' >"$stubs/omarchy-i18n"
cat >"$stubs/omarchy-default-dictation" <<'SH'
#!/bin/bash
if grep -q '^omarchy-install-dictation-superwhisper ' "$OMARCHY_TEST_CALLS"; then
  echo superwhisper
else
  echo "${OMARCHY_TEST_DICTATION:-dictate}"
fi
SH

# Emulates omarchy-launch-app -p OOMPolicy=continue -- xdg-terminal-exec ... -e bash -c "<script>"
# in a child bash so $$ exits cleanly before waitpid releases --after.
cat >"$stubs/omarchy-launch-app" <<'SH'
#!/bin/bash
echo "omarchy-launch-app $*" >>"$OMARCHY_TEST_CALLS"
while (($#)); do
  if [[ $1 == "-c" ]]; then
    shift
    bash -c "$1"
    exit $?
  fi
  shift
done
exit 1
SH

cat >"$stubs/nmcli" <<'SH'
#!/bin/bash
if [[ -n $OMARCHY_TEST_CONNECTIVITY ]]; then
  if ! grep -q '^nmcli ' "$OMARCHY_TEST_CALLS"; then
    echo "nmcli $OMARCHY_TEST_CONNECTIVITY" >>"$OMARCHY_TEST_CALLS"
    echo "$OMARCHY_TEST_CONNECTIVITY"
    exit 0
  fi
  [[ $OMARCHY_TEST_CONNECTIVITY == "none" || $OMARCHY_TEST_CONNECTIVITY == "limited" ]] && exit 130
fi
echo "nmcli full" >>"$OMARCHY_TEST_CALLS"
echo full
SH

cat >"$stubs/curl" <<'SH'
#!/bin/bash
[[ ${!#} == https://* ]] || exit 1
echo "https $OMARCHY_TEST_HTTPS" >>"$OMARCHY_TEST_CALLS"
echo "$OMARCHY_TEST_HTTPS"
SH

# Each show consumes one snapshot of the asynchronous model queue.
cat >"$stubs/superwhisper" <<'SH'
#!/bin/bash
echo "superwhisper $*" >>"$OMARCHY_TEST_CALLS"
if [[ $1 == "models" && $2 == "show" ]]; then
  states=$OMARCHY_TEST_CALLS.states
  read -r state <"$states" || exit 1
  sed -i '1d' "$states"
  case $state in
    interrupt) exit 130 ;;
    fail) exit 1 ;;
    *) echo "$state" ;;
  esac
elif [[ $1 == "models" && $2 == "select" && $3 == "cloud" ]]; then
  exit "${OMARCHY_TEST_SW_CLOUD_STATUS:-0}"
elif [[ $1 == "models" && $2 == "prepare" ]]; then
  exit "${OMARCHY_TEST_SW_DOWNLOAD_STATUS:-0}"
fi
SH
chmod +x "$stubs"/*

run_env() {
  : >"$calls"
  HOME="$work/home" HYPRLAND_INSTANCE_SIGNATURE="" PATH="$stubs:$ROOT/bin:$PATH" OMARCHY_TEST_CALLS="$calls" "$@" >"$work/output" 2>&1
}

wait_for_call() {
  local pattern="$1" i
  for ((i = 0; i < 60; i++)); do
    grep -Fxq "$pattern" "$calls" && return 0
    sleep 0.05
  done
  return 1
}

# --after on omarchy-launch-floating-terminal-with-presentation runs only after acknowledgement, never on 130 or closed prompt.
run_env omarchy-launch-floating-terminal-with-presentation --after 'echo after-ran >>"$OMARCHY_TEST_CALLS"' 'true' ||
  fail "--after succeeds on normal command" "$(<"$work/output")"
wait_for_call 'after-ran' || fail "--after runs after terminal exits" "$(<"$calls")"
grep -q -- '-p OOMPolicy=continue' "$calls" || fail "--after preserves -p OOMPolicy=continue" "$(<"$calls")"

if run_env omarchy-launch-floating-terminal-with-presentation --after 'echo after-ran >>"$OMARCHY_TEST_CALLS"' 'exit 130'; then :; fi
sleep 0.2
if grep -Fxq 'after-ran' "$calls"; then
  fail "--after must not run when command exits 130" "$(<"$calls")"
fi

if OMARCHY_TEST_DONE_STATUS=1 run_env omarchy-launch-floating-terminal-with-presentation --after 'echo after-ran >>"$OMARCHY_TEST_CALLS"' 'true'; then :; fi
sleep 0.2
if grep -Fxq 'after-ran' "$calls"; then
  fail "--after must not run when Done prompt is closed unanswered" "$(<"$calls")"
fi
pass "presentation launcher --after honors acknowledgement and OOMPolicy"

# The selected offline mode may be offline_lite. The last download also runs asynchronously.
lite_state() {
  printf '{"processing":"offline_lite","active":%s,"processingModes":[{"value":"offline_lite","missing":[%s]}]}\n' "${2:-null}" "$1"
}
cloud='{"processing":"cloud"}'
both=$(lite_state '"transcription","vocabulary"')
last=$(lite_state '"vocabulary"')
busy=$(lite_state '"vocabulary"' '"vocabulary"')
ready=$(lite_state '')
unready=$(jq -c '.selectionModels = [{"id":"vocabulary","ready":false}]' <<<"$ready")
offline=(omarchy-welcome-apply --install --dictation superwhisper --dictation-mode offline)

OMARCHY_TEST_SW_INSTALL_STATUS=130 run_env "${offline[@]}" || fail "interrupted installer skips dictation" "$(<"$work/output")"
grep -Fxq 'omarchy-dictation-use dictate' "$calls" || fail "restore the previous backend after an interrupted reload" "$(<"$calls")"
if grep -q '^superwhisper models' "$calls"; then
  fail "an interrupted installer never starts model setup" "$(<"$calls")"
fi

printf '%s\n' "$cloud" "$both" >"$calls.states"
if OMARCHY_TEST_DICTATION=dictate OMARCHY_TEST_SW_DOWNLOAD_STATUS=1 run_env "${offline[@]}"; then
  fail "a failed download after switching backends fails setup"
fi
[[ $(<"$calls") == *$'omarchy-dictation-use dictate\nomarchy-restart-hyprctl'* ]] ||
  fail "reload shortcuts after restoring Omarchy Dictation" "$(<"$calls")"

printf '%s\n' "$cloud" "$both" "$busy" "$ready" >"$calls.states"
OMARCHY_TEST_DICTATION=superwhisper run_env omarchy-welcome-apply --dictation superwhisper --dictation-mode offline ||
  fail "superwhisper mode switch succeeds" "$(<"$work/output")"
if grep -Fq 'omarchy-install-dictation-superwhisper' "$calls"; then
  fail "already-default superwhisper mode switch skips installer" "$(<"$calls")"
fi
grep -Fxq 'superwhisper models select offline' "$calls" || fail "superwhisper mode is selected" "$(<"$calls")"
grep -Fxq 'superwhisper models prepare' "$calls" || fail "queues missing models for the selected mode" "$(<"$calls")"
[[ ! -s $calls.states ]] || fail "waits for the final asynchronous download" "$(<"$calls")"
grep -Fxq 'omarchy-show-done 0' "$calls" || fail "completed downloads are reported as successful" "$(<"$calls")"

printf '%s\n' "$unready" "$unready" "$ready" >"$calls.states"
OMARCHY_TEST_DICTATION=superwhisper run_env "${offline[@]}" || fail "repair succeeds" "$(<"$work/output")"
grep -Fxq 'superwhisper models prepare' "$calls" || fail "repairs unready selected models" "$(<"$calls")"

for state in 'fail' 'invalid' '{"processing":"cloud"}' '{"processing":"offline","active":null,"processingModes":[{"value":"offline"}]}'; do
  printf '%s\n' "$cloud" "$state" >"$calls.states"
  if OMARCHY_TEST_DICTATION=superwhisper run_env "${offline[@]}"; then
    fail "refuses invalid or incomplete offline state: $state" "$(<"$work/output")"
  fi
done
for state in 'fail' "$last" "$unready" 'interrupt'; do
  printf '%s\n' "$cloud" "$last" "$state" >"$calls.states"
  status=0
  OMARCHY_TEST_DICTATION=superwhisper run_env "${offline[@]}" || status=$?
  grep -Fxq 'superwhisper models select cloud' "$calls" || fail "restore Cloud after an incomplete download" "$(<"$calls")"
  if [[ $state == "interrupt" ]]; then
    (( status == 0 )) || fail "Ctrl+C skips model wait" "$(<"$work/output")"
    grep -Fq 'Skipped:' "$work/output" || fail "interrupted model wait is reported" "$(<"$work/output")"
  else
    (( status == 1 )) || fail "failed probe or still-missing model fails setup" "$(<"$work/output")"
    grep -Fq 'Could not set up:' "$work/output" || fail "model failure is reported" "$(<"$work/output")"
  fi
done
printf '%s\n' "$cloud" "$both" >"$calls.states"
OMARCHY_TEST_DICTATION=superwhisper OMARCHY_TEST_SW_DOWNLOAD_STATUS=1 run_env omarchy-welcome-apply --dictation superwhisper --dictation-mode offline || true
grep -Fxq 'omarchy-show-done 1' "$calls" || fail "failed superwhisper download passes failure code to omarchy-show-done" "$(<"$calls")"
printf '%s\n' "$cloud" "$last" interrupt >"$calls.states"
if OMARCHY_TEST_DICTATION=superwhisper OMARCHY_TEST_SW_CLOUD_STATUS=1 run_env "${offline[@]}"; then
  fail "a failed rollback must not be reported as a successful skip"
fi
printf '%s\n' "$last" "$last" >"$calls.states"
if OMARCHY_TEST_DICTATION=superwhisper OMARCHY_TEST_SW_DOWNLOAD_STATUS=1 run_env "${offline[@]}"; then
  fail "failed repair reports the download error"
fi
if grep -q 'models select cloud' "$calls"; then
  fail "a failed offline repair never enables Cloud" "$(<"$calls")"
fi
pass "superwhisper mode switch waits for all models and restores the previous mode on failure"

for mode in offline cloud; do
  if [[ $mode == "offline" ]]; then
    printf '%s\n' "$cloud" "$ready" >"$calls.states"
  else
    echo "$cloud" >"$calls.states"
  fi
  OMARCHY_TEST_DICTATION=superwhisper run_env omarchy-welcome-apply --install --dictation superwhisper --dictation-mode "$mode" ||
    fail "local mode switch succeeds" "$(<"$work/output")"
  if grep -Eq '^(nmcli|https) ' "$calls"; then
    fail "local mode switch never waits for a connection" "$(<"$calls")"
  fi
done
printf '%s\n' "$cloud" "$both" >"$calls.states"
OMARCHY_TEST_CONNECTIVITY=none OMARCHY_TEST_DICTATION=superwhisper run_env "${offline[@]}" --tailscale ||
  fail "Ctrl+C skips network installs" "$(<"$work/output")"
grep -Fq 'Ctrl+C' "$work/output" || fail "network wait explains how to skip" "$(<"$work/output")"
[[ $(<"$calls") == *'superwhisper models select offline'*'superwhisper models select cloud' ]] ||
  fail "skipping the network wait restores the previous Cloud mode" "$(<"$calls")"
if grep -Eq 'models prepare|omarchy-install-service-tailscale' "$calls"; then
  fail "skipping the connection wait skips remaining installs" "$(<"$calls")"
fi
OMARCHY_TEST_CONNECTIVITY=limited OMARCHY_TEST_HTTPS=204 run_env omarchy-welcome-apply --install --tailscale ||
  fail "Tailscale installs on an HTTPS-only connection" "$(<"$work/output")"
[[ $(<"$calls") == *$'nmcli limited\nhttps 204\nomarchy-install-service-tailscale'* ]] ||
  fail "a working HTTPS connection lets the install proceed" "$(<"$calls")"
OMARCHY_TEST_CONNECTIVITY=portal OMARCHY_TEST_HTTPS=302 run_env omarchy-welcome-apply --install --tailscale ||
  fail "Tailscale resumes after portal sign-in" "$(<"$work/output")"
[[ $(<"$calls") == *$'nmcli portal\nhttps 302\nnmcli full\nomarchy-install-service-tailscale'* ]] ||
  fail "a redirect to sign-in keeps Tailscale waiting until the connection is ready" "$(<"$calls")"
pass "only network work waits for internet access, accepts HTTPS and honors Ctrl+C"

# Tailscale exiting 130 after a completed dictation step: exit 0, dictation not failed, Agents still opens.
OMARCHY_TEST_DICTATION=dictate OMARCHY_TEST_TAILSCALE_STATUS=130 run_env omarchy-welcome-apply --dictation dictate --tailscale --agent ||
  fail "Ctrl-C on Tailscale after completed dictation still exits 0" "$(<"$work/output")"
wait_for_call 'omarchy-shell omarchy.agents open' || fail "Agents still opens when Tailscale is skipped via Ctrl-C" "$(<"$calls")"
grep -Fq 'Skipped: Tailscale' "$work/output" || fail "skipped Tailscale is reported" "$(<"$work/output")"
if grep -Fq 'Could not set up:' "$work/output"; then
  fail "completed dictation is not marked failed when Tailscale is skipped" "$(<"$work/output")"
fi
pass "Ctrl-C on Tailscale skips only Tailscale and preserves completed steps and Agents handoff"

# Direct paths without installs + detached failure notification + declined dictation + argument injection refusal.
run_env omarchy-welcome-apply --layout floating || fail "layout alone succeeds" "$(<"$work/output")"
[[ $(<"$calls") == "omarchy-hyprland-workspace-layout-default floating" ]] || fail "layout alone opens no terminal" "$(<"$calls")"

if OMARCHY_TEST_LAYOUT_STATUS=1 run_env omarchy-welcome-apply --layout floating; then
  fail "failed layout-only apply exits non-zero" "$(<"$work/output")"
fi
grep -Fq 'omarchy-notification-send -u critical welcome.applyFailedTitle welcome.applyFailedBody' "$calls" ||
  fail "detached layout failure surfaces a desktop notification" "$(<"$calls")"

run_env omarchy-welcome-apply --agent || fail "agent alone succeeds" "$(<"$work/output")"
grep -Fxq 'omarchy-shell omarchy.agents open' "$calls" || fail "agent alone opens Agents directly" "$(<"$calls")"
grep -Fxq 'omarchy-done mark agent-setup-invitation' "$calls" || fail "agent open marks invitation" "$(<"$calls")"

OMARCHY_TEST_DICTATION=superwhisper run_env omarchy-welcome-apply --dictation dictate ||
  fail "declined dictation is not an error" "$(<"$work/output")"
grep -Fq 'Left as it was: dictation' "$work/output" || fail "declined dictation is reported" "$(<"$work/output")"

refused() {
  if run_env omarchy-welcome-apply "$@"; then
    fail "invalid argument is refused: $*"
  fi
  [[ ! -s $calls ]] || fail "refused value runs nothing: $*" "$(<"$calls")"
}
refused --dictation 'dictate; touch owned'
refused --dictation superwhisper --dictation-mode offline_lite
refused --dictation dictate --dictation-mode offline
refused --dictation-mode offline
refused --layout sideways
pass "omarchy-welcome-apply refuses invalid arguments and handles direct paths"

# --- omarchy-launch-welcome CLI validation and --wait request ownership ---

cat >"$stubs/omarchy-shell" <<'SH'
#!/bin/bash
[[ $1 == "-q" ]] && shift
case "$1 $2 $3 $4" in
  "shell summon omarchy.welcome "*)
    jq -r '.reply' <<<"$4" >"$OMARCHY_TEST_DIR/reply"
    jq -r '.expires' <<<"$4" >"$OMARCHY_TEST_DIR/expires"
    echo "${OMARCHY_TEST_SUMMON:-ok}"
    ;;
  "shell call omarchy.welcome state")
    if [[ $5 != "$(<"$OMARCHY_TEST_DIR/reply")" ]]; then
      echo other
      exit 0
    fi
    mapfile -t answers <"$OMARCHY_TEST_DIR/answers"
    (( ${#answers[@]} < 2 )) || printf '%s\n' "${answers[@]:1}" >"$OMARCHY_TEST_DIR/answers"
    answer=${answers[0]}
    if [[ $answer == closed* ]]; then
      for step in ${answer#closed} closed; do
        touch "$5/$step"
      done
      answer=unknown
    fi
    [[ $answer == "silence" ]] || echo "$answer"
    ;;
  "shell call omarchy.welcome cancel") echo "$5" >>"$OMARCHY_TEST_DIR/cancelled" ;;
esac
SH
chmod +x "$stubs/omarchy-shell"
printf 'sleep() { SECONDS=$((SECONDS + 1)); }\n' >"$work/clock"

launch() {
  printf '%s\n' "$@" >"$work/answers"
  rm -f "$work/cancelled"
  BASH_ENV="$work/clock" XDG_RUNTIME_DIR="$work/run" PATH="$stubs:$ROOT/bin:$PATH" OMARCHY_TEST_DIR="$work" \
    timeout 20 omarchy-launch-welcome --wait >"$work/picked" 2>"$work/output"
}

if PATH="$stubs:$ROOT/bin:$PATH" omarchy-launch-welcome extra >"$work/output" 2>&1; then
  fail "unknown operands are rejected"
fi
launch opening shown shown "closed seen-keys seen-theme seen-agent" || fail "--wait returns once closed" "$(<"$work/output")"
[[ $(tr '\n' ' ' <"$work/picked") == "seen-agent seen-keys seen-theme " ]] || fail "--wait prints outcome markers" "$(<"$work/picked")"
(( $(<"$work/expires") > EPOCHSECONDS )) || fail "--wait sets an expiry deadline" "$(<"$work/expires")"
launch opening shown silence silence closed || fail "transient IPC silence retries" "$(<"$work/output")"
[[ ! -s $work/picked ]] || fail "closed without markers prints nothing" "$(<"$work/picked")"
if launch opening shown unknown; then fail "gone without closed fails"; fi
if launch opening other; then fail "replaced before shown fails"; fi
[[ ! -e $work/cancelled ]] || fail "replacement is left open" "$(<"$work/cancelled")"
if launch opening; then fail "never shown fails"; fi
[[ $(<"$work/cancelled") == "$(<"$work/reply")" ]] || fail "timed-out request cancels only itself"
if OMARCHY_TEST_SUMMON=unknown launch opening shown closed; then fail "summon error fails"; fi
[[ -z $(ls -A "$work/run") ]] || fail "--wait cleans up its runtime dir" "$(ls -A "$work/run")"
pass "omarchy-launch-welcome validates args and honors --wait request ownership"

# --- First run marks welcome-tour and suppresses duplicate toasts only when seen ---

cat >"$stubs/omarchy-launch-welcome" <<'SH'
#!/bin/bash
echo "omarchy-launch-welcome $*" >>"$OMARCHY_TEST_CALLS"
[[ -z ${OMARCHY_TEST_TOUR_PICKED:-} ]] || printf '%s\n' $OMARCHY_TEST_TOUR_PICKED
exit ${OMARCHY_TEST_TOUR_STATUS:-0}
SH
chmod +x "$stubs/omarchy-launch-welcome"
rm -f "$stubs/omarchy-done"
marker="$work/home/.local/state/omarchy/done"

tour() {
  run_env "$@" bash "$ROOT/install/user/first-run/welcome-tour.sh"
}

echo "MemTotal: 2900000 kB" >"$work/meminfo-3gb"
echo "MemTotal: 3500000 kB" >"$work/meminfo-4gb"
welcome_actions() {
  OMARCHY_MEMINFO="$work/meminfo-$1" run_env bash "$ROOT/install/user/first-run/welcome.sh" || fail "welcome.sh sends invitations"
  sed -n 's/.* --exec \([^ ]*\).*/\1/p' "$calls"
}

tour env OMARCHY_TEST_TOUR_STATUS=1 OMARCHY_TEST_TOUR_PICKED="seen-keys seen-theme seen-agent" || fail "unshown tour does not fail first run" "$(<"$work/output")"
[[ ! -e $marker/welcome-tour && ! -e $marker/welcome-keybindings && ! -e $marker/welcome-theme && ! -e $marker/agent-setup-invitation ]] || fail "unshown tour marks nothing"

# Skipping on Splash produces empty reply: marks welcome-tour only, leaving fallback toasts eligible.
tour env || fail "skipped tour passes"
[[ -e $marker/welcome-tour && ! -e $marker/welcome-keybindings && ! -e $marker/welcome-theme && ! -e $marker/agent-setup-invitation ]] ||
  fail "skipping on Splash leaves fallback toasts eligible"
[[ $(welcome_actions 4gb) == $'omarchy-tour\nomarchy-menu-keybindings\nomarchy-shell' ]] ||
  fail "skipping Welcome leaves the Omi invitation below the keybindings and theme tips" "$(<"$calls")"
[[ $(welcome_actions 3gb) == $'omarchy-menu-keybindings\nomarchy-shell' ]] ||
  fail "skipping Welcome on a low-memory machine keeps both tips without offering Omi" "$(<"$calls")"
tour env || fail "already-taken tour is a no-op"
[[ ! -s $calls ]] || fail "first run shows the tour once" "$(<"$calls")"

# Seeing Keys, Theme, and Ready (with Agents) suppresses all three duplicate toasts.
rm -rf "$work/home"
tour env OMARCHY_TEST_TOUR_PICKED="seen-keys seen-theme seen-agent" || fail "completed tour passes"
[[ -e $marker/welcome-keybindings && -e $marker/welcome-theme && -e $marker/agent-setup-invitation ]] ||
  fail "seeing Keys, Theme, and Ready suppresses duplicate toasts"

[[ $(welcome_actions 4gb) == "omarchy-tour" ]] ||
  fail "seeing Keys and Theme leaves only the Omi invitation" "$(<"$calls")"
pass "first run shows Welcome once and suppresses duplicate toasts only when seen"

# --- Live shell check ---

require_quickshell "Welcome opening in a running shell"

rm -rf "$work"
setup_scratch_shell
for name in omarchy-welcome-apply omarchy-launch-floating-terminal-with-presentation omarchy-theme-set superwhisper; do
  printf '#!/bin/bash\nexit 0\n' >"$SCRATCH_BIN/$name"
  chmod +x "$SCRATCH_BIN/$name"
done
start_scratch_shell
wait_scratch_shell

wait_for_welcome() {
  local method="$1" expected="$2" actual
  for _ in {1..100}; do
    actual=$(scratch_ipc shell call omarchy.welcome "$method" '{}' 2>/dev/null || true)
    [[ $actual == "$expected" ]] && return 0
    sleep 0.05
  done
  fail "Welcome reports $method $expected" "$actual"
}

open_tour() {
  (scratch_exec timeout 30 "$@") >"$SCRATCH_DIR/wait.log" 2>&1 &
  waiter=$!
  if ! wait_scratch_layer omarchy-welcome mapped; then
    sed -n '1,120p' "$SCRATCH_LOG" >&2
    fail "Welcome opens in a running shell"
  fi
  wait_for_welcome state shown
  kill -0 "$waiter" 2>/dev/null || fail "--wait holds while Welcome is open" "$(<"$SCRATCH_DIR/wait.log")"
}

open_tour omarchy-launch-welcome --wait
scratch_ipc shell call omarchy.welcome cancel '{}' >/dev/null
[[ $(scratch_ipc shell call omarchy.welcome state '{}') == "shown" ]] || fail "anonymous cancellation must leave the waiting tour open"
scratch_ipc shell hide omarchy.welcome >/dev/null
wait_scratch_layer omarchy-welcome absent || fail "hiding Welcome unmaps it"
wait "$waiter" || fail "--wait returns when Welcome closes" "$(<"$SCRATCH_DIR/wait.log")"
pass "Welcome opens in a running shell and --wait returns on close"

open_tour omarchy-launch-welcome --wait
scratch_ipc shell summon omarchy.welcome '{}' >/dev/null
wait "$waiter" || fail "--wait returns once replaced by another Welcome opening" "$(<"$SCRATCH_DIR/wait.log")"
grep -Fxq replaced "$SCRATCH_DIR/wait.log" || fail "replaced wait emits the replaced marker" "$(<"$SCRATCH_DIR/wait.log")"
[[ $(scratch_layer_state omarchy-welcome) == "mapped" ]] || fail "replacement Welcome stays open"
scratch_ipc shell hide omarchy.welcome >/dev/null
wait_scratch_layer omarchy-welcome absent || fail "hiding replacement Welcome unmaps it"
pass "a second Welcome opening replaces an earlier wait cleanly"

open_tour bash "$ROOT/install/user/first-run/welcome-tour.sh"
scratch_ipc shell summon omarchy.welcome '{}' >/dev/null
wait_for_welcome currentStep splash
wtype -k Return
wait_for_welcome currentStep keys
scratch_ipc shell hide omarchy.welcome >/dev/null
wait "$waiter" || fail "first run waits for the replacement to close" "$(<"$SCRATCH_DIR/wait.log")"
marker="$SCRATCH_HOME/.local/state/omarchy/done"
[[ -e $marker/welcome-tour && -e $marker/welcome-keybindings && ! -e $marker/welcome-theme && ! -e $marker/agent-setup-invitation ]] ||
  fail "first run suppresses only tips seen in the replacement" "$(<"$SCRATCH_DIR/wait.log")"
pass "first run suppresses the shortcut tip seen in a replacement Welcome"

scratch_ipc shell summon omarchy.welcome '{"expires":1}' >/dev/null
sleep 0.5
[[ $(scratch_layer_state omarchy-welcome) == "absent" ]] || fail "expired request is dropped"
[[ $(scratch_ipc shell call omarchy.welcome state "{}" 2>/dev/null || true) != "shown" ]] || fail "expired request leaves nothing open"
scratch_ipc shell summon omarchy.welcome '{"expires":1}' >/dev/null
scratch_ipc shell summon omarchy.welcome '{}' >/dev/null
wait_scratch_layer omarchy-welcome mapped || fail "valid request after expired request stays open"
scratch_ipc shell hide omarchy.welcome >/dev/null
wait_scratch_layer omarchy-welcome absent || fail "hiding Welcome after expired+valid pair unmaps it"
pass "expired Welcome request is dropped without closing a valid replacement"

problems=$(grep -F 'plugins/welcome' "$SCRATCH_LOG" || true)
[[ -z $problems ]] || fail "Welcome opens without QML warnings" "$problems"
pass "Welcome opens without QML warnings"
