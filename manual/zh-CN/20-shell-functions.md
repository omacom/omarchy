# Shell 函数

Omarchy 附带了一组 shell 函数，用于简化常见任务，并封装复杂的参数调用。

## 压缩

- `compress [file/dir]`：从文件/目录创建一个 tar.gz 归档。
- `decompress [file.tar.gz]`：展开一个 tar.gz 文件。

## 驱动器

- `iso2sd [image.iso]`：使用引用的 iso 文件创建一个可启动的 SD 卡驱动器，并以交互方式选择驱动器。
- `format-drive [device] [name]`：将整个磁盘格式化为单个 exFAT 分区（在 Windows 和 macOS 上同样可用）。不带参数运行它，查看可用的驱动器。一定要小心！

## 开发布局

用于 tmux 的即时多窗格开发布局：

- `tdl [ai]`：创建一个包含你的编辑器、一个 AI agent 和一个终端的 Tmux Dev Layout。使用 agent 别名，例如用 `tdl c` 表示 opencode，或用 `tdl cx` 表示 Claude Code；也可以传入第二个 agent 来同时运行两者，例如 `tdl c cx`。在 _Setup > Defaults > Editor_ 下设置一个像 Neovim 这样的终端编辑器，即可在左侧窗格中获得它；Plain 会在自己的窗口中打开。
- `tds`：创建一个包含 Neovim、差异监视（通过 `hunk diff --watch`）、终端和 opencode 的 Tmux Dev Square。请先从 _Install > CLI_ 安装 Hunk，并从 _Install > AI > CLI_ 安装 OpenCode。
- `tdlm [ai]`：为当前目录中的每个子目录创建一个 `tdl` 窗口。
- `tsl [count] [command]`：创建一组以网格方式平铺的窗格，全部运行同一个命令（非常适合 AI agents）。

相同的布局也适用于 Herdr，分别为 `hdl`、`hds`、`hdlm` 和 `hsl`。

## Git 工作树

- `ga [branch]`：在当前仓库旁边创建一个新的工作树和分支，并跳转进去。
- `gd`：移除当前工作树及其分支（会先要求确认）。

## Rsync 监视器

- `rsw [source] [destination]`：启动一个后台监视器，每当任何内容发生变化时，就将源通过 rsync 同步到目标。目标可以是远程主机，例如 `rsw ~/Work/app nyc-dev:Work/app`。
- `lsw`：列出所有活跃的监视器。
- `dsw`：停止所有活跃的监视器。

## SSH 端口转发

非常适合针对远程机器进行带有 localhost 安全上下文权限的 Web 开发。

- `fip`：通过 SSH 将远程主机上的一个或多个端口转发到 localhost。
- `dip`：断开一个或多个已转发的端口。
- `lip`：列出所有活跃的 SSH 端口转发。

假如你在一台可以通过 `nyc-dev` 访问的机器上启动了一个运行在端口 `3000` 上的开发服务器，那么你可以运行 `fip nyc-dev 3000` 来转发该端口，这样 `localhost:3000` 实际上就能访问到 `nyc-dev:3000`，而且无需 SSL 证书，即可建立测试 web sockets 等功能所需的安全上下文。

## SSH 重新连接

`ssh` 本身被包装在一个函数中：如果连接在远程 tmux、Herdr 或编辑器占用终端时中断，它会清理终端；当交互会话掉线时，它还会自动重新连接（Ctrl-C 可停止重试循环）。
