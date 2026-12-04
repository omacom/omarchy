# 开发工具

## 替代编辑器

Omarchy 在新安装中默认搭载 Plain 作为编辑器，并预装了 [Neovim](https://neovim.io/)，但如果你想要更主流、更熟悉一点的东西，可以运行 Omarchy Menu（`Super + Space`），查看 _Install > Editor_ 下的选项。那里列出了 VSCode、Grok Build（原 Cursor）、Zed、Sublime Text、Helix、Vim 和 Emacs。如果没找到你想要的，可以看看 _Install > Package_，确认它是否在某个 Arch 软件包中（如果不在，可以试试 _Install > AUR_ 查看 AUR）。

原版 `vi` 编辑器也开箱即用。运行 `vi filename` 即可在终端中编辑文件。

`VSCode`、`Grok Build`、`VSCodium` 和 `Helix` 提供主题匹配功能。

你可以在 `Setup > Defaults > Editor` 下设置系统范围的默认编辑器。

## 环境

Omarchy 支持通过 Omarchy Menu（`Super + Space`）的 _Install > Development_ 部分设置一整套开发环境。你当然能找到 _Ruby on Rails_，还有 JavaScript 的三大主要运行时（Node.js、Bun、Deno），以及 Laravel 和 Symfony 等流行的 PHP 框架。哦，还有 Go、Rust、Python、Java、Elixir（附带 Phoenix）、.NET、OCaml、Zig、Clojure 和 Scala。选择真的非常丰富！

这些环境大多由 [Mise](https://mise.jdx.dev/) 管理。这是一个让你在同一台机器上安装并运行同一编程语言的多个版本的工具。它就像 Ruby 的 rbenv 或 rvm，或是 Python 的 virtualenv，但它适用于许多不同的环境。

例如，要安装 Ruby，你可以运行 `mise use -g ruby`，这会同时安装 Ruby 并将其设为全局默认版本。或者，如果你的项目有 .ruby-version 文件，你只需在该项目的根目录运行 `mise i` 即可。

## 预装的 CLI 工具

`uv`、Node.js 和 `playwright-cli`（供智能体驱动浏览器，使用已安装的 Chrome）作为软件包预装，`omarchy update` 会让它们与系统的其余部分一起保持最新。[Hunk](https://github.com/modem-dev/hunk) 以及 GitHub、Basecamp、Cloudflare 和 HEY 的 CLI 只需在 _Install > CLI_ 下点一下即可安装，[编程智能体](17-ai.md) 则在 _Install > AI > CLI_ 下。

mise 只管理你从 _Install > Development_ 设置的运行时；Omarchy 本身不会通过它安装任何东西。运行 `omarchy update` 可将它们与 Omarchy 的其余部分一起更新；`mup` 别名只更新由 mise 管理的工具。要将另一个工具添加到你自己的配置中，请使用 `mise use -g <tool>`。

## Docker

[Docker](https://www.docker.com/) 几乎无需介绍。它允许你运行隔离的容器，Omarchy 安装了良好运行它所需的一切，包括 Docker 本身和 [Docker Compose](https://docs.docker.com/compose/)。

默认情况下，你的用户*不*在 `docker` 组中。该组实际上等同于免密 root——组中的任何东西都可以 `docker run -v /:/host` 并接管机器——因此，只要有一个以你的身份运行的恶意脚本或依赖项，原本只需一条命令就能拿到 root。所以在命令行中，你需要用 `sudo` 运行 Docker（`sudo docker ps`、`sudo docker compose up`），而与守护进程通信的图形工具——Windows VM——会在需要时请求授权。如果你想重新获得免 sudo 设置的便利并理解其中的取舍，可以从 **Setup > Security > Sudoless Docker** 启用它（或运行 `omarchy-setup-security-sudoless-docker`），它会在显示警告后将你添加到 `docker` 组；之后，普通的 `docker` 和 `d` 别名无需 `sudo` 即可再次使用。

你可以使用 Omarchy 菜单中的 _Install > Development > Docker DB_ 在 Docker 中设置用于本地开发的常用数据库。

## GitHub CLI

[GitHub CLI](https://cli.github.com/) 即 `gh`，用于从终端处理仓库、issue 和 pull request。当你在 _Setup > Git_ 中选择登录 GitHub 时，它会安装该工具：它会打开 GitHub 的新建令牌页面，并已填入你的计算机名称和正确的权限范围，因此你只需生成令牌并粘贴回来。也可以从 _Install > CLI > GitHub_ 单独安装它。然后，`gh repo clone org/repo` 可克隆一个仓库；运行 `gh --help` 探索它的命令。

[Lazygit](https://github.com/jesseduffield/lazygit) 已预装，用于处理 Git 本身。
