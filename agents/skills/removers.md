# Removers

Read this before adding or changing an `omarchy-remove-*` command in `bin/`.

A remover is one click away in the menu and runs without a confirmation, so a misclick must never cost the user something they cannot get back. A package returns with one install. What the user made in the app does not, and the default snapshots cover `/` but not `/home`.

## Sort what the app leaves behind

- **Replaceable: delete without asking.** The package, caches, update downloads, runtimes and AppImages the app fetched for itself, launchers and icons Omarchy created, services. A reinstall or a first launch brings all of it back.
- **The user's: keep unless they say otherwise.** Chats, sessions, sign-ins, settings, saves, worlds, Wine prefixes, game libraries, anything the user typed, made or configured. An Electron app's `~/.config/<App>` is this kind even though it is named "config": it holds the app's whole state.
- **Someone else's: never touch.** State belonging to a CLI or sibling product that ships separately and outlives this app (`~/.claude` next to `~/.config/Claude`). Say which paths are left and why in a comment beside the `rm`.

When unsure which kind a path is, treat it as the user's.

## Hand the user's paths to `omarchy-remove-data-ask`

```bash
rm -rf "$HOME/.cache/Example"
omarchy-remove-data-ask "Example" "$HOME/.config/Example" "$HOME/.example"
```

It skips paths that do not exist, shows the total size, asks with the answer defaulted to no, deletes only on a yes, and prints whether the data was kept or deleted. Without a terminal it keeps everything and asks nothing, so a scripted removal never destroys data. It always exits 0 once the question is settled, so it is safe under `set -e`.

Do not write `rm -rf` on a user's data path in a remover, and do not write a new `gum confirm` for this; the helper is the one place that behaviour lives. Stop the running app first (`pkill`, a service stop) when it rewrites its directory while it runs.

A remover needs its own prompt only when the answer changes more than a deletion, as in `omarchy-remove-ai-hermes`, which has to stop the processes holding the data first. Deleting user data unasked is right only when the copy is provably a cache of something kept elsewhere, as in `omarchy-remove-service-1password`, where the vaults live in the account; say so beside the `rm`.

## Tell the truth in the summary and the manual

The `# omarchy:summary=` line says what goes and what is asked about ("Remove X and its caches, asking before deleting its settings and data"). If the manual describes removing the app, it says the same.

## Tests

`test/shell.d/remove-ai-test.sh` covers the helper: kept without a terminal, kept on a no, deleted on a yes, the default-no flag. A new remover does not repeat those. Add a case there only for logic of its own, such as a sibling product's directory that must survive.
