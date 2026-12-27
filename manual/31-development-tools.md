# Development Tools

Omarchy is made for programming. This chapter covers the editors, language environments, Podman, and Git tools that are either installed already or one pick away in the Omarchy menu.

## Alternative Editors

Omarchy ships with [Plain](20-guis.md#plain) as the default editor on new installs and [Neovim](30-neovim.md) preinstalled, but if you'd like something a bit more mainstream and familiar, open the Omarchy menu (`Super + Space`) and see the options under _Install > Editor_: VSCode, Grok Build (formerly Cursor), Zed, Sublime Text, Helix, Vim, and Emacs.

If you don't find what you're looking for, check _Install > Package_ to see if there's an Arch package for it, and if not, try _Install > AUR_ to check the AUR, the Arch User Repository of community-made packages. See [other packages](17-other-packages.md).

The original `vi` editor is also available out of the box. Run `vi filename` to edit a file in the terminal.

Theme matching is offered for `VSCode`, `Grok Build`, `VSCodium`, and `Helix`.

You can set the system-wide default editor under _Setup > Defaults > Editor_.

## Environment

Omarchy supports setting up a whole host of development environments through the _Install > Development_ section of the Omarchy menu (`Super + Space`). You'll of course find _Ruby on Rails_, but also all three major runtimes for JavaScript (Node.js, Bun, Deno), as well as popular PHP frameworks like Laravel and Symfony. Oh, and there's Go, Rust, Python, Java, Elixir (with Phoenix), .NET, OCaml, Zig, Clojure, and Scala too. It's a very broad selection!

The majority of these environments are managed by [Mise](https://mise.jdx.dev/). It's a tool that lets you install and run multiple versions of a programming language on the same machine. It's like rbenv or rvm for Ruby or virtualenv for Python, but it works for a bunch of different environments.

To install, say, Ruby yourself, you'd run `mise use -g ruby`, which will both install Ruby and set it as the global default. Or, if your project has a `.ruby-version` file, you can just run `mise i` in the root of that project.

Mise only manages the runtimes you set up from _Install > Development_ or with `mise use` yourself; Omarchy installs nothing through it on its own. `omarchy update` updates them with the rest of Omarchy, and the `mup` alias updates Mise-managed tools only.

## Preinstalled CLI tools

`uv`, Node.js, and `playwright-cli` (for agents to drive a browser, using the installed Chrome) come installed as packages, and `omarchy update` keeps them current with the rest of the system. [Hunk](https://github.com/modem-dev/hunk) and the GitHub, Basecamp, Cloudflare and HEY CLIs are a pick away under _Install > CLI_, and [coding agents](32-ai.md) under _Install > AI > CLI_.

## Podman

[Podman](https://podman.io/) runs containers without a root daemon. Use `podman run`, `podman build`, and `podman compose up`; the `d` alias also runs Podman. Compose uses Docker Compose with the rootless Podman backend by default, without installing Docker Engine. Explicit provider overrides in `containers.conf` or `PODMAN_COMPOSE_PROVIDER` are respected. The authenticated Windows helper uses Podman Compose separately. Press `Super + Shift + D` for [Podman TUI](https://github.com/containers/podman-tui), the terminal interface for containers, pods, images, volumes, and networks. You can also launch it with `omarchy launch podman-tui`. On x86, [Podman Desktop](https://podman-desktop.io/) is available from the application launcher or `omarchy launch podman` for graphical management. Arch Linux ARM does not currently package Podman Desktop.

Development containers run as your user. You do not need sudo or membership in a privileged group. Container images and volumes belong to your account; `sudo podman` has a separate store. The Windows VM uses that root-owned store and asks for authorization when needed.

### Database services

Install common development databases from _Install > Development > Podman DB_ or run `omarchy install podman-dbs Redis PostgreSQL`. New databases use [Quadlet](https://docs.podman.io/en/latest/markdown/podman-systemd.unit.5.html), which gives each database a systemd user service and a persistent named Podman volume. Ports bind to localhost. Redis enables append-only persistence. The development credentials and authentication settings are intended for local development.

For Redis, use:

```bash
systemctl --user status omarchy-db-redis.service
systemctl --user restart omarchy-db-redis.service
systemctl --user stop omarchy-db-redis.service
journalctl --user -u omarchy-db-redis.service
```

Services start when your user manager starts, normally at login. Stopping a service stops it for the current session; use `systemctl --user mask --now omarchy-db-redis.service` to keep it stopped across logins, and `systemctl --user unmask omarchy-db-redis.service` followed by `systemctl --user start omarchy-db-redis.service` to restore it. To keep services running after logout, enable lingering deliberately with `sudo loginctl enable-linger "$USER"`.

MySQL and MariaDB both use localhost port 3306. To install both, install one first and wait for it to finish initializing. For MariaDB, run `podman exec omarchy-db-mariadb11 healthcheck.sh --connect --innodb_initialized` and wait for it to succeed before stopping or restarting the service. Interrupting the first startup can force crash recovery.

Change the first database's `PublishPort` to a free port such as `127.0.0.1:3307:3306`, run `systemctl --user daemon-reload`, and restart that service before installing the other. If the first start of a new database fails, the installer leaves its files and data for inspection without enabling automatic restarts or login startup.

Definitions live under `~/.config/containers/systemd/` (or `$XDG_CONFIG_HOME/containers/systemd/` when configured). The container names are `omarchy-db-mysql8`, `omarchy-db-postgres18`, `omarchy-db-mariadb11`, `omarchy-db-redis`, `omarchy-db-mongodb`, and `omarchy-db-mssql`; their service names add `.service`, and their data volumes add `-data`. Manage their lifecycle through systemd; Podman TUI can inspect the containers and logs. Service restarts recreate the container while retaining its named volume. Changes outside the mounted database data directory are disposable.

The installer preserves existing definitions, containers, and volumes and refuses conflicts. It does not convert migrated databases to a new image or service definition. Migrated containers retain their previous restart policies and resume through `podman-restart.service`; continue managing those with Podman until you explicitly transfer them. To remove a new database service, stop it, remove its `.container` and `-data.volume` definitions and its matching drop-in directory under `~/.config/systemd/user/` (or `$XDG_CONFIG_HOME/systemd/user/`), then run `systemctl --user daemon-reload`. The data volume remains until you explicitly remove it with `podman volume rm`.

### Docker compatibility

Omarchy's container commands and database services use Podman directly. Fresh installations do not include the `docker` command. Add it from _Install > Development > Docker Compatibility_ or with `omarchy install docker-compat`. The optional `podman-docker` package provides commands such as `docker ps`, `docker build`, and `docker compose up`. Docker Engine is not installed; the command shim follows Podman's supported commands, while Compose uses the same Docker Compose provider as `podman compose`. The installer refuses to replace an existing Docker engine before migration.

Upgrades from Docker retain this layer to preserve existing scripts and satisfy installed packages that depend on `docker`. To remove it, run `omarchy remove docker-compat`; package dependencies may require keeping it. Native Podman and its containers remain available. Log out and back in after changing compatibility to refresh terminal and application environments.

With compatibility installed, Docker SDK clients in the desktop session use the rootless socket through `DOCKER_HOST` unless you have selected an endpoint or a Docker context. This includes contexts saved by `docker context use`, also when `DOCKER_CONFIG` points to a different directory. For an SSH session or a tool with its own environment, set `DOCKER_HOST=unix://$XDG_RUNTIME_DIR/podman/podman.sock` as needed. Native CLI and Quadlet operations do not require this compatibility API; TUI, Desktop, and API clients use the socket-activated Podman service.

Projects that mount `/var/run/docker.sock` need a separate configuration change: use `${XDG_RUNTIME_DIR}/podman/podman.sock` as the host source while retaining the container's expected socket path. `DOCKER_HOST` does not rewrite Compose mounts. Grant socket access only to trusted applications; it permits control of your containers and access as your account. Verify the application's container-management operations as well as its health checks, since engine API requirements can still differ.

## Moving existing containers

During the update, Omarchy moves compatible unprivileged containers, including its development databases, into the Podman store of the account running the update. It stops each container, snapshots its image and writable layer, transfers and verifies volume contents, numeric ownership, permissions, timestamps, ACLs and extended attributes, and restores its previous running state in Podman. Windows keeps its existing virtual disk and shared folder. The old Docker data stays on disk as a recovery copy. Restart when the updater asks to clear Docker's temporary networking state.

Ordinary containers can migrate automatically regardless of their name or image when they use the default bridge, localhost ports, private local volumes and supported resource limits. Simple named volumes retain their names; CPU, memory, PID and shared-memory limits and restrictive security settings are preserved and checked before the application starts.

Privileged containers, GPUs and other devices, host-directory or socket mounts, custom networks, shared volumes and unsupported settings need an explicit transfer using the project's own configuration. Customized Windows Compose projects and legacy ONCE deployments also need your attention. Omarchy reports the blocker and keeps Docker and its data. System updates continue, and the transfer stays pending for the next update or login reminder. Inspection errors and failures during the switch still stop the update.

If a project network is the only blocker, Omarchy sets up Podman alongside Docker without moving any containers. Docker keeps its command, socket and networking. Back up the project, stop its writers, transfer the data and recreate its network and aliases with `podman compose`. Verify the application before retiring the old containers. For legacy ONCE, export and verify your applications before restoring them. Once the blockers are resolved, run `omarchy migrate docker` to transfer the remaining workloads and switch engines.

If the transfer paused before Podman TUI was installed, `Super + Shift + D` shows how to resume it. The shortcut does not switch engines or move your data.

The automatic transfer stays rootless and uses only the local engines. It never silently retries with sudo, grants additional capabilities, disables confinement or weakens host permissions to make a container start. It does not transfer every cached image, unused volume, GPU worker, CI runner, or persistent BuildKit builder. A familiar database name does not make a custom configuration safe to migrate automatically.

For a custom transfer, inventory all containers, images, volumes and networks first, including stopped containers and unattached volumes. Keep the original image versions and writable layers, mount options, health checks, resource limits, network aliases, and running/stopped state. Transfer volume contents only while their writers are stopped; preserve and verify metadata as well as file contents. Do not let a newer project Compose file implicitly upgrade an old database's major version.

Privileged Docker-in-Docker runners may need rootful Podman; rootless and rootful stores are separate. NVIDIA workloads require the NVIDIA Container Toolkit's CDI devices and a real GPU test. A persistent BuildKit daemon can use the optional `buildkit` client through `sudo buildctl --addr=podman-container://CONTAINER ...`; Podman's `buildx` compatibility does not cover every Docker Buildx workflow. Enable startup for these custom services deliberately and verify it after reboot.

Retained Docker data is a recovery checkpoint, not a synchronized backup. After Podman accepts new writes, preserve those writes before rolling back. Root filesystem snapshots may exclude your home directory and its rootless containers. Keep application backups and recovery copies until you have verified the migrated workloads and reboot behavior.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) is `gh`, for working with repositories, issues, and pull requests from the terminal. _Setup > Git_ installs it when you choose to sign in to GitHub there: it opens GitHub's new token page with your computer's name and the right scopes filled in, so you only generate the token and paste it back. Or install it on its own from _Install > CLI > GitHub_. Then `gh repo clone org/repo` clones a repository; run `gh --help` to explore its commands.

[Lazygit](29-tuis.md#lazygit) is preinstalled for working with Git itself.
