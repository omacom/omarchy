# 截图与录屏

屏幕上能抓取的一切，全都挂在 `Print Screen` 键上。这个键单独按下是截图，加上修饰键就是录屏、取色，或者提取某个区域里的文字。如果你的键盘上根本没有 `Print Screen` 键，`Super + Ctrl + Alt + C` 可以拍出同样的截图，`Super + Ctrl + C` 则会把整套功能以菜单形式打开。

| 热键 | 功能 |
| ------ | -------- |
| `Print Screen` | 截图 |
| `Super + Ctrl + Alt + C` | 截图 |
| `Alt + Print Screen` | 录屏（或停止正在运行的录制） |
| `Super + Shift + Ctrl + Alt + C` | 无音频录屏，跳过菜单（再次按下以停止） |
| `Super + Print Screen` | 取色器 |
| `Super + Ctrl + Print Screen` | 从某个区域提取文字 |
| `Super + Ctrl + C` | 捕获菜单 |
| `Super + Ctrl + .` | 转码图片或视频 |

## 截图

按下 `Print Screen`（或 `Super + Ctrl + Alt + C`），Omasnap，也就是 Omarchy 的截图工具，会在它的覆盖层出现之前先抓取当前聚焦的显示器，所以你瞄准时下面的画面不会有任何位移。拖出一个自由形状的区域，单击某个窗口来捕获它，或者单击空白处来捕获整个显示器。在绘制之前先按 `S`，可以捕获滚动区域。改主意了？再次按下同一个键即可关闭 Omasnap。

选好区域之后，Omasnap 会保存捕获结果，复制到剪贴板，并显示一条带缩略图的通知，就像保存的录屏一样。选择 Open 可在图片查看器中查看保存的截图，选择 Edit 可对它进行标注。

标注编辑器可以绘制箭头、线条、形状、高亮、带编号的标记、文字和安全遮盖。它还可以裁剪或挖掉图片的一部分，提取其中的文字，并添加背景。在编辑器中，按 `Return` 可复制并保存完成的 PNG，`Ctrl + C` 可只复制不保存，`Ctrl + S` 可只保存不复制。

保存的截图默认落在 `~/Pictures/Screenshots`，名称类似 `screenshot-2026-08-13_14-22-05-firefox.png`。设置 `OMASNAP_SCREENSHOT_DIR` 环境变量可使用另一个目录。环境变量应该放在哪里，见[常见问题](51-faq.md)。Omasnap 会在保存第一张截图时创建该目录。在 `~/.config/omasnap/omasnap.conf` 中设置 `[output] autosave = false` 可禁用自动保存；这样捕获结果只会被复制，并在预览中显示 7 秒，你可以用它的图钉按钮或 `Ctrl + P` 让预览一直留在屏幕上。

在终端中，`omarchy screenshot` 会打开同一个覆盖层，你还可以选择它的起始模式：`omarchy capture screenshot region`、`windows`、`fullscreen` 或 `scroll`。再传一个 `copy` 或 `save` 作为第二个参数，可以直接把截图发送到那个目标。要在输出前先编辑，使用 `omarchy screenshot --editor=overlay` 进入全屏编辑器，或使用 `omarchy screenshot --editor=window` 在单独的窗口中编辑。

### 用键盘操控选择器

选区打开时，你完全不必使用鼠标：

| 按键 | 功能 |
| --- | -------- |
| `S` | 切换滚动区域模式 |
| `Super + Arrow keys` | 在 Window 模式下于窗口之间移动 |
| `Return` | 捕获高亮的窗口 |
| `Ctrl + A` | 捕获整个当前聚焦的显示器 |
| `R` | 恢复本次会话中上一次绘制的区域 |
| `Esc` | 关闭 Omasnap |

这些绑定只在 Omasnap 打开时存在，所以它们不会与你自己配置中的任何东西冲突。

## 录屏

`Alt + Print Screen` 会打开 _Trigger > Capture > Screenrecord_，它会询问你希望音轨里有什么：无音频、桌面音频、桌面加麦克风，或者桌面加麦克风加摄像头。最后这一项只有在你确实插了摄像头时才会出现。选好之后，Omarchy 的录制选择器会让你拖出一个区域，或者单击某个窗口或显示器。要跳过菜单并立即以无音频方式录制，按 `Super + Shift + Ctrl + Alt + C`。

录制结果是一个位于 `~/Videos` 的 MP4，名称为 `screenrecording-2026-08-13_14-22-05.mp4`。设置 `OMARCHY_SCREENRECORD_DIR` 可更改这一点，但要注意，与截图目录不同，这个目录必须已经存在，否则录制会拒绝启动。

录制运行在 gpu-screen-recorder 上，它在 GPU 上以 60fps 编码，必要时会回退到 CPU。任何大于 4K 的画面都会以 4K 录制，所以这个文件到处都能播放。在它不支持的 GPU 上，比如 Apple Silicon 的，Omarchy 改用 wf-recorder 录制。

录制时，顶栏上会出现一个小指示器。单击它即可停止。你也可以再次按下 `Alt + Print Screen` 来停止，或者使用 _Trigger > Capture > Screenrecord_ 下的 _Stop Screenrecording_ 条目，该条目只在确实有东西正在录制时才会出现。

停止时，它会先做一点整理再把文件交给你：第一帧会被裁掉，如果有音频，它的响度会被拉平（至 -14 LUFS），最开始的爆音会被消掉。然后会出现一条带录制缩略图的通知。选择 _Open_ 可在 Omaview 中播放文件，选择 _Cut_ 可在 Omacut 中裁剪它。

### 可见热键

要录制演示视频？打开 _Trigger > Toggle > Visible Hotkeys On_（或运行 `omarchy toggle visible-hotkeys`），你按下的每个热键都会以一排按键的形式显示在屏幕上。只会显示包含 `Super`、`Ctrl` 或 `Alt` 的组合，绝不会显示你输入的内容，所以密码不会出现在录制里。在同一位置使用 _Visible Hotkeys Off_ 可再次将其关闭。

### 摄像头覆盖层

使用摄像头录制时，摄像头会以一个钉住的、裁剪好的人像窗口出现在你所录制画面的右下角。如果它正挡在你需要的东西上面，可以随时调整它的大小：

| 热键 | 功能 |
| ------ | -------- |
| `Super + Alt + [` | 让摄像头覆盖层变小 |
| `Super + Alt + ]` | 让摄像头覆盖层变大 |

一共有三种尺寸（小、中、大），热键会在它们之间步进。中是默认值。它们与录制画面成比例，所以无论你录制的是 1080p 显示器还是 6K 显示器，摄像头都会占据画面中相同的比例。如果你录制的是某个区域而不是整个显示屏，覆盖层会锚定到该区域的角落，而不是显示器的角落，所以它会留在画面之内。

你也可以用 `omarchy capture webcam resize small` 直接调用它，或者用 `reset` 回到中。

## 在通话中共享你的屏幕

当你在视频通话中按下共享按钮时，无论那是在浏览器或 Web 应用里的 Google Meet、Zoom、Teams 还是 Slack，Omarchy 都会打开它自己的选择器，并询问对方应该看到什么。它会跟随你的主题，并显示每个选项的预览。

1. 从通话中开始共享，方式和在任何其他系统上一样。
2. 选择要共享的内容：你的某个屏幕（选择器打开时就在这个标签页上）、单个窗口，或者你拖出的某个区域。
3. 单击预览。单击一次就够了。

从通话本身停止共享。

同样的选择器也会在任何其他要求捕获你屏幕的应用面前出现。

## 文字、QR 码和颜色

`Super + Ctrl + Print Screen` 会选择一个区域，并把其中的文字放到剪贴板上。这在[文本提取](15-text-extraction-dictation.md#text-extraction)中有介绍。

_Trigger > Capture > QR Code_ 对 QR 码做同样的事。选择包含该码的区域，解码后的值就会进入剪贴板。它只查找 QR 码，不查找其他条形码。

解码后的值只会进入剪贴板，不去任何其他地方。它不会被打印，不会出现在通知里，也不会留在[剪贴板历史](11-unified-clipboard-history.md#clipboard-history)中。QR 码经常携带机密，比如双因素认证的设置码，你不会希望那种东西出现在日志里。粘贴仍然能正常工作。

`Super + Print Screen`（或 _Trigger > Capture > Color_）会把光标变成吸管。单击屏幕上的任何东西，颜色就会落在剪贴板上。再次按下该热键，可在不取色的情况下退出。

## 分享前先转码

4K 录屏或手机上的原始 HEIC 往往太大，没法直接发送。`Super + Ctrl + .`（或 _Trigger > Transcode_）可以解决这个问题。它会先在 `~/Pictures` 和 `~/Videos` 上给你一个模糊文件选择器，然后询问格式和尺寸。

图片会转成 jpg 或 png，分高、中、低三档，宽度上限分别为 3160、2160 和 1080 像素。视频会转成 mp4 或动态 gif，分 4k、1080p 或 720p。转换后的文件会写在原文件旁边，名称中带有分辨率（`demo-1080p.mp4`），并且路径会以文件 URI 的形式复制到剪贴板，所以你可以直接把它粘贴到接受文件拖放的应用中。

如果你已经知道自己想要什么，它也可以在终端中使用：`omarchy transcode ~/Videos/demo.mov mp4 1080p`。还有一个 `omarchy transcode ascii`，它会把图片变成 ASCII 艺术字。那个主要用于[品牌定制](42-branding.md)。

## 把它发送到某处

拿到文件之后，`Super + Ctrl + S` 会打开 Share 菜单，并通过 LocalSend 把它发送到你网络上的另一台设备。相关内容见 [LocalSend](20-guis.md#localsend)。
