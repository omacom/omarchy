# 常见微调

这些是人们最常对 Omarchy 的外观做的小改动。有关配置文件的位置和工作方式，请参阅[配置文件](44-dotfiles.md)。

偶尔，系统更新不得不将某个配置恢复到原始状态。如果发生这种情况，你的更改不会丢失，而是会被放入原文件旁边的 `.bak.<timestamp>` 文件中。

如果你搞砸了，可以通过 Omarchy 菜单（`Super + Space`）中的 _Update > Config_ 恢复单个配置。如果你把一切都_真的_搞得一团糟，请参阅[重置为默认设置](44-dotfiles.md#resetting-to-the-defaults)。

### 始终显示所有托盘图标

默认情况下，Dropbox、1Password 或 Steam 等托盘图标会隐藏在顶栏的托盘展开箭头后面，将鼠标悬停在上面时才会显示出来。如果你希望它们始终露在外面，请右键点击展开箭头以打开托盘图标管理器，然后固定你想保持可见的图标。你也可以隐藏那些你永远不想看到的图标。

### 圆角窗口边角

Omarchy 的默认设计采用直角边角，但如果你想让它柔和一些，请在 Omarchy 菜单中选择 _Appearance > Windows > Window Corners > Rounded Corners_，或运行 `omarchy hyprland corners rounded`。_Theme Corners_ 则会恢复为主题所用的样式。

要选择你自己的圆角半径，请保持使用 _Theme Corners_（`omarchy hyprland corners theme`），因为 Rounded 和 Sharp 会在你的配置之后加载并覆盖它。然后取消 `~/.config/hypr/looknfeel.lua` 中 rounding 的注释：

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### 移除窗口间隙

在笔记本电脑显示屏上，有些人不喜欢在窗口间隙上浪费任何像素（甚至顶栏也可以用 `Super + Shift + Space` 关闭）。通过 Omarchy 菜单中的 _Appearance > Windows > Window Gaps Off_，或 `Super + Shift + Backspace`，可关闭所有间隙和边框。它们会保持关闭状态，直到你重新开启。

### 让内容更容易看清

Omarchy 有一些设置，适用于屏幕难以阅读或画面过于繁杂的情况：

- **放大整个屏幕。** `Super + Ctrl + Z` 可放大指针所在的位置，视图会随着你移动指针而跟随。再按一次可进一步放大，按 `Super + Ctrl + Alt + Z` 可完全恢复。
- **让所有文字更大。** 顶栏的显示面板有一个文字大小设置，可缩放 Omarchy 自身菜单和面板、应用以及终端中的文字，而不会让其他内容也变大。在终端中运行 `omarchy display text size 16` 即可实现，`omarchy display text size reset` 则恢复原样。
- **让一切都更大。** `Super + /` 可逐步提高显示缩放，`Super + Alt + /` 则逐步降低。请参阅[显示器](34-monitors.md)。
- **无动画。** Omarchy 菜单中的 _Appearance > Animations Off_ 可关闭动画、模糊和阴影。
- **不透明窗口。** _Appearance > Windows > Window Opacity > Opaque Windows_ 可防止任何内容透过你正在阅读的窗口显示出来。
- **用听写代替打字。** 按住 `Right Alt` 并说话。请参阅[听写](15-text-extraction-dictation.md)。

Omarchy 不附带屏幕阅读器、屏幕键盘或粘滞键。
