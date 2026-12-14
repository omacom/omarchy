#!/bin/bash

# shellcheck source=base-test.sh
source "$(dirname "$0")/base-test.sh"

# omarchy-pkg-install's category filter: data-driven specs narrow the finder's
# candidate list at runtime, and an unknown category degrades to the full list
# with the category name as the initial query.

require_command pacman
require_command jq

pkg_install="$ROOT/bin/omarchy-pkg-install"
full_list=$(pacman -Slq)
full_count=$(printf '%s\n' "$full_list" | wc -l)

# The list-only mode prints candidates instead of opening the finder.
only=$(OMARCHY_PKG_INSTALL_LIST_ONLY=1 "$pkg_install")
if [[ $only == "$full_list" ]]; then
  pass "list-only mode without a category prints every repository package"
else
  fail "list-only mode without a category prints every repository package"
fi

# A category with a filter spec narrows the list to packages its patterns
# match, without inventing packages the repos do not carry.
spec_dir=$(mktemp -d)
query_probe=$(mktemp -d)
trap 'rm -rf "$spec_dir" "$query_probe"' EXIT
mkdir -p "$spec_dir"
cat >"$spec_dir/terminal.json" <<'JSON'
{
  "patterns": ["^(alacritty|kitty|foot|ghostty|wezterm)$"],
  "query": ""
}
JSON

filtered=$(OMARCHY_PKG_INSTALL_LIST_ONLY=1 OMARCHY_PKG_FILTER_DIR="$spec_dir" "$pkg_install" terminal)
filtered_count=$(printf '%s\n' "$filtered" | wc -l)
(( filtered_count > 0 )) || fail "a filter spec narrows the list to its matches"
(( filtered_count < full_count )) || fail "a filter spec actually filters the full list"
while IFS= read -r pkg; do
  grep -qx "$pkg" <<<"$full_list" || fail "filtered list invents unknown package $pkg"
done <<<"$filtered"
grep -qx alacritty <<<"$filtered" || fail "a pattern match survives the filter"
grep -qx linux <<<"$filtered" && fail "a package outside the patterns stays out"

# Pacman groups in the spec contribute their members to the candidate list;
# a spec whose sources match nothing falls back to the full list rather than
# a dead-end finder.
cat >"$spec_dir/grouped.json" <<'JSON'
{
  "groups": ["nonexistent-group-zzz"],
  "query": "zzz"
}
JSON

grouped=$(OMARCHY_PKG_INSTALL_LIST_ONLY=1 OMARCHY_PKG_FILTER_DIR="$spec_dir" "$pkg_install" grouped 2>/dev/null)
if [[ $grouped == "$full_list" ]]; then
  pass "a spec whose sources match nothing falls back to the full list"
else
  fail "a spec whose sources match nothing falls back to the full list"
fi

# Without a spec the finder falls back to the full list; the query is a
# finder concern, so the printed list stays complete.
unknown=$(OMARCHY_PKG_INSTALL_LIST_ONLY=1 OMARCHY_PKG_FILTER_DIR="$spec_dir" "$pkg_install" zzz-nosuch)
if [[ $unknown == "$full_list" ]]; then
  pass "an unknown category falls back to the full list"
else
  fail "an unknown category falls back to the full list"
fi

# A spec with only a "query" keeps the full list as its candidates.
cat >"$spec_dir/query-only.json" <<'JSON'
{
  "query": "wander",
  "patterns": []
}
JSON

query_only=$(OMARCHY_PKG_INSTALL_LIST_ONLY=1 OMARCHY_PKG_FILTER_DIR="$spec_dir" "$pkg_install" query-only)
if [[ $query_only == "$full_list" ]]; then
  pass "a query-only spec keeps every repository package as candidates"
else
  fail "a query-only spec keeps every repository package as candidates"
fi

# The spec's "query" pre-fills the finder, both on its own and on top of a
# pattern-filtered list. filter_list runs inside $(), so a query set there
# never reaches the finder; the fake fzf records the arguments it receives.
cat >"$query_probe/fzf" <<'STUB'
#!/bin/bash
printf '%s\n' "$@" >"${FAKE_FZF_ARGS:?}"
exit 1
STUB
chmod +x "$query_probe/fzf"

probe_query() {
  local category=$1
  FAKE_FZF_ARGS="$query_probe/args" PATH="$query_probe:$PATH" \
    OMARCHY_PKG_FILTER_DIR="$spec_dir" "$pkg_install" "$category" >/dev/null 2>&1
  sed -n '/^--query$/{n;p}' "$query_probe/args"
}

observed=$(probe_query query-only)
if [[ $observed == wander ]]; then
  pass "a query-only spec pre-fills the finder's query"
else
  fail "a query-only spec pre-fills the finder's query" "finder received query: ${observed:-none}"
fi

cat >"$spec_dir/patterned.json" <<'JSON'
{
  "query": "kitty",
  "patterns": ["^(kitty|alacritty)$"]
}
JSON

observed=$(probe_query patterned)
if [[ $observed == kitty ]]; then
  pass "a spec's query pre-fills the finder on top of its filtered list"
else
  fail "a spec's query pre-fills the finder on top of its filtered list" "finder received query: ${observed:-none}"
fi

# A package the spec maps to a dedicated installer routes through it instead
# of a bare pacman call — Steam's installer sets up the matching lib32 Vulkan
# drivers first, which pacman alone would resolve to the wrong provider —
# while unmapped packages in the same selection still go to pacman.
cat >"$spec_dir/gaming.json" <<'JSON'
{
  "patterns": ["^(steam|lutris)$"],
  "installers": {"steam": "omarchy-install-gaming-steam"}
}
JSON
cat >"$query_probe/fzf" <<'STUB'
#!/bin/bash
printf '%s\n' "$@" >"${FAKE_FZF_ARGS:?}"
printf '%s\n' "${FAKE_FZF_PICK:?}"
exit 0
STUB
printf '#!/bin/bash\n' >"$query_probe/omarchy-sudo-keepalive"
cat >"$query_probe/sudo" <<'STUB'
#!/bin/bash
printf '%s\n' "$@" >>"${FAKE_SUDO_LOG:?}"
exit 0
STUB
cat >"$query_probe/omarchy-install-gaming-steam" <<'STUB'
#!/bin/bash
: >"${FAKE_INSTALLER_LOG:?}"
STUB
chmod +x "$query_probe/fzf" "$query_probe/sudo" \
  "$query_probe/omarchy-sudo-keepalive" "$query_probe/omarchy-install-gaming-steam"

FAKE_FZF_PICK=$'steam\nlutris' FAKE_FZF_ARGS="$query_probe/args" FAKE_SUDO_LOG="$query_probe/sudo.log" \
  FAKE_INSTALLER_LOG="$query_probe/installer.log" OMARCHY_PKG_FILTER_DIR="$spec_dir" \
  PATH="$query_probe:$PATH" "$pkg_install" gaming >/dev/null 2>&1

if [[ -f $query_probe/installer.log ]]; then
  pass "a package with a dedicated installer routes through it"
else
  fail "a package with a dedicated installer routes through it" "the installer never ran"
fi
if grep -qx 'lutris' "$query_probe/sudo.log" 2>/dev/null && ! grep -q steam "$query_probe/sudo.log" 2>/dev/null; then
  pass "unmapped packages in the same selection still go to pacman"
else
  fail "unmapped packages in the same selection still go to pacman" "sudo saw: $(tr '\n' ' ' <"$query_probe/sudo.log" 2>/dev/null || echo nothing)"
fi

pass "omarchy-pkg-install category filters"
