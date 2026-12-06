# Shell 函数

Omarchy 附带一组 Shell 函数：你在终端中输入的简短命令，可简化常见任务，并封装复杂的参数调用。

## 压缩

- `compress [file/dir]`：从文件/目录创建一个 tar.gz 归档。
- `decompress [file.tar.gz]`：展开一个 tar.gz 文件。

## 驱动器

- `iso2sd [image.iso]`：使用引用的 iso 文件在 SD 卡上创建一个可启动驱动器，并以交互方式选择驱动器。
- `format-drive [device] [name]`：将整个磁盘格式化为单个 exFAT 分区（在 Windows 和 macOS 上同样可用）。不带参数运行它，即可查看可用的驱动器。小心！

## 开发布局

Tmux 的即时多窗格开发布局。有关每个布局的外观，请参阅 [Tmux 布局函数](25-terminal.md#tmux-layout-functions)。

- `tdl [ai]`：创建一个 Tmux Dev Layout，包含你的编辑器、一个 AI agent 和一个终端。使用 agent 别名，例如用 `tdl c` 表示 opencode，或用 `tdl cx` 表示 Claude Code；也可以传入第二个 agent 来同时运行两者，例如 `tdl c cx`。在 _设置 > 默认 > 编辑器_ 下设置一个终端编辑器（如 Neovim），即可将其放在左侧窗格中；Plain 会在自己的窗口中打开。
- `tds`：创建一个 Tmux Dev Square，包含 Neovim、diff 监视（通过 `hunk diff --watch`）、终端和 opencode。请先从 _安装 > CLI_ 安装 Hunk，并从 _安装 > AI > CLI_ 安装 OpenCode。
- `tdlm [ai]`：为当前目录中的每个子目录创建一个 `tdl` 窗口。
- `tsl [count] [command]`：创建一组以网格平铺的窗格，全部运行同一命令（非常适合 AI agent）。

相同的布局也适用于 [Herdr](29-tuis.md#herdr)，命令分别为 `hdl`、`hds`、`hdlm` 和 `hsl`。

## Git 工作树

工作树是同一仓库在独立目录中的第二个检出，因此你可以同时处理两个分支。

- `ga [branch]`：在当前仓库旁边创建一个新的工作树和分支，并跳转进入其中。
- `gd`：删除当前工作树及其分支（会先要求确认）。

## Rsync 监视器

- `rsw [source] [destination]`：启动一个后台监视器，每当有任何变化时，就将源 rsync 到目标。目标可以是远程主机，例如 `rsw ~/Work/app nyc-dev:Work/app`。
- `lsw`：列出所有活动的监视器。
- `dsw`：停止所有活动的监视器。

## SSH 端口转发

非常适合针对远程机器进行具有 localhost 安全上下文特权的 Web 开发。

- `fip`：通过 SSH 将一个或多个端口从远程主机转发到 localhost。
- `dip`：断开一个或多个已转发的端口。
- `lip`：列出所有活动的 SSH 端口转发。

假设你在一台可通过 `nyc-dev` 访问的机器上，在端口 `3000` 启动了一个开发服务器，那么你可以运行 `fip nyc-dev 3000` 来转发该端口，这样 `localhost:3000` 实际上就会到达 `nyc-dev:3000`，但无需 SSL 证书即可建立测试 Web Socket 等功能所需的安全上下文。

## SSH 重新连接

`ssh` 本身被包装在一个函数中：如果连接在远程 Tmux、Herdr 或编辑器占用终端时断开，该函数会清理终端，并在交互式会话断开时自动重新连接（`Ctrl + C` 可停止重试循环）。
