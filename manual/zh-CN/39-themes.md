# 主题

主题会一次性设定整个系统的颜色和背景。Omarchy 自带二十八个精美的主题。你可以在 Omarchy 菜单（`Super + Space`）中通过 _外观 > 主题 > 选择_ 在它们之间切换，也可以用 `Super + Ctrl + T` 直接跳到主题选择器。

每个主题都会为桌面、终端、Neovim、活动监视器 (btop)、你的浏览器（Chrome、Chromium、Edge 或 Brave），以及整个 Omarchy shell 设置样式：顶部栏、菜单、通知、音量和亮度弹窗，还有锁屏。对于 Obsidian，你必须在应用内通过 _外观 > 主题_ 手动选择 Omarchy 主题。

主题自带一组背景图片，你可以用 `Super + Ctrl + W` 在它们之间挑选。添加你自己的背景请看[背景](40-backgrounds.md)。

_复古机器_ 是靠近末尾的一张独立卡片。按 `Enter` 打开它，从 _Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_ 和 _Omac OS X_ 中挑选，它们会把整个桌面变成另一台电脑，带有它们自己的图标、指针、标题栏、栏和屏幕保护程序。按 `Escape` 返回。

最后一张卡片 _更多主题_ 会打开社区在 [themes.omarchy.org](https://themes.omarchy.org) 上制作的主题。输入即可搜索，按 `Enter` 安装你选中的主题并切换到它。_外观 > 主题 > 更新_ 可以获取它们的最新版本。你也可以[制作你自己的主题](43-making-your-own-theme.md)。

### 鼠标光标

打开 _外观 > 光标 > 选择_，以你当前的颜色预览这些光标集。默认的 **Kite** 有一个折叠状的指针和一个旋转的圆环。**Arcade** 将阶梯状边缘和像素沙漏与 Arcade 图标搭配在一起。**Monolith** 是沉稳的那一个：无尾的楔形，处处都是笔直的边缘和硬朗的拐角，等待时则是一个由方块组成的圆环。切换主题时，这三者都会跟随你的颜色。选择 **Adwaita** 可恢复到标准光标。

你自己安装的光标主题，无论是从软件包安装还是装到 `~/.local/share/icons`，都会出现在同一个选择器中，并带有它们自己的预览。它们会保留自己的颜色。

你也可以运行 `omarchy cursors list`、`omarchy cursors current` 和 `omarchy cursors set Kite`。在 _外观 > 光标 > 安装_ 下从 Git 仓库安装一套光标，或者使用 `omarchy cursors install <git-url>`。要移除一套，请使用 _外观 > 光标 > 移除_ 或 `omarchy cursors remove <name>`。移除当前正在使用的那套会恢复为 Kite。

桌面指针会立即变化。如果某个窗口仍然显示之前的指针，请退出该应用并从启动器重新打开。Qt、Electron、XWayland 和 Flatpak 应用可能会保留它们在启动时加载的光标。你已经打开的终端可能会把之前的选择传递给它的子进程。

### 应用图标

应用启动器和坞中的图标以你的主题颜色绘制，所以它们会随主题一起变化。它们来自一个图标集，你可以在 _外观 > 图标 > 选择_ 下与主题分开挑选，方式和挑选主题一样，都从每套图标的预览中选：

- _Papercraft_ 是默认的：所有已安装的应用都以同一种风格绘制。像 Chrome、HEY 或 YouTube 这样以其标志而闻名的应用，会保留其形状并采用主题的颜色。
- _Arcade_ 会把同样的应用绘制成 8 位像素艺术，就像老式游戏机那样。
- _Original_ 会以其制作者给定的图标显示每个应用。

#### 安装和制作图标集

你可以用 _外观 > 图标 > 安装_（或 `omarchy icons install <git url>`）安装别人制作的图标集，并在 _外观 > 图标 > 移除_ 下再次移除它。_外观 > 图标 > 更新_ 会获取你已安装的那些图标集的最新版本。

要制作你自己的图标集，请把你的图标放在 `~/.config/omarchy/icons/<name>/` 中，每个应用一个文件，文件名取自该应用 `.desktop` 文件（它的启动器条目）的 `Icon=` 行：

- 以 `.svg` 结尾的文件会按原样显示。
- 以 `.svg.tpl` 结尾的文件会以主题的颜色绘制：在需要填颜色的地方写 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 添加一个 `preview.png`，让你的图标集在选择器中显示。没有它的话，Omarchy 会从你的图标绘制一个预览。

`/usr/share/omarchy/icons/papercraft/` 中的默认图标集是一个很好的起点。要更改默认图标集中的单个图标，请把你的版本放在 `~/.config/omarchy/icons/papercraft/` 中。

### 启动和登录

电脑启动时要求你输入驱动器密码的屏幕，以及登录屏幕，也会跟随主题。每次你切换主题时，它们都会采用该主题的背景、文字、强调色和红色，如果该主题有自己的图片，还会用它代替 Omarchy 标志，所以不需要单独挑选一种解锁设计。主题还可以有一张用于关机屏幕的图片。在 Apple Silicon Mac 上，无论主题是什么，驱动器密码屏幕都会保留 Omarchy 的默认外观。

![三个主题下的驱动器密码屏幕，每个屏幕中的 Omarchy 标志和密码字段都是该主题的颜色](images/themes-login.webp)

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
