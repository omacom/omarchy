# 字体

默认情况下，Omarchy 将 JetBrainsMono Nerd Font 同时用作终端字体和系统字体，简体中文安装除外，它一开始使用的是 Maple Mono CN（见下文）。

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

你可以通过 Omarchy 菜单（`Super + Space`）中的 _Appearance > Font_ 菜单更改这一点。这会在各处设置等宽字体：终端、状态栏，以及任何其他需要它的地方。

你可以通过 Omarchy 菜单中的 _Install > Style > Font_ 安装其他流行的编程字体：Cascadia Mono、Meslo LG Mono、Fira Code、Victor Code、Bitstream Vera Mono、Iosevka 和 Maple Mono CN 都只需点击一下即可获得，它们都是 Nerd Font 版本，因此状态栏和终端中的字形能继续正常工作。安装其中一款也会将整个系统切换到该字体，你随时可以在 _Appearance > Font_ 下切换回来。

## 中文、日文和韩文

中文、日文和韩文共用许多字符，但其中一些字符的画法不同，因此同一个字符对一位读者来说看起来是对的，对另一位读者来说却显得陌生。在 _Setup > Region > Language_ 下选择其中一种语言，或选择其输入法，即可设置与之匹配的字形。要亲自选择它们，请在终端中运行 `omarchy font cjk jp`、`kr`、`sc`、`tc`（台湾）或 `hk`（香港）；`omarchy font cjk default` 会恢复为系统默认选择，即日文字形。网页或文档用自身语言标记的文本，以及整个桌面处于其中一种语言时，都会保持该语言的字形。

对于显示中文的终端，Maple Mono CN 会亲自绘制汉字，每个汉字正好占两格宽，风格与其拉丁字母和图标一致。以简体中文安装的 Omarchy 一开始便使用它；之后切换语言不会改变字体。由于它亲自绘制汉字，并采用中国大陆的字形，上述字形设置，以及网页或文档为其文本标记的语言，都只能影响到后备字体：只要 Maple Mono 是等宽字体，等宽文本中的汉字就会按它的方式绘制。
