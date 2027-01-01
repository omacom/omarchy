# 主题

主题会一次性设置整个系统的颜色和背景。Omarchy 自带三十套精美主题。你可以通过 Omarchy 菜单（`Super + Space`）中的 _Appearance > Theme > Choose_ 在它们之间选择，或者使用 `Super + Ctrl + T` 直接跳到主题选择器。

每套主题都会为桌面、终端、Neovim、Activity Monitor (btop)、你的浏览器（Chrome、Chromium、Edge 或 Brave），以及整个 Omarchy shell 定制样式：顶部栏、菜单、通知、音量和亮度弹窗，还有锁屏。对于 Obsidian，你必须在应用内通过 _Appearance > Themes_ 手动选择 Omarchy 主题。

每套主题都有一组背景图片，你可以使用 `Super + Ctrl + W` 在它们之间挑选。添加你自己的背景请参阅[背景](40-backgrounds.md)。

_Vintage Machines_ 是靠后的一张独立卡片。按 `Enter` 打开它，然后从 _Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_ 和 _Omac OS X_ 中挑选，它们会把整个桌面变成另一台电脑，带有它们自己的图标、指针、标题栏、栏、屏保和锁屏。`Escape` 返回。

最后一张卡片 _More themes_ 会打开社区在 [themes.omarchy.org](https://themes.omarchy.org) 上制作的主题。输入文字进行搜索，按 `Enter` 安装你选中的主题并切换到它。_Appearance > Theme > Update_ 会获取它们的最新版本。你也可以[制作你自己的主题](43-making-your-own-theme.md)。

### 鼠标光标

打开 _Appearance > Cursors > Choose_，以你当前的颜色预览这些光标集。**Kite** 是默认的，有一个折叠式指针和一个旋转圆环。**Arcade** 把阶梯状边缘和像素沙漏与 Arcade 图标搭配在一起。**Monolith** 是朴素的那一套：无尾楔形，通体都是直线边缘和硬朗拐角，等待状态则是一圈方块。这三套在你切换主题时都会跟随你的颜色。选择 **Adwaita** 即可回到标准光标。

你自己安装的光标主题，无论是从软件包安装还是装到 `~/.local/share/icons`，都会出现在同一个选择器中，并带有它们自己的预览。它们会保留自己的颜色。

你还可以运行 `omarchy cursors list`、`omarchy cursors current` 和 `omarchy cursors set Kite`。通过 _Appearance > Cursors > Install_ 或使用 `omarchy cursors install <git-url>` 从 Git 仓库安装一套。要移除一套，请使用 _Appearance > Cursors > Remove_ 或 `omarchy cursors remove <name>`。移除当前启用的那套会恢复为 Kite。

桌面指针会立即变化。如果某个窗口仍然显示之前的指针，请退出并从启动器重新打开该应用。Qt、Electron、XWayland 和 Flatpak 应用可能会保留它们在启动时加载的光标。你已经打开的终端可能会把之前的选择传递给它的子进程。

### 应用图标

应用启动器和 dock 中的图标会用你主题的颜色绘制，因此它们会随主题一起变化。它们来自一套图标集，你可以在 _Appearance > Icons > Choose_ 下与主题分开挑选，挑选方式和选主题一样，都是从各套的预览中选：

- _Papercraft_ 是默认的：所有预装的东西都以同一种风格绘制。像 Chrome、HEY 或 YouTube 这样以其标志为人所知的应用，会保留其形状，并染上主题的颜色。
- _Arcade_ 会把同样的应用绘制成 8 位像素艺术，就像老式游戏机会做的那样。
- _Cutout_ 会把它们绘制成带有纸张边缘的大胆手工剪切版画。它是 _Bound_ 自带的图标集。
- _Original_ 会以每个应用的制作者给它的图标来显示每个应用。

#### 安装和制作图标集

你可以用 _Appearance > Icons > Install_（或 `omarchy icons install <git url>`）安装别人制作的图标集，并在 _Appearance > Icons > Remove_ 下再次移除它。_Appearance > Icons > Update_ 会获取你已安装的那些图标集的最新版本。

要制作你自己的图标集，把你的图标放在 `~/.config/omarchy/icons/<name>/`，每个应用一个文件，文件名取自该应用的 `.desktop` 文件（它的启动器条目）中的 `Icon=` 行：

- 以 `.svg` 结尾的文件会原样显示。
- 以 `.svg.tpl` 结尾的文件会用主题的颜色绘制：在需要填颜色的地方写上 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 添加一个 `preview.png`，以便在选择器中显示你的图标集。如果没有，Omarchy 会根据你的图标绘制一个预览。

`/usr/share/omarchy/icons/papercraft/` 中的默认图标集是一个很好的起点。要更改默认图标集中的单个图标，把你的版本放在 `~/.config/omarchy/icons/papercraft/`。

### 启动和登录

电脑启动时要求你输入驱动器密码的屏幕，以及登录屏幕，也会跟随主题。每次你切换主题时，它们都会采用该主题的背景、文字、强调色和红色，如果该主题有自己的图片，还会用它代替 Omarchy 标志，因此不需要另外挑选一套解锁设计。一套主题还可以有一张用于关机屏幕的图片。在 Apple Silicon Mac 上，无论使用什么主题，驱动器密码屏幕都会保留 Omarchy 的默认外观。

![三种主题下的驱动器密码屏幕，每个屏幕中的 Omarchy 标志和密码字段都是该主题的颜色](images/themes-login.webp)

### 主题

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

 ![giants](../themes/giants/preview.png)
_Giants_
