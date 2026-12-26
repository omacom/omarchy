# 字体

Omarchy 只用一种等宽字体处理一切：终端、顶部栏，以及其他任何需要等宽字体的地方。开箱即用的是 JetBrainsMono Nerd Font，但在简体中文安装中例外，它一开始使用的是 Maple Mono CN（见下文）。

![Neovim 中以 JetBrainsMono Nerd Font 显示的 Ruby 代码](images/fonts-jetbrainsmono.webp)

在 Omarchy 菜单（`Super + Space`）的 _Appearance > Font_ 下更改它。

通过 _Appearance > Font > Install_ 安装其他热门编程字体：Cascadia Mono、Meslo LG Mono、Fira Code、Victor Code、Bitstream Vera Mono、Iosevka 和 Maple Mono CN 都只需点一下。它们都是 Nerd Font 版本，加入了顶部栏和终端所依赖的图标字形。安装其中一款也会把整个系统切换到该字体，你随时可以在 _Appearance > Font_ 下切换回去。

## 中文、日文和韩文

中文、日文和韩文共用许多汉字，但其中一些汉字的画法各不相同，所以同一个汉字在一位读者看来很自然，在另一位读者看来却很别扭。在 _Setup > Region > Language_ 下选择其中一种语言，或选择其输入法，就会为你设置与之匹配的字形。

要自己选择，请在终端中运行 `omarchy font cjk`，并附带以下参数之一：

| Argument | Forms |
| --- | --- |
| `jp` | 日文字形 |
| `kr` | 韩文字形 |
| `sc` | 简体中文字形 |
| `tc` | 繁体中文字形（台湾） |
| `hk` | 繁体中文字形（香港） |
| `default` | 系统的选择，即日文字形 |

无论你怎么设置，有两处都会保留自己的字形：被网页或文档标上了自身语言的文本，以及语言本身就是这三种语言之一时整个桌面的文本。

对于会显示中文的终端，请使用 Maple Mono CN。它自己绘制汉字，每个汉字正好占两个单元格宽度，风格与它的拉丁字母和图标保持一致。以简体中文安装的 Omarchy 一开始用的就是它，之后切换语言也不会改变字体。

Maple Mono CN 始终以中国大陆的字形绘制汉字。所以只要它是你的等宽字体，等宽汉字文本就会呈现它那套字形，上面提到的字形设置和网页自身的语言标签都改变不了这一点。它们只对其他字体起作用。
