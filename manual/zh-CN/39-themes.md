# 主题

主题会一次性设置整个系统的颜色和背景。Omarchy 自带二十三款精美的主题。你可以通过 Omarchy 菜单 (`Super + Space`) 中的 _外观 > 主题_ 在它们之间选择，或者使用 `Super + Ctrl + T` 直接跳到主题选择器。

每款主题都会为桌面、终端、Neovim、Activity Monitor (btop)、你的浏览器 (Chrome、Chromium、Edge 或 Brave) 以及整个 Omarchy shell 设置样式：顶栏、菜单、通知、音量和亮度弹窗，还有锁屏。对于 Obsidian，你必须在应用内通过 _外观 > 主题_ 手动选择 Omarchy 主题。

主题带有一组背景图片，你可以使用 `Super + Ctrl + W` 在它们之间挑选。有关添加你自己的背景，请参阅[背景](40-backgrounds.md)。

你可以在[额外主题页面](https://omarchy.org/themes/)找到更多主题，甚至可以[制作你自己的主题](43-making-your-own-theme.md)。

### 应用图标

应用启动器和程序坞中的图标会以你的主题颜色绘制，因此它们会随主题一起变化。它们来自一个图标集，你可以在 _外观 > 图标_ 下与主题分开选择，通过每个图标集的预览来挑选，方式与挑选主题相同：

- _Papercraft_ 是默认图标集：所有已安装的应用都以同一种风格绘制。像 Chrome、HEY 或 YouTube 这样以其标志为人所知的应用会保留其形状，并采用主题的颜色。
- _Arcade_ 会把相同的应用绘制成 8-bit 像素艺术，就像老式游戏机那样。
- _Original_ 会以应用制作者提供的图标显示每个应用。

#### 安装和制作图标集

你可以通过 _安装 > 样式 > 图标_（或 `omarchy icons install <git url>`）安装他人制作的图标集，并再次在 _移除 > 图标_ 下将其移除。_更新 > 额外图标_ 会获取你已安装图标集的最新版本。

要制作你自己的图标集，请将你的图标放在 `~/.config/omarchy/icons/<name>/` 中，每个应用一个文件，并以该应用的 `.desktop` 文件（其启动器条目）中的 `Icon=` 行来命名：

- 以 `.svg` 结尾的文件会按原样显示。
- 以 `.svg.tpl` 结尾的文件会以主题的颜色绘制：在需要填写颜色的地方写下 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 添加一个 `preview.png` 以在选择器中显示你的图标集。如果没有，Omarchy 会根据你的图标绘制预览。

位于 `/usr/share/omarchy/icons/papercraft/` 的默认图标集是一个很好的起点。要更改默认图标集中的单个图标，请将你的版本放在 `~/.config/omarchy/icons/papercraft/` 中。

### 启动和登录

计算机启动时要求你输入驱动器密码的屏幕，以及登录屏幕，也会跟随主题。每次你切换主题时，它们都会采用其背景、文本、强调色和红色，因此没有单独的解锁设计需要挑选。在 Apple Silicon Mac 上，无论使用什么主题，驱动器密码屏幕都会保留 Omarchy 的默认外观。

![三个主题下的驱动器密码屏幕，每个屏幕中的 Omarchy 标志和密码字段都采用该主题的颜色](images/themes-login.webp)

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
