# 主题

一个主题会一次性设定整个系统的颜色和背景。Omarchy 自带二十九个精美的主题。你可以通过 Omarchy 菜单 (`Super + Space`) 中的 _Appearance > Theme > Choose_ 在它们之间选择，也可以直接用 `Super + Ctrl + T` 跳转到主题选择器。

每个主题都会设定桌面、终端、Neovim、Activity Monitor (btop)、你的浏览器 (Chrome、Chromium、Edge 或 Brave) 以及整个 Omarchy shell 的样式：顶栏、菜单、通知、音量和亮度弹窗，还有锁屏。对于 Obsidian，你必须在应用内部通过 _Appearance > Themes_ 手动选择 Omarchy 主题。

主题自带一组背景图片，你可以用 `Super + Ctrl + W` 在它们之间挑选。添加你自己的背景图片，参见[背景](40-backgrounds.md)。

_Vintage Machines_ 是靠近末尾的一张独立卡片。按 `Enter` 打开它，从 _Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_ 和 _Omac OS X_ 中挑选，它们会把整个桌面变成另一台电脑，带有自己的图标、指针、标题栏、栏、屏保和锁屏。按 `Escape` 返回。

最后一张卡片 _More themes_ 会打开社区在 [themes.omarchy.org](https://themes.omarchy.org) 上制作的主题。输入文字进行搜索，按 `Enter` 安装你选中的主题并切换到它。_Appearance > Theme > Update_ 会获取它们的最新版本。你也可以[制作你自己的主题](43-making-your-own-theme.md)。

### 鼠标光标

打开 _Appearance > Cursors > Choose_，用你当前的颜色预览这些光标集。**Kite** 是默认光标，有一个折叠状的指针和一个旋转的圆环。**Arcade** 把阶梯状边缘和像素沙漏与 Arcade 图标搭配在一起。**Monolith** 是沉稳的那一个：无尾的楔形、通体笔直的边缘和硬朗的拐角，以及一圈方块组成的等待光标。这三者都会在你更换主题时跟随你的颜色。选择 **Adwaita** 可返回标准光标。

你自己安装的光标主题，无论是来自软件包还是装进 `~/.local/share/icons`，都会出现在同一个选择器里，并带有自己的预览。它们会保留自己的颜色。

你还可以运行 `omarchy cursors list`、`omarchy cursors current` 和 `omarchy cursors set Kite`。通过 _Appearance > Cursors > Install_ 或用 `omarchy cursors install <git-url>` 从 Git 仓库安装一套光标。要移除一套光标，使用 _Appearance > Cursors > Remove_ 或 `omarchy cursors remove <name>`。移除当前正在使用的光标集会恢复为 Kite。

桌面指针会立即发生变化。如果某个窗口仍显示之前的指针，请退出该应用，再从启动器重新打开它。Qt、Electron、XWayland 和 Flatpak 应用可能会一直保留它们在启动时加载的光标。你已经打开的终端也可能会把之前的选择传给它的子进程。

### 应用图标

应用启动器和程序坞中的图标会用你主题的颜色绘制，所以它们会随主题一起变化。它们来自一套图标集，你可以在 _Appearance > Icons > Choose_ 下与主题分开挑选，通过每套图标集的预览来选，方式和挑选主题一样：

- _Papercraft_ 是默认图标集：所有随系统安装的应用都以同一种风格绘制。像 Chrome、HEY 或 YouTube 这类以标志著称的应用会保留其形状，并换上主题的颜色。
- _Arcade_ 会把同样的应用画成 8-bit 像素艺术，就像老式游戏机里的样子。
- _Original_ 会用应用制作者提供的图标来显示每个应用。

#### 安装和制作图标集

你可以用 _Appearance > Icons > Install_（或 `omarchy icons install <git url>`）安装别人制作的图标集，并通过 _Appearance > Icons > Remove_ 再次将它移除。_Appearance > Icons > Update_ 会获取你已安装的图标集的最新版本。

要制作你自己的图标集，把你的图标放在 `~/.config/omarchy/icons/<name>/` 中，每个应用一个文件，文件名取自该应用 `.desktop` 文件（也就是它的启动器条目）中 `Icon=` 一行的名称：

- 以 `.svg` 结尾的文件会原样显示。
- 以 `.svg.tpl` 结尾的文件会用主题的颜色绘制：在需要填颜色的位置写 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 添加一个 `preview.png`，让你的图标集在选择器中显示。没有它的话，Omarchy 会根据你的图标绘制一个预览。

`/usr/share/omarchy/icons/papercraft/` 中的默认图标集是一个很好的起点。要修改默认图标集中的单个图标，把你的版本放在 `~/.config/omarchy/icons/papercraft/` 中。

### 启动和登录

电脑启动时要求输入磁盘密码的屏幕，以及登录屏幕，也会跟随主题。每次你切换主题时，它们都会采用该主题的背景色、文字色、强调色和红色，如果主题自带图片，还会用它来代替 Omarchy 标志，所以不需要再单独挑选解锁界面设计。主题还可以为关机屏幕提供一张图片。在 Apple Silicon Mac 上，磁盘密码屏幕无论用什么主题都会保持 Omarchy 的默认外观。

![三种主题下的磁盘密码屏幕，每一种都以该主题的颜色显示 Omarchy 标志和密码输入框](images/themes-login.webp)

### 主题列表

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_

 ![bound](../themes/bound/preview.png)
_Bound_
