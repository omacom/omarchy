# 文本提取与听写

无需打字就能得到文本的两种方式：从屏幕上的任何内容中提取出来，或者直接说出来。

### 文本提取

按下 `Super + Ctrl + Print Screen` 可选择屏幕上的一个区域进行文本提取。Tesseract 是一个开源 OCR（文本识别）引擎，它会快速将所选区域转换为文本并放入剪贴板。然后你只需按下 `Super + V` 即可粘贴。它也位于 Omarchy 菜单的 _Trigger > Capture_ 下，与其余的[捕获工具](14-screenshots-recording.md)放在一起。

这对于从图片页脚中抓取地址，或从网站标题中嵌入的电话号码中抓取号码非常有帮助。

![一条通知，确认所选区域中的文本已复制到剪贴板](images/text-extraction.webp)

### 听写

按住 `Right Alt` 并说话，听写的文本就会出现在当前聚焦的输入区域中。或者按 `Alt + Space` 开始听写，再按一次停止。

系统支持四种听写后端（负责转写的程序），并且相同的热键适用于每一种。通过 Omarchy 菜单中的 _Setup > Defaults > Dictation_ 选择一种。选择某个后端时，如有需要会安装它，并将其设为听写的默认后端。

| 后端 | 工作方式 | 设置 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 其他所有语言的全新安装中的默认选项，使用云端处理，无需下载离线模型 | 它有自己的设置窗口，可在其中选择云端或本地处理。它由 `omarchy update` 保持更新 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 阿拉伯语、中文、荷兰语、英语、法语、德语、希腊语、意大利语、日语、韩语、波兰语、葡萄牙语、西班牙语和越南语的全新安装中的默认选项，并且它能自行听出你说的是其中哪一种。完全在你的机器上运行，无需账户或后台服务。下载大小为 430MB，在 Intel Panther Lake 上还需约 440MB，在那里它运行在 NPU 上。还会去掉“嗯”之类的口头语和说了一半的话 | 无需任何设置。你说话时，它会在每次停顿时输入文本。它聆听时，音乐和视频会暂停，顶栏会显示一个麦克风图标，窗口底部会有一道光晕跟随你的声音 |
| [Voxtype](https://voxtype.io/) | 在你的机器上运行。加载一个基础英语模型，占用 150MB | 使用 `voxtype setup model` 更改模型，其他设置位于 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的机器上运行。在设置期间下载其语音模型，并作为 `hex.service` 用户服务运行 | 从顶栏的托盘图标打开它的窗口，或运行 `hex` 来更改模型和其他设置 |

运行 `omarchy default dictation` 可查看当前选中的是哪一个。

关于这些按键，有几点需要了解：

- `Right Alt` 与另一个修饰键一起使用时也会启动听写，因此需要 Alt 的热键请使用 `Left Alt`。
- 在 `Right Alt` 为 AltGr 的键盘布局上，包括你切换到的这类布局，单独按住它片刻即可听写。AltGr 与另一个按键一起按下时，仍会输入其字符。
- 选择 Superwhisper 会禁用它自己的按住热键，并将其自己的切换键设置为 `Ctrl + Alt + Space`，使其与 Omarchy 的录音按键分开。Superwhisper 至少需要一个属于自己的录音热键，并且它的取消热键仍然可用。`~/.config/hypr/` 中不需要任何 Superwhisper 配置。
- 如果你在 `Alt + Space` 成为默认设置之前就设置了听写，你可能仍保留着用于按住说话的 `F9`，或用于切换听写的 `Super + Ctrl + X`。智能体面板也使用 `Super + Ctrl + X`。要将这些按键腾出来给应用和该面板使用，请在 _Setup > Keyboard > Keybindings_ 下删除所有旧的听写绑定。

对于你自己的热键和脚本，请使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所选后端会处理录音和转写。

### 添加其他后端

其他后端无需修改 Omarchy 即可集成：

- 在 `PATH` 上提供一个名为 `omarchy-dictation-<backend>` 的可执行文件，它接受 `start`、`stop` 和 `toggle`，并能迅速返回，失败时返回非零状态。当提供方处于空闲或不可用状态时，`stop` 必须成功。
- 提供 `omarchy-install-dictation-<backend>` 用于设置；`omarchy default dictation <backend>` 会启动它。它会配置提供方，并在设置成功后调用 `omarchy-dictation-use <backend>`，这会停止之前的后端并保存选择。
- 后端名称使用小写字母、数字和连字符。
- 通过 Omarchy 菜单扩展添加一个 Defaults 菜单条目，以调用该选择器。
- 可选的桌面集成可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` 中。
