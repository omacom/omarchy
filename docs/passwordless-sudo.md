# Passwordless sudo

`omarchy-sudo-passwordless`, which users run as `omarchy security passwordless sudo` (`omarchy-security-passwordless-sudo`), turns passwordless sudo on or off for the numeric UID authenticated by sudo. Its user interface inspects sudo policy without prompting and authenticates only the enable action; fixed installed internal actions run as root and serialize on `/run/lock/omarchy-sudo-passwordless.lock`.

The menu bar's `PasswordlessSudo` indicator runs `--active` when the shell starts and whenever `omarchy.indicators` is refreshed, and shows the passwordless sudo icon in the bar's `active` color, red unless the theme or `~/.config/omarchy/shell.toml` sets another, while access is active. The probe looks for `!authenticate` in the long policy listing for the installed `__status` action. Classic sudo includes the matching entry in that listing. When sudo-rs returns only the command, the probe reads the full `sudo -n -l -l` listing and checks the last matching rule for root. If the initial listing requires authentication, the probe runs `__status` noninteractively with cached credentials ignored. None of these checks prompts. Clicking the active indicator runs `--disable` noninteractively without opening a terminal. The indicator never polls: every enable or disable attempt refreshes it directly.

## The grant

The sudoers rule in `/etc/sudoers.d/99-omarchy-permanent-nopasswd-<uid>` is the only grant record. Publication validates a dot-prefixed temporary file with `visudo`, then atomically renames it into place. The rule survives reboots and package upgrades and removal; disable it before uninstalling the command, or remove the file as an administrator afterward.

An internal status result is `0` for an active, validated grant and `3` for confirmed inactive access. All other results are errors, including failed authentication and failed revocation. The user interface offers to enable access after result `3` and turns it off after result `0`. It must not turn an inspection failure into a claim that no grant exists. Mismatched accounts, symlinks, and administrator-modified rules are errors, and are left alone.

## Leftover timed grants

Grants used to be timed, under `/etc/sudoers.d/99-omarchy-nopasswd-<uid>`, and before that named after the account. Nothing publishes under that prefix anymore, and everything in it is removed by the settings package's scriptlets and its `PreTransaction` hook (`__package-removing`) on upgrade, by the `omarchy-nopasswd-sudo.conf` tmpfiles rule at boot, and by migration `1788163635` (`__migrate`), which records completion in a root-owned machine marker so later accounts need no sudo.

The settings package's build and scriptlets depend on both the hook and the tmpfiles rule, so removing either needs a companion change in `omacom/omarchy-pkgs`. The command and `omarchy-security-functions` ship in the settings package beside them.
