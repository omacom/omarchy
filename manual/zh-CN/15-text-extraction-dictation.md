# 文本提取与听写

不用打字就能得到文本的两种方法：从屏幕上的任何内容里把它提取出来，或者说出来。

### 文本提取

按下 `Super + Ctrl + Print Screen`，在屏幕上选择一个区域进行文本提取。Tesseract 是一个开源的 OCR（文本识别）引擎，它会迅速把所选内容转换成文本，并放到剪贴板上。然后你只需按下 `Super + V` 就能粘贴。它也位于 Omarchy 菜单的 _触发 > 捕获_ 下，和其他[捕获工具](14-screenshots-recording.md)放在一起。

这对于抓取图片页脚里的地址，或网站标题中嵌入的电话号码非常有帮助。

![一条通知，确认已将所选内容中的文本复制到剪贴板](images/text-extraction.webp)

### 听写

按住 `Right Alt` 说话，松开后，听写的文本就会出现在当前聚焦的输入区域。或者按 `Alt + Space` 开始听写，再按一次停止。

支持四种听写后端（负责转录的程序），而且同一组快捷键适用于每一种。通过 Omarchy 菜单中的 _设置 > 默认项 > 听写_ 选择一种。选择某个后端后，如有需要会安装它，并将其设为听写的默认后端。

| 后端 | 工作原理 | 设置 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在全新安装时，它是所有其他语言的默认后端，使用云端处理，无需下载离线模型 | 它自己的设置窗口，你可以在其中选择云端处理或本地处理。它由 `omarchy update` 保持更新 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在全新安装时，它是阿拉伯语、中文、荷兰语、英语、法语、德语、希腊语、意大利语、日语、韩语、波兰语、葡萄牙语、西班牙语和越南语的默认后端，而且它能自行听出你说的是其中哪一种。它完全在你的机器上运行，无需账户或后台服务。下载大小为 430MB，在 Intel Panther Lake 上还会多出约 440MB，因为它在那里运行于 NPU 上。它还会去掉“嗯”之类的语气词和说了一半的话 | 无需任何设置。它聆听时，音乐和视频会暂停，顶栏会显示一个麦克风图标，窗口底部会有一道光晕跟随你的声音 |
| [Voxtype](https://voxtype.io/) | 在你的机器上运行。加载一个基础英语模型，占用 150MB | 使用 `voxtype setup model` 更改模型，其他设置位于 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的机器上运行。在设置过程中下载它的语音模型，并作为 `hex.service` 用户服务运行 | 从顶栏的托盘图标打开它的窗口，或运行 `hex` 来更改模型和其他设置 |

运行 `omarchy default dictation` 可以查看当前选中的是哪一个。

关于这些按键，有几点需要知道：

- `Right Alt` 与另一个修饰键一起使用时也会开始听写，所以需要 Alt 的快捷键请使用 `Left Alt`。
- 在 `Right Alt` 是 AltGr 的键盘布局上，包括当你切换到这样一种布局时，单独按住它一会儿即可听写。AltGr 与另一个按键一起按下时，仍然会输入它对应的字符。
- 选择 Superwhisper 会禁用它自己的按住快捷键，并将它自己的切换快捷键设为 `Ctrl + Alt + Space`，使其与 Omarchy 的录音按键分开。Superwhisper 要求至少保留一个它自己的录音快捷键，而且它的取消快捷键仍然可用。在 `~/.config/hypr/` 中无需进行任何 Superwhisper 配置。
- 如果你在 `Alt + Space` 成为默认快捷键之前就设置了听写，你可能仍然保留着用 `F9` 进行按住说话，或用 `Super + Ctrl + X` 切换听写。agents 面板也使用 `Super + Ctrl + X`。要将这些按键释放给应用和面板使用，请在 _设置 > 键盘 > 快捷键绑定_ 下移除任何遗留的听写绑定。

对于你自己的快捷键和脚本，请使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所选的后端会处理录音和转录。

### 添加其他后端

其他后端无需更改 Omarchy 即可集成进来：

- 在 `PATH` 上提供一个名为 `omarchy-dictation-<backend>` 的可执行文件，它接受 `start`、`stop` 和 `toggle`，并迅速返回，失败时返回非零状态码。当提供方处于空闲或不可用状态时，`stop` 必须成功。
- 提供 `omarchy-install-dictation-<backend>` 用于设置；`omarchy default dictation <backend>` 会启动它。它会配置提供方，并在设置成功后调用 `omarchy-dictation-use <backend>`，该命令会停止上一个后端并保存所做的选择。
- 后端名称使用小写字母、数字和连字符。
- 通过 Omarchy 菜单扩展添加一个默认项菜单条目，以调用该选择器。
- 可选的桌面集成可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` 中。
