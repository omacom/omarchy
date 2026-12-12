# Stable system and configuration roots

Omarchy uses `OMARCHY_PATH` to locate its runtime files. When you run `omarchy dev link`, it writes the checkout path to `/etc/omarchy.conf`. The environment bootstrap reads that path for login shells and desktop sessions, so moving or deleting the checkout can leave those sessions looking for Omarchy files at the old location. The packaged files remain installed at their system paths.

The system runtime should resolve through a stable, system-owned path and remain usable when every development checkout is absent. `/usr/share/omarchy` is the current packaged runtime path. A system-owned `/omarchy` root is a possible stable location for persistent Omarchy-wide configuration and state, provided it remains separate from the packaged runtime and from user checkouts.

The proposed contract is:

- Runtime commands and the desktop resolve their installed code from the packaged system root. Removing a development checkout never changes that root.
- `/omarchy` may hold persistent system-wide Omarchy configuration, with ownership and per-user override rules defined explicitly before implementation.
- `omarchy dev link` selects development code through a separate development mechanism. It must not rewrite the system runtime root or make login, boot, recovery, or privileged commands depend on the checkout.
- Install, update, rollback, factory reset, and uninstall own the lifecycle of the system root and preserve administrator-managed configuration where appropriate.
- Existing installations need a migration and a recovery path for stale or missing development checkouts.

Before changing the runtime contract, decide whether `/omarchy` should be a configuration root, a stable alias for the packaged runtime, or a root containing both clearly separated subdirectories. The chosen design must preserve package ownership, upgrades, rollback, and multi-user behavior. This document proposes the direction for review without changing the existing paths.
