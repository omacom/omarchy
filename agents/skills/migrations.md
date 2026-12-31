# Omarchy migrations

Read this before creating or changing migrations under `migrations/`.

Omarchy migrations are one-time repair scripts for existing installs. They are
used when a package update needs to change state that pacman cannot safely own by
itself.

## Migration model

Migrations live in:

```text
migrations/*.sh
```

They run as the current Omarchy user through `omarchy-migrate`, normally during
`omarchy update`. A migration may touch user/session state (`~/.config`,
`~/.local`, user systemd, browser/editor prefs, DBus/session state), and may also
perform machine-wide repairs when needed.

Completion state is per-user:

```text
~/.local/state/omarchy/migrations/<migration filename>
```

A marker means the migration is complete unless a snapshot restore rolled it back: its receipt for this machine is there while its root record is gone (see below), and then it is pending again.

Because markers are per-user, every user gets a chance to run every migration. Migrations run as the
user; privileged operations should invoke the appropriate helper or privilege
prompt themselves. Migrations must be idempotent: if one user already applied a
machine-wide repair, the same migration running for another user should detect
that and no-op.

An account outside `wheel` can't use sudo, so `omarchy-migrate` leaves every
`sudo` step of its run out, reporting success, and runs the rest. An
administrator's run normally installed the packages already. Where one is
missing, `omarchy-pkg-add` fails, which ends the migration for that account and
counts as run: it gets a marker, and a receipt only when its root record is written. Keep a user's own changes out of `sudo` steps.

The marker is in the home directory, which a snapshot restore of the root filesystem leaves alone, while much of what migrations change goes back with the root. So the runner keeps two more empty files for each migration it completes:

```text
/var/lib/omarchy/migration-records/<uid>/<migration filename>            (root record, on the root filesystem)
~/.local/state/omarchy/migrations-receipts/<machine-id>/<migration filename>   (receipt: a root record was written on this machine)
```

A migration whose receipt for this machine is there while its root record is gone has been rolled back: the root filesystem was restored to a point before it ran. It is pending again, `omarchy-migrate --pending` lists it, and the next run announces it as running again after a snapshot restore. A marker without a receipt is trusted as before, which covers every marker written before the records existed, the markers seeded from `/etc/skel`, and a home directory carried to another machine or a reinstall.

The records directory belongs to the user but sits under root-owned directories, so creating it takes root once. The runner creates it only in a process that inherited the update lock, which is what `omarchy update` gives it along with its sudo authorization, and it uses `sudo -n`, so it never asks for a password. Any other run writes records when the directory is there and otherwise completes without them. Records and receipts are best effort. If a rerun succeeds and the runner cannot write its root record, it clears the receipt and keeps the original marker. It stays marked complete, so a later restore can miss it. This is one more reason migrations must be idempotent: a rolled-back migration runs a second time against a home directory that already has its changes.

## When migrations run

### During `omarchy update`

`omarchy update` is the normal update path. It runs package updates, then:

```bash
omarchy-migrate
omarchy-hook post-update
```

`omarchy-migrate` waits for any active pacman transaction to finish, then runs
all pending migrations for the current user in the visible update terminal.

### At login

Every graphical login starts `omarchy-migrate-notify.service` after
`graphical-session.target`. The notifier checks:

```bash
omarchy-migrate --pending
```

It stays silent while `omarchy update` holds its lock, since that update applies
the pending migrations itself.

If that user has pending migrations: ones with no marker, and marked ones a snapshot restore rolled back (this machine's receipt is there and the root record is gone), it shows a notification that opens a terminal for:

```bash
omarchy-migrate
```

The notifier never runs migrations silently in the background.

This is what covers users who did not run the update themselves: someone who
bypassed the pacman guard with `sudo env OMARCHY_ALLOW_DIRECT_PACMAN=1 pacman
-Syu`, and any second user on the machine, whose migration markers are per-user
and therefore still missing after another user updated.

Login is the only trigger on purpose. Watching the packaged migration directory
also fires during a normal `omarchy update`, which prompts for migrations that
`omarchy-migrate` is about to run in the visible update terminal.

### Manually

Run `omarchy-migrate` to apply pending migrations. This includes a marked migration when this machine's receipt exists but its root record is missing. After a restore, prefer `omarchy update` so the runner can recreate the records directory.

## Inspecting pending migrations

Use:

```bash
omarchy-migrate --pending
```

Exit behavior:

- `0` — one or more migrations are pending
- non-zero — no migrations are pending

Output is one pending migration per line:

```text
1781158082.sh
```

## Creating a migration

Use the helper:

```bash
omarchy-dev-add-migration --no-edit
```

This creates:

```text
migrations/<unix timestamp>.sh
```

New migration format:

- File permissions must be `0644` (`-rw-r--r--`). Migration runners execute them
  with `bash -euo pipefail`, not through executable bits.
- No shebang line.
- Start with an `echo` describing what the migration does.
- Use `$OMARCHY_PATH` to reference the Omarchy directory.
- Be idempotent. Check existing state before changing it.
- Migrations are strictly ordered and synchronous. A migration that cannot finish must exit non-zero, remain pending, and stop the queue; never mark later migrations complete against state an earlier migration has not established.
- A migration waiting on a package that has not landed yet (a settings package still declaring what it changes, say) exits `75` with a line saying what it waits for. It stays pending and stops the queue like a failure, but `omarchy update` carries on, and the next update or login runs it again. A dev checkout routinely runs ahead of its packages, so a plain failure there would break every update until the package is rebuilt. Any other non-zero exit is a real failure and stops the update.
- Use helper commands such as `omarchy-cmd-present`, `omarchy-cmd-missing`,
  `omarchy-pkg-add`, `omarchy-pkg-drop`, `omarchy-pkg-present`, and
  `omarchy-pkg-missing` when appropriate.
- Don't stop the update to ask the user to close an app. When a change can only land while an app is closed (a running browser writes its own Preferences back over it), queue an Omarchy command that finishes it with `omarchy-provision-next-boot add <omarchy-command>` and `omarchy-state set reboot-required`. Hyprland's start runs the queue before the user opens anything, and a command that fails stays queued for the next login.
- Never restart the Omarchy shell. `omarchy update` restarts it unconditionally
  after migrations run, and the login-time shell already runs current code and
  hot-reloads `shell.json` edits.
- Raw `pacman`, `command -v`, and direct config edits are acceptable when
  needed for one-off repair work.

Example:

```bash
echo "Relink Neovim theme to Omarchy current state"

theme_link="$HOME/.config/nvim/lua/plugins/theme.lua"
current_relative_target="../../../../.local/state/omarchy/current/theme/neovim.lua"

[[ -L $theme_link ]] || exit 0
ln -sfn "$current_relative_target" "$theme_link"
```

## Testing migrations

Run a migration against a temporary home when possible:

```bash
HOME=$(mktemp -d) bash -euo pipefail migrations/<timestamp>.sh
```

To rerun a migration locally, remove its marker and run the migrator:

```bash
rm ~/.local/state/omarchy/migrations/<migration>.sh
omarchy-migrate
```

To accept a rolled-back migration as done without running it again, remove its receipt and leave its marker:

```bash
rm ~/.local/state/omarchy/migrations-receipts/"$(cat /etc/machine-id)"/<migration>.sh
```

Don't add a test for a migration under `test/`. It runs once per machine and is frozen once it ships, so the test stops guarding anything. If a migration needs logic worth testing, put that logic in a `bin/` command the migration calls and test the command. Tests of `omarchy-migrate`, the login notifier, and `omarchy-upgrade-to-quattro` stay.

Omarchy 4.0 is upgraded through `bin/omarchy-upgrade-to-quattro`, not through the
normal migration runner. Do not add compatibility migrations for old installer
layouts; put pre-4 package-layout transition work in the upgrade command instead.

Clearing a privileged file that a retired installer left on disk is the exception, and belongs in a migration whether or not that installer was part of a package layout transition. The upgrade command only runs on a machine still making the 3 to 4 crossing, so anything put there never reaches an install that crossed already, and it never runs at all for an installer that was retired on its own — while the file the installer wrote is still sitting on those machines. The upgrade command finishes by running `omarchy-migrate` (`run_post_upgrade_migrations`), so one migration reaches every population; a copy in the upgrade command would only be a second copy of the same predicate to keep correct. Such a migration must name the defect it clears and match what the old installer actually produced before deleting it. Leave safe administrator-authored files alone; if one still contains the vulnerable privileged action, preserve it under an inactive name rather than discarding custom content or leaving the action executable. A user config that depends on the same retired compatibility path may be repaired in that migration when doing so eliminates an overlapping migration, but only by matching and replacing the exact legacy path while preserving the rest of the file.
