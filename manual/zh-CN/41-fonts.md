# 字体

Omarchy 所有地方都用同一种等宽字体：终端、顶栏，以及其他任何需要等宽字体的地方。开箱即用的就是 JetBrainsMono Nerd Font，简体中文安装则是个例外，它一开始用的是 Maple Mono CN（见下文）。

![Neovim 中以 JetBrainsMono Nerd Font 显示的 Ruby 代码](images/fonts-jetbrainsmono.webp)

在 Omarchy 菜单（`Super + Space`）的 _外观 > 字体_ 里改。

列表里还有其他热门编程字体：Cascadia Mono（即 CaskaydiaMono）、Meslo LG Mono、Fira Code、Victor Mono、Bitstream Vera Mono（即 BitstromWera）、Iosevka 和 Maple Mono CN。挑一个你还没有的，Omarchy 会先下载它，再切换过去。它们都是 Nerd Font 版本，带上了顶栏和终端所依赖的图标字形。

## 中文、日文和韩文

中文、日文和韩文共用许多汉字，但其中一些汉字的写法各不相同，所以同一个汉字在一个读者看来很地道，在另一个读者看来却很陌生。在 _设置 > 区域 > 语言_ 下选择其中一种语言，或者选择它的输入法，就会为你设置相匹配的字形。

要自己选，在终端里运行 `omarchy font cjk`，并带上以下参数之一：

| 参数 | 字形 |
| --- | --- |
| `jp` | 日文 |
| `kr` | 韩文 |
| `sc` | 简体中文 |
| `tc` | 繁体中文（台湾） |
| `hk` | 繁体中文（香港） |
| `default` | 系统的选择，也就是日文字形 |

有两样东西不管你怎么设置，都会保留自己的字形：网页或文档用它自己的语言标记的文本，以及当桌面语言是这三种语言之一时，整个桌面。

要在终端里显示中文，就用 Maple Mono CN。它自己绘制汉字，每个汉字正好占两个单元格宽，风格和它的拉丁字母与图标一致。以简体中文安装的 Omarchy 一开始用的就是它，之后切换语言也不会改变字体。

Maple Mono CN 始终以中国大陆的字形绘制汉字。所以只要它是你的等宽字体，等宽汉字文本就都是它的样子，上面的字形设置和网页自己的语言标签都改变不了这一点。那些设置只对其他字体起作用。
