# 开发工具

Omarchy 就是为编程而生的。本章介绍已经安装好的编辑器、语言环境、Docker 和 Git 工具，以及在 Omarchy 菜单中点一下就能安装的那些。

## 替代编辑器

Omarchy 在新安装中默认自带 [Plain](20-guis.md#plain)，并预装了 [Neovim](30-neovim.md)，但如果你想要更主流、更熟悉一点的东西，打开 Omarchy 菜单（`Super + Space`），看看 _Install > Editor_ 下的选项：VSCode、Grok Build（原 Cursor）、Zed、Sublime Text、Helix、Vim 和 Emacs。

如果你没有找到想要的，看看 _Install > Package_ 里有没有对应的 Arch 软件包，如果没有，再试试 _Install > AUR_，查看 AUR，也就是社区制作软件包的 Arch User Repository。参见[其他软件包](17-other-packages.md)。

原版 `vi` 编辑器也开箱可用。在终端中运行 `vi filename` 即可编辑文件。

`VSCode`、`Grok Build`、`VSCodium` 和 `Helix` 都提供主题匹配。

你可以在 _Setup > Defaults > Editor_ 下设置系统范围的默认编辑器。

## 环境

Omarchy 支持通过 Omarchy 菜单（`Super + Space`）中的 _Install > Development_ 区域设置一大堆开发环境。你当然能找到 _Ruby on Rails_，还有 JavaScript 的三大运行时（Node.js、Bun、Deno），以及 Laravel 和 Symfony 这类流行的 PHP 框架。哦，还有 Go、Rust、Python、Java、Elixir（带 Phoenix）、.NET、OCaml、Zig、Clojure 和 Scala。选择非常丰富！

这些环境多数由 [Mise](https://mise.jdx.dev/) 管理。这个工具让你在同一台机器上安装和运行多个版本的编程语言。它就像 Ruby 的 rbenv 或 rvm，或者 Python 的 virtualenv，但它适用于一大堆不同的环境。

比如你想自己安装 Ruby，你可以运行 `mise use -g ruby`，这会同时安装 Ruby 并将其设为全局默认版本。或者，如果你的项目里有 `.ruby-version` 文件，你只需在该项目的根目录运行 `mise i`。

Mise 只管理你从 _Install > Development_ 设置的运行时，或者你自己用 `mise use` 设置的运行时；Omarchy 本身不会通过它安装任何东西。`omarchy update` 会随 Omarchy 其余部分一起更新它们，而 `mup` 别名则只更新由 Mise 管理的工具。

## 预装的 CLI 工具

`uv`、Node.js 和 `playwright-cli`（供 agent 使用已安装的 Chrome 来驱动浏览器）已作为软件包安装好，`omarchy update` 会使它们与系统其余部分一起保持更新。[Hunk](https://github.com/modem-dev/hunk) 以及 GitHub、Basecamp、Cloudflare 和 HEY 的 CLI 都在 _Install > CLI_ 下点一下即可安装，而[编程 agent](32-ai.md) 则在 _Install > AI > CLI_ 下。

## Docker

[Docker](https://www.docker.com/) 几乎无需介绍。它让你运行隔离的容器，而 Omarchy 会安装好好运行它所需的一切，包括 Docker 本身和 [Docker Compose](https://docs.docker.com/compose/)。

在命令行中，你用 `sudo` 运行 Docker：`sudo docker ps`、`sudo docker compose up`。与 Docker 通信的图形工具，比如 [Windows VM](24-windows-vm.md)，会在需要时请求授权。

这是因为你的用户默认*不在* `docker` 组中。这个组实际上等同于免密 root：组中的任何东西都可以执行 `docker run -v /:/host` 并接管机器，所以一个以你的身份运行的流氓脚本或依赖，离 root 否则就只差一条命令。

如果你想要不用 `sudo` 运行 Docker 的便利并理解其中的取舍，可以从 _Setup > Security > Sudoless Docker_ 启用它（或运行 `omarchy security sudoless docker`），它会在警告后将你加入 `docker` 组。然后普通的 `docker` 和 `d` 别名就无需 `sudo` 即可使用。

你可以使用 Omarchy 菜单中的 _Install > Development > Docker DB_ 在 Docker 中设置本地开发常用的数据库。

## GitHub CLI

[GitHub CLI](https://cli.github.com/) 就是 `gh`，用于从终端处理仓库、issue 和 pull request。当你在 _Setup > Git_ 中选择登录 GitHub 时，它会安装它：它会打开 GitHub 的新 token 页面，并填好你计算机的名称和正确的 scopes，所以你只需生成 token 并粘贴回来。或者从 _Install > CLI > GitHub_ 单独安装它。然后 `gh repo clone org/repo` 会克隆一个仓库；运行 `gh --help` 来探索它的命令。

[Lazygit](29-tuis.md#lazygit) 已预装，用于处理 Git 本身。
