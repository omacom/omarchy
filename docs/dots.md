# Dots

Dots saves the history of the user's key configs and, optionally, shares them between machines through a private Git repository. It implements [`plans/dots.md`](../plans/dots.md) on top of mise's [dotfile history](https://mise.jdx.dev/dotfiles.html#tracking-files-in-place), which Omarchy already ships.

## Pieces

- `default/mise/dots.toml` is the audited list of tracked files, as mise `[dotfiles]` track entries. Nothing outside it is saved. `~/.config/hypr/monitors.lua` uses `track-local`: its contents and enrollment metadata stay in that machine's local history, and sync never applies or publishes it. The file also declares mise's `history-watch` service, under mise's documented name `mise-history`, and sets `history.sync = "manual"`.
- `omarchy dots enable` links that file to `~/.config/mise/conf.d/omarchy-dots.toml`, so package updates change the list for everyone. A user turns one entry off in `~/.config/mise/config.toml` with `enabled = false`. `omarchy-dots-enabled` tests the link, and a file of the user's own at that path is neither the link nor ever replaced or removed.
- `omarchy-dots-capture <label> -- <command>` runs a command between two labeled snapshots (`mise dot capture`). It wraps `omarchy-migrate` (label `omarchy update`, only when migrations are pending), `omarchy-refresh-config` (only for a valid path that dots saves, so refreshing tmux records nothing), `omarchy-refresh-dock`, the batch `omarchy-refresh-*` commands that reset tracked files, and `omarchy-reinstall-configs` (after it has refused root, which must never write into the user's history). The command runs exactly once: `OMARCHY_DOTS_CAPTURED` marks the nested commands of a batch, and when mise cannot start the command, the wrapper runs it directly.
- Install runs `install/user/dots.sh` after mise is set up, which saves the first snapshot in the chroot; first run starts the watcher once the user manager is up. A migration turns dots on for existing installs.
- `omarchy-dots-watcher` starts the watcher. mise can only apply every service a config declares (`mise bootstrap services apply` takes no name), so it applies only when `mise bootstrap services status --json` shows no other service that would change, and otherwise prints the command for the user to run. It never fails, so first run and `omarchy dots enable` go on without the watcher.
- `omarchy dots diff` shows the newest operation with `mise dot history diff --operation`, or says that none has run yet. For `monitors.lua` it finds the newest local-only version saved under the operation's label, after the operation began. Where mise recorded that version as an operation, it shows `mise dot --local history diff <version> --operation`; where local-only history holds no operations, it compares that version with the labeled one before it.

## Files kept on one machine

`monitors.lua` is the only file the list keeps per machine. A user keeps another one per machine by declaring it `track-local` in `~/.config/mise/config.toml`, which wins over the list for that file:

```toml
[dotfiles]
"~/.config/hypr/input.lua" = { mode = "track-local" }
```

From then on that machine saves the file in its local-only history, `omarchy dots push` publishes no further version of it, and `omarchy dots pull` leaves it alone. The setting is per machine: another machine without the line keeps sharing its copy. Versions pushed before the line was added stay in the repository's history.

## Standing down

`omarchy dots enable --auto` (install, first run, the migration) leaves dots off, and says why, when:

- the user ran `omarchy dots disable` (`~/.local/state/omarchy/dots-disabled`)
- `~/.git`, chezmoi, or yadm is present, or a tracked file, a directory above it, or anything inside a tracked directory is a symlink, as Stow makes
- mise already tracks dotfiles or has an origin from before dots were first on (`~/.local/state/omarchy/dots-enabled-before` is absent), since linking the list would add Omarchy's files to that history and its origin
- `~/.config/mise/conf.d/omarchy-dots.toml` exists and is not Omarchy's link
- mise is not installed
- mise cannot save the first snapshot (`history.enabled = false`, a config that does not parse); a link made for it is removed again
- mise lacks local-only tracking, `bootstrap --adopt --take-remote-all`, or the check that makes `mise dot sync` refuse versions that look like secrets (mise 2026.10.5). This one exits 75. The migration passes that on to `omarchy-migrate`, which reads it as "still pending", only when a package owns the mise on `PATH`, since only then does an update bring a newer one; otherwise it completes with dots off. The checks match flag names in mise's help, which stay whole when a narrow terminal wraps it.

`omarchy dots enable` reports the same reasons, and `--force` overrides the dotfile-manager and existing-mise checks. Configs stay as they are, and `.bak` files from `omarchy refresh` keep working either way.

`omarchy dots disable` removes the link. The list is what sets `history.sync = "manual"`, so with a repository connected it first writes that setting to the user's own mise config; otherwise mise would return to syncing automatically. It stops the watcher with `systemctl --user stop` before `mise bootstrap services remove`, so the unit stops inside the two seconds Omarchy allows and is not left failed.

## Sync

`omarchy dots push` connects a private repository the first time (creating one with `gh` when signed in, and checking that an existing one is private), then saves and runs `mise dot sync`, which refuses to publish a saved version with a line that looks like a secret (a token, a private key, or a `*_KEY=`/`*_TOKEN=` assignment) and names the file and line. Omarchy never passes `--allow-plaintext-history`. When it creates the repository with `gh`, it runs `gh auth setup-git`, which makes `gh` the global git credential helper for github.com; the push says so. Cancelling the repository question stops the push before anything is created or configured. `omarchy dots pull` needs dots on, fetches, shows the incoming changes with `mise dot pull --dry-run`, and applies them once confirmed. When files changed on both sides, it shows both versions with `mise dot conflicts` and asks whether to use the repository's version of every file, keep this machine's version of every file, or choose for each file; the choice becomes `--take-remote-all` with a `--keep-local` for each kept file. Taking the repository's version saves this machine's first, and a kept version is published by the next push.

On a machine that is not connected, `omarchy dots pull <url>` runs `mise bootstrap --adopt <url> --replace-history --take-remote-all --only dotfiles`. Every install has local history from its first snapshot, which is unrelated to the repository's, so the machine's history is replaced by the shared one; files that differ take the repository's version after this machine's version is saved on top of the adopted history. Before that, it previews the adoption with `--dry-run` and without `--take-remote-all`, which lists each file that differs as an unresolved conflict, and asks the same question for those files. Dots turn on only after the user confirms, so declining leaves the machine as it was, and the adoption then runs with `--yes` since the question has been asked. `mise bootstrap --adopt` has no `--keep-local`, so a file kept on this machine is rolled back after the adoption with `mise dot rollback`, which returns it to the version saved just before. The preview is mise's table, whose columns are two or more spaces apart; the script splits on that, so a path with single spaces stays whole. Cancelling or declining a push or pull exits 130, which closes the menu's terminal without a failure screen.

Unlike the plan's squash-published `sync` branch, mise publishes the saved history itself, so earlier versions of tracked files reach the repository too. The tracked list is the boundary, and mise skips credential-named files. The repository must be private.
