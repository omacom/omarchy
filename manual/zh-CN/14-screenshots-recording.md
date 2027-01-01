# 截图与录屏

你能从屏幕上抓取的一切，全都挂在 `Print Screen` 键上。单独按这个键是拍照，加修饰键则分别是录制、取色，或提取某个区域里的文本。如果你的键盘根本没有 `Print Screen` 键，`Super + Ctrl + Alt + C` 也能拍出同样的截图，而 `Super + Ctrl + C` 会把整套功能以菜单形式打开。

| 快捷键 | 功能 |
| ------ | -------- |
| `Print Screen` | 截图 |
| `Super + Ctrl + Alt + C` | 截图 |
| `Alt + Print Screen` | 录屏（或停止正在运行的录制） |
| `Super + Shift + Ctrl + Alt + C` | 无音频录屏，跳过菜单（再按一次停止） |
| `Super + Print Screen` | 取色器 |
| `Super + Ctrl + Print Screen` | 从区域中提取文本 |
| `Super + Ctrl + C` | 捕获菜单 |
| `Super + Ctrl + .` | 转码图片或视频 |

## 截图

按下 `Print Screen`（或 `Super + Ctrl + Alt + C`），Omarchy 的截图工具 Omasnap 会在它的叠加层出现之前先捕获当前聚焦的显示器，这样你瞄准时画面不会有任何移位。拖出一个自由形状的区域，单击某个窗口来捕获它，或者单击空白处来捕获整个显示器。在绘制之前按 `S`，可以捕获滚动区域。改主意了？再按一次同一个键就能关闭 Omasnap。

选好区域后，Omasnap 会保存截图、把它复制到剪贴板，并显示一条带缩略图的通知，就像保存屏幕录像时一样。选择 Open 可以在图片查看器里查看已保存的截图，选择 Edit 则可以给它做标注。

标注编辑器可以绘制箭头、线条、形状、高亮、带编号的标记、文本，以及安全遮盖。它还能裁剪或抠出图片的一部分、提取其中的文本，并添加背景。在编辑器里，按 `Return` 可以复制并保存完成后的 PNG，按 `Ctrl + C` 可以只复制不保存，按 `Ctrl + S` 可以只保存不复制。

已保存的截图默认落在 `~/Pictures/Screenshots`，文件名形如 `screenshot-2026-08-13_14-22-05-firefox.png`。设置 `OMASNAP_SCREENSHOT_DIR` 环境变量即可改用其他目录。环境变量该放在哪里，见[常见问题](51-faq.md)。Omasnap 会在保存第一张截图时创建该目录。在 `~/.config/omasnap/omasnap.conf` 里设置 `[output] autosave = false` 可以禁用自动保存；这时截图只会被复制，并显示一个持续 7 秒的预览，你可以用它的图钉按钮或 `Ctrl + P` 把预览固定在屏幕上。

在终端里，`omarchy screenshot` 会打开同一个叠加层，你还可以选择它的起始模式：`omarchy capture screenshot region`、`windows`、`fullscreen` 或 `scroll`。第二个参数传 `copy` 或 `save`，可以把截图直接发送到那个目标。要在输出前先编辑，用 `omarchy screenshot --editor=overlay` 打开全屏编辑器，或用 `omarchy screenshot --editor=window` 打开一个单独的窗口。

### 用键盘操控选取器

选区界面打开时，你完全不必使用鼠标：

| 按键 | 功能 |
| --- | -------- |
| `S` | 切换滚动区域模式 |
| `Super + Arrow keys` | 在窗口模式下在各窗口之间移动 |
| `Return` | 捕获高亮的窗口 |
| `Ctrl + A` | 捕获完整的当前聚焦显示器 |
| `R` | 恢复本次会话中上次绘制的区域 |
| `Esc` | 关闭 Omasnap |

这些绑定只在 Omasnap 打开时存在，所以不会和你自己配置里的任何绑定冲突。

## 屏幕录制

`Alt + Print Screen` 会打开 _Trigger > Capture > Screenrecord_，它会问你想让音轨里有什么：无音频、桌面音频、桌面加麦克风，或者桌面加麦克风加摄像头。最后一项只有在你确实插了摄像头时才会出现。选好之后，Omarchy 的录制选取器会让你拖出一个区域，或者单击某个窗口或显示器。要跳过菜单、立刻以无音频开始录制，按 `Super + Shift + Ctrl + Alt + C`。

结果是一个位于 `~/Videos` 的 MP4，名为 `screenrecording-2026-08-13_14-22-05.mp4`。设置 `OMARCHY_SCREENRECORD_DIR` 可以更改这个位置，但请注意，和截图目录不同，这个目录必须已经存在，否则录制会拒绝启动。

录制运行在 gpu-screen-recorder 上，它在 GPU 上以 60fps 编码，必要时会回退到 CPU。任何大于 4K 的内容都会按 4K 录制，这样文件到处都能播放。在它不支持的 GPU 上，比如 Apple Silicon 的，Omarchy 会改用 wf-recorder 录制。

录制期间，顶栏会出现一个小指示器。单击它即可停止。你也可以再次按 `Alt + Print Screen` 停止，或者使用 _Trigger > Capture > Screenrecord_ 下的 _Stop Screenrecording_ 条目停止，它只在确实有内容正在录制时才会出现。

停止时会先做一点整理，再把文件交给你：第一帧会被修剪掉，如果有音频，它的响度会被匀整（到 -14 LUFS），最开头的那一下爆音会被静音。然后会出现一条带录制缩略图的通知。选择 _Open_ 可以在 Omaview 里播放文件，选择 _Cut_ 可以在 Omacut 里修剪它。

### 可见快捷键

在做录屏演示？打开 _Trigger > Toggle > Visible Hotkeys On_（或运行 `omarchy toggle visible-hotkeys`），你按下的每个快捷键都会以一排按键的形式显示在屏幕上。只会显示带 `Super`、`Ctrl` 或 `Alt` 的组合，绝不会显示你输入的内容，所以密码不会跑进录像里。同一个位置的 _Visible Hotkeys Off_ 可以把它再次关掉。

### 摄像头叠加层

用摄像头录制时，摄像头会以一个已固定、已裁剪的竖版窗口出现在你所录制内容的右下角。如果它正挡在你需要的东西上面，可以即时调整它的大小：

| 快捷键 | 功能 |
| ------ | -------- |
| `Super + Alt + [` | 让摄像头叠加层更小 |
| `Super + Alt + ]` | 让摄像头叠加层更大 |

一共有三档大小（小、中、大），快捷键会在它们之间步进。中是默认档。它们按录制的比例缩放，所以无论你录的是 1080p 显示器还是 6K 显示器，摄像头占画面的份额都一样。而且如果你录的是一个区域而不是整个显示器，叠加层会锚定到那个区域的角落，而不是显示器的角落，这样它就会留在画面之内。

你也可以直接调用它：`omarchy capture webcam resize small`，或用 `reset` 回到中档。

## 在通话中共享屏幕

当你在视频通话里点下共享按钮时，无论那是在浏览器或网页应用里的 Google Meet、Zoom、Teams 还是 Slack，Omarchy 都会打开它自己的选取器，问你想让对方看到什么。它会跟随你的主题，并显示每个选项的预览。

1. 从通话里开始共享，方式和在任何其他系统上一样。
2. 选择要共享的内容：你的某个屏幕（选取器打开时就在这个标签页上）、单个窗口，或者你拖出的一个区域。
3. 单击预览。单击一次就够了。

从通话本身停止共享。

任何其他要求捕获你屏幕的应用，也会调起同一个选取器。

## 文本、QR 码和颜色

`Super + Ctrl + Print Screen` 会选择一个区域，并把其中的文本放到剪贴板上。这部分在[文本提取](15-text-extraction-dictation.md#text-extraction)里有讲。

_Trigger > Capture > QR Code_ 对 QR 码玩的是同一套把戏。选择包含该码的区域，解码后的值就会进入剪贴板。它只查找 QR 码，不查找其他条形码。

解码后的值只会进入剪贴板，别处都不会去。它不会被打印出来，不会出现在通知里，也不会留在[剪贴板历史](11-unified-clipboard-history.md#clipboard-history)里。QR 码经常携带秘密，比如双重身份验证的设置码，你不会想让那种东西出现在日志里。粘贴仍然可以正常工作。

`Super + Print Screen`（或 _Trigger > Capture > Color_）会把光标变成吸管。在屏幕上单击任何东西，颜色就会落到剪贴板上。再次按这个快捷键，可以不取色就退出。

## 分享前转码

一段 4K 屏幕录像，或者一张从手机里出来的原始 HEIC，往往大到没法直接发送。`Super + Ctrl + .`（或 _Trigger > Transcode_）就是来解决这个问题的。它会给你一个覆盖 `~/Pictures` 和 `~/Videos` 的模糊文件选取器，然后询问格式和大小。

图片会转到 jpg 或 png 的高、中、低档，它们的宽度上限分别是 3160、2160 和 1080 像素。视频会转到 mp4 或动态 gif 的 4k、1080p 或 720p。转换后的文件会写在原文件旁边，名字里带分辨率（`demo-1080p.mp4`），并且路径会以文件 URI 的形式复制到剪贴板上，这样你就可以直接把它粘贴进接受文件拖放的应用里。

如果你已经知道自己想要什么，它在终端里也能工作：`omarchy transcode ~/Videos/demo.mov mp4 1080p`。还有 `omarchy transcode ascii`，它会把图片变成 ASCII 艺术图。那个主要是给[品牌定制](42-branding.md)用的。

### 放大与转录

还有两条命令使用[本地模型](32-ai.md#local-models)，所以任何东西都不会离开你的机器：

- `omarchy media upscale photo.png --5k` 会把图片放大，并把它保存在原文件旁边。先用 `omarchy models use best upscale` 把模型设置好。
- `omarchy media transcribe meeting.m4a` 会打印出一段录音或视频里说的话，`omarchy media transcribe talk.mp4 -o talk.srt` 则会生成字幕。先用 `omarchy models use best voice` 把模型设置好。

## 发送到别处

拿到文件后，`Super + Ctrl + S` 会打开 Share 菜单，并通过 LocalSend 把它发送到你网络上的另一台设备。那部分见 [LocalSend](20-guis.md#localsend)。
