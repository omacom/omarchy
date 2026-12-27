# 制作你自己的主题

主题是 `~/.config/omarchy/themes` 中的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会用它为它负责主题化的每一个应用生成相匹配的配置。只要你的主题位于那个文件夹中，它就会出现在主题选择菜单里。

制作主题有三种方法：

- **借助 agent。** 在 agents 面板中选择 _Vibe Studios > 主题_，从应用启动器打开 Theme Studio，或者运行 `omarchy studio theme`，然后描述一种外观、一种氛围或一个地方。在你的 agent 处理主题时，Theme Studio 会把主题绘制成一个桌面。点击桌面可以查看菜单和面板，再点击一次就只能看到壁纸，你可以亲自更改任何颜色或壁纸，满意后按 _应用主题_。勾选 _完整主题_，就能得到一个包含主题所能包含的一切的主题：浅色和深色、窗口圆角、间距和边框、动画、半透明终端、菜单、光标和徽标。_本主题包含的内容_ 会显示一个主题拥有什么，并补上它缺少的东西，所以一个简单的主题以后也能继续扩充。
- **手动制作。** 复制一个现有主题作为基础（到 `/usr/share/omarchy/themes` 中查看），然后尽情调整到你满意为止。
- **使用 Aether。** 随附的 Aether 应用让你能使用一个精美的 GUI 创建新主题，摆弄颜色并搜索背景。通过 `Super + Alt + Space` 从应用网格启动它。

### `colors.toml` 负责主题化哪些内容

你需要调整的主要文件是 `colors.toml`。它定义了用于生成以下配置的颜色集：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏）和 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 几款 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你在制作浅色模式主题，请在你的 `colors.toml` 顶部设置 `mode = "light"`。然后它会自动为所有应用配对浅色模式。（在主题的根目录中放一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

开机时要求输入驱动器密码的屏幕，以及登录屏幕，会在主题的 `background` 上用主题的 `accent` 颜色绘制 Omarchy 徽标，密码字段使用它的 `foreground`，密码错误时使用 `red`。你不需要为它们额外提供任何东西，而且主题的 `unlock.png` 或 `preview-unlock.png` 不会被使用。在 Apple Silicon Mac 上，无论主题是什么，驱动器密码屏幕都会保持 Omarchy 的默认外观。

### 启动音效

主题可以在你登录时用声音向你打招呼。在主题的根目录中添加一个时长约两秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超过两秒半的部分会被截断。启动音效默认处于关闭状态，直到你在 _外观 > 声音 > 启动_ 下将其开启，那里还会播放当前主题的音效，让你能听到它。要再次收听，请运行 `omarchy theme startup sound play`。

### 为 Omarchy 未涵盖的应用设置主题

如果你使用的应用不在上面的列表中，你可以自己教 Omarchy 如何为它设置主题，方法是使用一个模板。在 `~/.config/omarchy/themed/` 中放一个文件，文件名以它生成的配置命名，并加上 `.tpl` 扩展名，然后使用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及调色板中的其余颜色作为占位符来编写配置。每次你切换主题时，这个文件都会用那个主题的颜色重新生成。

那个文件夹中有一个带完整注释的 `alacritty.toml.tpl.sample`，你可以从它复制。它列出了你能使用的每一个变量，还有 `_strip` 和 `_rgb` 修饰符，供那些希望颜色不带 `#` 或使用十进制 RGB 的应用使用。你的模板优先于 Omarchy 自带的模板，所以你也可以用这种方法来覆盖内置应用的主题化方式。

### 分发你的主题

要分享你的主题，把它放到一个公共 git 服务器上，比如 GitHub。然后人们就可以在 Omarchy 菜单（`Super + Space`）中使用 _外观 > 主题 > 安装_，并提供那个 URL 来安装它。

将仓库命名为 `omarchy-[themename]-theme`，安装后主题就会在主题选择菜单中正确地只显示为 `[themename]`。那个 `[themename]` 会变成主题的目录名，所以对它有这些规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会为你自动转换为小写。
- 任何其他字符，比如空格、引号或非英文字符，都会在安装时被拒绝。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能正常安装。

你可以通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送一个 pull request，让你的主题添加到 [额外主题页面](https://omarchy.org/themes/)。

### 已安装的主题可以包含什么

安装别人的主题应该改变你桌面的外观，永远不应该改变它运行什么。所以 Omarchy 会对这两种主题区别对待：

- **你自己编写的主题**，位于 `~/.config/omarchy/themes` 中，可以包含任何你喜欢的东西。这是你的机器和你的文件，Omarchy 会应用其中的全部内容。
- **从别人的仓库安装的主题**，使用 `omarchy theme install` 安装，会保留所有与颜色有关的内容，并丢弃少数几个会在你的机器上运行代码的文件。

下面是会从已安装主题中丢弃的内容，以及原因：

| 文件 | 为什么会被丢弃 |
| --- | --- |
| 任何 `.lua` 文件 | 主题的 `hyprland.lua` 是你的合成器在登录时会运行的 Lua |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置会指定你的终端启动的程序 |
| `vscode.json` | 它会指定一个要安装的 VSCode 扩展 |

除非主题有 `theme.toml`，否则其他一切仍然完全按照主题作者编写的方式工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景和预览都会被保留。只有被丢弃的内容才会在你的机器上从 `colors.toml` 重新生成。所以，如果你要分发一个主题，不要围绕那些文件来构建它。把相同的外观放到 `theme.toml` 中，它们就能为每一位安装它的人工作。

Omarchy 通过主题内部是否拥有自己的 git 仓库来区分这两种情况，而这正是 `omarchy theme install` 在克隆时留下的东西。

## 用一个文件容纳整个主题

一个 `theme.toml` 可以容纳一切：颜色、终端的半透明程度、窗口的布局、间距、圆角、阴影和动画、栏、菜单和面板、鼠标光标，以及“关于”中的徽标。这样它旁边就只剩下图片，而较旧的文件会被忽略。它还可以容纳一个主题的浅色和深色两个版本：

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

使用 `omarchy theme mode light` 和 `omarchy theme mode dark` 在它们之间切换。[这里列出了所有设置](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
