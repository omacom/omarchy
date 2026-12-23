echo "Scope the dev-link sudoers drop-in to the linking user"

# omarchy-dev-link used to write /etc/sudoers.d/omarchy-dev-path as a plain
#   Defaults secure_path="<checkout>/bin:/usr/local/sbin:/usr/local/bin:/usr/bin"
# A plain Defaults applies to every sudoer on the machine, so a checkout one
# developer linked sat ahead of /usr/bin for root's own `sudo -i` and for any
# other admin account that never ran `omarchy dev link`. dev-link now writes
# Defaults:<user>; rewrite an existing global drop-in into the same shape.
#
# Only touch a file that is exactly what dev-link generated. An admin who wrote
# their own secure_path there keeps it, and is told instead.
sudoers_file="${OMARCHY_DEV_SUDOERS_FILE:-/etc/sudoers.d/omarchy-dev-path}"

# An account that may not run sudo at all cannot inspect this file, let alone
# rewrite it: /etc/sudoers.d is 0750 root:root, so even its existence is
# privileged. Failing would be permanent for that account, and omarchy-migrate
# stops the queue on a non-zero exit, so every later migration would be blocked
# too - on a machine that never used dev-link as much as on one that did. An
# account that can sudo fixes the file for the whole machine; this one has
# nothing to do. Only the "may not run sudo" refusal is read this way: a
# password prompt or an unreachable policy is a transient failure and still
# leaves the migration pending below.
if ! sudo_rights=$(LC_ALL=C sudo -n -l 2>&1) && [[ $sudo_rights == *"may not run sudo"* ]]; then
  echo "Skipped $sudoers_file: this account may not run sudo."
  echo "An account that can will scope the rule the next time it updates."
  exit 0
fi

# Inspect the drop-in in a single privileged call: it reports "absent", or
# "present" followed by the file body. Doing existence and read in one `sudo`
# is what makes a denied or unanswered sudo a single unambiguous failure. The
# earlier shape could not: `sudo test -f` is non-zero for both "absent" and
# "sudo refused", a `sudo test -d /` control cannot see a policy that denies
# only the first command, and `sudo cat` exits 1 for both an empty file and a
# denial. Here the call's own non-zero exit means sudo failed; a zero exit
# saying "absent" is a genuine no-op.
if ! inspect=$(sudo sh -c '
  if [ ! -f "$1" ]; then printf absent; exit 0; fi
  printf "present\n"
  cat "$1"
' sh "$sudoers_file"); then
  echo "Could not inspect $sudoers_file. Leaving this migration pending so it retries." >&2
  exit 1
fi

if [[ $inspect == absent ]]; then
  exit 0
fi

# Strip the "present" header; what remains is the file body (empty for an empty
# drop-in, since command substitution drops the trailing newline after it).
contents=${inspect#present}
contents=${contents#$'\n'}

# With the content in hand, "no lines matched" is unambiguous.
#
# A leading '#' does not mean a comment in sudoers: #include and #includedir are
# directives, and sudo 1.9.1 added the @include and @includedir spellings for
# exactly that confusion. Dropping them as comments would let a file that pulls
# in an administrator's other rules look like it held nothing but dev-link's
# line, and the rewrite below would discard the include with it.
active=$(printf '%s\n' "$contents" | awk '
  { trimmed = $0; sub(/^[[:space:]]+/, "", trimmed) }
  trimmed == "" { next }
  trimmed ~ /^[#@]include(dir)?([[:space:]]|$)/ { print; next }
  trimmed ~ /^#/ { next }
  { print }
') || true

# Exactly the line dev-link wrote: a single space after Defaults, and the
# system search path it appends. [[:space:]]+ would also claim a rule an
# administrator wrote by hand with a tab or extra spacing, which is not this
# migration's to rewrite. The value takes dev-link's own escaping - a backslash
# before a literal backslash or quote - so a path that needed escaping is
# matched here rather than falling through as "not ours".
generated='^Defaults secure_path="(([^"\\]|\\.)*)/bin:/usr/local/sbin:/usr/local/bin:/usr/bin"$'

active_count=$(printf '%s\n' "$active" | grep -c .) || true

if ! printf '%s\n' "$active" | grep -qE "$generated"; then
  # Already scoped, or something else entirely. Either way, not ours to rewrite.
  exit 0
fi

if (( active_count != 1 )); then
  # dev-link's line is in there, but it is not alone. Rewriting the file would
  # take the rest with it - an include directive pulling in other rules, or a
  # setting an administrator added beside it.
  echo "Left $sudoers_file alone: it holds more than the rule dev-link wrote."
  echo "Rewriting it would drop the other lines, which may include an include"
  echo "directive. Move them to a file of their own under /etc/sudoers.d, then"
  echo "re-run 'omarchy dev link' to scope what is left."
  exit 0
fi

if [[ ! $active =~ $generated ]]; then
  exit 0
fi

# Captured out of the sudoers string, so it still carries dev-link's escaping:
# a backslash before a literal backslash or quote. Undo it before the value is
# used as a filesystem path, or a checkout whose path contains either character
# is stat'd under a name that does not exist and left machine-wide.
checkout=$(printf '%s' "${BASH_REMATCH[1]}" | sed 's/\\\(.\)/\1/g')

# The rule belongs to whoever owns the checkout, not to whoever happens to be
# logged in running migrations — on a machine with two developers those are
# different people, and guessing wrong would hand the checkout to the wrong one.
# Stat it through sudo: a checkout under another user's 0700 home is exactly the
# case this migration exists for, and is the one the caller cannot read. One
# sudo call again, reporting "__missing__" for an absent path, so that a denied
# sudo fails the call and leaves the migration pending rather than reading as an
# empty owner that quietly retires it with the global rule still in place.
if ! owner=$(sudo sh -c '
  if [ -e "$1" ]; then stat -c %U "$1"; else printf __missing__; fi
' sh "$checkout"); then
  echo "Could not read the owner of $checkout. Leaving this migration pending so it retries." >&2
  exit 1
fi

if [[ -z $owner || $owner == UNKNOWN || $owner == __missing__ ]]; then
  echo "Left $sudoers_file alone: cannot tell which user $checkout belongs to."
  echo "Re-run 'omarchy dev link $checkout' as that user, or 'omarchy dev unlink'."
  exit 0
fi

if [[ $owner == root ]]; then
  # Nothing to scope to: pinning the rule to root would not describe who linked
  # it, and this migration cannot tell who did. The rule therefore stays as it
  # is - machine-wide - so say so rather than let a silent no-op read as
  # "nothing to worry about": the directory being root-owned does not make the
  # commands under it unwritable, and every sudoer still resolves through them.
  echo "Left $sudoers_file alone: $checkout is owned by root, so there is no"
  echo "linking account to scope the rule to. It stays machine-wide: every sudo"
  echo "user keeps resolving commands from $checkout/bin, which is worth"
  echo "checking if anything under it is group- or world-writable."
  echo "Run 'omarchy dev unlink' to drop the rule, or 'omarchy dev link"
  echo "$checkout' as the developer who uses the checkout to scope it to them."
  exit 0
fi

# sudoers wants a backslash escape for a user name outside its unquoted
# alphabet, and reads a leading '#' as a uid. Rather than reimplement that here,
# leave an exotic name to dev-link, which does escape it.
if [[ ! $owner =~ ^[A-Za-z0-9_.-]+$ ]]; then
  echo "Left $sudoers_file alone: '$owner' needs sudoers escaping this migration does not do."
  echo "Re-run 'omarchy dev link $checkout' as that user to rewrite it."
  exit 0
fi

staged=$(mktemp)
trap 'rm -f "$staged"' EXIT

# Back into a double-quoted sudoers string, which escapes a literal backslash
# or quote and nothing else - the same two the capture above undid, and what
# dev-link's own sudoers_quote writes. The path went through unescaped so it
# could be stat'd; it must not go back that way.
quoted=${checkout//\\/\\\\}
quoted=${quoted//\"/\\\"}

printf 'Defaults:%s secure_path="%s/bin:/usr/local/sbin:/usr/local/bin:/usr/bin"\n' \
  "$owner" "$quoted" >"$staged"

if ! visudo -cf "$staged" >/dev/null; then
  echo "Left $sudoers_file alone: a scoped rule for '$owner' does not parse."
  exit 0
fi

sudo install -Dm440 -o root -g root "$staged" "$sudoers_file"

echo "Scoped $sudoers_file to $owner."
echo "Other sudo users no longer resolve commands from $checkout/bin."

# The rule follows the checkout's owner, which is the only record of who linked
# it. On a machine with two developers that need not be whoever is running the
# update, and the other one has just lost the path without asking for it.
if [[ $owner != "$(id -un)" ]]; then
  echo "That is the owner of the checkout, not you. If you are the one who ran"
  echo "'omarchy dev link', re-run it to put the rule back on your account."
fi
