# Omarchy update process

This document describes the intended update behavior now that Omarchy is
package-backed. It covers the blessed update path plus what happens when a user attempts to
bypass it:

1. `omarchy update` — the blessed interactive Omarchy update flow.
2. `sudo pacman -Syu` — guarded by Omarchy and aborted with instructions unless
   the user explicitly bypasses the guard.

The design goal is:

- `omarchy update` owns the visible update pipeline: package transaction,
  migrations, post-update hooks, update-state refresh, and restart checks.
- Migrations run per-user after pacman finishes, because they may need `$HOME`,
  DBus/session state, a graphical session, sudo, or user interaction.
- Users who bypass `omarchy update` are nudged back by the pacman guard; if they
  explicitly bypass it, their session is notified when migrations are pending.

## State and coordination files

| Path | Owner | Purpose |
| --- | --- | --- |
| `${XDG_RUNTIME_DIR}/omarchy-update.lock` | user | Prevent overlapping update runs. Owned by `omarchy-update-lock`; compatibility wrappers inherit/respect it. If no runtime directory is available, the helper uses the validated mode-0700 `/tmp/omarchy-$UID/` fallback. |
| `${XDG_RUNTIME_DIR}/omarchy-update-stay-awake/` | user | Private mode-0700 inhibitor coordination state. If no runtime directory is available, the helper uses the validated mode-0700 `/tmp/omarchy-$UID/` fallback. |
| `/tmp/omarchy-update.log` | user | Transcript of an `omarchy update` run in a terminal, used by `omarchy-update-analyze-logs`. |
| `${XDG_RUNTIME_DIR}/omarchy-update/` | user | Private mode-0700 state of the [update panel](#the-update-panel), owned by `omarchy-update-session`. `current.json` is the run the shell shows and `ui-state.json` what the panel had open. If no runtime directory is available, it uses `/tmp/omarchy-$UID/omarchy-update/`. |
| `${XDG_RUNTIME_DIR}/omarchy-update/<run>/` | user | One panel run: its `transcript.log` (used by `omarchy-update-analyze-logs` in place of the log above), `events.log`, private per-request `askpass-*.sock` sockets, and the socket of its private tmux server. Inactive prior runs are pruned on clear or when a new run starts. |
| `~/.local/state/omarchy/current/` | user | Generated active theme, selected theme name, and current background symlink. |
| `~/.local/state/omarchy/migrations/` | user | Per-user migration markers. |
| `~/.local/state/omarchy/initramfs-warning` | user | Persistent marker written by `omarchy-update-analyze-logs` when an initramfs build fails in a panel or terminal update, cleared only when a later update completes all initcpio builds cleanly. |
| `~/.local/state/omarchy/boot-unverified` | user | Persistent marker written when `omarchy-update-boot` fails verification, cleared only when a later update verifies boot files cleanly. |
| `~/.local/state/omarchy/reboot-required` | user | Optional reboot marker checked by `omarchy-update-restart`. |
| `~/.local/state/omarchy/restart-*-required` | user | Optional service/app restart markers checked by `omarchy-update-restart`. The shell needs no marker: it is restarted unconditionally after every update. |

## Migration layout

See [`migrations.md`](../agents/skills/migrations.md) for the full migration model, authoring
guidelines, and troubleshooting notes.

Migrations live in:

```text
migrations/*.sh
```

They run as the current user through:

```bash
omarchy-migrate
```

Completion state is per-user:

```text
~/.local/state/omarchy/migrations/<migration filename>
```

Every user gets a chance to run every migration. Migrations run as the user;
privileged work should invoke the appropriate helper or privilege prompt.
Migrations must be idempotent; if one user already applied a machine-wide repair,
the migration should no-op for other users.

When invoked by the update, migrations share its single sudo authorization. The standalone migration runner has its own security changes in the migration-boundary PR; this update change does not establish that standalone boundary. Historical migrations remain strictly ordered.

For watchers and diagnostics, `omarchy-migrate --pending` prints pending
migration names and exits `0` when any are pending. When no migrations are
pending, it prints nothing and exits non-zero.

## Raw pacman guard

The `omarchy` package installs an ALPM pre-transaction hook alongside its guard
binary:

```text
/usr/share/libalpm/hooks/00-omarchy-update-guard.hook
/usr/bin/omarchy-update-pacman-guard
```

It triggers on package upgrades and runs:

```bash
omarchy-update-pacman-guard
```

The guard detects direct pacman system-upgrade commands like `pacman -Syu` or
`pacman --sync --refresh --sysupgrade`. If the upgrade was not launched by an
Omarchy update command, the hook exits non-zero with `AbortOnFail`, which stops
the transaction before packages are changed.

`omarchy-update-system-pkgs`, `omarchy-refresh-pacman`, and `omarchy-reinstall-pkgs` run pacman through the hidden `omarchy-update-pacman` helper. `omarchy-channel-set` sets up the same system scope directly for its package swap. The v4 upgrader sets `OMARCHY_UPDATE_PACMAN=1` directly too.

```bash
sudo env OMARCHY_UPDATE_PACMAN=1 systemd-run --scope --quiet --collect pacman ...
```

so the guard allows Omarchy-owned update flows. The `systemd-run --scope`
wrapper registers the transaction as a PID 1 scope: upgrading systemd reexecs
the system and user managers mid-transaction, and a pacman left inside a
user-session scope can be SIGKILLed by that reexec. On unbooted systems (such
as the installer chroot) the helper runs pacman directly. A user can intentionally bypass
the guard with:

```bash
sudo env OMARCHY_ALLOW_DIRECT_PACMAN=1 pacman -Syu
```

The guard does not start `omarchy update` itself because pacman is already in a
transaction setup path; it only aborts with instructions.

The `omarchy` package also installs ALPM hooks for `omarchy-settings` / `omarchy-settings-dev` installs and upgrades. The pre-transaction hook runs `omarchy-hyprland-reload-guard pause` to disable live Hyprland config reloads while `/usr/share/omarchy/default/hypr/**` is replaced. The post-transaction hook runs `omarchy-hyprland-reload-guard resume`, forces one `hyprctl reload`, and restores the session's previous `misc.disable_autoreload` and `debug.suppress_errors` values. A session whose Hyprland binary the same transaction replaced is left paused with errors hidden instead: it predates the new config, and both settings go away when it restarts on the new binary.

## Path 1: `omarchy update`

High-level flow:

```text
omarchy-update
  ├─ omarchy-update-lock
  │    └─ acquire the update lock and run omarchy-update inside it
  ├─ ensure transcript logging through script(1) → /tmp/omarchy-update.log
  │  (a run started by the update panel is logged by its tmux instead)
  ├─ omarchy-update-requires-free-space
  │    └─ abort below the configured free-space threshold on /
  ├─ confirm unless -y
  ├─ authorize sudo once, then keep the timestamp fresh in the background
  ├─ omarchy-update-pkg-prune
  │    └─ trim the pacman cache to two versions per package, deliberately
  │       before the snapshot since the cache lives on the snapshotted subvolume
  ├─ create snapper snapshot (skipped silently without snapper; snapper
  │  installed but unconfigured fails the snapshot loudly, pointing at
  │  install/config/snapper.sh, and the update continues without one)
  ├─ omarchy-update-stay-awake start
  ├─ put `[omarchy]` ahead of the Arch repositories when it is listed later
  ├─ run system-package updates
  ├─ pair Apple Silicon graphics packages with linux-aurora 7.3 or later
  ├─ restart the shell when migrations are pending, so they reach current code
  ├─ run migrations
  ├─ automatically remove orphan packages
  ├─ clear the shell update indicator: the update just installed what it showed
  ├─ restart marked services and the shell
  ├─ run the post-update hook, then update mise tools (a failed tool update
  │  warns and the update continues)
  ├─ update AUR packages (a failed AUR update warns and the update continues)
  ├─ check the log for failed initramfs builds, including those from AUR packages
  ├─ omarchy-update-boot, then stop the keepalive
  │    └─ the platform's boot package or omarchy-boot-sync verifies the boot files boot the updated system
  ├─ omarchy-update-stay-awake stop
  │    └─ release the sleep inhibitor and restore shell idle state, if changed
  └─ offer the unprivileged reboot prompt, only when the boot files were verified
     (under the update panel, report the reason and leave the reboot to it)
```

Important behavior:

- `omarchy update`, `omarchy-refresh-pacman` and `omarchy-channel-set` are ordinary scripts that run with the caller's environment, so hooks and mise see the user's own PATH. They gain no privilege of their own beyond the `sudo` calls they make.
- In dev-link mode, `omarchy update` fast-forwards the active checkout from its configured upstream before changing system packages or running migrations.
- Sudo behaves as it does everywhere else: one password is good for 10 minutes in the same terminal (`etc/sudoers.d/omarchy-sudo-timeout`), and no Omarchy command invalidates it. The update asks once right after confirmation (it runs inside `script`'s own pseudo-terminal, so a password typed in the calling terminal does not carry in), then a background keepalive refreshes the timestamp every minute so long downloads, migrations, hooks, AUR builds, and mise never outlast it. If the keepalive cannot refresh (for example after an NTP clock step or a revoked temporary passwordless sudo grant invalidates sudo's timestamp), it warns, sends a critical sticky desktop notification, and records the loss so the next privileged step boundary re-authenticates before starting work, clearing the notification once re-authenticated or when the update exits. Failed re-authentication stops a required step. If authorization fails for AUR updates, the updater skips them and continues to boot verification. Every step shares that authorization, and the keepalive stops after the boot check. The authorization runs a command rather than `sudo -v`, so passwordless sudo still needs no prompt. Stay-awake reuses a cached authorization non-interactively when it has no terminal, rather than asking through polkit.
- AUR packages build against the upgraded system, so they run after it, under the same authorization as everything else.
- Sleep inhibition authenticates before detaching, drops the held command back to the caller, and closes both update lock descriptors before the persistent process starts. Cleanup accepts only caller-owned, mode-0600, single-link state and revalidates the recorded PID, process start time, owner, and random token immediately before every signal.
- Channel switching finishes with `pacman -S --needed` for the destination packages, in a system scope on booted systems. The switch sets up the scope itself because the preceding refresh can install an older release without the helper. If the terminal session survives, the switch hands off to the destination's own `omarchy update`.
- `-y` exports `OMARCHY_UPDATE_UNATTENDED=1` and suppresses Omarchy confirmation prompts. Conflict handoff reports and skips instead of blocking. Orphan packages are automatically removed during every update. Privileged commands still require the one sudo authorization.
- The free-space requirement uses a 10 GiB threshold and stops the update before
  confirmation when it is not met. If free space cannot be determined, the
  check is silently skipped. Set `OMARCHY_UPDATE_FORCE=1` to bypass the check.
- `omarchy update` puts `[omarchy]` ahead of the Arch repositories before the keyring refresh and package upgrade, even when an earlier migration blocks migration 1791403252. This requires the new updater to be installed already. If an older updater cannot resolve the upgrade, move the existing `[omarchy]` section above `[core]` in `/etc/pacman.conf` before retrying.
- `omarchy update` checks/runs migrations in the same visible terminal via
  `omarchy-migrate` after pacman finishes.
- A failure should leave enough output in the run's transcript to debug: `/tmp/omarchy-update.log` from a terminal, `$XDG_RUNTIME_DIR/omarchy-update/<run>/transcript.log` from the update panel.
- The boot check runs the [lifecycle dispatch](lifecycle-dispatch.md) operation `update-verify` on platforms with a boot package, or `omarchy-boot-sync verify` on `systemd-boot` machines; on other machines (such as x86 Limine) it is a no-op and asks for no root. It is the last sudo-capable step, after AUR packages. The update also withholds the reboot prompt if the systemd-boot install hook or the Omarchy initramfs hook reported a failure in the shared transcript, including during a channel or region switch, even when the old image still matches the installed kernel version. When it fails, the update finishes its remaining steps, then exits non-zero without the reboot prompt: the update is not finished. A machine without its platform's boot package at all predates it: the update warns that its boot files were not verified and finishes. There is no check before the packages change: where `omarchy-hw-platform` can't tell the platform, the update installs its packages, and the update then fails verification, without the reboot prompt.

## The update panel

_Update > Omarchy_ in the menu and the update icon in the bar open the update panel, part of the `omarchy.system-update` shell plugin. The menu goes through `omarchy-update-ui`, which opens `omarchy-update` in a floating terminal when the shell does not answer.

The panel does not have an update path of its own. `omarchy-update-session start` runs the same `omarchy update` in a private tmux server, with a controller process beside it that watches the pane and publishes `current.json` for the shell. Neither belongs to the shell, so the update outlives the shell restarts it causes, and a panel that was open comes back afterwards. The run is `omarchy update -y` with `OMARCHY_UPDATE_UNATTENDED=0`: the panel has already confirmed the start, and the user is there for the questions that follow. _Open in Terminal_ attaches a terminal to the same tmux session.

### Events and prompts

The update's scripts append lines to `$OMARCHY_UPDATE_EVENTS_FILE`, which only a panel run sets:

| Event | Meaning |
| --- | --- |
| `stage=prepare\|packages\|migrate\|apps\|verify` | A stage began, which ends the ones before it. |
| `warn=snapshot\|initramfs\|migrations\|mise\|aur\|boot_unverified` | The update went on without this. `migrations` means some were left pending; `boot_unverified` means the machine predates its platform boot package so boot verification was skipped. |
| `attention=auth_popup`, then `auth_ok` or `clear` | `sudo -A` is asking for a password through `omarchy-update-askpass` and the native `omarchy.polkit` dialog, and then succeeded or was cancelled/failed. |
| `attention=auth`, then `auth_ok` or `clear` | Fallback terminal authorization when `SUDO_ASKPASS` is unavailable or an unexpected password prompt appears on the tty. |
| `attention=conflict`, then `clear` | pacman is running again so the user can resolve a conflict. Only a hint: nothing is asked until a question is on screen. |
| `reboot=kernel\|marker\|hyprland` | A reboot is due, and why. |
| `cancelled` | Authorization was cancelled from the native password dialog before any system mutation began. |
| `fail=<stage>`, `fail=boot`, `done` | How the update ended. `boot` means its boot files did not pass verification. |

What needs an answer is otherwise read from the screen, and three kinds of question are answered in the panel: pacman's yes/no questions, its numbered provider choice, and a `gum confirm` from a migration. The controller recognises pacman's by their English text, so under the panel the interactive conflict run uses `LC_ALL=C`. A reply is typed only if that same question is still on screen, no terminal is attached, and the answer is one it offers.

For sudo authorization in a panel run, `omarchy-update` and `omarchy-migrate` invoke `LC_ALL=C sudo -A true` so the helper can recognize the standard password prompt, with `SUDO_ASKPASS` pointing to `omarchy-update-askpass` unless `/etc/pam.d/sudo` uses an interactive device module (`pam_u2f.so`, or `pam_fprintd.so` with the laptop lid open), in which case they hand off directly to the terminal. Only a recognized password prompt opens the popup. Other PAM challenges go to the terminal. For password prompts, `omarchy-update-askpass` creates a per-request mode-`0600` Unix socket inside the run's mode-`0700` directory and requests `omarchy.polkit askpass`. Before showing the dialog or sending the secret, `omarchy-update-askpass --verify` and `--deliver` inspect the listening socket's `SO_PEERCRED` and `/proc` lineage to confirm the peer is `omarchy-update-askpass` spawned by setuid-root `sudo -A true` inside the active update run (`controller.lock` held and `updaterPid` in its ancestry). The password is written straight from `PolkitAgent`'s `stdin` pipe through the socket into `sudo -A`'s stdout pipe—never through argv, logs, JSON state, or tmux. Wrong attempts keep the dialog open with shake feedback; pressing `Esc` on initial auth cancels cleanly back to Ready, while exhausted retries, timeouts, or lock-blocked requests report a failure. Locking the session immediately cancels any pending update password request, and unrelated Polkit prompts park and resume it instead of interrupting the update.

### How a run ends

A run is complete when the update exits 0. If the terminal pane disappears before the controller can read its exit status, only a final `done` event without a failure counts as success. The panel offers a reboot only if an event gave a reason for one, and withholds it when boot verification failed or an initramfs warning is unresolved. Machines that predate their platform boot package warn (`warn=boot_unverified`) that verification was skipped and still finish.

Initramfs and boot-verification failures outlive both the run and the session (`~/.local/state/omarchy/initramfs-warning`, `~/.local/state/omarchy/boot-unverified`, and machine-wide `/var/lib/omarchy/initramfs-warning` and `/var/lib/omarchy/boot-unverified` so other administrators on the same machine see them too). A retry with nothing left to install builds no image, so its clean finish proves nothing about a broken one; both panel and terminal updates record these markers and clear them only when a later update succeeds across every initcpio hook/preset or passes `omarchy-update-boot`. Dismissing an unsafe run or starting and aborting a terminal update does not clear the warning.

The controller republishes `current.json` every few seconds even when nothing changes. When an active run goes silent for more than 20 seconds, a stale-controller watchdog runs `omarchy-update-session status`, which gives a live update a new controller, or finishes the run if the update ended in the meantime. The update itself is not interrupted. A tmux server that stops answering does not count as the end of a run while the update (or a child holding its inherited `flock`) still holds `omarchy-update.lock`.

### Updates started in a terminal

`omarchy-update-lock` writes its PID to the lock file whenever an update takes the lock. The shell watches that file, so an update started in a terminal shows in the bar and, read-only, in the panel as the tail of `/tmp/omarchy-update.log`. While a terminal update is active, `omarchy-update-session wait-lock` blocks on the lock in the kernel until it is released, with no polling. With no update running, the shell only watches the file and polls nothing for this.

`omarchy-channel-set` acquires `omarchy-update-lock` before opening its transcript or running its first package transaction, so the bar and panel show it from the first pass. `omarchy-region-set` does not acquire the lock until it hands off to `omarchy update`, so its first pacman pass does not show in the bar or the panel.

## Path 2: direct `sudo pacman -Syu` attempt

High-level flow:

```text
sudo pacman -Syu
  ├─ pre-transaction guard aborts and tells the user to run omarchy update
  └─ if explicitly bypassed, upgrades omarchy and related packages
  └─ at that user's next login
       ├─ graphical-session.target starts
       ├─ omarchy-migrate-notify.service starts after it
       ├─ omarchy-migrate-notify checks omarchy-migrate --pending
       ├─ if this user has missing migration state, show notification
       └─ click opens terminal: omarchy-migrate
```

Login is deliberately the only trigger. A watcher on the packaged migration
directory cannot distinguish a bypassed `pacman -Syu` from the package
transaction inside a normal `omarchy update`, so it fired notifications for
migrations that `omarchy-migrate` was about to apply in the visible update
terminal. The retired unit was `omarchy-update-user-notify.path`.

Retiring that watcher through a migration cannot come in time for the update
that retires it: pacman writes the migration directory, the watcher fires, and
only then does `omarchy-migrate` reach the migration that stops it. So the
notifier also refuses to run while `omarchy update` holds its
`$XDG_RUNTIME_DIR/omarchy-update.lock`, which covers the stale watcher and any
trigger added later — during an update, every pending migration is by
definition already being applied a step away. It checks again after waiting for
the notification server, since that wait is long enough for an update to start
underneath it.

The notifier reads only its own user's runtime directory. When `XDG_RUNTIME_DIR` is unset, `omarchy-update-lock` falls back to `/tmp/omarchy-$UID/omarchy-update.lock` in a validated mode-0700 directory; the notifier does not probe that fallback. An update started without a runtime directory can therefore leave a redundant migration toast, while never trusting a shared `/tmp` lock.

Suppression is why `omarchy-update-stay-awake` starts its sleep inhibitor with
the lock descriptor closed. That inhibitor outlives the step that starts it, so
an update killed before cleanup would otherwise leave it holding the flock
indefinitely — blocking later updates and, now that the notifier reads the same
lock, silencing migration notifications at every login.

Fallbacks:

- `omarchy-provision-first-run` enables `omarchy-migrate-notify.service`, which also
  covers users created after install: their per-user migration markers are
  missing, so their first login prompts them to run every shipped migration.
- The package ships `omarchy-update-user-notify.service` as a symlink onto
  `omarchy-migrate-notify.service`. Users set up before the rename hold an
  absolute `graphical-session.target.wants` symlink to the old path, and the
  migration that repoints it only runs for users who run an update — the
  opposite of who the notifier is for. The alias can be dropped once installs
  have run migration `1785095882`.
- The notifier is ordered after `graphical-session.target`, which is reached after Hyprland signals readiness and `omarchy-system-session wait-ready` confirms the Wayland environment is available.
- The notifier waits for a live notification server before sending, because
  `graphical-session.target` can be reached before the shell claims
  `org.freedesktop.Notifications`.
- The notifier is only a prompt. It does not run migrations in the background.
- A session that is already open when another user updates is not re-checked;
  it picks the migrations up at its next login, or whenever that user runs
  `omarchy-migrate` or `omarchy update`.
- Direct pacman updates do not run `omarchy-hook post-update` unless the user
  explicitly runs that hook; without a package-update marker, the only pending
  state we can derive is missing per-user migration markers.

## Shell update indicator

The `omarchy.system-update` shell service runs:

```bash
omarchy-update-available
```

`omarchy-update-available` checks the active Omarchy sources for updates:

- new upstream commits for the active dev-linked checkout
- `omarchy-dev`, when installed
- otherwise `omarchy`, when installed
- any repository package until the installation's first `omarchy update` has upgraded the system. A machine installed from older media needs that first update even when Omarchy's own package is current. The updater records completion in `/var/lib/omarchy/first-update` before restarting the shell. Every account can read it. The checker also honors per-user markers from earlier updates.

The dev check fetches the checkout's configured upstream before comparing it with `HEAD`. If the fetch fails, the checker still reports updates already known from the remote-tracking ref.

Exit codes:

- `0` — Omarchy updates are available; stdout is the update list.
- `1` — no Omarchy updates are available; stdout says Omarchy is up to date.
- `2` — a package update check or dev checkout fetch failed and there are no known updates. The shell keeps its previous indicator state.

The `omarchy.system-update` shell service runs this check once per session on startup, every six hours, and when NetworkManager reaches full connectivity if no check has succeeded yet or six hours have elapsed. While the session is locked, the six-hour timer pauses and new checks (including retries) are deferred until unlock, while any check already in flight finishes normally. On unlock, the service runs one catch-up check if a check was deferred or the interval elapsed, or resumes with the remaining interval when still fresh. Bar widgets on every monitor read that shared state. Clicking the update icon opens the [update panel](#the-update-panel). The icon also shows a run in progress, a question waiting for an answer, and a finished run that failed, warned, or needs a reboot.

The icon tracks Omarchy itself, while the panel counts every pending repository package and lists up to 200 of them, so the panel can have updates to show when the icon is hidden. Its check, `omarchy-update-session inspect`, gives `checkupdates` a database of its own, since pacman refuses one that `omarchy-update-available` has locked. AUR packages are only counted as installed: whether they are outdated is not known until the update runs.

## Channels and versions

Updates install whatever the active channel points at. `omarchy-channel-set
<stable|rc|edge|dev>` switches channels: the three package channels select
which pacman repo the mirrorlist points at (and swap between the `omarchy` and
`omarchy-dev` packages through a guard-allowed pacman run), while `dev` links
the runtime to a git checkout via the dev-link mechanism, after which
`omarchy update` fast-forwards that checkout instead of upgrading a package.
On stable and rc, the refresh ignores stale builds of `omarchy-dev` and `omarchy-settings-dev` in the destination repository. For each installed `-dev` package it requests the corresponding release package in the same transaction so the old dependencies cannot block the downgrade. Only a refresh making this swap passes `--ask 4`, which accepts conflict removals throughout the transaction.
Channel switching runs the `pre-refresh-pacman` hook once, during its refresh
step, after the package config is re-synced and before the refresh transaction. It does not run if the switch fails earlier.

Every platform has its own pacman.conf and mirrorlist for each channel it offers (x86_64 and aarch64 stable, rc and edge; Apple Silicon too, below), and a channel change or install finalization copies them into place whole, the same way on every platform (`install/helpers/pacman.sh`); a channel change backs up the old pair first. x86_64's are `default/pacman/pacman-<channel>.conf` and `mirrorlist-<channel>`; Snapdragon and other aarch64 machines use `default/pacman/aarch64/`, the same files with Arch Linux ARM's repositories and Omarchy's mirror of them for that channel (`arm-mirror.omarchy.org`, `arm-rc-mirror.omarchy.org`, `arm-stable-mirror.omarchy.org`), Omarchy's repository ahead of Arch Linux ARM's, as x86_64 puts it ahead of Arch's (migration 1791403252 reorders existing machines the same way, and a refresh can then move a package Omarchy also publishes to Omarchy's build, downgrading it if that build is older); Apple Silicon uses `default/pacman/aarch64-apple/`, which puts Omarchy ahead of Arch Linux ARM. Apple Silicon has stable, rc and edge templates (its rc and stable use `pkgs.omarchy.org/<channel>` and `arm-<channel>-mirror.omarchy.org`); its packages reach rc by promotion from edge, and stable by promotion from rc. A channel change refuses a channel without both files for the platform before anything changes. On aarch64, `omarchy-channel-set` refuses to link a dev checkout without `bin/omarchy-hw-platform` and `install/helpers/pacman.sh`, whose own refresh would write the x86_64 templates. `omarchy-reinstall-pkgs` resets to the platform's default channel (`omarchy_pacman_default_channel`: stable, or edge on Apple Silicon) and installs its default packages; install finalization does the same when the install's channel has no templates for the platform.

There is no version file at runtime. `omarchy-version` derives the version from
`pacman -Q` on whichever package is installed, or reports `dev (<hash>)` for a
linked checkout, and `omarchy-version-channel` sniffs the mirrorlist and
pacman.conf to answer which channel is active.

## Update-related binaries

This inventory is intentionally opinionated. Some commands are useful as stable
leaf commands; others exist mostly because the old update flow accreted small
scripts.

| Binary | Current purpose | Keep? / Question |
| --- | --- | --- |
| `omarchy-update` | Public user command. Adds transcript logging, confirmation, snapshot, and restart checks around the locked, sleep-inhibited update pipeline. | **Keep.** This is the blessed entry point and orchestrates the update pipeline. |
| `omarchy-update-ui` | Hidden command behind _Update > Omarchy_. Opens the update panel, or `omarchy-update` in a floating terminal when the shell does not answer. | **Keep internal/hidden.** The fallback is what keeps updates reachable without the shell. |
| `omarchy-update-session` | Hidden backend of the update panel: runs `omarchy-update` in a private tmux, publishes its state, types the panel's replies, and reports pending packages. | **Keep internal/hidden.** Keeps the run and its state out of the shell, which the update restarts. |
| `omarchy-update-askpass` | Hidden `SUDO_ASKPASS` helper for panel runs: bridges `sudo -A` to `omarchy.polkit` over a per-request mode-`0600` `SO_PEERCRED`-verified Unix socket so passwords never enter argv, logs, JSON state, or tmux. | **Keep internal/hidden.** Keeps native OS password prompts isolated from shell state and terminal transcripts. |
| `omarchy-update-lock` | Hidden command wrapper that holds the per-user update lock while its child runs. | **Keep internal/hidden.** Isolates update concurrency and lock descriptor handling. |
| `omarchy-update-stay-awake` | Hidden helper that starts or stops update-owned sleep and idle inhibition, restoring only the state it changed. | **Keep internal/hidden.** Keeps inhibitor ownership and cleanup together. |
| `omarchy-update-status` | Hidden compatibility helper that clears the shell update indicator. `omarchy-update` clears it directly now; an update started by an older `omarchy-update` still calls this after its upgrade. | **Temporary.** Keep only for updates started before the change. |
| `omarchy-update-confirm` | Gum confirmation copy for `omarchy update`. | **Question.** Could be inlined into `omarchy-update`; separate file only helps keep copy isolated. |
| `omarchy-update-dev` | Fast-forwards the active dev-linked checkout and runs the newly pulled Go build helper. Older updaters can skip the build, so the system package step also checks for a missing boot core. Without a checkout or packaged boot core, the upgrade stops before kernel hooks run. | **Keep.** Runs before package updates so a checkout conflict stops the update before system mutation. |
| `omarchy-update-repo-priority` | Moves an existing `[omarchy]` section ahead of the Arch repositories in `pacman.conf` before the keyring refresh and package upgrade. Already-ordered files and configs without `[omarchy]` are left alone. | **Keep internal/hidden.** The same repair lives in migration 1791403252, but that runs after the upgrade and only when earlier migrations succeed. |
| `omarchy-update-keyring` | Ensures Omarchy keyring and Arch keyring (and Arch Linux ARM keyring on aarch64, where installed) are current before the main transaction. | **Keep, but review.** It uses targeted `pacman -Sy` for keyring bootstrapping; acceptable for this special case but should remain tightly scoped. |
| `omarchy-update-system-pkgs` | Runs `omarchy-update-pacman -Syu --noconfirm` with `--overwrite '/usr/share/omarchy/*'`, capturing stderr to a report file. On a dev-linked checkout where every `[omarchy]` server in `/etc/pacman.conf` resolves to `edge`, follows `-Syu` (including after an interactive conflict retry) with a targeted `omarchy-update-pacman -S --needed --noconfirm --overwrite '/usr/share/omarchy/*' --ask 4` transaction to swap any lingering release `omarchy` or `omarchy-settings` package to `omarchy/omarchy-dev` / `omarchy/omarchy-settings-dev`, keeping `--ask 4` out of `-Syu`. On failure it execs `omarchy-update-system-pkgs-when-conflicted`. | **Keep for now.** Small leaf command, clear/testable. |
| `omarchy-update-system-pkgs-when-conflicted` | Hidden conflict handler: quarantines unowned conflicting files under `/var/lib/omarchy/replaced`, retries the upgrade once, restores files the upgrade didn't claim, and hands package-vs-package conflicts to an interactive pacman run (never in an unattended update). | **Keep internal/hidden.** Keeps conflict recovery out of the happy path. |
| `omarchy-update-pkg-prune` | Trims the pacman cache to two versions per package (`paccache -rk2`) before the snapshot, keeping the offline downgrade path while capping snapshot growth. | **Keep internal/hidden.** |
| `omarchy-update-requires-free-space` | Aborts the update below a 10 GiB free-space threshold on `/`; silently skipped when free space cannot be determined; `OMARCHY_UPDATE_FORCE=1` bypasses. | **Keep internal/hidden.** |
| `omarchy-migrate` | Public migration command. Waits for pacman, then runs all pending migrations for the current user. Supports `--pending`. | **Keep.** This replaces the discarded `omarchy-update-user-finalize` name and no longer needs `--force`. |
| `omarchy-update-pacman-guard` | ALPM pre-transaction guard that aborts direct `pacman -Syu` style upgrades unless Omarchy set `OMARCHY_UPDATE_PACMAN=1` or the user explicitly set `OMARCHY_ALLOW_DIRECT_PACMAN=1`. | **Keep internal/hidden.** This is what nudges users back to `omarchy update`. |
| `omarchy-update-pacman` | Hidden helper that runs a guard-approved pacman transaction as a PID 1 scope (`systemd-run --scope`) so a mid-transaction systemd reexec cannot kill it; runs pacman directly when not booted under systemd. | **Keep internal/hidden.** |
| `omarchy-migrate-notify` | Internal login-time notification helper. Uses `omarchy-migrate --pending` and shows a notification only when this user has pending migrations. | **Keep internal/hidden.** Clear name now that the public command is `omarchy-migrate`. |
| `omarchy-update-user-notify` | Hidden compatibility wrapper for `omarchy-migrate-notify`. | **Temporary.** Keep only for old callers. |
| `omarchy-update-available` | Update checker for the shell widget. The update itself clears the widget instead of rechecking. | **Keep.** Could eventually be renamed `omarchy-update-check`, but current name matches widget semantics. |
| `omarchy-update-aur-pkgs` | Updates locally built foreign AUR packages with `yay -Sua` (ignoring repo-origin foreign packages) if any exist and AUR is reachable. | **Question.** Omarchy is package-backed now, but users may still install AUR packages. Keep for now. |
| `omarchy-update-mise` | Runs `MISE_MINIMUM_RELEASE_AGE=0 mise up` for mise-managed tools — the override of mise's release-age cooldown is the point. | **Keep.** Mise-managed tools are intentionally part of the blessed update path. |
| `omarchy-update-orphan-pkgs` | Lists orphans and prompts before removal unless passed `-y`, as the update pipeline does; standalone noninteractive mode only reports. | **Keep for now.** Automates cleanup during updates and supports standalone review. |
| `omarchy-update-analyze-logs` | Scans the update's transcript (`$OMARCHY_UPDATE_LOG_PATH` in a panel run, otherwise `/tmp/omarchy-update.log`) for initramfs generation failures and failed systemd-boot image rebuilds. | **Keep/expand.** Useful safety net; should grow only for high-signal checks. |
| `omarchy-update-boot` | Hidden helper that runs the platform's `update-verify` lifecycle operation through `omarchy-lifecycle-dispatch`, or `omarchy-boot-sync verify` on `systemd-boot` machines, with `sudo` only when a check applies. | **Keep internal/hidden.** Keeps platform and bootloader checks out of the pipeline and stubbable in tests. |
| `omarchy-update-restart` | Restarts components selected by `restart-*-required` markers, always restarts the shell, and prompts for reboot after kernel/Hyprland updates, or reports the reason to the update panel. Internal phase flags let the update finish sudo-capable restarts before user hooks and defer only the unprivileged reboot prompt. | **Keep.** Important final step; may eventually include service-restart checks. |
| `omarchy-update-firmware` | Manual firmware update command using fwupd. Not part of the normal update pipeline. | **Keep separate.** Firmware is not a routine system update step. |
| `omarchy-update-time` | Restarts `systemd-timesyncd`. | **Question.** Not really an update command. Consider renaming/moving under system/time maintenance. |

## Closed decisions

1. **Migrations run per-user from the update pipeline**
   - `omarchy update` runs `omarchy-migrate` after pacman finishes.
   - Package-time migration runners do not apply migrations inside pacman.
   - Every user has per-user migration markers, and migrations must be
     idempotent when they repair machine-wide state.

2. **Migration notification naming**
   - The real helper is `omarchy-migrate-notify`, started by
     `omarchy-migrate-notify.service`.
   - `omarchy-update-user-notify` remains only as a hidden compatibility wrapper.

3. **Update pipeline ownership**
   - `omarchy-update` owns the full update pipeline now.

4. **Mise remains in the blessed update path**
   - `omarchy-update-mise` intentionally runs as part of `omarchy update`.

5. **Orphan cleanup stays in the update path for now**
   - It is prompt-only and never removes packages noninteractively.

6. **Direct pacman user follow-up is based on actual migration state**
   - Direct `sudo pacman -Syu` no longer uses a fake user-update marker.
   - User notifications are shown only when `omarchy-migrate --pending` finds
     missing per-user migration state.

## Remaining concerns

1. **Pacman guard scope**
   - The guard detects direct pacman sysupgrade invocations and allows Omarchy
     commands that set `OMARCHY_UPDATE_PACMAN=1`.
   - We may regret blocking some legitimate package-manager frontends or
     maintenance flows. Keep an eye on what should be allowed versus redirected
     to `omarchy update`.

2. **Pacnew/pacsave handling is still missing**
   - Package-backed Omarchy should warn about or help process `.pacnew` and
     `.pacsave` files after updates.
