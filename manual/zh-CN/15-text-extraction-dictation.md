# 文本提取与听写

有两种无需打字就能获取文本的方法：从屏幕上的任何内容中提取出来，或者直接说出来。

### 文本提取

按下 `Super + Ctrl + Print Screen`，选择屏幕上的一个区域进行文本提取。Tesseract，一款开源 OCR（文本识别）引擎，会迅速将所选内容转换成文本并放入剪贴板。然后你只需按下 `Super + V` 粘贴即可。它也位于 Omarchy 菜单的 _Trigger > Capture_ 下，与其余的[捕获工具](14-screenshots-recording.md)放在一起。

这对于抓取图片页脚中的地址或嵌入网站标题中的电话号码非常有用。

![一条通知，确认所选内容中的文本已复制到剪贴板](images/text-extraction.webp)

### 听写

按住 `Right Alt` 并说话，听写的文本就会出现在获得焦点的输入区域。或者按 `Alt + Space` 开始听写，再按一次停止。

支持三种听写后端（负责转录的程序），且相同的快捷键适用于每一种。通过 Omarchy 菜单中的 _Setup > Dictation > Engine_ 选择一种。选择某个后端会在需要时安装它，并将其设为听写的默认后端。

| 后端 | 工作原理 | 设置 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在所有其他语言的全新安装中为默认选项，首次按下 `Alt + Space` 时会安装它（下载大小为 65MB）。使用云端处理，无需下载离线模型 | 它自己的设置窗口，在其中选择云端或本地处理。它由 `omarchy update` 保持更新 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在阿拉伯语、中文、荷兰语、英语、法语、德语、希腊语、意大利语、日语、韩语、波兰语、葡萄牙语、西班牙语和越南语的全新安装中为默认选项，它能自行听出你说的是其中哪一种。完全在你的机器上运行，无需账户或后台服务。下载大小为 430MB，在 Intel Panther Lake 上另需约 440MB，它在那里运行于 NPU 上。还会去除 "um" 等填充词和口误的开头 | 无需设置。当你停止时，它会一次性输入全部文本；启用 _Setup > Dictation > Live_ 后，则会在你说话时同步输入。你听写时所在窗口中的名称会正确输出，因为它会在你说话时读取该窗口，且不会存储或发送任何内容。将它听错的其他名称和术语列在 _Setup > Dictation > Words_ 下，每行一个。它聆听时，音乐和视频会暂停，顶部栏会显示一个麦克风图标，窗口底部会有一道光晕跟随你的声音 |
| [Hex](https://anoma.ly/hex/) | 在你的机器上运行。在设置期间下载其语音模型，并作为 `hex.service` 用户服务运行 | 从顶部栏的托盘图标打开其窗口，或运行 `hex`，以更改模型和其他设置 |

运行 `omarchy default dictation` 查看当前选择的是哪一个。

关于这些按键，有几点需要了解：

- `Right Alt` 与另一个修饰键一起使用时也会启动听写，因此需要 Alt 的快捷键请使用 `Left Alt`。
- 在 `Right Alt` 为 AltGr 的键盘布局上，包括你切换到的某个此类布局，单独按住它片刻即可听写。AltGr 与另一个按键一起按下时，仍会输入其字符。
- 选择 Superwhisper 会禁用它自己的按住式快捷键，并将其切换快捷键设置为 `Ctrl + Alt + Space`，使其与 Omarchy 的录音按键分开。Superwhisper 要求至少有一个属于它自己的录音快捷键，其取消快捷键仍可使用。无需在 `~/.config/hypr/` 中进行任何 Superwhisper 配置。
- 如果你在 `Alt + Space` 成为默认按键之前就设置了听写，你可能仍保留着用于按住说话的 `F9` 或用于切换听写的 `Super + Ctrl + X`。agents 面板也使用 `Super + Ctrl + X`。要将这些按键释放给应用和该面板，请在 _Setup > Keyboard > Keybindings_ 下删除任何遗留的听写绑定。

对于你自己的快捷键和脚本，请使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所选后端会处理录音和转录。

### 添加另一个后端

其他后端无需修改 Omarchy 即可集成：

- 在 `PATH` 上提供一个名为 `omarchy-dictation-<backend>` 的可执行文件，它接受 `start`、`stop` 和 `toggle`，并迅速返回，失败时返回非零状态。当提供程序处于空闲或不可用状态时，`stop` 必须成功。
- 提供 `omarchy-install-dictation-<backend>` 用于设置；`omarchy default dictation <backend>` 会启动它。它会配置提供程序，并在设置成功后调用 `omarchy-dictation-use <backend>`，后者会停止之前的后端并保存所选后端。
- 后端名称使用小写字母、数字和连字符。
- 通过 Omarchy 菜单扩展在 `setup.dictation.engine` 下添加一个菜单项，以调用该选择器。
- 可选的桌面集成可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` 中。
