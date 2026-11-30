# 字体

Omarchy 默认使用 JetBrainsMono Nerd Font 作为终端字体和系统字体，但面向中国大陆的安装（`cn` 区域）除外，这类安装一开始使用 Maple Mono CN（见下文）。

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

你可以通过 Omarchy 菜单（`Super + Space`）中的 _Appearance > Font_ 菜单更改这一设置。这样会统一设置各处使用的等宽字体：终端、状态栏，以及其他任何需要等宽字体的地方。

你可以通过 Omarchy 菜单中的 _Install > Style > Font_ 安装其他常用的编程字体：Cascadia Mono、Meslo LG Mono、Fira Code、Victor Code、Bitstream Vera Mono、Iosevka 和 Maple Mono CN 都只需点一下即可安装，并且都是 Nerd Font 版本，因此状态栏和终端中的字形可以继续正常显示。安装其中一款字体还会将整个系统切换到该字体，你也可以随时在 _Appearance > Font_ 下切换回来。

## 中文、日文和韩文

中文、日文和韩文共用许多汉字，但其中一些汉字的写法各有不同，因此同一个汉字对某位读者来说很正常，对另一位读者来说却显得陌生。在 _Setup > Region > Language_ 下选择其中一种语言，或者选择该语言的输入法，就会设置为与之匹配的字形。如需自行选择，在终端中运行 `omarchy font cjk jp`、`kr`、`sc`、`tc`（台湾）或 `hk`（香港）；`omarchy font cjk default` 会恢复系统的选择，即日文字形。网页或文档自行标记了语言的文字，以及整个桌面切换到其中一种语言时，都会保持该语言的字形。

对于显示中文的终端，Maple Mono CN 会自行绘制汉字，每个汉字恰好占两个单元格宽度，风格与其拉丁字母和图标保持一致。面向中国大陆的安装一开始就使用它。由于它以中国大陆的字形自行绘制汉字，上面的字形设置，以及网页或文档为文字标记的语言，只会影响回退字体：只要 Maple Mono 是等宽字体，等宽文字中的汉字就会以它的方式绘制。
