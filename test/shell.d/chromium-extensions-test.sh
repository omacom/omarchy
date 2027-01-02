#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Chromium derives an extension's id from its public key: the first 128 bits of
# its SHA-256, each hex digit spelled a-p.
extension_id() {
  jq -r .key "$1" | base64 -d | sha256sum | cut -c1-32 | tr '0-9a-f' 'a-p'
}

# --- Bundled extensions ---

# A keyless unpacked extension gets a path-derived id, so its settings, shortcut
# registrations and native host grants would go stale whenever its load path
# changed. The pinned key keeps the id stable everywhere, and a regenerated key
# would orphan the same things, so the ids that shipped stay pinned here.
declare -A shipped_id=(
  [copy-url]=bgpiichlckmfanooecilcjemknkcpngb
  [theme-sync]=ppnnomfimbfcofidkfmghapellfbgklc
  [whatsapp-slim]=amhpgjbcfakkmkeojmoaoiochhifohdi
  [yt-dlp]=dedjgknigfeelejglamclffonmophnfl
)
declare -A extension_manifest
for manifest in "$ROOT"/default/chromium/extensions/*/manifest.json; do
  extension_dir=${manifest%/manifest.json}
  name=${extension_dir##*/}
  jq -e '.key | type == "string"' "$manifest" >/dev/null || fail "the $name extension pins its id with a manifest key"
  id=$(extension_id "$manifest")
  [[ $id =~ ^[a-p]{32}$ ]] || fail "the $name extension's key decodes to an extension id" "got: $id"
  [[ -z ${shipped_id[$name]:-} || $id == "${shipped_id[$name]}" ]] ||
    fail "the $name extension keeps the id it shipped with" "got: $id"
  extension_manifest[$id]=$manifest

  while read -r file; do
    [[ -f $extension_dir/$file ]] || fail "the $name extension ships $file, which its manifest loads"
  done < <(jq -r '[.background.service_worker, (.content_scripts[]? | .js[]?, .css[]?), (.icons // {} | .[])] | .[] | strings' "$manifest")
done
pass "each bundled Chromium extension pins its id and ships the files its manifest loads"

# --- Google Chrome CRXs ---

# Chrome ignores --load-extension, so policy installs each extension from a
# signed CRX under its own id. A CRX left behind its source would give Chrome
# users the old extension, and one whose version didn't move would never update.
require_command bsdtar
crx_dir=$ROOT/default/chromium/crx
crx_policy=$ROOT/default/chromium/policies/chrome-extensions.json
for extension_dir in "$ROOT"/default/chromium/extensions/*/; do
  name=$(basename "$extension_dir")
  crx=$crx_dir/$name.crx
  [[ -f $crx ]] || fail "the $name extension ships a CRX for Chrome" "run omarchy-dev-pack-chrome-extensions"

  expected=$test_tmp/crx-expected/$name
  shipped=$test_tmp/crx-shipped/$name
  mkdir -p "$(dirname "$expected")" "$shipped"
  cp -rL "$extension_dir" "$expected"
  jq 'del(.key)' "$extension_dir/manifest.json" >"$expected/manifest.json"
  # A CRX is a signed header and then a zip, which bsdtar finds from the
  # central directory at its end. Streamed through a pipe, libarchive 3.8.10
  # fails on the zip instead.
  bsdtar -xf "$crx" -C "$shipped"
  diff -r "$expected" "$shipped" >/dev/null ||
    fail "$name.crx matches its source" "run omarchy-dev-pack-chrome-extensions after bumping the version in $name/manifest.json"

  app=$(grep -F "/$name.crx'" "$crx_dir/updates.xml") || fail "updates.xml offers $name.crx"
  [[ $app =~ appid=\'([a-p]{32})\'.*codebase=\'file:///usr/share/omarchy/default/chromium/crx/$name\.crx\'\ version=\'([^\']+)\' ]] ||
    fail "updates.xml offers $name.crx from the installed Omarchy tree" "$app"
  id=${BASH_REMATCH[1]}
  [[ ${BASH_REMATCH[2]} == "$(jq -r .version "$expected/manifest.json")" ]] ||
    fail "updates.xml offers $name at its manifest version"
  jq -e --arg id "$id" '.ExtensionSettings[$id] | .installation_mode == "force_installed" and .update_url == "file:///usr/share/omarchy/default/chromium/crx/updates.xml"' "$crx_policy" >/dev/null ||
    fail "Chrome's policy installs $name from updates.xml"
  extension_manifest[$id]=$extension_dir/manifest.json
done
[[ $(jq '.ExtensionSettings | length' "$crx_policy") == "$(ls "$ROOT"/default/chromium/extensions | wc -l)" ]] ||
  fail "Chrome's policy installs only the bundled extensions"
pass "each bundled extension ships as a current CRX that Chrome's policy installs"

# --- Native messaging hosts ---

# Each host admits exactly the bundled extensions whose scripts message it, and
# each extension that asks for native messaging has a host admitting its id.
declare -A hosted
for template in "$ROOT"/default/chromium/native-messaging-hosts/*.json; do
  host=$(basename "$template" .json)
  [[ $(jq -r .name "$template") == "$host" ]] || fail "native host $host is named after its manifest file"
  senders=$(
    for id in "${!extension_manifest[@]}"; do
      if grep -rqF -e "sendNativeMessage('$host'" -e "sendNativeMessage(\"$host\"" \
        -e "connectNative('$host'" -e "connectNative(\"$host\"" "$(dirname "${extension_manifest[$id]}")"; then
        printf 'chrome-extension://%s/\n' "$id"
      fi
    done | sort
  )
  [[ -n $senders && $(jq -r '.allowed_origins[]' "$template" | sort) == "$senders" ]] ||
    fail "native host $host admits exactly the extensions that message it" "admits: $(jq -c .allowed_origins "$template"), messaged by: ${senders:-none}"
  while read -r origin; do
    id=${origin#chrome-extension://}
    id=${id%/}
    [[ $origin == "chrome-extension://$id/" && -v extension_manifest[$id] ]] ||
      fail "native host $host admits only bundled extensions" "origin: $origin"
    jq -e '.permissions | index("nativeMessaging")' "${extension_manifest[$id]}" >/dev/null ||
      fail "native host $host admits an extension that asks for native messaging" "origin: $origin"
    hosted[$id]=1
  done < <(jq -r '.allowed_origins[]' "$template")
done
for id in "${!extension_manifest[@]}"; do
  if jq -e '.permissions | index("nativeMessaging")' "${extension_manifest[$id]}" >/dev/null; then
    [[ -v hosted[$id] ]] || fail "a native host admits the $(basename "$(dirname "${extension_manifest[$id]}")") extension's id $id"
  fi
done
pass "each native messaging host admits exactly the bundled extension that talks to it"

# Chromium ships in the base packages, so fresh installs do not go through
# omarchy-install-browser and mark every migration as already applied. The user
# install has to register the hosts itself.
home="$test_tmp/home"
HOME="$home" XDG_CONFIG_HOME="$home/.config" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" \
  bash -euo pipefail -c 'source "$ROOT/install/user/chromium.sh"' ||
  fail "the user install registers the Chromium native messaging hosts"

for template in "$ROOT"/default/chromium/native-messaging-hosts/*.json; do
  host=$(basename "$template" .json)
  for profile in chromium BraveSoftware/Brave-Origin; do
    installed="$home/.config/$profile/NativeMessagingHosts/$host.json"
    [[ -f $installed ]] || fail "a fresh install registers native host $host for $profile"
    path=$(jq -r .path "$installed")
    [[ $path == "$ROOT/bin/"* && -x $path ]] ||
      fail "native host $host for $profile runs an Omarchy host command" "path: $path"
    [[ $(jq -c .allowed_origins "$installed") == "$(jq -c .allowed_origins "$template")" ]] ||
      fail "native host $host for $profile admits the bundled extension"
  done
done
pass "a fresh install registers every native messaging host for Chromium and Brave Origin"

# Chrome has no profile on a fresh install, and would make its first on a frame
# of its own, so the user install gives it one on the system title bar.
jq -e '.browser.custom_chrome_frame == false' "$home/.config/google-chrome/Default/Preferences" >/dev/null ||
  fail "a fresh install starts Chrome on the system title bar"
pass "a fresh install starts a browser that has no profile yet on the system title bar"

# Switching to a browser repairs its copies of the bundled extensions: the
# flags file gains the extensions it lacks without losing the user's own flags
# and extensions, and its native hosts admit the current ids.
home="$test_tmp/repair-home"
flags_file=$home/.config/brave-origin-flags.conf
mkdir -p "$home/.config"
printf -- '--force-dark-mode\n--load-extension=/home/me/my-extension,/usr/share/omarchy/default/chromium/extensions/copy-url --ozone-platform=wayland' >"$flags_file"
repair() {
  HOME="$home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-install-browser-extensions" "$@"
}
if repair --check brave-origin; then
  fail "a browser missing bundled extensions is reported stale"
fi
repair brave-origin || fail "a browser's bundled extensions can be repaired without root"
repair --check brave-origin || fail "a repaired browser's bundled extensions are reported current"
grep -Fxq -- '--force-dark-mode' "$flags_file" || fail "the repair keeps the user's own flags"
[[ $(grep -c -- '--load-extension=' "$flags_file") == 1 ]] || fail "the repair keeps a single --load-extension switch"
[[ $(grep -o -- '--ozone-platform=[^[:space:]]*' "$flags_file") == "--ozone-platform=wayland" ]] ||
  fail "the repair leaves other switches on the --load-extension line alone" "$(<"$flags_file")"
loaded=$(grep -o -- '--load-extension=[^[:space:]]*' "$flags_file" | sed 's/^--load-extension=//' | tr ',' '\n')
grep -Fxq /home/me/my-extension <<<"$loaded" || fail "the repair keeps the user's own extensions"
while read -r extension; do
  [[ $(grep -cFx -- "$extension" <<<"$loaded") == 1 ]] || fail "the repair loads $extension exactly once"
done < <(sed -n 's/^--load-extension=//p' "$ROOT/config/chromium-flags.conf" | tr ',' '\n')

# A switch inside a trailing comment loads nothing, so it is stale and the
# repair adds a live switch rather than extending the comment.
printf -- '--force-dark-mode # --load-extension=/old\n' >"$flags_file"
if repair --check brave-origin; then
  fail "a --load-extension switch inside a comment is reported stale"
fi
repair brave-origin || fail "a commented-out --load-extension switch can be repaired"
[[ $(head -n1 "$flags_file") == "--force-dark-mode # --load-extension=/old" ]] ||
  fail "the repair leaves the comment alone" "$(<"$flags_file")"
[[ $(sed -n 2p "$flags_file") == "--load-extension=$(sed -n 's/^--load-extension=//p' "$ROOT/config/chromium-flags.conf")" ]] ||
  fail "the repair adds a live --load-extension switch" "$(<"$flags_file")"

# A migration that ships a new extension adds that one alone. A bundled
# extension that the user removed from the flags file then does not return.
shipped=/usr/share/omarchy/default/chromium/extensions
printf -- '--load-extension=%s/copy-url\n' "$shipped" >"$flags_file"
repair --only theme-sync brave-origin || fail "one bundled extension can be added alone"
[[ $(<"$flags_file") == "--load-extension=$shipped/copy-url,$shipped/theme-sync" ]] ||
  fail "--only adds the named extension and no other" "$(<"$flags_file")"
repair --only copy-url brave-origin || fail "--only accepts an extension that the flags file loads"
[[ $(<"$flags_file") == "--load-extension=$shipped/copy-url,$shipped/theme-sync" ]] ||
  fail "--only adds no extension that the flags file loads" "$(<"$flags_file")"
# A part of a name is no name, and an empty name must not add each extension.
for name in sync ""; do
  if repair --only "$name" brave-origin 2>/dev/null; then
    fail "--only refuses a name that is no bundled extension" "name: '$name'"
  fi
done

# The browser uses only its last switch. So --only adds no second switch to a
# file that names one where the repair cannot read it. The launcher of Edge
# passes a switch in a comment line, and a new switch would remove its
# extensions. The command names the path that it did not add.
edge_flags=$home/.config/microsoft-edge-stable-flags.conf
printf -- '# -load-extension=/home/me/a,%s/copy-url\n' "$shipped" >"$edge_flags"
unread=$(<"$edge_flags")
notice=$(repair --only theme-sync edge 2>&1 >/dev/null) || fail "--only accepts a flags file whose switch it cannot read"
[[ $(<"$edge_flags") == "$unread" ]] || fail "--only adds no second --load-extension switch" "$(<"$edge_flags")"
[[ $notice == *"add $shipped/theme-sync to the active"* ]] || fail "--only names the path that it did not add" "$notice"

# The launcher of Chromium splits its flags file into words as xargs does, so
# quotes or a backslash keep a path with a space whole. The repair adds its
# paths to the word, also when the quotes are around the whole switch. It adds
# no path that the word has.
chromium_flags=$home/.config/chromium-flags.conf
launcher_words() {
  grep -vE '^[[:space:]]*(#|$)' "$chromium_flags" | tr -d '\r' | xargs -r printf '[%s]'
}
for switch in "--load-extension=\"/home/me/My Extension\",$shipped/copy-url" "\"--load-extension=/home/me/My Extension,$shipped/copy-url\"" \
  "--load-extension=/home/me/My\\ Extension,$shipped/copy-url" "\"--load-extension=/home/me/My Extension,$shipped/copy-url,$shipped/theme-sync\""; do
  printf -- '%s --force-dark-mode\n' "$switch" >"$chromium_flags"
  repair --only theme-sync chromium || fail "a flags file with a quoted path can be repaired"
  [[ $(launcher_words) == "[--load-extension=/home/me/My Extension,$shipped/copy-url,$shipped/theme-sync][--force-dark-mode]" ]] ||
    fail "the repair keeps a quoted path with a space whole" "$(<"$chromium_flags")"
done

# That launcher drops a line whose first character that is not whitespace is a
# #, and it deletes each CR. A # at a different place is a plain character
# there. The browser reads a switch with one dash too.
printf -- '--force-dark-mode #note -load-extension=/home/me/a,%s/copy-url\r\n\f# --load-extension=/home/me/old\r\n' "$shipped" >"$chromium_flags"
repair --only theme-sync chromium || fail "a Chromium flags file with CRLF line ends can be repaired"
[[ $(head -n1 "$chromium_flags") == "--force-dark-mode #note -load-extension=/home/me/a,$shipped/copy-url,$shipped/theme-sync"$'\r' ]] ||
  fail "the repair extends the switch that the Chromium launcher passes" "$(<"$chromium_flags")"
[[ $(sed -n 2p "$chromium_flags") == $'\f'"# --load-extension=/home/me/old"$'\r' ]] ||
  fail "the repair leaves a comment line of a Chromium flags file alone" "$(<"$chromium_flags")"

# A backslash at the end of a line joins the next line to the word. The repair
# adds its paths before that backslash and before an escaped space that
# precedes it, with a comma after them. So the next line stays a part of the
# word, and a second run finds the new path.
for eol in '\n' '\r\n'; do
  printf -- "--load-extension=/home/me/a,%s/copy-url\\\\ \\\\$eol--force-dark-mode$eol" "$shipped" >"$chromium_flags"
  for run in 1 2; do
    repair --only theme-sync chromium || fail "a Chromium flags file with a line that ends in a backslash can be repaired"
    [[ $(launcher_words) == "[--load-extension=/home/me/a,$shipped/copy-url,$shipped/theme-sync, "$'\n'"--force-dark-mode]" ]] ||
      fail "the repair keeps the next line in a word that ends in a backslash" "run $run: $(<"$chromium_flags")"
  done
done

# A new switch line stays a word of its own after such a backslash. The
# launcher drops an empty line, a line that has only whitespace and a comment
# line before it joins lines. The file has no newline at its end, so the
# repair adds one first.
printf -- '--force-dark-mode\\\r\n\r\n\n# mine' >"$chromium_flags"
repair --only theme-sync chromium || fail "a Chromium flags file whose last kept line ends in a backslash can be repaired"
[[ $(launcher_words) == "[--force-dark-mode"$'\n'"][--load-extension=$shipped/theme-sync]" ]] ||
  fail "the repair adds a switch that is a word of its own" "$(<"$chromium_flags")"

# The launcher of Edge has no quote rules, so an apostrophe hides no switch from
# the repair. That launcher keeps the CR of a CRLF line end in the last word,
# and the browser removes whitespace at the ends of an argument. So the new path
# goes before the CR, and a second run finds it there.
printf -- "--user-agent=Bob's --load-extension=/home/me/e,%s/copy-url\r\n" "$shipped" >"$edge_flags"
for run in 1 2; do
  repair --only theme-sync edge || fail "an Edge flags file with an apostrophe can be repaired"
  [[ $(<"$edge_flags") == "--user-agent=Bob's --load-extension=/home/me/e,$shipped/copy-url,$shipped/theme-sync"$'\r' ]] ||
    fail "the repair adds the new path before the CR of an Edge line" "run $run: $(<"$edge_flags")"
done

# The launchers of Brave and Brave Origin pass a line as one argument. So a
# path there can have a space with no quotes. A switch that text precedes on
# its line is no switch, and text after a path is a part of that path. --only
# changes no such line. Its advice is to add the path to a line that starts
# with the switch, or else to add a switch line. --only reads whitespace at
# the end of a line as no text, and a second run finds the new path.
for browser in brave brave-origin; do
  brave_flags=$home/.config/$browser-flags.conf
  for line in "--load-extension=/home/me/My Extension,$shipped/copy-url" "--user-data-dir=/home/me/work --load-extension=$shipped/copy-url" \
    "--load-extension=$shipped/theme-sync --force-dark-mode"; do
    printf -- '%s\n' "$line" >"$brave_flags"
    notice=$(repair --only theme-sync "$browser" 2>&1 >/dev/null) || fail "--only accepts a $browser flags file that it does not change"
    [[ $(<"$brave_flags") == "$line" ]] || fail "--only changes no $browser line that has text around its switch" "$(<"$brave_flags")"
    if [[ $line == --load-extension=* ]]; then
      advice=",$shipped/theme-sync"
    else
      advice="--load-extension=$shipped/theme-sync"
    fi
    [[ $notice == *"$advice"* && $notice != *"to the active"* ]] || fail "--only tells how to add the path that it did not add" "$browser: $notice"
  done
  printf -- '--load-extension=%s/copy-url \r\n' "$shipped" >"$brave_flags"
  for run in 1 2; do
    repair --only theme-sync "$browser" || fail "a $browser flags file with CRLF line ends can be repaired"
    [[ $(<"$brave_flags") == "--load-extension=$shipped/copy-url,$shipped/theme-sync "$'\r' ]] ||
      fail "--only adds the new path before whitespace at the end of a $browser line" "run $run: $(<"$brave_flags")"
  done
done
pass "switching to a browser repairs the bundled extensions it lacks and keeps the user's own"

# --- WhatsApp Slim ---

# The content script switches WhatsApp Web to its system theme mode, which it
# only reads at startup, so it reloads once; with the mode already set it must
# not reload again, or the page would never finish loading.
if command -v node >/dev/null; then
  reloads=$(node - "$ROOT/default/chromium/extensions/whatsapp-slim/system-theme.js" <<'JS'
const fs = require("fs")
const source = fs.readFileSync(process.argv[2], "utf8")
const values = new Map()
const reloads = []
global.localStorage = {
  getItem: key => values.get(key),
  setItem: (key, value) => values.set(key, value),
}
for (const run of [1, 2]) {
  global.location = { reload: () => reloads.push(run) }
  eval(source)
}
process.stdout.write(`${values.get("system-theme-mode")}:${reloads.join(",")}`)
JS
  )
  [[ $reloads == "true:1" ]] || fail "WhatsApp selects its system theme mode and reloads only once" "$reloads"
  pass "WhatsApp follows the system theme through its slim extension"
else
  skip "node is not installed; skipping the WhatsApp Slim content script check"
fi

# --- System title bar for profiles that already exist ---

# A profile that never chose a frame is switched; one that chose, either way,
# is left alone, and so is a browser that is running, since it would write its
# own Preferences back over the change when it exits.
title_bar_home="$test_tmp/title-bar-home"
chrome="$title_bar_home/.config/google-chrome"
brave="$title_bar_home/.config/BraveSoftware/Brave-Origin"
mkdir -p "$chrome/Default" "$chrome/Profile 1" "$chrome/Profile 2" "$brave/Default"
printf '{"browser":{"theme":{"color_scheme":2}}}\n' >"$chrome/Default/Preferences"
printf '{"browser":{"custom_chrome_frame":true}}\n' >"$chrome/Profile 1/Preferences"
printf '{"extensions":{}}\n' >"$chrome/Profile 2/Preferences"
printf '{"browser":{}}\n' >"$brave/Default/Preferences"
ln -s "host-12345" "$brave/SingletonLock"
set_title_bar() { env -u XDG_CONFIG_HOME HOME="$title_bar_home" "$ROOT/bin/omarchy-install-chromium-system-title-bar"; }

status=0
running=$(set_title_bar) || status=$?
(( status != 0 )) || fail "a running browser makes the command fail"
[[ $running == "$brave" ]] || fail "the running browser's profile directory is named" "$running"
jq -e '.browser.custom_chrome_frame == false and .browser.theme.color_scheme == 2' "$chrome/Default/Preferences" >/dev/null ||
  fail "an undecided profile is switched and keeps its other settings" "$(cat "$chrome/Default/Preferences")"
jq -e '.browser.custom_chrome_frame == true' "$chrome/Profile 1/Preferences" >/dev/null ||
  fail "a profile that chose its own frame keeps it" "$(cat "$chrome/Profile 1/Preferences")"
jq -e '.browser.custom_chrome_frame == false' "$chrome/Profile 2/Preferences" >/dev/null ||
  fail "a profile with no browser settings yet is switched" "$(cat "$chrome/Profile 2/Preferences")"
jq -e '.browser | has("custom_chrome_frame") | not' "$brave/Default/Preferences" >/dev/null ||
  fail "a running browser's profile is left alone" "$(cat "$brave/Default/Preferences")"

ln -sfn "$HOSTNAME-$$" "$brave/SingletonLock"
set_title_bar >/dev/null && fail "a lock held by a live process on this host counts as running"
true & dead_pid=$!
wait "$dead_pid"
ln -sfn "$HOSTNAME-$dead_pid" "$brave/SingletonLock"
set_title_bar >/dev/null || fail "a lock left by a browser that died is not running"
jq -e '.browser.custom_chrome_frame == false' "$brave/Default/Preferences" >/dev/null ||
  fail "a browser that died without cleaning up is switched" "$(cat "$brave/Default/Preferences")"
printf '{"browser":{}}\n' >"$brave/Default/Preferences"
rm "$brave/SingletonLock"
set_title_bar >/dev/null || fail "with every browser closed nothing is left to report"
jq -e '.browser.custom_chrome_frame == false' "$brave/Default/Preferences" >/dev/null ||
  fail "the browser is switched once it is closed" "$(cat "$brave/Default/Preferences")"
pass "existing Chromium profiles that never chose a frame get the system title bar"
