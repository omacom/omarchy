# 配置文件 (Dotfiles)

Omarchy 的几乎一切都设置在纯文本文件中，而更改你的设置意味着编辑其中的某个文件。在 Linux 上，这些文件被称为 dotfiles，因为它们位于名称以点开头的隐藏文件夹中。有两个位置需要了解：

- `~/.config` 保存你的文件，供你进行更改。更新不会动它们，不过在极少数情况下，更新不得不把某个配置恢复为原始版本，此时你的版本会被保留在它旁边，保存为 `.bak.<timestamp>` 文件。
- `/usr/share/omarchy` 保存 Omarchy 自己的默认值。不要编辑这些文件：它们属于 Omarchy 软件包，所以你的更改会在下一次更新时被直接覆盖。要更改默认值，请改为在 `~/.config` 中覆盖它的值。

最简单的入口是 Omarchy 菜单 (`Super + Space`)：_设置 > 键盘 > 快捷键绑定_、_设置 > 硬件 > 输入_ 和 _设置 > 配置 > [file]_ 会在你的编辑器中打开关键配置文件（新安装为 Plain，4.6 之前安装的机器为 Neovim；可在 _设置 > 默认设置 > 编辑器_ 下更改）。当你用这种方式编辑文件时，任何需要重启的内容都会在你关闭编辑器时替你重启。

### 关键文件

| 文件                  | 用途              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hyprland 主配置文件。它会加载 Omarchy 默认配置，以及下面你的覆盖文件。[了解有关 Hyprland 配置的更多信息](https://wiki.hypr.land/Configuring/)。  |
| `~/.config/hypr/bindings.lua` | 你自己的快捷键，以及对默认快捷键的覆盖。 |
| `~/.config/hypr/monitors.lua` | 显示器面板未涵盖的显示器设置，比如旋转、额外模式，或让某个显示器保持关闭。 |
| `~/.config/hypr/input.lua` | 控制你的键盘布局、鼠标和触控板设置。 |
| `~/.config/hypr/looknfeel.lua` | 控制间距、边框、动画和其余外观设置。 |
| `~/.config/hypr/autostart.lua` | 控制随会话启动的额外进程。 |
| `~/.config/omarchy/shell.json` | 控制 Omarchy shell：栏位置、布局和小部件，以及屏幕保护程序、锁定和空闲计时。 |
| `~/.config/foot/foot.ini` | 控制你的终端（foot 是默认终端）。 |
| `~/.XCompose` | 定义你的快速访问 emoji 以及姓名/邮箱自动补全。更改后务必运行 `omarchy restart xcompose`。 |

如果你最后为了调整自己的设置做了大量更改，最好备份所有这些 dotfiles。[Stow 是完成这件事的绝佳工具](https://www.youtube.com/watch?v=NoFiYOqnC4o)。

### 恢复为默认设置

如果你把自己的配置弄得一团糟，这里有三个撤销级别，从温和到剧烈：

| 操作 | 方法 | 作用 |
| --- | --- | --- |
| 单个配置 | 在 Omarchy 菜单中选择 _更新 > 配置_ | 将你选择的配置重置为 Omarchy 默认值 |
| 所有配置 | `omarchy reinstall configs` | 将每个配置重置为默认值 |
| 配置和软件包 | `omarchy reinstall` | 重新安装所有默认 Omarchy 软件包，将你切换到 stable 频道（Apple Silicon 上为 edge），降级任何过新的软件包，并重置所有配置文件 |

这三种方式都会覆盖你对它们所重置配置的自有更改，所以请先复制任何你想保留的内容。

如果问题是由更新而不是你的编辑造成的，请改用[回滚到快照](48-system-snapshots.md)。

### 更改热键

你可以在 `~/.config` 中更改几乎每个默认值，比如默认热键。编辑 `~/.config/hypr/bindings.lua`，比如把 [Obsidian](https://obsidian.md/) 替换为 [Joplin](https://joplinapp.org/)（使用 `omarchy pkg add joplin-bin` 安装）：

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` 会先删除现有绑定，再添加它的替代绑定。它接受与 `o.bind` 相同的参数，包括启动辅助函数和绑定选项。使用 `o.bind` 添加绑定，或使用 `hl.unbind` 删除某个绑定而不替换它。

### 让你的应用随会话一起启动

如果你想让某个东西在每次登录时都运行，比如同步守护进程、聊天应用或你自己的脚本，把它放到 `~/.config/hypr/autostart.lua` 中：

```lua
o.launch_on_start("my-service")
```

这会把该命令作为会话的一部分启动，所以当你再次注销时，它会被正确清理。

### 添加你自己的 shell 导出变量、函数和别名

Omarchy 自带了一堆符合人体工学的别名和有用的函数，但想要添加自己的别名也很常见。在 `~/.bashrc` 中添加别名、函数和导出变量。该文件不会在更新时被覆盖。如果你想更改任何 Omarchy 默认值，也可以在这里安全地进行。

### 为桌面设置环境变量

整个桌面（包括图形应用）都应该能看到的变量，应放在 `~/.config/uwsm/env.d/` 下的文件中。Omarchy 会话辅助程序会在启动 Hyprland 之前读取这些 Bash 文件。编辑它们时，请保持一个可用的终端处于打开状态。要禁用某个覆盖，请把它移出 `env.d`。如果某项更改导致无法登录，请参阅[登录恢复](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen)。

### 添加你自己的菜单条目

Omarchy 菜单 (`Super + Space`) 可以通过编辑 `~/.config/omarchy/extensions/omarchy-menu.jsonc`，用你自己的行来扩展。条目以点分 id 为键，而 id 决定了它们在树中的位置，所以 `personal` 会出现在根菜单上，而 `personal.notes` 会出现在它里面：

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

复用现有 id 时，你会覆盖那一行，而不是添加新行。该文件随附了所有可用字段，并以注释形式加以说明。

### 在系统事件时运行脚本

Omarchy 会在少数几个时刻触发 hooks，你可以把自己的脚本挂在它们上面。它们位于 `~/.config/omarchy/hooks/<event>.d/` 中，每个事件对应一个目录，里面每个不以 `.sample` 结尾的文件都会在事件发生时，以 bash 形式、作为你的用户运行：

| 事件 | 运行时机 |
| ----- | ------------ |
| `post-boot` | 桌面启动后立即运行 |
| `post-update` | 在 `omarchy update` 接近结束时运行，在软件包、迁移和服务重启之后，在 mise 工具更新之前 |
| `pre-refresh-pacman` | 在 `omarchy refresh pacman` 重新同步软件包配置之后、更新软件包之前运行；切换频道时会在同一次刷新步骤中运行它 |
| `theme-set` | 主题更改后运行（主题名称位于 `$1` 中） |
| `font-set` | 字体更改后运行（字体名称位于 `$1` 中） |
| `battery-low` | 电池电量低时运行（百分比位于 `$1` 中） |

这些目录中的每一个都已经存放着一个 `.sample` 文件，展示了 hook 的结构。去掉名称中的 `.sample` 后缀就能让它投入工作。要安装你在别处编写的脚本，请使用 `omarchy hook install post-boot ~/my-hook`，它会把脚本复制进去并使其可执行。

关于软件包 hooks 有两点说明：

- `pre-refresh-pacman` 是放置自定义软件仓库或 `IgnorePkg` 行的位置，因为它在软件包事务之前运行。
- 使用 `sudo` 的 hook 不会再次要求你输入密码：`post-update` 在 `omarchy update` 的 sudo 授权仍然有效时运行，而 `pre-refresh-pacman` 在 `omarchy refresh pacman` 刚刚自己使用过 sudo 之后运行。

### 折腾 Omarchy 本身

听着，这是你的电脑。你想对它做什么都可以。但是如果你坚持要更改 Omarchy 的内部文件，别去编辑 `/usr/share/omarchy`。改用 _更新 > 频道 > Dev_ 切换到 dev 频道。那样会把 Omarchy 链接到位于 `~/omarchy` 的源码 git 检出目录，你可以随心所欲地折腾它。这里没人能对你指手画脚！
