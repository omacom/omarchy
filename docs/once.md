# Rootless ONCE

The optional installer uses the source-built `once-rootless` package from omarchy-pkgs. It provides the `once` executable, version `v0.3.2-omarchy2`, and conflicts with the vendor `once-bin` package. The launcher requires the patched proxy, backup and service readiness behavior. The account must complete rootless Docker setup before installing or launching ONCE; run `omarchy-migrate` if setup remains pending.

The installer waits for the background runner to report ready before enabling login startup. The menu offers a retry if the unit is disabled or no longer active.

`omarchy-launch-once` pins the engine socket to the current user's `/run/user/<uid>` directory, clears Docker environment overrides, checks that the engine reports rootless operation, and selects the `omarchy-once` namespace. It sets `ONCE_ROOTLESS=1`, disables ONCE's binary self-updater, and uses a private umask for backups. The package manager owns binary updates. The user service uses the same launcher implementation through its packaged absolute path.

The patch defaults the proxy to loopback HTTP 8080, HTTPS 8443 and metrics 1318. It refuses to reuse a publicly bound or privileged-port proxy in rootless mode. ONCE-created application and proxy containers allow their non-root processes to bind port 80 within their private network namespaces. Host sysctls, low ports and rootful socket permissions remain unchanged. This is a local desktop integration, not an automatically exposed public hosting service.

Podman's archive API differs from Docker's: backup paths are rooted at the selected volume directory, and restoring through `/` on an unstarted temporary container can write into its disposable filesystem instead of the volume. The patch normalizes engine archive paths into ONCE's `data/` format and restores directly into the mounted volume. It rejects malformed old archives instead of silently producing an empty restoration. It also waits for exec completion before interpreting exit status; a still-running exec with a provisional zero exit code is not success.

The installer enables the user background service and the engine's startup service, and enables user lingering so they run after logout and at boot. This setup can require administrator authentication; no ONCE process or application uses a root system service. The installer and Docker transfer share `default/once/check-legacy.sh`: it checks installed package names and dependency providers, and refuses a legacy package or active or enabled legacy system service. That keeps only the Docker transfer pending for explicit, verified backup/restore. The `once-rootless` package alone does not block migration.

Validation must cover real application content, credentials, stop/start, replacement, backup/restore, background tasks and reboot. A successful installer or an HTTP health response alone is insufficient. Full ISO coverage remains separate from the Lab branch deployment.
