# Release Notes Summaries

Read this before drafting or changing a feature release's what's-new summary under `default/omarchy/whats-new/`. [`docs/whats-new.md`](../../docs/whats-new.md) describes the file format and who sees the tour when; this file is the procedure for drafting one from a release's tags.

The summary is the short tour of a feature release, one page per feature, that the update icon offers after an update and the release overlay keeps beside the full release notes. A feature release without one shows its full GitHub notes instead, so a summary is worth writing only when it says something the notes don't say at a glance: what to press, what moved, what to try. You draft it; a maintainer edits and approves it.

## Which release, and two trees

One file per feature release, `default/omarchy/whats-new/<major>.<minor>.jsonc`, serves all of its release candidates and patch releases. Most summaries are drafted while the release's candidates are being tested, and land on `quattro` before the last candidate is cut (`omarchy-release ship` tags that candidate's commit, so notes added later miss the release; testers review them by seeing the tour). A summary can also come later, for a release already out. It then ships with a later release, and since the update icon only offers the installed feature release's summary, one for an older release is read from the release overlay rather than offered.

Either way, keep two trees apart:

- **The release as it came out** is what the summary is about. Learn it from history, not from memory or from today's tree: the tags' release notes, and the code at the release's tag. This matters most for a late summary, when later releases may have moved what this one introduced.
- **The tree the file ships in** is where the tour is read. Keycaps invite pressing and Try buttons run commands, so every hotkey, action and guard you write must work there. Where something the release introduced has since moved, write where it is now; where it has since been removed, leave it out.

## Gather

- The release notes of every tag in the feature release so far, newest first: `gh api 'repos/omacom/omarchy/releases?per_page=100' --jq '.[] | select(.tag_name | startswith("v4.6.")) | "# \(.tag_name)\n\(.body)"'` (substitute the release).
- What the release changed in the places a tour draws on, against the previous feature release: `git diff v4.0.0 v4.5.0 -- default/hypr/bindings default/omarchy/omarchy-menu.jsonc` (substitute the tags; a release still in its candidates has only its newest candidate's) shows the hotkeys and menu entries it added, moved or removed. `git show <tag>:<path>` reads a file as it was at a tag, `git grep <pattern> <tag> --` searches one, and `git log --oneline <previous tag>..<tag>` lists the changes, each pointing to its pull request when a note is unclear. When the previous release laid those files out differently, so the diff is a rewrite, compare what each tag binds instead: `git show <tag>:<path>` on both sides. Tags without a GitHub release, such as betas, have no notes of their own; their changes are in the history.
- The release post, when there is one: the summary and the post should pick the same headline features.

## Choose

- Pick what someone who just updated can act on or would trip over: a new hotkey or app, a menu entry worth opening, a default that changed under them. Fixes, internals, performance and security work stay in the release notes.
- Aim for four to eight items. A summary that lists everything is the release notes again; for a release too big for that, the "act on or trip over" test decides, and the hand-off says what was cut.
- Put what moved under the user first, marked `"changed": true`: a rebound hotkey, a renamed menu entry, a removed default. Changed means changed against the previous feature release, the one the reader updated from.
- One feature per item: a page has one hotkey and one button. An item that groups several features (the control panels, a set of apps) leaves `keys` and `try` out and names each feature's hotkey in the body.
- Leave out what only some machines get unless a `when` guard can tell (see below).

## Write each item

Take every value from where the system defines it, in the tree the file ships in; never infer one from a feature's name.

- `title`: the feature in a few words, as the menu or manual names it.
- `body`: one or two sentences on what it does and how to reach it, in the manual's voice. No marketing, no "now", no exclamation marks. The tour shows it as plain text, so no Markdown or backticks. A hotkey or menu path in the body follows the same rules as `keys` and `try`.
- `keys`: the hotkey as `default/hypr/bindings/` defines it, written as pressed: the binding's keys in its order, each in title case and joined with ` + ` (`SUPER + SHIFT + CTRL + SPACE` is `Super + Shift + Ctrl + Space`). When a feature has more than one binding, use the one `manual/10-hotkeys.md` lists for it first. Leave `keys` out when there is none.
- `try`: a button only when one command opens the feature, run the way the user would open it. **A Try button only ever opens something, a menu, a panel or an app; it never changes the system.** Summoning a menu entry that is an action runs that action (see [`docs/menu.md`](../../docs/menu.md)), so for a feature that is itself an action (a reset, a toggle, an install), summon the submenu that holds it, or leave `try` out. The same goes for a binding whose command acts rather than opens, or may act as well as open: an agent launcher that installs a missing agent first gets its panel as the button, even though the hotkey and the button then differ. The feature's binding says how: `command_from` in `default/hypr/helpers.lua` turns every kind of binding (`menu`, `panel`, `launch`, `ipc`, `tui`, `webapp` and the rest) into the command it runs, and that command is the button's. For example, `{ menu = "x" }` becomes `omarchy-menu summon x` (a bare `omarchy-menu summon` for `root`), `{ panel = "id" }` becomes `omarchy-shell shell summon id`, and `{ launch = "cmd" }` becomes `uwsm-app -- cmd`. Use `summon` where the binding toggles, so the button never closes what it should open. A binding may name a menu by one of its `aliases`; write the entry's id, the key in `omarchy-menu.jsonc`. Without a binding, reuse the menu entry's `action`. Give it a short verb label (`Open Elsewhen`). `test/shell.d/update-whats-new-test.sh` fails when an `omarchy-` command in an action doesn't exist or `omarchy-menu summon` names an entry `omarchy-menu.jsonc` doesn't have. It checks nothing else: verify a panel id against the panel's `manifest.json`, a command's flags against the command, and every `keys` and `when` by hand.
- `when`: whatever decides whether the feature exists on a machine. Copy its menu entry's `when` guard, or the condition its binding is defined under. A binding's condition is Lua in `default/hypr/`: write the shell test for what it checks (a file, a command, a setting), and note in the hand-off anything the shell test can't see, such as a user override. Apps in the default package set need no guard (AGENTS.md), unless their binding has one of its own.
- `icon`: the Nerd Font glyph the feature already shows, usually its menu entry's, else its bar or panel icon. Copy the codepoint with a script (`chr(0xf0674)`) rather than retyping it; editing tools can drop multi-byte glyphs.
- `post`: the release post URL, once it is known; leave it out until then.

Start the file with a comment naming the release. Leave who sees the tour and when to `docs/whats-new.md`, so the file doesn't go stale when that changes.

## Check

1. Print it as the overlay reads it: `PATH=$PWD/bin:$PATH OMARCHY_PATH=$PWD bin/omarchy-update-whats-new-notes <major>.<minor> | jq`. Items whose guard fails on this machine are missing from the output, as they will be for users. Without the branch's `bin/` first on `PATH`, a guard calling a command this branch adds or changes fails too, and its item vanishes without an error.
2. Refresh the English catalog the translations are made from: `python3 scripts/i18n-sync.py extract-apply`. The `Sync translations` workflow fills the other languages after the change lands.
3. Run `bash test/shell.d/update-whats-new-test.sh` and `bash test/shell.d/i18n-test.sh`.
4. Open the tour in the branch's shell with `omarchy update whats new <major>.<minor>` and page through it, following [`visual-verification.md`](visual-verification.md): every title fits, every hotkey shows as keycaps, and every Try button opens what it says. The last page leads on to the release's full notes.

Then hand the draft to a maintainer with a list of what you left out and why, and of anything the release introduced that has since moved, so they can put back what they disagree with.
