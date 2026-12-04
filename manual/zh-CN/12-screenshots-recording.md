# 截图与录屏

屏幕上能抓取的一切，全都挂在 Print Screen 键上。单独按这个键是拍照，加修饰键则可以录屏、取色，或提取某个区域内的文字。如果你的键盘根本没有 Print Screen 键，`Super + Ctrl + Alt + C` 可以截取同样的截图，`Super + Ctrl + C` 则会把整套功能打开为菜单。

| 快捷键 | 功能 |
| ------ | -------- |
| `Print Screen` | 截图 |
| `Super + Ctrl + Alt + C` | 截图 |
| `Alt + Print Screen` | 录屏（或停止正在进行的录制） |
| `Super + Shift + Ctrl + Alt + C` | 无音频录屏，跳过菜单（再次按下可停止） |
| `Super + Print Screen` | 取色器 |
| `Super + Ctrl + Print Screen` | 从某个区域提取文字 |
| `Super + Ctrl + C` | 捕获菜单 |
| `Super + Ctrl + .` | 转码图片或视频 |

## 截图

按下 `Print Screen`（或 `Super + Ctrl + Alt + C`），Omasnap 会在其覆盖层出现之前先捕获当前聚焦的显示器，所以你瞄准时画面不会有任何位移。拖动出一个自由形状的区域，点击某个窗口来捕获它，或点击空白区域来捕获整个显示器。在绘制之前按 `S`，可以捕获滚动区域。改主意了？再次按同一个键即可关闭 Omasnap。

选定区域后，Omasnap 会保存捕获内容、将其复制到剪贴板，并显示一条带缩略图的通知，就像保存屏幕录制时一样。选择“打开”可在图片查看器中查看已保存的截图，或选择“编辑”来对它进行标注。

标注编辑器可以绘制箭头、线条、形状、高亮、编号标记、文字和安全遮盖；裁剪或抠除图片的一部分；对其文字进行 OCR；还可以添加背景。在编辑器中，按 `Enter` 复制并保存完成的 PNG，按 `Ctrl + C` 只复制不保存，或按 `Ctrl + S` 只保存不复制。

已保存的截图默认落在 `~/Pictures/Screenshots` 中，名称类似 `screenshot-2026-08-13_14-22-05-firefox.png`。设置 `OMASNAP_SCREENSHOT_DIR` 可以使用另一个目录——有关会话环境变量应该放在哪里，请参阅[常见问题](46-faq.md)。Omasnap 会在保存第一张截图时创建该目录。在 `~/.config/omasnap/omasnap.conf` 中设置 `[output] autosave = false` 可禁用自动保存；此时捕获内容只会被复制，并显示在一个 7 秒的预览中，你可以用其固定按钮或 `Ctrl + P` 让它一直留在屏幕上。

在终端中，`omarchy screenshot` 会打开同一个覆盖层，你可以选择它的起始模式：`omarchy capture screenshot region`、`windows`、`fullscreen` 或 `scroll`。第二个参数使用 `copy` 或 `save`，会把截图直接发送到该目标。要在输出之前编辑，请使用 `omarchy screenshot --editor=overlay` 打开全屏编辑器，或使用 `omarchy screenshot --editor=window` 打开一个单独的窗口。

### 用键盘操控选取器

选取界面打开时，你完全不必使用鼠标：

| 按键 | 功能 |
| --- | -------- |
| `S` | 切换滚动区域模式 |
| `Super + Arrow keys` | 在窗口模式下在各个窗口间移动 |
| `Return` | 捕获当前高亮的窗口 |
| `Ctrl + A` | 捕获整个当前聚焦的显示器 |
| `R` | 恢复本次会话中上次绘制的区域 |
| `Esc` | 关闭 Omasnap |

这些绑定只在 Omasnap 打开时存在，所以它们不会与你自己配置中的任何内容冲突。

## 屏幕录制

`Alt + Print Screen` 会打开 _Trigger > Capture > Screenrecord_，它会询问你希望音轨里有什么：无音频、桌面音频、桌面加麦克风，或者桌面加麦克风加摄像头。最后一项只有在你确实插了摄像头时才会出现。选择一项后，Omarchy 的录制选取器会让你拖动出一个区域，或点击某个窗口或显示器。要跳过菜单并立即开始无音频录制，请按 `Super + Shift + Ctrl + Alt + C`。

录制运行在 gpu-screen-recorder 上，它在 GPU 上以 60fps 编码，必要时回退到 CPU。任何大于 4K 的内容都会以 4K 录制，所以文件在哪儿都能播放。在它不支持的 GPU 上，例如 Apple Silicon 的，Omarchy 会改用 wf-recorder 录制。结果是一个位于 `~/Videos` 中的 MP4，名为 `screenrecording-2026-08-13_14-22-05.mp4`。设置 `OMARCHY_SCREENRECORD_DIR` 可以更改这个位置——但请注意，与截图目录不同，这个目录必须已经存在，否则录制会拒绝开始。

录制期间，栏里会出现一个小指示器。点击它即可停止。你也可以再次按 `Alt + Print Screen` 停止，或使用 _Trigger > Capture > Screenrecord_ 下的 _Stop Screenrecording_ 条目，该条目只在确实有内容正在录制时才会出现。

停止时会先做一点整理，再把文件交给你：第一帧会被修剪，如果有音频，它会被标准化到 -14 LUFS，并且 PipeWire 捕获时最开始的那一下爆音会被静音。然后会出现一条带录制缩略图的通知。选择 _Open_ 在 Omaview 中播放该文件，或选择 _Cut_ 在 Omacut 中修剪它。

### 摄像头覆盖层

用摄像头录制时，摄像头会以一个固定的、裁剪过的人像窗口出现在你正在录制内容的右下角。如果它挡住了你需要的东西，可以随时调整它的大小：

| 快捷键 | 功能 |
| ------ | -------- |
| `Super + Alt + [` | 让摄像头覆盖层变小 |
| `Super + Alt + ]` | 让摄像头覆盖层变大 |

一共有三种尺寸——小、中、大——快捷键在它们之间步进。中是默认尺寸。它们与录制内容成比例，所以无论你录制的是 1080p 显示器还是 6K 显示器，摄像头在画面中占据的比例都相同。而且如果你录制的是一个区域而不是整个显示器，覆盖层会锚定到该区域的角落而不是显示器的角落，所以它会一直留在画面内。

你也可以直接用 `omarchy-capture-webcam-resize small` 调用它，或用 `reset` 回到中。

## 文字、QR 码和颜色

`Super + Ctrl + Print Screen` 会选定一个区域，并对其进行 OCR 后放到剪贴板上。这部分在[文本提取与听写](11-text-extraction-dictation.md)中有完整说明。

_Trigger > Capture > QR Code_ 对 QR 码用了同样的招数。选定包含该码的区域，解码出的值就会进入剪贴板。它只查找 QR 码——否则密集的屏幕内容很容易误报为条形码。有一点值得知道：解码出的值只会进入剪贴板，别处都不会有。它不会被打印出来，不会出现在通知中，而且会被标记为敏感内容，所以不会留在[剪贴板历史](08-unified-clipboard-history.md)中。QR 码经常携带秘密——比如 2FA 设置码背后的 `otpauth://` URI——你不会希望那种东西出现在日志里。粘贴仍然可以正常使用。

`Super + Print Screen`（或 _Trigger > Capture > Color_）会把光标变成一个吸管。点击屏幕上的任何东西，该颜色就会落到剪贴板上。再次按该快捷键可以在不取色的情况下退出。

## 分享前转码

一段 4K 屏幕录制，或手机上的一张原始 HEIC，往往太大，没法直接发送。`Super + Ctrl + .`（或 _Trigger > Transcode_）可以解决这个问题。它会为你提供一个覆盖 `~/Pictures` 和 `~/Videos` 的模糊文件选取器，然后询问格式和尺寸。

图片会转为 jpg 或 png，并分为高、中、低三档，宽度上限分别为 3160、2160 和 1080 像素。视频会转为 mp4 或动态 gif，分辨率为 4k、1080p 或 720p。转换后的文件会写在原文件旁边，名称中带有分辨率——`demo-1080p.mp4`——并且其路径会作为文件 URI 复制到剪贴板，所以你可以直接把它粘贴到接受文件拖放的应用中。

如果你已经知道自己想要什么，它在终端中也能用：`omarchy transcode ~/Videos/demo.mov mp4 1080p`。还有一个 `omarchy transcode ascii`，它会把图片变成 ASCII 艺术——那个主要用于[品牌定制](41-branding.md)。

## 把它发送到某处

拿到文件后，`Super + Ctrl + S` 会打开 Share 菜单，并通过 LocalSend 把它发送到你网络上的另一台设备。有关这一点，请参阅[图形界面应用](22-guis.md)。
