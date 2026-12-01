# Release Notes Summaries

Read this before drafting or changing a feature release's what's-new summary under `default/omarchy/whats-new/`. [`docs/whats-new.md`](../../docs/whats-new.md) describes the file format, who sees the tour and when; this file is the procedure for drafting one from a release tag.

The summary is the short tour the update icon offers after an update, one page per feature. A feature release without one still shows its full GitHub release notes, so a summary is worth writing only when it says something the notes don't say at a glance: what to press, what moved, what to try. You draft it; a maintainer edits and approves it, and release candidate testers review it by seeing it.

## When

Draft it once the first release candidate is tagged, alongside the release post, and land it on `quattro` before the last candidate is cut: `omarchy-release ship` tags that candidate's commit, so notes added later miss the release. One file per feature release, `default/omarchy/whats-new/<major>.<minor>.jsonc`, serves all of its candidates and patch releases.

## Gather

Work from what was released, never from memory:

- The release notes of every tag in the feature release so far, newest first: `gh api 'repos/omacom/omarchy/releases?per_page=100' --jq '.[] | select(.tag_name | startswith("v4.6.")) | "# \(.tag_name)\n\(.body)"'` (substitute the release).
- The changes behind them, when a note is unclear: `git log --oneline <previous feature tag>..<newest tag>`, and the pull request a line links to.
- The release post draft, when there is one: the summary and the post should pick the same headline features.

## Choose

- Pick what someone who just updated can act on or would trip over: a new hotkey or app, a menu entry worth opening, a default that changed under them. Fixes, internals, performance and security work stay in the release notes.
- Aim for four to eight items. A summary that lists everything is the release notes again.
- Put what moved under the user first, marked `"changed": true`: a rebound hotkey, a renamed menu entry, a removed default.
- Leave out what only some machines get unless a `when` guard can tell (see below).

## Write each item

- `title`: the feature in a few words, as the menu or manual names it.
- `body`: one or two sentences on what it does and how to reach it, in the manual's voice. No marketing, no "now", no exclamation marks.
- `keys`: the hotkey exactly as defined. Look it up in `default/hypr/bindings/` (or `manual/10-hotkeys.md`) and write it as pressed, keys joined with ` + ` (`Super + Ctrl + Alt + E`). Never infer a binding from the feature's name; leave `keys` out if none exists.
- `icon`: the Nerd Font glyph the feature already uses, usually its entry in `default/omarchy/omarchy-menu.jsonc`. Copy the codepoint with a script (`chr(0xf0674)`) rather than retyping it; editing tools can drop multi-byte glyphs.
- `try`: a button only when one command opens the feature. Reuse the menu entry's `action` so the two stay in step, and give it a short verb label (`Open Elsewhen`). `test/shell.d/update-whats-new-test.sh` fails when an `omarchy-` command in an action doesn't exist.
- `when`: copy the menu entry's `when` guard when the feature depends on hardware or an installed app, so machines without it skip the page.
- `post`: the release post URL, once it is known.

## Check

1. Print it as the overlay reads it: `OMARCHY_PATH=$PWD bin/omarchy-update-whats-new-notes <major>.<minor> | jq`. Items whose guard fails on this machine are missing from the output, as they will be for users.
2. Refresh the English catalog the translations are made from: `python3 scripts/i18n-sync.py extract-apply`. The `Sync translations` workflow fills the other languages after the change lands.
3. Run `bash test/shell.d/update-whats-new-test.sh` and `bash test/shell.d/i18n-test.sh`.
4. Open the tour in the branch's shell with `omarchy update whats new <major>.<minor>` and page through it, following [`visual-verification.md`](visual-verification.md): every title fits, every hotkey shows as keycaps, and every Try button opens what it says. The last page leads on to the release's full notes.

Then hand the draft to a maintainer with a list of what you left out and why, so they can put back what they disagree with.
