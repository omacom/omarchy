# 开发工具

Omarchy 就是为编程而打造的。本章涵盖那些已经安装好、或者在 Omarchy 菜单中点一下就能装上的编辑器、语言环境、Docker 和 Git 工具。

## 替代编辑器

在新安装中，Omarchy 默认搭载 [Plain](20-guis.md#plain) 作为编辑器，并预装了 [Neovim](30-neovim.md)，但如果你想要更主流、更熟悉一点的选择，打开 Omarchy 菜单 (`Super + Space`)，查看 _Install > Editor_ 下的选项：VSCode、Grok Build（原 Cursor）、Zed、Sublime Text、Helix、Vim 和 Emacs。

如果你没找到想要的，查看 _Install > Package_ 看看有没有对应的 Arch 软件包，如果没有，再试试 _Install > AUR_ 查看 AUR，也就是 Arch User Repository 中由社区制作的软件包。参见[其他软件包](17-other-packages.md)。

原版 `vi` 编辑器也开箱即用。在终端中运行 `vi filename` 即可编辑文件。

`VSCode`、`Grok Build`、`VSCodium` 和 `Helix` 提供主题匹配功能。

你可以在 _Setup > Defaults > Editor_ 下设置系统范围的默认编辑器。

## 环境

Omarchy 支持通过 Omarchy 菜单 (`Super + Space`) 中的 _Install > Development_ 部分设置一整套开发环境。你当然能找到 _Ruby on Rails_，还有 JavaScript 的三大主要运行时（Node.js、Bun、Deno），以及 Laravel 和 Symfony 等流行的 PHP 框架。哦，还有 Go、Rust、Python、Java、Elixir（附带 Phoenix）、.NET、OCaml、Zig、Clojure 和 Scala。选择非常丰富！

这些环境中的大多数都由 [Mise](https://mise.jdx.dev/) 管理。它是一个让你可以在同一台机器上安装和运行某个编程语言多个版本的工具。它有点像 Ruby 的 rbenv 或 rvm、Python 的 virtualenv，但它适用于许多不同的环境。

例如，要自己安装 Ruby，你可以运行 `mise use -g ruby`，这会安装 Ruby 并将其设为全局默认版本。或者，如果你的项目有一个 `.ruby-version` 文件，你只需在该项目的根目录运行 `mise i` 即可。

Mise 只管理你从 _Install > Development_ 设置的运行时，或者你自己用 `mise use` 设置的运行时；Omarchy 本身不会通过它安装任何东西。`omarchy update` 会在更新 Omarchy 其他部分的同时更新它们，而 `mup` 别名则只更新由 Mise 管理的工具。

## 预装的 CLI 工具

`uv`、Node.js 和 `playwright-cli`（供智能体使用已安装的 Chrome 来驱动浏览器）作为软件包预装，`omarchy update` 会让它们与系统的其他部分保持最新。[Hunk](https://github.com/modem-dev/hunk) 以及 GitHub、Basecamp、Cloudflare 和 HEY 的 CLI 在 _Install > CLI_ 下点一下就能安装，[编程智能体](32-ai.md) 则在 _Install > AI > CLI_ 下。

## Docker

[Docker](https://www.docker.com/) 几乎不需要介绍。它能让你运行隔离的容器，Omarchy 安装了良好运行它所需的一切，包括 Docker 本身和 [Docker Compose](https://docs.docker.com/compose/)。

在命令行中，你需要用 `sudo` 运行 Docker：`sudo docker ps`、`sudo docker compose up`。与 Docker 通信的图形工具，例如 [Windows VM](24-windows-vm.md)，会在需要时请求授权。

这是因为默认情况下，你的用户*不*在 `docker` 组中。这个组实际上等同于无密码 root：组内任何成员都可以 `docker run -v /:/host` 并接管整台机器，因此以你的身份运行的单个恶意脚本或依赖，否则便只差一条命令就能拿到 root 权限。

如果你想要不用 `sudo` 运行 Docker 的便利，并理解其中的取舍，可以从 _Setup > Security > Sudoless Docker_ 启用它（或运行 `omarchy setup security sudoless docker`），它会在显示警告后将你加入 `docker` 组。之后，普通的 `docker` 和 `d` 别名就能不带 `sudo` 使用了。

你可以使用 Omarchy 菜单中的 _Install > Development > Docker DB_，在 Docker 中设置用于本地开发的常用数据库。

## GitHub CLI

[GitHub CLI](https://cli.github.com/) 就是 `gh`，用于在终端中处理仓库、issue 和 pull request。当你在 _Setup > Git_ 中选择登录 GitHub 时，它会安装它：它会打开 GitHub 的新建 token 页面，并已填好你的计算机名称和正确的 scopes，因此你只需生成 token 并将其粘贴回来。或者从 _Install > CLI > GitHub_ 单独安装它。之后，`gh repo clone org/repo` 会克隆一个仓库；运行 `gh --help` 探索其命令。

[Lazygit](29-tuis.md#lazygit) 已预装，用于处理 Git 本身。
