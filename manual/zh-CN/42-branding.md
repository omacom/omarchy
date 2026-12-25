# 品牌

屏幕保护程序和关于屏幕都会显示 Omarchy logo，它是用文本字符画出来的。你可以把它换成你的公司 logo、你自己的作品，或者几个字。两者都可以在 Omarchy 菜单（`Super + Space`）的 _外观 > 品牌_ 下修改。

### 屏幕保护程序

在 _外观 > 品牌 > 屏幕保护程序_ 下更改屏幕保护程序的 logo。它是 ASCII logo，所以你可以直接编辑文本，也可以交给它一张 png 或 svg 图片，Omarchy 会将其转换为 ASCII。效果相当酷。

![屏幕保护程序以文本字符动画呈现 Omarchy logo](images/branding-screensaver.webp)

该菜单中有三个条目：

- **编辑文本** 会在你的编辑器中打开 `~/.config/omarchy/branding/screensaver.txt`。输入或粘贴任何你喜欢的内容：ASCII 艺术、你的名字、一句脏话。保存并退出，屏幕保护程序会立即启动，让你看到效果。
- **从图片设置** 会打开一个文件选择器，让你选择 png 或 svg，将其转换为 ASCII，并向你显示结果。轮廓清晰的 logo 效果远好于照片。
- **恢复默认** 会把 Omarchy logo 恢复回来。

### 关于屏幕

你在 Omarchy 菜单中打开的 _关于_ 屏幕，也有同样的三个选项，位于 _外观 > 品牌 > 关于_ 下，用法完全相同。文件是 `~/.config/omarchy/branding/about.txt`，每次更改后，关于窗口都会弹出来。关于页面的图案转换后的尺寸比屏幕保护程序的更小，因为它必须放进一个窗口里，而不是铺满你的显示器。

窗口打开期间，每隔几秒就会有一道明亮的白光横扫过图案。只要你的图案中每个字符都占一列宽，你自己的作品也会有这个效果，而 _从图片设置_ 生成的任何内容都满足这一点。用 emoji 或双宽字符构成的图案会保持静止，如果你保留了自己的 fastfetch 配置，这个屏幕也会保持静止。这是故意这样设计的，不是 bug。

![关于屏幕，Omarchy logo 旁边是硬件和软件详情](images/branding-about.webp)

### 自己转换图片

两个 _从图片设置_ 选项实际上都只是在调用 `omarchy transcode ascii`，如果你想控制转换过程，可以直接运行它：

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

它接受以终端列数和行数为单位的 `--width` 和 `--height`、取值为 `braille`（默认值，也精细得多）或 `block` 的 `--mode`、用于判定哪些像素算作 logo 一部分的 `--threshold` 百分比，以及用于 logo 在深色背景上为浅色时的 `--invert`。如果转换结果变成一团，通常要调的就是阈值这个旋钮。

### 用文字代替 logo

`omarchy ascii` 会用 Delta Corps Priest 1 绘制文字，这正是 Omarchy 字标本身所用的 FIGlet 字体，所以屏幕保护程序可以写点什么，而不是只显示一张图：

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

它将文字作为参数，或者在没有给定参数时从管道读取。该字体只有字母和空格，没有数字或标点符号，所以其他任何字符都会被略去，命令会告诉你它丢弃了哪些字符。
