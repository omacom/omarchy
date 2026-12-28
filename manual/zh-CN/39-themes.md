# 主题

主题会一次性设定整个系统的颜色和背景。Omarchy 自带二十三个精美主题。你可以通过 Omarchy 菜单（`Super + Space`）中的 _Appearance > Theme > Choose_ 在它们之间选择，或者用 `Super + Ctrl + T` 直接跳到主题选择器。

每套主题都会为桌面、终端、Neovim、Activity Monitor (btop)、你的浏览器（Chrome、Chromium、Edge 或 Brave），以及整个 Omarchy shell 设置样式：顶栏、菜单、通知、音量和亮度弹窗，还有锁屏界面。对于 Obsidian，你必须在应用内通过 _Appearance > Themes_ 手动选择 Omarchy 主题。

主题自带一组背景图片，你可以用 `Super + Ctrl + W` 在它们之间选择。添加你自己的背景请参阅[背景](40-backgrounds.md)。

你可以在[额外主题页面](https://omarchy.org/themes/)找到更多主题，甚至可以[制作你自己的主题](43-making-your-own-theme.md)。

### 鼠标光标

打开 _Appearance > Cursors > Choose_，以你当前的颜色预览这些光标集。**Kite** 是默认光标，它有一个折叠式指针和一个旋转的圆环。**Arcade** 将阶梯状边缘和像素沙漏与 Arcade 图标搭配。**Monolith** 是沉稳的那一款：无尾的楔形指针、通体的笔直边缘和硬朗拐角，还有一个由方块组成的等待圆环。这三款都会在你切换主题时跟随你的颜色。选择 **Adwaita** 可恢复为标准光标。

你自己安装的光标主题，无论是来自软件包，还是放入 `~/.local/share/icons`，都会出现在同一个选择器中，并带有自己的预览。它们会保留自己的颜色。

你也可以运行 `omarchy cursors list`、`omarchy cursors current` 和 `omarchy cursors set Kite`。通过 _Appearance > Cursors > Install_ 或 `omarchy cursors install <git-url>` 从 Git 仓库安装一套光标。要移除一套，请使用 _Appearance > Cursors > Remove_ 或 `omarchy cursors remove <name>`。移除当前启用的光标集会恢复为 Kite。

桌面指针会立即变化。如果某个窗口仍然显示之前的指针，请退出该应用，再从启动器重新打开。Qt、Electron、XWayland 和 Flatpak 应用可能会保留它们在启动时加载的光标。你已经打开的终端可能会把之前的选择传递给它的子进程。

### 应用图标

应用启动器和坞中的图标以你主题的颜色绘制，所以它们会随主题一起变化。它们来自一个图标集，你可以在 _Appearance > Icons > Choose_ 下与主题分开选择，通过每套图标的预览来挑选，就像挑选主题一样：

- _Papercraft_ 是默认图标集：所有预装内容都以同一种风格绘制。以标志为人熟知的应用，如 Chrome、HEY 或 YouTube，会保留其形状，并采用主题的颜色。
- _Arcade_ 以 8-bit 像素画风格绘制同样的应用，就像老式游戏机那样。
- _Original_ 用应用制作者给它的图标显示每个应用。

#### 安装和制作图标集

你可以用 _Appearance > Icons > Install_（或 `omarchy icons install <git url>`）安装他人制作的图标集，再通过 _Appearance > Icons > Remove_ 将其移除。_Appearance > Icons > Update_ 会获取你已安装图标集的最新版本。

要制作你自己的图标集，请将图标放入 `~/.config/omarchy/icons/<name>/`，每个应用一个文件，文件名取自该应用 `.desktop` 文件（其启动器条目）的 `Icon=` 行：

- 以 `.svg` 结尾的文件会原样显示。
- 以 `.svg.tpl` 结尾的文件会以主题的颜色绘制：在需要填写颜色的地方，写 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 添加一个 `preview.png`，以在选择器中展示你的图标集。没有它时，Omarchy 会根据你的图标绘制预览。

位于 `/usr/share/omarchy/icons/papercraft/` 的默认图标集是一个很好的起点。要修改默认图标集中的单个图标，请将你的版本放入 `~/.config/omarchy/icons/papercraft/`。

### 启动和登录

电脑启动时要求输入驱动器密码的界面，以及登录界面，也会跟随主题。每次切换主题时，它们都会采用该主题的背景、文字、强调色和红色，如果主题有自己的图片，还会用它替代 Omarchy 标志，所以无需另行挑选一套解锁设计。主题还可以包含一张关机界面的图片。在 Apple Silicon Mac 上，无论使用什么主题，驱动器密码界面都会保留 Omarchy 的默认外观。

![三个主题下的驱动器密码界面，每个界面的 Omarchy 标志和密码字段都使用该主题的颜色](images/themes-login.webp)

### 这些主题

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
