# Dots

Dots saves the history of the user's key configs and, optionally, shares them between machines through a private Git repository. It implements [`plans/dots.md`](../plans/dots.md) on top of mise's [dotfile history](https://mise.jdx.dev/dotfiles.html#tracking-files-in-place), which Omarchy already ships.

## Pieces

- `default/mise/dots.toml` is the audited list of tracked files, as mise `[dotfiles]` track entries. Nothing outside it is saved. `~/.config/hypr/monitors.lua` uses `track-local`: its contents and enrollment metadata stay in that machine's local history, and sync never applies or publishes it. The file also declares mise's `history-watch` service, under mise's documented name `mise-history`, and sets `history.sync = "manual"`.
- `omarchy dots enable` links that file to `~/.config/mise/conf.d/omarchy-dots.toml`, so package updates change the list for everyone. A user turns one entry off in `~/.config/mise/config.toml` with `enabled = false`. `omarchy-dots-enabled` tests the link, and a file of the user's own at that path is neither the link nor ever replaced or removed.
- `omarchy-dots-capture <label> -- <command>` runs a command between two labeled snapshots (`mise dot capture`). It wraps `omarchy-migrate` (label `omarchy update`, only when migrations are pending), `omarchy-refresh-config` (only for a valid path that dots saves, deleted or not, so refreshing tmux records nothing), `omarchy-refresh-dock`, the batch `omarchy-refresh-*` commands that reset tracked files, and `omarchy-reinstall-configs` (after it has refused root, which must never write into the user's history). The command runs exactly once: `OMARCHY_DOTS_CAPTURED` marks the nested commands of a batch, and when mise cannot start the command, the wrapper runs it directly. Every dots command, and `omarchy-refresh-config`'s tracked-file check, calls `mise --cd "$HOME"`, so an untrusted `mise.toml` in the caller's directory does not stop them. Capture then cds back to that directory before the wrapped command runs, and `log` and `restore` resolve a relative path against it.
- Install runs `install/user/dots.sh` after mise is set up, which saves the first snapshot in the chroot; first run starts the watcher once the user manager is up. A migration turns dots on for existing installs.
- `omarchy-dots-watcher` starts the watcher with `mise bootstrap services apply mise-history`, which leaves every other service the user's mise configuration declares as it is. It never fails, so first run and `omarchy dots enable` go on without the watcher. The watcher runs with the session's environment, so when only a shell's startup file moves mise's config or state directory (`MISE_CONFIG_DIR`, `MISE_STATE_DIR`), it is not started, and the command says to set them in `~/.config/environment.d/` instead.
- `omarchy dots diff` shows the newest operation with `mise dot history diff --operation`, or says that none has run yet. A reset is also an operation in the local-only history that holds `monitors.lua`, under the same label. When the newest one there was saved after the shared operation began, it shows `mise dot --local history diff <version> --operation` under "Kept on this machine only:".

## Files kept on one machine

`monitors.lua` is the only file the list keeps per machine. A user keeps another one per machine by declaring it `track-local` in `~/.config/mise/config.toml`, which wins over the list for that file:

```toml
[dotfiles]
"~/.config/hypr/input.lua" = { mode = "track-local" }
```

From then on that machine saves the file in its local-only history, `omarchy dots push` publishes no further version of it, and `omarchy dots pull` leaves it alone. The setting is per machine: another machine without the line keeps sharing its copy. Versions pushed before the line was added stay in the repository's history.

## Hardware fixes in shared files

`install/user/hardware/fix-nouveau-cursor.sh` appends a software cursor to `~/.config/hypr/looknfeel.lua`, which dots shares. When `omarchy dots pull` replaces a version that had the setting with one that lacks it, it runs the script again, so a version from another machine does not leave this one without a pointer. A file the pull left alone is not touched. A setup script that writes to a tracked file for one machine's hardware has to run there too.

## Standing down

`omarchy dots enable --auto` (install, first run, the migration) leaves dots off, and says why, when:

- the user ran `omarchy dots disable` (`~/.local/state/omarchy/dots-disabled`)
- `~/.git`, chezmoi, or yadm is present, or a tracked file, a directory above it, or anything inside a tracked directory is a symlink, as Stow makes
- mise already tracks dotfiles or has an origin from before dots were first on (`~/.local/state/omarchy/dots-enabled-before` is absent), since linking the list would add Omarchy's files to that history and its origin
- `~/.config/mise/conf.d/omarchy-dots.toml` exists and is not Omarchy's link
- mise is not installed
- mise cannot save the first snapshot (`history.enabled = false`, a config that does not parse, a full disk); a link made for it is removed again
- mise is older than 2026.12.10: it lacks `mise bootstrap services apply <name>`, `bootstrap --adopt --keep-local`, or the check that makes `mise dot sync` refuse versions that look like secrets. This one exits 75 when a package owns the mise on `PATH` and a configured repository carries that package, since only then does an update bring a newer one; `omarchy-migrate` reads that as "still pending". Otherwise it exits 0 like the others, so the migration completes with dots off instead of holding back every later one. The checks match single words in mise's help (`[NAME]`, `--keep-local`, `--allow-plaintext-history`) with `NO_COLOR=1`, which stay whole when a narrow terminal wraps it and when `CLICOLOR_FORCE` would otherwise color `[NAME]`.

`omarchy dots enable` reports the same reasons, and `--force` overrides the dotfile-manager and existing-mise checks. Configs stay as they are, and `.bak` files from `omarchy refresh` keep working either way.

`omarchy dots disable` removes the link and then the watcher, with `mise bootstrap services remove mise-history`. The list is what sets `history.sync = "manual"` for a repository this machine adopted or connected by hand, so with a repository connected it links `default/mise/dots-off.toml`, which sets only that, in place of the list; otherwise mise would return to syncing automatically. The user's own `~/.config/mise/config.toml` is never written. If `mise dot status` fails, disable leaves dots on and exits, so sharing is not flipped back to automatic.

## Sync

`omarchy dots push` connects a private repository the first time (creating one with `gh` when signed in, and checking that an existing one is private), then saves and runs `mise dot sync`, which refuses to publish a saved version with a line that looks like a secret (a token, a private key, or a `*_KEY=`/`*_TOKEN=` assignment) and names the file and line. Omarchy never passes `--allow-plaintext-history`. When it creates the repository with `gh`, it runs `gh auth setup-git`, which makes `gh` the global git credential helper for github.com; the push says so. Cancelling the repository question stops the push before anything is created or configured. `omarchy dots pull` needs dots on, fetches, shows the incoming changes with `mise dot pull --dry-run`, and applies them once confirmed. When files changed on both sides, it shows both versions with `mise dot conflicts` and asks whether to use the repository's version of every file, keep this machine's version of every file, or choose for each file; the choice becomes `--take-remote-all` with a `--keep-local` for each kept file. Taking the repository's version saves this machine's first, and a kept version is published by the next push.

On a machine that is not connected, `omarchy dots pull <url>` runs `mise bootstrap --adopt <url> --replace-history --take-remote-all --only dotfiles`, with a `--keep-local` for each file the user keeps. Every install has local history from its first snapshot, which is unrelated to the repository's, so the machine's history is replaced by the shared one; files that differ take the repository's version after this machine's version is saved, and a kept file is saved on top of the adopted history without being written. Before that, it previews the adoption with `--dry-run --json` and without `--take-remote-all`: the plan holds each file that differs for a conflict, and the script asks the same question for those files. It lists the plan's other paths too, except the ones mise skips. Dots turn on only after the user confirms, so declining leaves the machine as it was, and the adoption then runs with `--yes` since the question has been asked. Cancelling or declining a push or pull exits 130, which closes the menu's terminal without a failure screen.

Unlike the plan's squash-published `sync` branch, mise publishes the saved history itself, so earlier versions of tracked files reach the repository too. The tracked list is the boundary, and mise skips credential-named files. The repository must be private.
