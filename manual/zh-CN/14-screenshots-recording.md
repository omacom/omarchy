# 截图与录屏

屏幕上能抓取的一切都挂在 `Print Screen` 键上。单独按这个键是拍照，配合修饰键则可以录屏、取色，或提取某个区域内的文字。如果你的键盘根本没有 `Print Screen` 键，`Super + Ctrl + Alt + C` 可以截取同样的截图，`Super + Ctrl + C` 则会以菜单形式打开整套功能。

| 快捷键 | 功能 |
| ------ | -------- |
| `Print Screen` | 截图 |
| `Super + Ctrl + Alt + C` | 截图 |
| `Alt + Print Screen` | 录屏（或停止正在运行的录制） |
| `Super + Shift + Ctrl + Alt + C` | 无音频录屏，跳过菜单（再次按下可停止） |
| `Super + Print Screen` | 取色器 |
| `Super + Ctrl + Print Screen` | 从区域中提取文字 |
| `Super + Ctrl + C` | 捕获菜单 |
| `Super + Ctrl + .` | 转码图片或视频 |

## 截图

按下 `Print Screen`（或 `Super + Ctrl + Alt + C`），Omasnap，也就是 Omarchy 的截图工具，会在它的覆盖层出现之前先捕获当前聚焦的显示器，这样你在瞄准时，画面下方的任何东西都不会移位。拖动选取任意形状的区域，点击一个窗口将其捕获，或点击空白区域捕获整个显示器。在绘制之前按下 `S`，可以捕获滚动区域。改主意了？再次按下同一个键即可关闭 Omasnap。

选好区域后，Omasnap 会保存捕获内容、将其复制到剪贴板，并显示一条带缩略图的通知，就像已保存的屏幕录制那样。选择 Open 即可在图片查看器中查看已保存的截图，或选择 Edit 对其进行标注。

标注编辑器可以绘制箭头、线条、形状、高亮、编号标记和文字，还可以添加安全涂抹遮盖。它还可以裁剪或剪除图片的一部分、提取其中的文字，并添加背景。在编辑器中，按下 `Return` 可复制并保存完成的 PNG，按下 `Ctrl + C` 可只复制不保存，或按下 `Ctrl + S` 可只保存不复制。

已保存的截图默认存放在 `~/Pictures/Screenshots`，文件名例如 `screenshot-2026-08-13_14-22-05-firefox.png`。设置 `OMASNAP_SCREENSHOT_DIR` 环境变量可以改用其他目录。有关环境变量应该放在哪里，请参阅[常见问题](51-faq.md)。Omasnap 在保存第一张截图时会创建该目录。在 `~/.config/omasnap/omasnap.conf` 中设置 `[output] autosave = false` 可以禁用自动保存；此时捕获内容只会被复制，并在一个预览中显示 7 秒，你可以用它的固定按钮或 `Ctrl + P` 让预览一直留在屏幕上。

在终端中，`omarchy screenshot` 会打开相同的覆盖层，你还可以选择它的起始模式：`omarchy capture screenshot region`、`windows`、`fullscreen` 或 `scroll`。第二个参数使用 `copy` 或 `save`，会将截图直接发送到那个目标。若要在输出前编辑，使用 `omarchy screenshot --editor=overlay` 打开全屏编辑器，或使用 `omarchy screenshot --editor=window` 在单独的窗口中打开。

### 用键盘操控选择器

选择界面打开时，你完全不必使用鼠标：

| 键 | 功能 |
| --- | -------- |
| `S` | 切换滚动区域模式 |
| `Super + Arrow keys` | 在窗口模式下在各窗口之间移动 |
| `Return` | 捕获高亮显示的窗口 |
| `Ctrl + A` | 捕获完整的当前聚焦显示器 |
| `R` | 恢复本次会话中上次绘制的区域 |
| `Esc` | 关闭 Omasnap |

这些绑定只在 Omasnap 打开时存在，因此不会与你自己配置中的任何内容冲突。

## 屏幕录制

`Alt + Print Screen` 会打开 _Trigger > Capture > Screenrecord_，它会询问你希望音轨上有什么：无音频、桌面音频、桌面加麦克风，或者桌面加麦克风加摄像头。最后一项只有在你确实插了摄像头时才会显示。选好一项后，Omarchy 的录制选择器会让你拖动选取一个区域，或点击一个窗口或显示器。若要跳过菜单并立即开始无音频录制，按下 `Super + Shift + Ctrl + Alt + C`。

结果是一个位于 `~/Videos` 的 MP4，名为 `screenrecording-2026-08-13_14-22-05.mp4`。设置 `OMARCHY_SCREENRECORD_DIR` 可以更改这一点，但请注意，与截图目录不同，这个目录必须已经存在，否则录制会拒绝启动。

录制基于 gpu-screen-recorder 运行，它在 GPU 上以 60fps 编码，必要时回退到 CPU。任何大于 4K 的内容都会以 4K 录制，因此文件可以在任何地方播放。在它不支持的 GPU 上，比如 Apple Silicon 的 GPU，Omarchy 会改用 wf-recorder 录制。

录制时，顶栏上会出现一个小指示器。点击它即可停止。你也可以再次按下 `Alt + Print Screen` 来停止，或使用 _Trigger > Capture > Screenrecord_ 下的 _Stop Screenrecording_ 条目，该条目只在确实有内容正在录制时才会出现。

停止时会先做一点整理，再把文件交给你：第一帧会被裁掉，如果有音频，它的响度会被均衡（至 -14 LUFS），最开头的那一声爆音也会被静音。然后会出现一条带录制缩略图的通知。选择 _Open_ 可在 Omaview 中播放文件，或选择 _Cut_ 在 Omacut 中对其进行修剪。

### 摄像头覆盖层

当你使用摄像头录制时，摄像头会以一个固定、裁剪好的人像窗口出现在你正在录制内容的右下角。如果它正盖在你需要的东西上面，可以随时调整它的大小：

| 快捷键 | 功能 |
| ------ | -------- |
| `Super + Alt + [` | 让摄像头覆盖层变小 |
| `Super + Alt + ]` | 让摄像头覆盖层变大 |

有三种尺寸（小、中、大），快捷键可在它们之间逐级切换。中等是默认值。它们的尺寸与录制内容成比例，因此无论你录制的是 1080p 显示器还是 6K 显示器，摄像头都会占据画面中相同的比例。而且如果你录制的是一个区域而不是整个显示屏，覆盖层会锚定在该区域的角落而不是显示器的角落，这样它就会一直留在画面内。

你也可以直接用 `omarchy capture webcam resize small` 调用它，或用 `reset` 回到中等尺寸。

## 在通话中共享你的屏幕

当你点击视频通话中的共享按钮时，无论是在浏览器中还是作为网页应用使用 Google Meet、Zoom、Teams 或 Slack，Omarchy 都会打开它自己的选择器，询问对方应该看到什么。它会跟随你的主题，并显示每个选项的预览。

1. 从通话中开始共享，方式与在任何其他系统上相同。
2. 选择要共享的内容：你的某个屏幕（选择器打开时默认就在这个标签页）、单个窗口，或你拖动选出的一个区域。
3. 点击预览。点击一次就够了。

从通话本身停止共享。

同样的选择器也会在任何其他要求捕获你屏幕的应用中出现。

## 文字、QR 码和颜色

`Super + Ctrl + Print Screen` 会选择一个区域，并将其中文字放入剪贴板。这在[文本提取](15-text-extraction-dictation.md#text-extraction)中有介绍。

_Trigger > Capture > QR Code_ 对 QR 码也能玩同样的把戏。选择包含该码的区域，解码后的值就会进入剪贴板。它只查找 QR 码，不查找其他条形码。

解码后的值只会进入剪贴板，不去任何其他地方。它不会被打印出来，不会出现在通知中，也不会留在[剪贴板历史](11-unified-clipboard-history.md#clipboard-history)里。QR 码经常携带机密，比如双重身份验证的设置码，你不会想让它出现在日志里。粘贴仍然可以正常使用。

`Super + Print Screen`（或 _Trigger > Capture > Color_）会把光标变成滴管。点击屏幕上的任意东西，颜色就会进入剪贴板。再次按下快捷键可以退出而不取色。

## 共享前先转码

4K 屏幕录制或手机拍的原始 HEIC 往往太大，没法直接发送。`Super + Ctrl + .`（或 _Trigger > Transcode_）可以解决这个问题。它会为你提供一个覆盖 `~/Pictures` 和 `~/Videos` 的模糊文件选择器，然后询问格式和尺寸。

图片可以转到 jpg 或 png 的高、中、低档，它们的宽度上限分别是 3160、2160 和 1080 像素。视频可以转到 mp4 或动态 gif，尺寸为 4k、1080p 或 720p。转换后的文件会写在原始文件旁边，名称中带有分辨率（`demo-1080p.mp4`），路径会作为文件 URI 复制到剪贴板，这样你就可以直接将它粘贴到支持文件拖放的应用中。

它也可以在终端中工作，如果你已经知道自己想要什么：`omarchy transcode ~/Videos/demo.mov mp4 1080p`。还有一个 `omarchy transcode ascii`，它可以将图片转成 ASCII 艺术。那个主要是用于[品牌塑造](42-branding.md)的。

## 把它发送到某处

拿到文件后，`Super + Ctrl + S` 会打开 Share 菜单，并通过 LocalSend 将它发送到你网络上的另一台设备。有关这一点，请参阅 [LocalSend](20-guis.md#localsend)。
