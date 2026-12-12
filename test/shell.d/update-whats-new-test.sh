#!/bin/bash
# omarchy-update-whats-new-notes decides when the update icon offers a
# release's what's-new tour and what the tour shows: only the installed
# release's notes are offered, once, and only on the package channels; items
# whose guard fails drop out, and the text follows the Omarchy language.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
tree="$test_tmp/omarchy"
mkdir -p "$stub_bin" "$tree/default/omarchy/whats-new" "$tree/default/i18n/da" "$test_tmp/home"

cat >"$stub_bin/pacman" <<'STUB'
#!/bin/bash
[[ $1 == "-Q" && $2 == "${TEST_PACKAGE:-omarchy}" ]] || exit 1
echo "$2 ${TEST_VERSION:-4.5.0-1}"
STUB
cat >"$stub_bin/omarchy-language" <<'STUB'
#!/bin/bash
echo "${TEST_LANGUAGE:-en}"
STUB
chmod +x "$stub_bin/pacman" "$stub_bin/omarchy-language"

cat >"$tree/default/omarchy/whats-new/4.4.jsonc" <<'JSONC'
{ "items": [{ "title": "Old news", "body": "From before." }] }
JSONC
cat >"$tree/default/omarchy/whats-new/4.5.jsonc" <<'JSONC'
// The notes shown for every 4.5 release.
{
  "post": "https://omarchy.org/news/2026/11/omarchy-4-5/",
  "items": [
    { "changed": true, "title": "Hotkeys moved", "body": "Some did.", "keys": "Super + K" },
    { "title": "Only with Hype", "body": "Hidden.", "when": "false" },
    { "title": "Elsewhen", "body": "A world clock.", "try": { "label": "Open", "action": "omarchy-shell shell summon omarchy.elsewhen" } }
  ]
}
JSONC
printf '{"Hotkeys moved": "Genveje er flyttet", "Open": "Åbn"}\n' >"$tree/default/i18n/da/whats-new.json"

expect() {
  [[ $1 == "$2" ]] || fail "$3" "expected $2, got $1"
  pass "$3"
}

notes() {
  HOME="$test_tmp/home" OMARCHY_PATH="$tree" PATH="$stub_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-update-whats-new-notes" "$@"
}

[[ $(notes --pending) == "4.5" ]] || fail "a stable 4.5 install is offered the 4.5 notes"
pass "a stable 4.5 install is offered the 4.5 notes"

[[ $(TEST_VERSION=4.5.0rc3-1 notes --pending) == "4.5" && $(TEST_VERSION=4.5.2-1 notes --pending) == "4.5" ]] ||
  fail "release candidates and patch releases share their release's notes"
pass "release candidates and patch releases share their release's notes"

if TEST_PACKAGE=omarchy-dev notes --pending >/dev/null; then
  fail "edge and dev, on omarchy-dev, are not prompted"
fi
pass "edge and dev, on omarchy-dev, are not prompted"

[[ $(TEST_VERSION=4.6.0-1 notes --pending) == "4.6" ]] || fail "a release without notes is offered, for its full release notes"
[[ $(TEST_VERSION=4.6.0-1 notes | jq -r .release) == "4.5" ]] || fail "asked for none, a release without notes shows the newest notes"
pass "a release without notes is offered for its full notes, and asked for none shows the newest"

shown=$(notes)
expect "$(jq -c '[.release, .pending, (.items | map(.title))]' <<<"$shown")" '["4.5",true,["Hotkeys moved","Elsewhen"]]' \
  "the installed notes are pending and drop items whose guard fails"
expect "$(jq -c '.items[0] | [.changed, .keys]' <<<"$shown")" '[true,"Super + K"]' "items keep their changed flag and hotkey"

translated=$(TEST_LANGUAGE=da notes 4.5)
expect "$(jq -c '[.items[0].title, .items[0].body, .items[1].try.label, .items[1].try.action]' <<<"$translated")" \
  '["Genveje er flyttet","Some did.","Åbn","omarchy-shell shell summon omarchy.elsewhen"]' \
  "text follows the language, falling back to English, and actions stay as written"

HOME="$test_tmp/home" PATH="$stub_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-update-whats-new-seen" 4.5
if notes --pending >/dev/null; then
  fail "seen notes are not offered again"
fi
pass "seen notes are not offered again"
expect "$(notes | jq .pending)" "false" "seen notes still open from the menu"

if notes ../4.5 >/dev/null 2>&1 || notes 4.9 >/dev/null 2>&1; then
  fail "only a release with notes can be named"
fi
pass "only a release with notes can be named"

# The overlay's data: one group per feature release, newest first, each saying
# whether it ships a summary. A summary with no published notes yet is a group
# of its own, and the installed package names its tag, RCs included.
cat >"$stub_bin/curl" <<'STUB'
#!/bin/bash
cat "$TEST_RELEASES"
STUB
chmod +x "$stub_bin/curl"
cat >"$test_tmp/releases.json" <<'JSON'
[
  { "tag_name": "v4.6.0-rc1", "prerelease": true, "published_at": "2026-11-27T00:58:21Z", "body": "Text\n<img src=\"https://example.com/a.png\" width=\"10\" height=\"5\">\n\n---\nMore\n## Fixes ##\n```\nomarchy update\n```" },
  { "tag_name": "v4.4.1", "body": "Fix" },
  { "tag_name": "v4.4.0", "body": "New" },
  { "tag_name": "nightly", "body": "Skipped" }
]
JSON
data=$(TEST_RELEASES="$test_tmp/releases.json" TEST_VERSION=4.6.0rc1-1 HOME="$test_tmp/home" OMARCHY_PATH="$tree" \
  PATH="$stub_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-changelog" --data)
expect "$(jq -c '[.installed, .pending, (.groups | map([.release, .summary, (.releases | map(.tag))]))]' <<<"$data")" \
  '["v4.6.0-rc1","4.6",[["4.6",false,["v4.6.0-rc1"]],["4.5",true,[]],["4.4",true,["v4.4.1","v4.4.0"]]]]' \
  "the changelog groups tags by feature release, marks summaries, and names the installed tag"
expect "$(jq -c '.groups[0].releases[0] | [.prerelease, (.blocks | map(.type)), (.blocks[4] | [.level, .text]), .blocks[5].text]' <<<"$data")" \
  '[true,["markdown","image","rule","markdown","heading","code"],[2,"Fixes"],"omarchy update"]' \
  "release notes split into text, image, rule, heading and code blocks"

# Every shipped notes file parses, and every command a Try button starts with
# still exists.
for file in "$ROOT"/default/omarchy/whats-new/*.jsonc; do
  release=$(basename "$file" .jsonc)
  shipped=$(OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" HOME="$test_tmp/home" \
    "$ROOT/bin/omarchy-update-whats-new-notes" "$release") || fail "the shipped $release notes parse"
  (( $(jq '.items | length' <<<"$shipped") > 0 )) || fail "the shipped $release notes have items"
  while read -r command; do
    [[ -x $ROOT/bin/$command ]] || fail "the $release notes' Try button runs $command, which exists"
  done < <(sed '/^[[:space:]]*\/\//d' "$file" | jq -r '.items[].try.action // empty | split(" ")[0] | select(startswith("omarchy-"))')
  # omarchy-menu falls back to the root menu for an id it doesn't know.
  while read -r menu; do
    grep -q "^[[:space:]]*\"$menu\":" "$ROOT/default/omarchy/omarchy-menu.jsonc" ||
      fail "the $release notes' Try button opens the $menu menu, which exists"
  done < <(sed '/^[[:space:]]*\/\//d' "$file" | jq -r '.items[].try.action // empty | capture("^omarchy-menu summon (?<id>[^ ]+)").id')
  pass "the shipped $release notes parse and their Try commands and menus exist"
done

# Qt paints Markdown links in the platform palette's colour and code in the
# system's fixed font, so the overlay rewrites both as HTML in the shell's:
# every kind of link, and code spans, but nothing inside a code span or fence.
run_node_test <<'JS'
const qml = require('fs').readFileSync(path.join(root, 'shell/plugins/changelog/Changelog.qml'), 'utf8')
const themed = new Function('markdown', 'color', 'family', /function themedMarkdown\(markdown, color, family\) \{([\s\S]*?)\n  \}\n/.exec(qml)[1])
const md = (text) => themed(text, { r: 1, g: 0, b: 0 }, 'monospace')
const a = (url, label) => `<a href="${url}" style="color:#ff0000">${label}</a>`
const code = (text) => `<span style="font-family:'monospace'; background-color:rgba(255,255,255,0.08)">${text}</span>`
assertEqual(md('[Quattro](https://o.org/q "t"), <https://g.com/x> and https://o.org/n/.'),
  `${a('https://o.org/q', 'Quattro')}, ${a('https://g.com/x', 'https://g.com/x')} and ${a('https://o.org/n/', 'https://o.org/n/')}.`,
  'Markdown links, autolinks and bare URLs take the theme colour')
assertEqual(md('[[shot](https://i/x.png)](https://i/x.png)'), a('https://i/x.png', 'shot'), 'a linked image keeps one link')
assertEqual(md('run `curl *x* https://e.com <y>` now'), `run ${code('curl \\*x\\* https://e\\.com &lt;y&gt;')} now`,
  'a code span keeps its text as written, links and emphasis included')
assertEqual(md("it`s\n```\nhttps://f.com\n```"), "it`s\n```\nhttps://f.com\n```", 'a lone backtick and a fence stay as written')
JS
