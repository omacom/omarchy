# 打造你自己的主题

主题就是 `~/.config/omarchy/themes` 里的一个文件夹。它的核心是一个颜色文件 `colors.toml`，Omarchy 会用它为它负责主题化的每个应用生成匹配的配置。只要你的主题放在那个文件夹里，它就会出现在主题选择菜单中。

制作主题有三种方法：

- **借助智能体。** 在智能体面板中选择 _Vibe Studios > Theme_，从应用启动器打开 Theme Studio，或者运行 `omarchy studio theme`，然后描述一种外观、一种氛围，或者一个地方。智能体处理主题时，Theme Studio 会把主题绘制成桌面。点击桌面可以查看菜单和面板，再次点击则只显示壁纸，你还可以亲自修改任意颜色或壁纸，满意后按下 _Apply theme_。勾选 _A full theme_，就能得到一个包含主题所能包含的一切的完整主题：浅色和深色、窗口圆角、间隙和边框、动画、半透明终端、菜单、光标和徽标。_In this theme_ 会显示一个主题已经拥有的内容，并补上它缺少的内容，所以简单的主题以后也能继续成长。
- **手动制作。** 复制一个现有主题作为基础（到 `/usr/share/omarchy/themes` 里找），然后随心所欲地调整。
- **使用 Aether。** 随附的 Aether 应用让你能用一个好看的 GUI 创建新主题，尽情玩转颜色并搜索背景。从应用网格中用 `Super + Alt + Space` 启动它。

### colors.toml 会主题化什么

你主要需要调整的文件是 `colors.toml`。它定义了颜色集合，用来为以下内容生成配置：

- 整个 Omarchy shell（顶部栏、菜单、通知、OSD 和锁屏）以及 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 和其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法和屏幕共享选择器
- 键盘背光
- 若干 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你在制作浅色模式主题，请在 `colors.toml` 顶部设置 `mode = "light"`。这样它就会自动为所有应用配对浅色模式。（在主题根目录放一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

启动时询问硬盘密码的屏幕，以及登录屏幕，会在主题的 `background` 上用主题的 `accent` 颜色绘制 Omarchy 徽标，密码框使用 `foreground`，密码错误时使用 `red`。你不需要为它们额外提供任何东西，但主题可以这么做：`splash/unlock.png` 会取代徽标的位置，`splash/shutdown.png` 会取代关机屏幕的图标。不超过 320 x 200 像素的小图片会被当作像素艺术，并按整数倍放大；更大的图片会以全分辨率平滑渲染（解锁图片最高 1920 x 1200，关机图片最高 960 x 540）。要让图片动起来，在它旁边添加后续帧，如 `unlock-2.png`、`unlock-3.png` 等（或 `shutdown-2.png`），最多 16 张相同尺寸的图片：解锁图片会在硬盘解锁期间播放，关机图片会一直播放到机器关闭。放在 `colors.toml` 旁边的 `unlock.png` 或 `preview-unlock.png` 不会被使用。在 Apple Silicon Mac 上，无论主题如何，硬盘密码屏幕都会保持 Omarchy 的默认外观。

### 启动声音

主题可以在你登录时用声音向你打招呼。在主题根目录添加一个约两秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav`；超过两秒半的部分会被截断。启动声音默认关闭，你可以在 _Appearance > Sounds > Startup_ 下开启它，那里还会播放当前主题的声音，让你能听一听。要再听一次，运行 `omarchy theme startup sound play`。

### 图标、光标、屏幕保护程序和字体

主题可以超越颜色，为每一项都带来自己的版本。它们会在你的主题启用期间显示，而人们自己挑选的内容会在下一个主题时回来：

- `icons/` 存放应用图标，布局像 [一套图标集](39-themes.md)。
- `cursors/` 存放鼠标光标，布局像一套光标集。
- `screensaver/` 存放循环播放的 `screensaver.mp4`，或者由显卡绘制的 `screensaver.frag` 着色器。
- `fonts/` 存放用于栏、菜单和通知的字体。`family`（字体名称）和 `file`（它在文件夹中的文件）用来挑选字体：对于带有 `colors.toml` 的主题，放在 `shell.toml` 的 `[font]` 下；对于带有 `theme.toml` 的主题，放在 `[shell.font]` 下，`theme.toml` 包含整个主题，并取代 `colors.toml` 的位置。终端会保留人们挑选的字体，除非 `theme.toml` 在 `[terminal]` 下有一个 `font`。

### 为 Omarchy 未覆盖的应用设置主题

如果你使用的应用不在上面的列表中，你可以用模板自己教会 Omarchy 为它设置主题。在 `~/.config/omarchy/themed/` 中放一个文件，文件名取自它生成的配置，再加上 `.tpl` 扩展名，然后用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}` 以及调色板的其余部分作为占位符来编写配置。每次切换主题时，该文件都会用那个主题的颜色重新生成。

那个文件夹里有一个带完整注释的 `alacritty.toml.tpl.sample` 可供复制。它列出了你可以使用的每个变量，以及 `_strip` 和 `_rgb` 修饰符，供那些希望颜色不带 `#` 或以十进制 RGB 表示的应用使用。你的模板优先于 Omarchy 自己的模板，所以你也可以用这种方法覆盖内置应用的主题化方式。

### 分发你的主题

要分享你的主题，把它放到一个公开的 git 服务器上，比如 GitHub。然后人们就可以在 Omarchy 菜单（`Super + Space`）的 _Appearance > Theme > Install_ 中用那个 URL 安装它。

把仓库命名为 `omarchy-[themename]-theme`，安装后主题就会在主题选择菜单中正确显示为 `[themename]`。这个 `[themename]` 会成为主题的目录名，所以它有规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会为你转换成小写。
- 其他任何字符，比如空格、引号或非英文字符，都会在安装时被拒绝。

所以 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都能顺利安装。

你可以通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送 pull request，把你的主题添加到 [额外主题页面](https://omarchy.org/themes/)。

### 已安装的主题可以包含什么

安装别人的主题应该只改变你桌面的外观，永远不应该改变它运行什么。所以 Omarchy 对这两种主题区别对待：

- **你自己编写的主题**，放在 `~/.config/omarchy/themes` 中，可以包含任何你想要的东西。这是你的机器和你的文件，Omarchy 会应用它的全部内容。
- **从别人的仓库安装的主题**，用 `omarchy theme install` 安装，会保留所有与颜色有关的内容，并丢掉少数会在你机器上运行代码的文件。

已安装主题中会被丢弃的内容，以及原因：

| 文件 | 丢弃它的原因 |
| --- | --- |
| 任意 `.lua` 文件 | 主题的 `hyprland.lua` 是你的合成器在登录时运行的 Lua 代码 |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置指定了你的终端启动的程序 |
| `vscode.json` | 它指定了要安装的 VSCode 扩展 |

除非主题有 `theme.toml`，否则其他一切都仍然完全按照主题作者编写的样子工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、预览，以及任何图标、光标、屏幕保护程序和字体都会保留。只有被丢弃的内容才会在你的机器上从 `colors.toml` 重新生成。所以如果你要分发主题，不要围绕那些文件来构建它。把相同的外观放到 `theme.toml` 中，它们就能为每个安装它的人工作。

Omarchy 通过主题内部是否有自己的 git 仓库来区分这两种主题，这正是 `omarchy theme install` 克隆时留下的东西。

## 用一个文件装下整个主题

一个 `theme.toml` 可以装下一切：颜色、终端的半透明程度、窗口的布局、间隙、圆角、阴影、动画、标题栏和相框、栏、菜单和面板、鼠标光标，以及“关于”中的徽标。它还可以安排栏、程序坞和桌面上的图标，而当你切换到另一个主题时，你自己的设置会回来。然后只有图片放在它旁边，旧文件会被忽略。它也可以包含主题的浅色和深色版本：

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

用 `omarchy theme mode light` 和 `omarchy theme mode dark` 在它们之间切换。[所有设置都列在这里](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
