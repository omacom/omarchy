# 文本提取与听写

不用打字就能得到文本的两种方法：从屏幕上的任何内容中把它提取出来，或者直接说出来。

### 文本提取

按下 `Super + Ctrl + Print Screen`，在屏幕上选择一个区域进行文本提取。Tesseract，一个开源 OCR（文本识别）引擎，随后会迅速将所选内容转换为文本并放入剪贴板。然后你只需按下 `Super + V` 即可粘贴。它也位于 Omarchy 菜单的 _触发 > 捕获_ 下，与其余的[捕获工具](14-screenshots-recording.md)放在一起。

这对于抓取图片页脚中的地址，或嵌在网站标题中的电话号码非常有用。

![一条通知，确认已将所选区域中的文本复制到剪贴板](images/text-extraction.webp)

### 听写

按住 `Right Alt` 并说话，听写出的文本就会出现在当前聚焦的输入区域中。或者按 `Alt + Space` 开始听写，再按一次停止。

支持两个听写后端（负责转录的程序），同一组快捷键在两个后端下都能使用。通过 Omarchy 菜单中的 _设置 > 听写 > 引擎_ 选择一个。选择某个后端时，如果需要，它会安装该后端，并将其设为听写的默认后端。

| 后端 | 工作原理 | 设置 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在所有其他语言的全新安装中为默认后端，首次按下 `Alt + Space` 时会安装它（下载大小 65MB）。使用云端处理，无需下载离线模型 | 它自己的设置窗口，在那里你可以选择云端或本地处理。它由 `omarchy update` 保持更新 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在阿拉伯语、中文、荷兰语、英语、法语、德语、希腊语、意大利语、日语、韩语、波兰语、葡萄牙语、西班牙语和越南语的全新安装中为默认后端，并且它能自行听出你说的是其中哪一种语言。完全在你的机器上运行，无需账户或后台服务。下载大小 430MB，此外在 Intel Panther Lake 上还需约 440MB，在该平台上它运行于 NPU。还会去掉“嗯”之类的语气词和说错后重新开头的话 | 无需设置。你停止说话时，它会一次性打出全部文本；使用 _设置 > 听写 > 实时_ 时，则会在你说话的同时打出。听写目标窗口中的人名能正确输出，因为它会在你说话时读取该窗口，且不会存储或发送任何内容。将它听错的其他人名和术语列在 _设置 > 听写 > 词汇_ 下，每行一个。它聆听时，音乐和视频会暂停，顶部栏会显示一个麦克风图标，一道光晕会沿窗口底部跟随你的声音 |

运行 `omarchy default dictation` 查看当前选择的是哪一个。

关于这些按键，有几点需要知道：

- 与另一个修饰键一起使用时，`Right Alt` 也会启动听写，所以需要 Alt 的快捷键请使用 `Left Alt`。
- 在 `Right Alt` 为 AltGr 的键盘布局上，包括你切换到此类布局时，单独按住它片刻即可听写。AltGr 与另一个按键一起按下时，仍会输入其字符。
- 选择 Superwhisper 后，它会禁用自己按住式快捷键，并将自己的切换快捷键设为 `Ctrl + Alt + Space`，使其与 Omarchy 的录音按键分开。Superwhisper 要求至少保留一个属于自己的录音快捷键，其取消快捷键仍可使用。`~/.config/hypr/` 中不需要任何 Superwhisper 配置。
- 如果你在 `Alt + Space` 成为默认按键之前就设置了听写，你可能仍保留着用 `F9` 按住说话，或用 `Super + Ctrl + X` 切换听写。智能体面板也使用 `Super + Ctrl + X`。要将这些按键释放给应用和该面板，请在 _设置 > 键盘 > 快捷键绑定_ 下删除所有旧的听写绑定。

对于你自己的快捷键和脚本，请使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所选后端会处理录音和转录。

### 添加其他后端

其他后端无需修改 Omarchy 即可集成：

- 在 `PATH` 上提供一个名为 `omarchy-dictation-<backend>` 的可执行文件，它接受 `start`、`stop` 和 `toggle`，并迅速返回，失败时返回非零状态。当提供程序处于空闲或不可用状态时，`stop` 必须成功。
- 提供 `omarchy-install-dictation-<backend>` 用于设置；`omarchy default dictation <backend>` 会启动它。它会配置提供程序，并在设置成功后调用 `omarchy-dictation-use <backend>`，后者会停止之前的后端并保存所选后端。
- 后端名称使用小写字母、数字和连字符。
- 通过 Omarchy 菜单扩展，在 `setup.dictation.engine` 下添加一个菜单项以调用该选择器。
- 可选的桌面集成可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` 中。
