# 制作你自己的主题

主题是 `~/.config/omarchy/themes` 中的一个文件夹。它的核心是一份颜色文件 `colors.toml`，Omarchy 会把它转化成匹配的配置，供它主题化的每一个应用使用。只要你的主题位于那个文件夹中，它就会出现在主题选择菜单里。

制作主题有三种方式：

- **使用 agent。** 在 agents 面板中选择 _Vibe Studios > Theme_，从应用启动器打开 Theme Studio，或者运行 `omarchy studio theme`，然后描述一种外观、一种氛围或一个地方。你的 agent 制作主题时，Theme Studio 会把主题绘制成桌面。点击桌面可查看菜单和面板，再次点击则只显示壁纸，你可以自行更改任何颜色或壁纸，满意时按下 _Apply theme_。勾选 _A full theme_，即可获得一个包含主题所能包含的一切的主题：浅色和深色、窗口圆角、间隙和边框、动画、半透明终端、菜单、光标和标志。_In this theme_ 会显示一个主题已有什么，并补上它缺少的内容，因此简单的主题日后也能成长起来。
- **手动制作。** 复制一个现有主题作为基础（请查看 `/usr/share/omarchy/themes`），然后尽情调整到你满意为止。
- **使用 Aether。** 附带的 Aether 应用让你通过一个可爱的 GUI 创建新主题，玩转颜色并搜索背景。从应用网格中通过 `Super + Alt + Space` 启动它。

### colors.toml 会为哪些内容应用主题

你必须调整的主要文件是 `colors.toml`。它定义了用于为以下内容生成配置的颜色集：

- 整个 Omarchy shell（顶栏、菜单、通知、OSD 和锁屏）以及 Hyprland
- 终端（Foot/Alacritty/Ghostty/Kitty）和 btop
- Chrome 以及其他 Chromium 浏览器
- Neovim、Helix、VSCode 和 Obsidian
- Qt 应用、应用图标、输入法，以及屏幕共享选择器
- 键盘背光
- 几个 AI 工具（Claude、Pi、Hermes、T3 Code、Herdr）

### 浅色模式

如果你正在制作一个浅色模式主题，请在 `colors.toml` 顶部设置 `mode = "light"`。然后它会自动与所有应用的浅色模式配对。（在主题根目录放一个名为 `light.mode` 的空文件也可以。）

### 启动和登录屏幕

启动时询问硬盘密码的屏幕以及登录屏幕，会在你主题的 `background` 上以 `accent` 色绘制 Omarchy 标志，密码字段使用 `foreground`，密码错误时使用 `red`。它们不需要任何额外文件，但主题可以提供：`splash/unlock.png` 会取代标志的位置，`splash/shutdown.png` 则取代关机屏幕的图标。不超过 320 x 200 像素的小图片会被视为像素画，并以整数倍放大；较大的图片会以全分辨率平滑渲染（解锁时最高 1920 x 1200，关机时最高 960 x 540）。要让其中一幅动起来，请在它旁边添加后续帧，如 `unlock-2.png`、`unlock-3.png` 等（或 `shutdown-2.png`），相同尺寸最多 16 帧：解锁图片会在硬盘解锁期间播放，关机图片则会播放到机器关闭。`colors.toml` 旁边的 `unlock.png` 或 `preview-unlock.png` 不会被使用。在 Apple Silicon Mac 上，无论主题如何，硬盘密码屏幕都会保留 Omarchy 的默认外观。

### 启动声音

主题可以在你登录时用声音向你打招呼。把一个约两秒的 `startup.mp3`、`startup.ogg` 或 `startup.wav` 添加到主题根目录；超过两秒半的部分会被截断。启动声音默认关闭，直到你在 _Appearance > Sounds > Startup_ 下开启它，那里也会播放当前主题的声音让你试听。要再听一次，请运行 `omarchy theme startup sound play`。

### 图标、光标、屏幕保护程序和字体

主题可以超越颜色，为每一项都带来自己的版本。它们会在你的主题启用时显示，而人们自己选择的内容会在切换到下一个主题时回来：

- `icons/` 存放应用图标，其布局与[图标集](39-themes.md)相同。要使用 Omarchy 已有的图标集，请改为在 `theme.toml` 中命名它：在 `[icons]` 下写 `name = "Cutout"`。如果两者都有，你的图标会覆盖在该图标集之上。
- `cursors/` 存放鼠标光标，其布局与光标集相同。
- `screensaver/` 存放循环播放的 `screensaver.mp4`，或供显卡绘制的 `screensaver.frag` 着色器。
- `fonts/` 存放用于栏、菜单和通知的字体。`family` 是字体名称，`file` 是它在文件夹中的文件，二者共同挑出一款字体：对于带有 `colors.toml` 的主题，写在 `shell.toml` 的 `[font]` 下；对于带有 `theme.toml` 的主题，写在 `[shell.font]` 下，`theme.toml` 容纳整个主题，并取代 `colors.toml` 的位置。终端会保留人们选择的字体，除非 `theme.toml` 在 `[terminal]` 下有一个 `font`。

### 为 Omarchy 未覆盖的应用应用主题

如果你使用的应用不在上面的列表中，你可以用模板自己教会 Omarchy 为它应用主题。把一个文件放进 `~/.config/omarchy/themed/`，以它生成的配置命名并加上 `.tpl` 扩展名，然后用 `{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` 到 `{{ color15 }}`，以及调色板的其余部分作为占位符来编写配置。每次切换主题时，该文件都会用该主题的颜色重新生成。

该文件夹中有一个带完整注释的 `alacritty.toml.tpl.sample` 可供复制。它列出了你可以使用的每一个变量，还有供那些想让颜色不带 `#` 或以十进制 RGB 表示的应用使用的 `_strip` 和 `_rgb` 修饰符。你的模板优先于 Omarchy 自己的模板，因此你也可以用它来覆盖内置应用的主题化方式。

### 分发你的主题

要分享你的主题，请把它放在公开的 git 服务器上，如 GitHub。然后人们就可以用该 URL，通过 Omarchy 菜单（`Super + Space`）中的 _Appearance > Theme > Install_ 来安装它。

把仓库命名为 `omarchy-[themename]-theme`，安装后该主题在主题选择菜单中就会正确显示为 `[themename]`。该 `[themename]` 会成为主题的目录名，因此它有以下规则：

- 它必须以字母、数字或下划线开头。
- 其余部分可以包含字母、数字、`.`、`_`、`+` 和 `-`。
- 大写字母会被为你转换为小写。
- 任何其他内容，如空格、引号或非英语字符，都会在安装时被拒绝。

因此 `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme` 和 `omarchy-c++-theme` 都可以顺利安装。

你可以通过向 [omarchy-site 仓库](https://github.com/omacom-io/omarchy-site) 发送 pull request，让你的主题被添加到[额外主题页面](https://omarchy.org/themes/)。

### 已安装的主题可以包含什么

安装别人的主题应该改变你桌面的外观，永远不应该改变它运行什么。因此 Omarchy 会区别对待这两种主题：

- **你自己编写的主题**，位于 `~/.config/omarchy/themes` 中，可以包含你喜欢的任何内容。这是你的机器和你的文件，Omarchy 会应用其中的一切。
- **从别人的仓库安装的主题**，通过 `omarchy theme install` 安装，会保留一切颜色相关的内容，并丢掉少数会在你机器上运行代码的文件。

已安装的主题会被丢掉什么，以及原因：

| 文件 | 为什么会被丢弃 |
| --- | --- |
| 任何 `.lua` 文件 | 主题的 `hyprland.lua` 是你的合成器在登录时会运行的 Lua |
| 终端配置（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | 终端配置指定了你的终端启动的程序 |
| `vscode.json` | 它指定了要安装的 VSCode 扩展 |

除非主题有 `theme.toml`，否则其他一切都会完全按主题作者编写的样子工作：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、预览，以及任何图标、光标、屏幕保护程序和字体都会全部保留。只有被丢掉的内容会在你的机器上从 `colors.toml` 重新生成。因此，如果你在分发主题，不要围绕那些文件来构建它。改为把相同的外观放进 `theme.toml`，它们就能为每一个安装它的人工作。

Omarchy 通过主题内部是否有自己的 git 仓库来区分这两种主题，而这正是 `omarchy theme install` 在克隆时留下的东西。

## 用一个文件容纳整个主题

一个 `theme.toml` 可以容纳一切：颜色、终端的透明程度、窗口的布局、间隙、圆角、阴影、动画、标题栏和图片框、栏、菜单和面板、鼠标光标，以及 About 中的标志。它还可以排列栏、dock 和桌面上的图标，而当你切换到另一个主题时，你的设置就会回来。那时只有图片放在它旁边，旧文件会被忽略。它还可以容纳主题的浅色和深色版本：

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

用 `omarchy theme mode light` 和 `omarchy theme mode dark` 在它们之间切换。[这里列出了每一个设置](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
