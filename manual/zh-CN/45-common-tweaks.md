# 常见调整

这些是人们最常对 Omarchy 做的一些小改动。关于配置文件存放在哪里以及它们如何工作，请参阅[配置文件](44-dotfiles.md)。

偶尔，系统更新必须将某个配置恢复到原始状态。如果发生这种情况，你的更改不会丢失，而是会被放入原始文件旁边的 `.bak.<timestamp>` 文件中。

如果你搞砸了什么，可以通过 Omarchy 菜单（`Super + Space`）中的_更新 > 配置_恢复单个配置。如果你真的把一切都搞砸了，请参阅[重置为默认设置](44-dotfiles.md#resetting-to-the-defaults)。

### 始终显示所有托盘图标

默认情况下，Dropbox、1Password 或 Steam 等托盘图标隐藏在顶栏的托盘展开箭头后面，当你将指针悬停在箭头上时它们才会显示。如果你希望它们始终显示出来，右键点击展开箭头以打开托盘图标管理器，然后固定你想保持可见的图标。你也可以隐藏那些你永远不想看到的图标。

### 圆角窗口边角

Omarchy 的默认设计是直角边角，但如果你想让它柔和一点，可以在 Omarchy 菜单中选择_外观 > 窗口 > 边角 > 圆角_，或运行 `omarchy hyprland corners rounded`。_主题_会恢复为主题所使用的样式。

要选择你自己的圆角半径，请保持在_主题_（`omarchy hyprland corners theme`），因为圆角和直角会在你的配置之后加载并覆盖它。然后在 `~/.config/hypr/looknfeel.lua` 中取消 rounding 的注释：

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### 移除窗口间隙

在笔记本电脑显示屏上，有些人不喜欢在窗口间隙上浪费任何像素（甚至顶栏也可以用 `Super + Shift + Space` 关闭）。通过 Omarchy 菜单中的_外观 > 窗口 > 关闭间隙_，或 `Super + Shift + Backspace`，可以关闭所有间隙和边框。它们会保持关闭状态，直到你重新打开它们。

### 让内容更容易看清

当屏幕难以阅读或过于繁杂时，Omarchy 提供了一些设置：

- **缩放整个屏幕。** `Super + Ctrl + Z` 会放大指针所在的位置，并且视图会随着你移动指针而跟随。再次按下可进一步放大，按 `Super + Ctrl + Alt + Z` 则完全缩小回去。
- **让各处的文字更大。** 顶栏的显示面板有一个文字大小设置，它会缩放 Omarchy 自己的菜单和面板、应用以及终端中的文字，而不会让其他内容也变大。在终端中运行 `omarchy display text size 16` 也可以做到，运行 `omarchy display text size reset` 则恢复原样。
- **让一切都更大。** `Super + /` 会逐步提高显示缩放比例，`Super + Alt + /` 会逐步降低。请参阅[显示器](34-monitors.md)。
- **无动态效果。** Omarchy 菜单中的_外观 > 关闭动画_会关闭动画、模糊和阴影。
- **不透明窗口。** _外观 > 窗口 > 不透明度 > 不透明_会阻止任何内容透过你正在阅读的窗口显示出来。
- **用听写代替打字。** 按住 `Right Alt` 并说话。请参阅[听写](15-text-extraction-dictation.md)。

Omarchy 不附带屏幕阅读器、屏幕键盘或粘滞键。

### 语言和区域

Omarchy 支持 50 种语言，与 omarchy.org 的语言集合相同，英语是默认语言。要切换语言，请打开 Omarchy 菜单并转到_设置 > 区域 > 语言_，或在终端中运行 `omarchy language <code>`（`omarchy language list` 会显示语言代码）。菜单、桌面和 Omarchy 自己的通知会立即更改语言，之后打开的每个应用也会跟随更改。已经打开的应用会在你重新启动它们后切换。

![Omarchy 菜单在英语、加泰罗尼亚语、希腊语、波兰语和僧伽罗语之间切换](images/language-menu.webp)

要保留语言，但按另一个区域的方式书写日期、时间、数字、货币、单位和纸张尺寸（比如使用欧洲日期格式和 24 小时制的英语），请在_设置 > 区域 > 格式_下选择一个区域，每个选项都会显示一个示例，或运行 `omarchy region formats <code>`（`omarchy region formats list` 会显示代码）。_与语言相同_会恢复为该语言自己的格式。与切换语言一样，它会影响你之后打开的应用。

Omarchy 有两个版本。中国版带有 Omarchy 的中国镜像（更新从其下载的服务器），并用可在中国大陆使用的应用及其快捷键代替被屏蔽的应用。全球版是其他一切。安装程序会根据中国大陆时区选择中国版。

要切换版本，请在_设置 > 区域 > 版本_下选择_中国版_或_全球版_，或运行 `omarchy region set cn` 或 `omarchy region set global`。它会立即添加该版本的应用和快捷键，并从其镜像更新系统；npm、pip 和 Go 等开发者工具会在你下次重新启动后跟随切换。
