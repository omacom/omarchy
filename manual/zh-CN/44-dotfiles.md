# 配置文件 (Dotfiles)

Omarchy 的几乎一切都设置在纯文本文件中，更改你的设置就意味着编辑其中一个文件。在 Linux 上，这类文件称为 dotfiles，因为它们位于名称以点开头的隐藏文件夹中。你需要知道两个位置：

- `~/.config` 存放你的文件，供你进行更改。更新不会动它们，只有在极少数情况下，更新不得不把某个配置恢复为原始版本时除外，那时你的版本会作为 `.bak.<timestamp>` 文件保留在它旁边。
- `/usr/share/omarchy` 存放 Omarchy 自己的默认值。别编辑这些：它们属于 Omarchy 软件包，所以你的更改在下次更新时只会被直接覆盖。要更改默认值，请改为在 `~/.config` 中覆盖它的值。

最简单的入口是 Omarchy 菜单 (`Super + Space`)：_设置 > 键盘 > 快捷键绑定_、_设置 > 输入_ 和 _设置 > 配置 > [file]_ 会在你的编辑器中打开关键配置（新安装使用 Plain，4.6 之前安装的机器使用 Neovim；在 _设置 > 默认值 > 编辑器_ 下更改它）。当你以这种方式编辑文件时，关闭编辑器后，任何需要重启的东西都会为你自动重启。

### 关键文件

| 文件                  | 用途              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hyprland 的主配置。加载 Omarchy 默认值以及下面的你的覆盖文件。[了解有关 Hyprland 配置的更多信息](https://wiki.hypr.land/Configuring/)。  |
| `~/.config/hypr/bindings.lua` | 你自己的热键以及对默认值的覆盖。 |
| `~/.config/hypr/monitors.lua` | 显示器面板未涵盖的显示器设置，例如旋转、额外模式或关闭某个显示器。 |
| `~/.config/hypr/input.lua` | 控制你的键盘布局、鼠标和触控板设置。 |
| `~/.config/hypr/looknfeel.lua` | 控制间距、边框、动画以及外观的其他方面。 |
| `~/.config/hypr/autostart.lua` | 控制随会话启动的额外进程。 |
| `~/.config/omarchy/shell.json` | 控制 Omarchy shell：栏位置、布局和小部件，以及屏保、锁屏和空闲计时。 |
| `~/.config/foot/foot.ini` | 控制你的终端（foot 是默认终端）。 |
| `~/.XCompose` | 定义你的快捷访问 emoji 以及姓名/电子邮件自动补全。更改后务必运行 `omarchy restart xcompose`。 |

如果你最后为了调整自己的设置做了很多更改，最好备份所有这些 dotfiles。[Stow 是完成这件事的好方法](https://www.youtube.com/watch?v=NoFiYOqnC4o)。

### 重置为默认值

如果你把自己的配置搞得一团糟，有三个级别的撤销，从轻微到彻底：

| 什么 | 怎么做 | 它会做什么 |
| --- | --- | --- |
| 一个配置 | Omarchy 菜单中的 _更新 > 配置_ | 把你选择的配置重置为 Omarchy 的默认值 |
| 所有配置 | `omarchy reinstall configs` | 把每个配置都重置为默认值 |
| 配置和软件包 | `omarchy reinstall` | 重新安装所有默认的 Omarchy 软件包，把你放到 stable 频道（Apple Silicon 上为 edge），降级任何太新的软件包，并重置所有配置文件 |

这三者都会覆盖你对它们所重置配置的自有更改，所以先复制任何你想保留的东西。

如果问题来自更新，而不是你自己的编辑，请改为[回滚到快照](48-system-snapshots.md)。

### 更改热键

你几乎可以从 `~/.config` 更改每个默认值，例如默认热键。编辑 `~/.config/hypr/bindings.lua`，比如把 [Obsidian](https://obsidian.md/) 换成 [Joplin](https://joplinapp.org/)（用 `omarchy pkg add joplin-bin` 安装）：

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` 会在添加替代绑定之前删除现有的绑定。它接受与 `o.bind` 相同的参数，包括启动辅助函数和绑定选项。用 `o.bind` 添加绑定，或用 `hl.unbind` 删除一个绑定而不替换它。

### 随会话启动你自己的应用

如果你想让某个东西在每次登录时运行，例如同步守护进程、聊天应用或你自己的脚本，把它放到 `~/.config/hypr/autostart.lua` 中：

```lua
o.launch_on_start("my-service")
```

那会把该命令作为会话的一部分启动，所以当你再次注销时它会被正确清理。

### 添加你自己的 shell 导出、函数和别名

Omarchy 自带了一堆符合人体工程学的别名和有用的函数，但想添加你自己的也很常见。在 `~/.bashrc` 中添加别名、函数和导出。此文件不会在更新时被覆盖。如果你想更改任何 Omarchy 默认值，你也可以安全地在这里做。

### 为桌面设置环境变量

整个桌面都应该能看到、而不只是你的终端能看到的变量，属于 `~/.config/uwsm/env.d/` 下的文件（UWSM 是启动桌面的会话管理器）。这些文件在你的桌面启动之前运行，所以其中一个文件里的 shell 错误就可能把你送回登录界面。编辑它们时请保持一个可用的终端处于打开状态。要禁用一个覆盖，请把它移出 `env.d`。如果更改导致无法登录，请参阅[登录恢复](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen)。

### 添加你自己的菜单条目

Omarchy 菜单 (`Super + Space`) 可以通过编辑 `~/.config/omarchy/extensions/omarchy-menu.jsonc` 来扩展，添加你自己的行。条目以点分 id 为键，而 id 决定它们在树中的位置，所以 `personal` 会显示在根菜单上，而 `personal.notes` 会显示在它里面：

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

重用现有 id，你就会覆盖那一行，而不是添加新的一行。该文件自带以注释形式记录的所有可用字段。

### 在系统事件时运行脚本

Omarchy 在少数几个时刻触发 hooks，你可以把你自己的脚本挂在它们上面。它们位于 `~/.config/omarchy/hooks/<event>.d/` 中，每个事件一个目录，当事件发生时，其中每个不以 `.sample` 结尾的文件都会以 bash 以你的用户身份运行：

| 事件 | 何时运行 |
| ----- | ------------ |
| `post-boot` | 桌面刚启动之后 |
| `post-update` | 在 `omarchy update` 接近结束时，在软件包、迁移和服务重启之后，在 mise 工具更新之前 |
| `pre-refresh-pacman` | 在 `omarchy refresh pacman` 重新同步软件包配置之后，在它更新软件包之前；频道切换会在同一次刷新步骤中运行它 |
| `theme-set` | 主题更改后（主题名称在 `$1` 中） |
| `font-set` | 字体更改后（字体名称在 `$1` 中） |
| `battery-low` | 电池电量低时（百分比在 `$1` 中） |

这些目录中的每一个都已经包含一个 `.sample` 文件，展示了一个 hook 的结构。从名称中去掉 `.sample` 即可让它开始工作。要安装你在别处编写的脚本，请使用 `omarchy hook install post-boot ~/my-hook`，它会把脚本复制进来并使其可执行。

关于软件包 hooks 的两点说明：

- `pre-refresh-pacman` 是放置自定义仓库或 `IgnorePkg` 行的地方，因为它在软件包事务之前运行。
- 使用 `sudo` 的 hook 不会再次要求你输入密码：`post-update` 在 `omarchy update` 的 sudo 授权仍然有效时运行，而 `pre-refresh-pacman` 在 `omarchy refresh pacman` 自己刚使用过 sudo 之后运行。

### 直接动手改 Omarchy 本身

听着，这是你的电脑。你想对它做什么都可以。但如果你坚持要更改 Omarchy 的内部文件，别编辑 `/usr/share/omarchy`。改为通过 _更新 > 频道 > Dev_ 切换到 dev 频道。那会把 Omarchy 链接到 `~/omarchy` 中的源代码 git 检出，你可以随心所欲地更改它。没人能管你！
