#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

home="$tmpdir/home"
icons="$home/.local/share/icons/hicolor/256x256/apps"
mkdir -p "$home/.local/share/applications" "$icons"
icon_file="$ROOT/applications/icons/X.png"

run() {
  HOME="$home" PATH="$ROOT/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false "$@" >"$tmpdir/out" 2>"$tmpdir/err" ||
    fail "$* runs" "$(cat "$tmpdir/out" "$tmpdir/err")"
}

run omarchy-webapp-install "Slack (web)" "https://app.slack.com/client/T0" "$icon_file"
[[ -L $icons/app.slack.com.png && $(readlink "$icons/app.slack.com.png") == "slack-web.png" ]] ||
  fail "webapp install links the site's hostname to the app's icon" "$(ls -l "$icons")"
pass "webapp install gives the app's icon its site's name, which browser notifications look up"

printf 'mine' >"$icons/mail.google.com.png"
run omarchy-webapp-install "Gmail" "https://mail.google.com/" "$icon_file"
[[ ! -L $icons/mail.google.com.png && $(cat "$icons/mail.google.com.png") == "mine" ]] ||
  fail "webapp install leaves an icon already named after the site alone" "$(ls -l "$icons")"
pass "webapp install keeps an icon that already has the site's name"

run omarchy-webapp-install "OpenClaw" "http://127.0.0.1:18789" "$icon_file"
run omarchy-webapp-install "Bundled" "https://bundled.example.com" "webapp"
[[ ! -e $icons/127.0.0.1.png && ! -L $icons/127.0.0.1.png && ! -L $icons/bundled.example.com.png ]] ||
  fail "webapp install names icons only after DNS sites, and only its own icons" "$(ls -l "$icons")"
pass "webapp install skips IP addresses and package-owned icons"

# Web apps installed before this get the link from the migration, through the same command.
rm "$icons/app.slack.com.png"
run omarchy-webapp-site-icon "https://app.slack.com/client/T0" "slack-web"
run omarchy-webapp-site-icon "https://app.slack.com/client/T0" "slack-web"
[[ $(readlink "$icons/app.slack.com.png") == "slack-web.png" ]] ||
  fail "omarchy-webapp-site-icon links an installed web app's icon, again and again" "$(ls -l "$icons")"
pass "omarchy-webapp-site-icon links an already installed web app and is idempotent"

run omarchy-webapp-install "Calendar" "https://calendar.google.com/" "$icon_file"
run omarchy-webapp-remove "Slack (web)"
[[ ! -e $icons/app.slack.com.png && ! -L $icons/app.slack.com.png ]] ||
  fail "webapp remove takes the site's name with the app's icon" "$(ls -l "$icons")"
[[ -L $icons/calendar.google.com.png ]] || fail "webapp remove leaves other web apps' site names" "$(ls -l "$icons")"
pass "webapp remove takes the site's name with the app's icon"

run omarchy-webapp-remove-all
[[ ! -L $icons/calendar.google.com.png && -f $icons/mail.google.com.png ]] ||
  fail "webapp remove-all takes the site names with the icons, and only those" "$(ls -l "$icons")"
pass "webapp remove-all takes the site names with the icons"
