# Development Tools

Omarchy is made for programming. This chapter covers the editors, language environments, Docker, and Git tools that are either installed already or one pick away in the Omarchy menu.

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

## Docker

[Docker](https://www.docker.com/) hardly needs any introduction. It allows you to run isolated containers, and Omarchy installs everything needed to run it well, including Docker itself and [Docker Compose](https://docs.docker.com/compose/).

Development containers run in a rootless Docker daemon owned by your account. Plain `docker`, `docker compose`, `docker buildx`, and the `d` alias use it without `sudo` or membership in the root-equivalent `docker` group. If you install Lazydocker, `Super + Shift + D` opens it on the same daemon. The [Windows VM](24-windows-vm.md) needs hardware access and uses a separate system daemon behind an authorization prompt.

For projects that mount `/var/run/docker.sock`, use `${XDG_RUNTIME_DIR}/docker.sock` as the host source and keep the path the application expects inside its container. `DOCKER_HOST` selects the client endpoint but doesn't rewrite Compose mounts. Give only trusted applications access: the socket lets them act as your account. Test an actual container operation, not just the application's health check.

On upgrade, Omarchy moves compatible running or never-started containers and their private named volumes together. It leaves the system copies stopped for recovery. If any workload needs manual handling, like a Compose project with its own network, Omarchy leaves the transfer pending without holding up other updates. Even Compose's default network has service names and aliases that the plain Docker bridge can't reproduce.

Use `sudo docker ps -a` to inspect the old store. Before cutover, Lazydocker and the database installer also ask for authorization to use it. Back up the project and its volumes, use its original Compose file to migrate it explicitly, and verify the data and service connections before retiring the old project. Run `omarchy-migrate` again to finish. If a transfer was interrupted after a destination might have started, inspect both stores before starting either copy.

You can set up the common databases for local development in Docker using _Install > Development > Docker DB_ in the Omarchy menu.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) is `gh`, for working with repositories, issues, and pull requests from the terminal. _Setup > Git_ installs it when you choose to sign in to GitHub there: it opens GitHub's new token page with your computer's name and the right scopes filled in, so you only generate the token and paste it back. Or install it on its own from _Install > CLI > GitHub_. Then `gh repo clone org/repo` clones a repository; run `gh --help` to explore its commands.

[Lazygit](29-tuis.md#lazygit) is preinstalled for working with Git itself.
