# Stable system and configuration roots

Omarchy currently uses `OMARCHY_PATH` for both packaged runtime files and a development checkout selected by `omarchy dev link`. The checkout is a mutable project directory. Making the whole operating system depend on that directory means removing or moving a checkout can leave the user's session pointing at files that no longer exist.

The system runtime should resolve through a stable, system-owned path and remain usable when every development checkout is absent. `/usr/share/omarchy` is the current packaged runtime path. A system-owned `/omarchy` root is a possible stable location for persistent Omarchy-wide configuration and state, provided it remains separate from the packaged runtime and from user checkouts.

The proposed contract is:

- Runtime commands and the desktop resolve their installed code from the packaged system root. Removing a development checkout never changes that root.
- `/omarchy` may hold persistent system-wide Omarchy configuration, with ownership and per-user override rules defined explicitly before implementation.
- `omarchy dev link` selects development code through a separate development mechanism. It must not rewrite the system runtime root or make login, boot, recovery, or privileged commands depend on the checkout.
- Install, update, rollback, factory reset, and uninstall own the lifecycle of the system root and preserve administrator-managed configuration where appropriate.
- Existing installations need a migration and a recovery path for stale or missing development checkouts.

Before changing the runtime contract, decide whether `/omarchy` should be a configuration root, a stable alias for the packaged runtime, or a root containing both clearly separated subdirectories. The chosen design must preserve package ownership, upgrades, rollback, and multi-user behavior. This document proposes the direction for review without changing the existing paths.
