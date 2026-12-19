#!/bin/bash

# Prints what omarchy update would install, one package per line:
# source<TAB>package<TAB>old version<TAB>new version<TAB>desktop id. The desktop
# id lets the update window show the app's real icon; packages without one are
# system components.

here=$(dirname "$(realpath "$0")")
pending=$(mktemp)
trap 'rm -f "$pending"' EXIT

repo=$(timeout 60 checkupdates --nocolor 2>/dev/null)
status=$?
# checkupdates exits 2 when nothing is pending; anything else but 0 means it
# could not tell, which the window must not pass off as up to date.
(( status == 0 || status == 2 )) || echo "unknown"
awk 'NF >= 4 { print "repo\t" $1 "\t" $2 "\t" $4 }' <<<"$repo" >>"$pending"
# The update's AUR step runs only when omarchy-update-aur-pkgs --pending names
# a package, and upgrades the locally built ones, so the preview keeps to those
# names. With them installed, an AUR the machine cannot reach, or a query that
# runs out of time, is no answer either. yay exits 1 for nothing pending and
# for a failure alike, so only the timeout counts as one. The query honors
# --ignore as the upgrade does.
# ponytail: foreign dependencies the step also upgrades are not previewed; they
# are once --pending names them.
if eligible=$(omarchy-update-aur-pkgs --pending 2>/dev/null); then
  if omarchy-pkg-aur-accessible; then
    timeout 60 yay -Qua --ignore gcc14,gcc14-libs 2>/dev/null | awk -v names="$eligible" 'BEGIN { split(names, a, "\n"); for (i in a) ok[a[i]] = 1 } NF >= 4 && $3 == "->" && ($1 in ok) { print "aur\t" $1 "\t" $2 "\t" $4 }' >>"$pending"
    (( PIPESTATUS[0] != 124 )) || echo "unknown"
  else
    echo "unknown"
  fi
fi

# A development checkout behind its upstream is an update too: the bar's icon
# counts it, as omarchy-update-available does, so the preview lists it, with
# the commit the update would move it to. An upstream it cannot reach is no
# answer, as with the packages.
if [[ $OMARCHY_PATH != "/usr/share/omarchy" ]]; then
  upstream=$(git -C "$OMARCHY_PATH" rev-parse --abbrev-ref --symbolic-full-name '@{upstream}' 2>/dev/null || true)
  if [[ -n $upstream ]]; then
    GIT_TERMINAL_PROMPT=0 timeout 10 git -C "$OMARCHY_PATH" fetch --quiet 2>/dev/null || echo "unknown"
    if (( $(git -C "$OMARCHY_PATH" rev-list --count "HEAD..$upstream" 2>/dev/null || echo 0) > 0 )); then
      printf 'checkout\tomarchy-dev-checkout\t%s\t%s\n' "$(git -C "$OMARCHY_PATH" rev-parse --short=7 HEAD)" "$(git -C "$OMARCHY_PATH" rev-parse --short=7 "$upstream")" >>"$pending"
    fi
  fi
fi

# A plugin added from git whose upstream moved on is an update too, the one
# `omarchy plugin update` makes, so the window can offer it with the rest. Only
# a plugin behind its upstream is listed: one that diverged cannot be
# fast-forwarded, so there is nothing to offer.
# ponytail: one fetch at a time; parallel if many plugins slow the check down.
for dir in "$HOME"/.config/omarchy/plugins/*/; do
  [[ -d $dir/.git ]] || continue
  GIT_TERMINAL_PROMPT=0 GIT_SSH_COMMAND="${GIT_SSH_COMMAND:-ssh -oBatchMode=yes}" timeout 15 git -C "$dir" fetch --quiet origin HEAD 2>/dev/null || continue
  head=$(git -C "$dir" rev-parse HEAD)
  new=$(git -C "$dir" rev-parse FETCH_HEAD)
  if [[ $head != $new ]] && git -C "$dir" merge-base --is-ancestor HEAD FETCH_HEAD; then
    printf 'plugin\t%s\t%s\t%s\n' "$(basename "$dir")" "${head:0:7}" "${new:0:7}" >>"$pending"
  fi
done

declare -A desktop
while IFS=$'\t' read -r pkg id; do
  desktop[$pkg]=$id
done < <(awk -F'\t' '$1 != "plugin" { print $2 }' "$pending" | xargs -r "$here/launchers.sh")

while IFS=$'\t' read -r source pkg old new; do
  printf '%s\t%s\t%s\t%s\t%s\n' "$source" "$pkg" "$old" "$new" "${desktop[$pkg]:-}"
done <"$pending"
