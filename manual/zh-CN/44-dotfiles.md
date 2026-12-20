# 配置文件（Dotfiles）

Omarchy 的几乎所有内容都设置在纯文本文件中，而更改你的设置就意味着编辑其中某个文件。在 Linux 上，这些文件被称为 dotfiles，因为它们位于名称以点开头的隐藏文件夹中。有两个位置需要了解：

- `~/.config` 存放你的文件，供你进行更改。更新不会动它们，除非在极少数情况下，更新必须将某个配置恢复为原始版本，而那时你的版本会以 `.bak.<timestamp>` 文件的形式保留在它旁边。
- `/usr/share/omarchy` 存放 Omarchy 自己的默认设置。不要编辑这些文件：它们属于 Omarchy 软件包，所以你的更改只会在下一次更新时被直接覆盖。要更改默认值，请改为在 `~/.config` 中覆盖它的值。

最简单的入口是 Omarchy 菜单（`Super + Space`）：_设置 > 键盘 > 快捷键绑定_、_设置 > 输入_ 和 _设置 > 配置 > [file]_ 会在你的编辑器中打开关键配置（新安装默认是 Plain，4.6 之前安装的机器上是 Neovim；在 _设置 > 默认值 > 编辑器_ 下更改它）。当你以这种方式编辑文件时，关闭编辑器后，所有需要重启的内容都会为你自动重启。

### 关键文件

| 文件                  | 用途              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hyprland 的主配置文件。加载 Omarchy 默认设置以及下面的你的覆盖文件。[了解有关 Hyprland 配置的更多信息](https://wiki.hypr.land/Configuring/)。  |
| `~/.config/hypr/bindings.lua` | 你的自定义快捷键以及对默认值的覆盖。 |
| `~/.config/hypr/monitors.lua` | 显示器面板未涵盖的显示器设置，如旋转、额外模式或保持某个显示器关闭。 |
| `~/.config/hypr/input.lua` | 控制你的键盘布局、鼠标和触控板设置。 |
| `~/.config/hypr/looknfeel.lua` | 控制间隙、边框、动画以及其余的外观。 |
| `~/.config/hypr/autostart.lua` | 控制随会话启动的额外进程。 |
| `~/.config/omarchy/shell.json` | 控制 Omarchy shell：栏的位置、布局和小组件，以及屏幕保护程序、锁定和空闲计时。 |
| `~/.config/foot/foot.ini` | 控制你的终端（foot 是默认终端）。 |
| `~/.XCompose` | 定义你的快捷 emoji 和姓名和电子邮件自动补全。更改后务必运行 `omarchy restart xcompose`。 |

如果你最终为了调整自己的设置做了很多更改，最好备份所有这些 dotfiles。[Stow 是完成这件事的绝佳方式](https://www.youtube.com/watch?v=NoFiYOqnC4o)。

### 恢复为默认设置

如果你把自己的配置搞得一团糟，有三个级别的撤销方法，从温和到激烈：

| 操作 | 方法 | 作用 |
| --- | --- | --- |
| 一个配置 | Omarchy 菜单中的 _更新 > 配置_ | 将你选择的配置重置为 Omarchy 的默认值 |
| 所有配置 | `omarchy reinstall configs` | 将每个配置重置为默认值 |
| 配置和软件包 | `omarchy reinstall` | 重新安装所有默认的 Omarchy 软件包，将你切换到 stable 渠道（Apple Silicon 上为 edge），降级任何过新的软件包，并重置所有配置文件 |

这三种方式都会覆盖它们所重置的配置中你自己的更改，所以请先复制你想保留的任何内容。

如果问题来自更新而不是你自己的编辑，请改为[回滚到某个快照](48-system-snapshots.md)。

### 更改快捷键

你可以从 `~/.config` 更改几乎每一个默认值，比如默认快捷键。编辑 `~/.config/hypr/bindings.lua`，例如，将 [Obsidian](https://obsidian.md/) 替换为 [Joplin](https://joplinapp.org/)（使用 `omarchy pkg add joplin-bin` 安装）：

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` 会先移除现有绑定，然后再添加它的替代绑定。它接受与 `o.bind` 相同的参数，包括启动辅助函数和绑定选项。使用 `o.bind` 添加绑定，或使用 `hl.unbind` 移除一个绑定而不替换它。

### 随会话启动你自己的应用

如果你想让某个东西在每次登录时运行，比如同步守护进程、聊天应用或你自己的脚本，把它放进 `~/.config/hypr/autostart.lua`：

```lua
o.launch_on_start("my-service")
```

这样会将该命令作为会话的一部分启动，所以当你再次注销时，它会被妥善清理。

### 添加你自己的 shell 导出变量、函数和别名

Omarchy 自带了一堆顺手好用的别名和实用的函数，但想要添加你自己的也非常常见。在 `~/.bashrc` 中添加别名、函数和导出变量。此文件在更新时不会被覆盖。如果你想更改任何 Omarchy 默认设置，你也可以安全地在这里进行。

### 为桌面设置环境变量

整个桌面都应该能看到的变量，包括图形应用，应放在 `~/.config/uwsm/env.d/` 下的文件中。Omarchy 会话辅助程序会在启动 Hyprland 之前读取这些 Bash 文件。编辑它们时，请保持一个可用的终端处于打开状态。要禁用某个覆盖项，请将其移出 `env.d`。如果某项更改导致无法登录，请参阅[登录恢复](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen)。

### 添加你自己的菜单条目

可以通过编辑 `~/.config/omarchy/extensions/omarchy-menu.jsonc`，为 Omarchy 菜单（`Super + Space`）扩展你自己的条目。条目以点分 id 为键，而 id 决定了它们在树中的位置，所以 `personal` 会出现在根菜单上，而 `personal.notes` 会出现在它内部：

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

重用现有 id，你就会覆盖那一行，而不是添加新的一行。该文件随附了所有可用字段，并以注释形式记录了它们的说明。

### 在系统事件时运行脚本

Omarchy 会在少数几个时刻触发钩子，你可以将自己的脚本挂到它们上面。它们位于 `~/.config/omarchy/hooks/<event>.d/` 中，每个事件一个目录，其中每个不以 `.sample` 结尾的文件都会在事件发生时以 bash 运行，身份为你的用户：

| 事件 | 运行时间 |
| ----- | ------------ |
| `post-boot` | 桌面刚刚启动后 |
| `post-update` | 在 `omarchy update` 接近尾声时，在软件包、迁移和服务重启之后，在 mise 工具更新之前 |
| `pre-refresh-pacman` | 在 `omarchy refresh pacman` 重新同步软件包配置之后，在它更新软件包之前；渠道切换会在同一次刷新步骤中运行它 |
| `theme-set` | 主题更改之后（主题名称位于 `$1`） |
| `font-set` | 字体更改之后（字体名称位于 `$1`） |
| `battery-low` | 电池电量变低时（百分比位于 `$1`） |

这些目录中的每一个都已经包含一个 `.sample` 文件，展示了钩子的结构。从名称中去掉 `.sample` 即可让它开始工作。要安装你在别处编写的脚本，请使用 `omarchy hook install post-boot ~/my-hook`，它会将脚本复制进去并使其可执行。

关于软件包钩子的两点说明：

- `pre-refresh-pacman` 是放自定义仓库或 `IgnorePkg` 行的地方，因为它在软件包事务之前运行。
- 使用 `sudo` 的钩子不会再次要求你输入密码：`post-update` 在 `omarchy update` 的 sudo 授权仍有效时运行，而 `pre-refresh-pacman` 在 `omarchy refresh pacman` 自身刚使用过 sudo 之后运行。

### 直接改造 Omarchy 本身

听着，这是你的电脑。你想对它做什么都行。但如果你执意要更改 Omarchy 的内部文件，不要编辑 `/usr/share/omarchy`。改为通过 _更新 > 渠道 > Dev_ 切换到 dev 渠道。那会将 Omarchy 链接到 `~/omarchy` 中的一份源代码 git 检出，你可以随心所欲地自由更改。这里没人会来对你指手画脚！
