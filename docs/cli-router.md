# The Omarchy CLI router

`bin/omarchy` maps spaced commands onto the flat `bin/omarchy-*` namespace:
`omarchy theme set foo` becomes `exec bin/omarchy-theme-set foo`. There is no
registry to maintain — every executable `bin/omarchy-*` file is a command
(except compiled Go cores named `omarchy-*-core`, which are invoked by thin
`bin/` wrappers and excluded from routing), and its filename is its default
route. Metadata comments in the file header refine how it presents and routes;
the keys are documented in
[`agents/skills/command-metadata.md`](../agents/skills/command-metadata.md).
This document covers what that guide does not: how resolution and dispatch
actually work.

When `bin/omarchy` runs outside `/usr/bin` (for example, in a dev-linked checkout), it also searches `OMARCHY_SYSTEM_BIN_DIR` (defaulting to `/usr/bin`, or empty to disable the fallback) for separately packaged `omarchy-*` binaries. `OMARCHY_BIN_DIR` always wins on duplicate filenames. The fallback skips executables linked from the installed Omarchy runtime at `/usr/share/omarchy/bin`, so removed commands stay removed and aliases for renamed commands reach the checkout.

## How a binary becomes routes

The stem after `omarchy-` splits at the first hyphen: `omarchy-theme-set` gets
group `theme` and name `set`, with remaining hyphens becoming spaces
(`omarchy-hw-asus-rog` → group `hw`, name `asus rog`). A single-segment stem
(`omarchy-update`) is the root command of its own group, with an empty name.

Every command registers two routes: the canonical route `omarchy <group>
<name>` after metadata overrides, and the filename route with *all* hyphens
turned to spaces. When metadata moves nothing, they are the same route. When it
does, both keep working — `# omarchy:name=gaming xbox-cloud` on
`omarchy-install-gaming-xbox-cloud` keeps the hyphen inside the name, so
`omarchy install gaming xbox-cloud` is canonical while the filename route
`omarchy install gaming xbox cloud` still resolves. An explicitly *empty* `#
omarchy:name=` makes a command the root of its group: `omarchy-menu-share` sets
`group=share` and an empty name, so its canonical route is `omarchy share`
while `omarchy menu share` remains as the filename route. Alias routes register
the same way but are flagged, so listings show them as aliases rather than
commands.

Two routes claiming different binaries is a collision: the first registration
wins, dispatch is unaffected, and the conflict is recorded for `omarchy
commands --check` to report. Hidden commands (`# omarchy:hidden=true`) still
register and dispatch normally — hiding only removes them from listings, which
is how install-time plumbing like `omarchy apply hardware` stays callable
without being browsable.

Metadata is read from the comment header only: the first 80 lines, stopping at
the first non-comment line, so metadata-shaped comments after code never take
effect. Malformed `omarchy:` lines and unknown keys are ignored rather than
fatal — a typo degrades a command to its filename route instead of breaking the
router. The first plain comment line doubles as a fallback summary, and a
command with no comments at all still gets a generated one, though `--check`
demands the explicit form (below).

## Dispatch

Resolution is longest-prefix: the router tries the full argument list as a
route, then drops trailing words until something matches. Whatever it drops is
passed to the binary as arguments. This runs in two passes.

The fast path joins argument prefixes with hyphens and checks for an executable file: `omarchy theme set foo` probes `omarchy-theme-set-foo`, then `omarchy-theme-set`, which exists. Filename resolution reads no metadata headers. Before executing the resolved command, dispatch reads that command's header to check required arguments and detect mistyped subcommands under group parents. Normal dispatch avoids parsing the headers of several hundred binaries, which adds measurable latency (`omarchy dev benchmark cli` tracks it); filename probes use a few stat calls.

When no filename matches — metadata-moved routes like `omarchy share`, and aliases like `omarchy screenshot` — the router first loads only the commands that could own a route under the first word: those whose filename starts with it, and those whose header names it as their group or in an alias. If that resolves a route that runs its command, it dispatches from there, about as fast as a filename route. Help output, a route that needs arguments it wasn't given, and anything still unresolved fall back to loading all metadata and resolving against the full route table, with the same longest-prefix rule, since help lists related commands from the whole table.

Both paths intercept `--help`/`-h` *anywhere* in the leftover arguments, not
just the first one. Resolution can succeed with unresolved words still ahead of
the flag — `omarchy update aur --help` resolves `update` with leftovers `aur
--help` — and checking only the first leftover once let that invocation start a
real update. A `--` ends the scan: everything after it belongs to the command,
so `omarchy foo run -- --help` forwards the flag. `--json` alongside `--help`
switches the help output to the command's JSON record; `--json` alone is just
an argument for the command.

The router checks the command's `args` metadata on a bare invocation. A top-level `|` separates alternatives. Pipes inside brackets, parentheses or angle brackets stay within their alternative. The router runs the command if any alternative is empty after removing bracketed optional groups and their repetition markers (`[...]...`). Otherwise it prints help. For example, `omarchy theme set` prints usage because it requires a theme name, while `omarchy boot switch` runs because its first alternative contains only optional flags. A bare group name with child commands shows the group help.

A group parent whose `args` metadata lists only flag tokens, or nothing, refuses a leftover bare word as a mistyped subcommand and exits 127, so `omarchy update firmwre` reports an unknown command instead of starting an update; a flag with a separate value placeholder such as `[--agent <id>]` counts as an operand and turns the check off, and a `--` before the first bare word passes the words after it through to the command.

When a direct match takes only flags and the first leftover word names a family of commands, the router shows that family's visible commands. For example, `omarchy agent account bogusverb` reports the unknown command and lists account commands on stderr with exit 127. A bare family or a help flag before `--` shows the listing on stdout, even with extra words. With `--help --json` the parent command's JSON record still wins. This family check recognizes flags with separate values such as `[--agent <id>]`.

Dispatch is `exec`: the router process is replaced, the binary sees only the leftover arguments, and the exit code is the binary's own. The router itself exits 127 for unknown routes or missing binaries, and 1 for a bare command missing its required arguments, after showing its help. A bare group showing its help, and an explicit `--help`, exit 0.

When nothing resolves, the router tries a prefix listing — `omarchy hw asus`
prints every command whose usage starts with that prefix — and otherwise
errors with a "did you mean" suggestion (a known route extending the first
word) and a pointer to `omarchy commands --all`.

## Groups and the top-level listing

Group help is synthesized from metadata, not written anywhere. A command
belongs to a group when either its metadata group or its filename group
matches, listed under the route that fits the group being viewed: `omarchy
menu --help` shows `omarchy-menu-share` as `omarchy menu share`, while its
canonical `omarchy share` stands alone. On the fast path, group help loads
only that group's filename-prefixed binaries rather than everything.

The top-level `omarchy` listing is driven entirely by the hand-curated
`GROUP_DESCRIPTIONS` table in `bin/omarchy`, which also titles each group's
help. An entry there advertises the group even when every command in it is
hidden — which is exactly why `apply` and `provision` have none: they route,
but a listing entry would put install-time plumbing back in front of users
(see the Command Naming section of `AGENTS.md`). Adding a browsable command
group means adding its `GROUP_DESCRIPTIONS` entry; adding hidden plumbing
means deliberately not doing so.

## Introspection

`omarchy commands` prints every non-hidden command with its summary, plus an
alias table. `--all` includes hidden commands, `--markdown` emits a table, and
`--json` emits full records: route, binary, group, name, summary, flags, args,
examples, aliases, `filename_route`, and `routes` (the union of everything
that resolves to the binary). Per-command JSON comes from `omarchy <route>
--help --json`.

`omarchy commands --check` is the metadata lint, run by `test/cli`. It stays scoped to `OMARCHY_BIN_DIR` rather than the fallback system directory, so compiled binaries packaged into `/usr/bin` do not fail checkout checks and conflicts against packaged-only binaries are outside its scope. It fails on:

- route collisions between binaries
- a missing explicit `# omarchy:summary=` — a plain-comment fallback renders
  in help but does not satisfy the check
- invalid boolean metadata: `hidden` and `requires-sudo` must be `true` or
  omitted, never `false`
- a registered command whose binary is missing or not executable

When debugging a routing surprise, `omarchy <route> --help` shows the resolved
binary and, when it differs, the filename route; `omarchy commands --all
--json` shows every route the router knows.
