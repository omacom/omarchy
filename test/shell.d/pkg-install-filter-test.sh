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
fake_bin=$(mktemp -d)
fake_args_file=$(mktemp)
trap 'rm -rf "$spec_dir" "$fake_bin" "$fake_args_file"' EXIT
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

# A spec's "query" pre-fills the finder, including on top of a filtered
# list: the finder records the query a fake fzf receives, then selects
# nothing so no install runs.
cat >"$fake_bin/fzf" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >"$FAKE_FZF_ARGS_FILE"
EOF
chmod +x "$fake_bin/fzf"
cat >"$spec_dir/terminal.json" <<'JSON'
{
  "patterns": ["^(alacritty|kitty|foot|ghostty|wezterm)$"],
  "query": "wez"
}
JSON
OMARCHY_PKG_FILTER_DIR="$spec_dir" FAKE_FZF_ARGS_FILE="$fake_args_file" PATH="$fake_bin:$PATH" \
  "$pkg_install" terminal >/dev/null
if grep -q -- '--query wez' "$fake_args_file"; then
  pass "a spec's query pre-fills the finder on top of its filtered list"
else
  fail "a spec's query pre-fills the finder on top of its filtered list" \
    "fzf received: $(cat "$fake_args_file")"
fi

pass "omarchy-pkg-install category filters"
