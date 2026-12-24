#!/bin/bash

set -euo pipefail

# omarchy-theme-catalog is the only place that knows where the marketplace
# publishes and how it is cached, so what it caches, refuses and refreshes is
# checked here rather than through the commands that read it.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/theme-catalog-helpers.sh"

marketplace_setup

cache="$XDG_CACHE_HOME/omarchy/theme-catalog"

assert_equal "the minimal catalog lists every theme" \
  "$(omarchy-theme-catalog | jq -r '[.themes[].slug] | join(" ")')" "alpha beta gamma delta"

[[ -s $cache/catalog.min.json ]] || fail "the catalog is cached after the first read"
pass "the catalog is cached after the first read"

assert_equal "--entry reads the full entry" \
  "$(omarchy-theme-catalog --entry beta | jq -r '.warnings[0]')" "IGNORED_ON_INSTALL"

assert_equal "an unlisted name yields nothing" "$(omarchy-theme-catalog --entry nope)" ""

# A cached catalog is what makes browsing work on a train. An unreachable
# publisher must leave it in place rather than replace it with nothing.
output=$(OMARCHY_THEME_CATALOG_URL="file://$MARKETPLACE_TMP/gone" omarchy-theme-catalog --refresh 2>&1 >/dev/null)
assert_contains "an unreachable catalog says so" "$output" "using the cached copy"
assert_equal "and the cached catalog still answers" \
  "$(OMARCHY_THEME_CATALOG_URL="file://$MARKETPLACE_TMP/gone" omarchy-theme-catalog | jq -r '.themes[0].slug')" "alpha"

# With no cache to fall back on there is nothing to serve, and saying so beats
# handing a caller an empty catalog it would read as "no themes exist".
marketplace_forget_catalog
if OMARCHY_THEME_CATALOG_URL="file://$MARKETPLACE_TMP/gone" omarchy-theme-catalog >/dev/null 2>&1; then
  fail "an unreachable catalog with no cache fails"
fi
pass "an unreachable catalog with no cache fails"

# A refresh of the full catalog brings the preview catalog along, but only as a
# courtesy: offline, with only the full catalog cached (as omarchy theme info
# leaves it), the saved full catalog is still served.
marketplace_forget_catalog
omarchy-theme-catalog --full >/dev/null
rm -f "$cache/catalog.min.json"
assert_equal "an offline refresh still serves the saved full catalog" \
  "$(OMARCHY_THEME_CATALOG_URL="file://$MARKETPLACE_TMP/gone" omarchy-theme-catalog --full --refresh 2>/dev/null | jq -r '.themes[0].slug')" "alpha"
marketplace_forget_catalog

# What lands has to parse as a catalog: a login page from a captive portal must
# not replace a working copy.
omarchy-theme-catalog >/dev/null
printf '<html>sign in</html>' >"$MARKETPLACE_CDN/v1/catalog.min.json"
output=$(omarchy-theme-catalog --refresh 2>&1 >/dev/null)
assert_contains "a download that is not a catalog is not taken" "$output" "using the cached copy"
assert_equal "and the cached catalog still answers" \
  "$(omarchy-theme-catalog | jq -r '.themes[0].slug')" "alpha"
marketplace_write_catalog
marketplace_forget_catalog

# A wall of grid tiles wants the small rendition and the single preview beside
# them wants the large one, so which is cached is the caller's choice and both
# live under the same commit.
previews=$(printf 'alpha\ngamma\n' | omarchy-theme-catalog --previews)
assert_equal "a preview is reported for each name asked for" "$(wc -l <<<"$previews")" "2"
assert_contains "previews are cached per commit" "$previews" "/previews/alpha/${MARKETPLACE_COMMITS[alpha]}-1200.webp"
assert_contains "the default rendition is the large one" \
  "$(cat "$(awk -F'\t' '$1 == "alpha" { print $2 }' <<<"$previews")")" "fake alpha 1200"

tiles=$(omarchy-theme-catalog --previews --size 480 alpha gamma)
assert_contains "--size picks the small rendition" "$tiles" "-480.webp"
assert_contains "which is a different file, not the same one renamed" \
  "$(cat "$(awk -F'\t' '$1 == "alpha" { print $2 }' <<<"$tiles")")" "fake alpha 480"

# Names come from the arguments as well as from stdin: the overlay asks for a
# hundred and fifty of them at once and has no stdin to write to.
assert_equal "names may be given as arguments" \
  "$(omarchy-theme-catalog --previews --size 480 beta | cut -f1)" "beta"

assert_equal "a name that is not listed asks for no preview" \
  "$(printf 'nope\n' | omarchy-theme-catalog --previews)" ""

if omarchy-theme-catalog --previews --size 900 alpha >/dev/null 2>&1; then
  fail "a rendition the registry does not publish is refused"
fi
pass "a rendition the registry does not publish is refused"

# Release alerts take what is already listed from the registry itself, so a
# fresh read fails offline rather than answering from the cache.
omarchy-theme-catalog --fresh >"$MARKETPLACE_TMP/snapshot"
assert_equal "--fresh prints the catalog the registry has" "$(jq -r '.themes[0].slug' "$MARKETPLACE_TMP/snapshot")" "alpha"
if OMARCHY_THEME_CATALOG_URL="file://$MARKETPLACE_TMP/gone" omarchy-theme-catalog --fresh >"$MARKETPLACE_TMP/snapshot" 2>/dev/null; then
  fail "--fresh refuses to answer from the cache"
fi
[[ ! -s $MARKETPLACE_TMP/snapshot ]] || fail "--fresh refuses to answer from the cache"
pass "--fresh refuses to answer from the cache"

# Browsing works without install counts, so having none is not a failure.
assert_equal "no install counts is an empty answer" "$(omarchy-theme-catalog --metrics)" "{}"

# --- over http: ETags, broken downloads and a damaged cache ------------------

# file:// has no ETags and never breaks off, so these need a server.
cat >"$MARKETPLACE_TMP/server.py" <<'PY'
import http.server, json, os, sys, time
COMMIT = "1" * 40
CATALOG = json.dumps({"themes": [{"slug": s, "commit": COMMIT} for s in ("slow", "cut", "gone", "good")]}).encode()
METRICS = b'{"themes":{"good":{"total":1,"week":1,"month":1}}}'

class Handler(http.server.BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    def log_message(self, *args): pass
    def reply(self, code, body=b"", etag=None, length=None):
        self.send_response(code)
        if etag: self.send_header("ETag", etag)
        if code != 304: self.send_header("Content-Length", str(length or len(body)))
        self.end_headers()
        self.wfile.write(body)
        self.wfile.flush()
    def do_GET(self):
        if self.path.endswith(".json"):
            if self.headers.get("If-None-Match") == '"v1"': return self.reply(304, etag='"v1"')
            return self.reply(200, METRICS if "metrics" in self.path else CATALOG, '"v1"')
        if "/gone/" in self.path: return self.reply(404, b"no")
        if "/slow/" in self.path:
            # Held until the reader has seen the first preview, however late.
            for _ in range(200):
                if os.path.exists(sys.argv[1] + ".release"): break
                time.sleep(0.1)
        if "/cut/" in self.path:
            self.reply(200, b"x" * 100, length=500)
            self.close_connection = True
            return self.connection.shutdown(2)
        self.reply(200, b"x" * 500)

server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), Handler)
server.handle_error = lambda *args: None
with open(sys.argv[1] + ".new", "w") as f: f.write(str(server.server_port))
os.rename(sys.argv[1] + ".new", sys.argv[1])
server.serve_forever()
PY
python3 "$MARKETPLACE_TMP/server.py" "$MARKETPLACE_TMP/port" &
server=$!
trap 'kill "$server" 2>/dev/null; rm -rf "$MARKETPLACE_TMP"' EXIT
for _ in $(seq 100); do [[ -s $MARKETPLACE_TMP/port ]] && break; sleep 0.1; done
[[ -s $MARKETPLACE_TMP/port ]] || fail "the test server starts"

http_catalog() {
  local origin="http://127.0.0.1:$(<"$MARKETPLACE_TMP/port")"
  XDG_CACHE_HOME="$MARKETPLACE_TMP/http-cache" OMARCHY_THEME_CATALOG_URL="$origin" \
    OMARCHY_THEME_METRICS_URL="$origin/metrics.json" omarchy-theme-catalog "$@"
}
http_cache="$MARKETPLACE_TMP/http-cache/omarchy/theme-catalog"
sha=$(printf '1%.0s' {1..40})

whole=$(http_catalog --full --refresh)
touch -d '1 day ago' "$http_cache/catalog.json"
assert_equal "an unchanged catalog is kept" "$(http_catalog --full)" "$whole"
[[ -n $(find "$http_cache/catalog.json" -mmin -5) ]] || fail "and counts as fresh again"
pass "and counts as fresh again"
echo '{"themes":[{"slu' >"$http_cache/catalog.json"
assert_equal "a refresh repairs a damaged catalog" "$(http_catalog --full --refresh)" "$whole"
counts=$(http_catalog --metrics)
echo '{"the' >"$http_cache/metrics.json"
assert_equal "and damaged install counts" "$(http_catalog --metrics --refresh)" "$counts"

# The quick one goes first: over plain http curl holds the rest until the
# first answer says whether they can share its connection.
landed=""
while IFS=$'\t' read -r name _; do
  [[ -n $landed || ! -e $http_cache/previews/slow/$sha-480.webp ]] || fail "a preview is reported before a slower one lands"
  touch "$MARKETPLACE_TMP/port.release"
  landed+="$name "
done < <(http_catalog --previews --size 480 "good:$sha" "cut:$sha" "gone:$sha" "slow:$sha")
assert_equal "each preview is reported as it lands, and only whole ones" "$landed" "good slow "
[[ ! -e $http_cache/previews/cut/$sha-480.webp ]] || fail "a download that broke off is not kept"
pass "a download that broke off is not kept"
assert_equal "and nothing half-done is left behind" \
  "$(find "$http_cache" -name '*.tmp' -o -name '.curl.*')" ""

# --- previews of a commit the catalog has moved on from ----------------------

# A release check can bring in a new catalog under an open browser, which still
# shows the old one's previews: they outlive it by a day.
old_cdn="$MARKETPLACE_TMP/moving"
mkdir -p "$old_cdn/v1"
moving_catalog() {
  printf '{"themes":[{"slug":"good","commit":"%s"}]}' "$1" >"$old_cdn/v1/catalog.json"
  XDG_CACHE_HOME="$MARKETPLACE_TMP/moving-cache" OMARCHY_THEME_CATALOG_URL="file://$old_cdn" \
    omarchy-theme-catalog --full --refresh >/dev/null
}
next=$(printf '2%.0s' {1..40})
moving_catalog "$sha"
kept="$MARKETPLACE_TMP/moving-cache/omarchy/theme-catalog/previews/good"
mkdir -p "$kept"
touch -d '9 days ago' "$kept/$sha-480.webp" "$kept/$next-480.webp"
moving_catalog "$next"
[[ -e $kept/$sha-480.webp ]] || fail "a preview outlives the catalog that replaced it"
pass "a preview outlives the catalog that replaced it"
touch -d '2 days ago' "$kept/$sha-480.webp"
moving_catalog "$next"
[[ ! -e $kept/$sha-480.webp ]] || fail "and is removed a day later"
pass "and is removed a day later"
[[ -e $kept/$next-480.webp ]] || fail "a listed preview is kept however old it is"
pass "a listed preview is kept however old it is"
