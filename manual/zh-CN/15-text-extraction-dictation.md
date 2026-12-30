# 文本提取与听写

无需打字也能得到文本的两种方法：从屏幕上的任何内容中提取出来，或者直接说出来。

### 文本提取

按下 `Super + Ctrl + Print Screen` 选择屏幕上的一块区域进行文本提取。Tesseract 这个开源 OCR（文字识别）引擎会随即迅速将所选内容转换为文本，并放到剪贴板上。然后你只需按下 `Super + V` 粘贴即可。它也在 Omarchy 菜单的 _Trigger > Capture_ 下，与其余的[捕获工具](14-screenshots-recording.md)放在一起。

这在抓取图片页脚中的地址，或者网站标题里嵌入的电话号码时非常方便。

![一条通知，确认已将选区中的文本复制到剪贴板](images/text-extraction.webp)

### 听写

按住 `Right Alt` 说话，听写出的文本就会出现在当前聚焦的输入区域。或者按 `Alt + Space` 开始听写，再按一次停止。

目前支持四种听写后端（负责转录的程序），而且同一组快捷键对每一种都适用。通过 Omarchy 菜单中的 _Setup > Dictation > Engine_ 选择一个。选择某个后端时，如果需要，它会被安装，并设为听写的默认后端。

| 后端 | 工作方式 | 设置 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 在其他所有语言的全新安装中为默认后端，使用云处理，无需下载离线模型 | 它有自己的设置窗口，你可在其中选择云处理或本地处理。它由 `omarchy update` 保持更新 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 在阿拉伯语、中文、荷兰语、英语、法语、德语、希腊语、意大利语、日语、韩语、波兰语、葡萄牙语、西班牙语和越南语的全新安装中为默认后端，而且它能自己听出你说的是其中哪一种。完全在你的机器上运行，无需账户，也没有后台服务。下载大小为 430MB；在 Intel Panther Lake 上还会多出约 440MB，在那里它运行在 NPU 上。还会去掉“嗯”之类的语气词和说错的开头 | 无需任何设置。你停止后，它会一次性输入全部文本；启用 _Setup > Dictation > Live_ 后，则会在你说话时同步输入。将它容易听错的姓名和术语列在 _Setup > Dictation > Words_ 下，每行一个。在它聆听期间，音乐和视频会暂停，顶栏会显示一个麦克风图标，窗口底部会有一道光晕随你的声音移动 |
| [Voxtype](https://voxtype.io/) | 在你的机器上运行。加载一个基础英语模型，占 150MB | 用 `voxtype setup model` 更换模型，其他设置在 `~/.config/voxtype/config.toml` 中 |
| [Hex](https://anoma.ly/hex/) | 在你的机器上运行。设置期间会下载其语音模型，并作为 `hex.service` 用户服务运行 | 从顶栏的托盘图标打开其窗口，或运行 `hex` 来更改模型和其他设置 |

运行 `omarchy default dictation` 查看当前选中了哪一个。

关于这些按键，有几点需要知道：

- `Right Alt` 与另一个修饰键一起使用时也会启动听写，因此需要 Alt 的快捷键请用 `Left Alt`。
- 在 `Right Alt` 为 AltGr 的键盘布局上，包括你切换到的这类布局，单独按住它片刻即可听写。AltGr 与另一个按键一起按下时，仍会输入其字符。
- 选择 Superwhisper 会禁用它自己的按住式快捷键，并将其切换快捷键设为 `Ctrl + Alt + Space`，使其与 Omarchy 的录音按键保持分离。Superwhisper 要求至少保留一个它自己的录音快捷键，其取消快捷键仍可用。无需在 `~/.config/hypr/` 中做任何 Superwhisper 配置。
- 如果你在 `Alt + Space` 成为默认之前就设置过听写，你可能仍保留着用于按住说话的 `F9`，或者用于切换听写的 `Super + Ctrl + X`。agents 面板也使用 `Super + Ctrl + X`。要把这些按键腾给应用和该面板，请在 _Setup > Keyboard > Keybindings_ 下移除所有旧版听写绑定。

在你自己的快捷键和脚本中，使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所选后端会负责录音和转录。

### 添加其他后端

其他后端无需修改 Omarchy 即可集成：

- 在 `PATH` 上提供一个名为 `omarchy-dictation-<backend>` 的可执行文件，它接受 `start`、`stop` 和 `toggle`，并且迅速返回，失败时返回非零状态码。当提供方处于空闲或不可用状态时，`stop` 必须成功。
- 提供 `omarchy-install-dictation-<backend>` 用于设置；`omarchy default dictation <backend>` 会启动它。它负责配置提供方，并在设置成功后调用 `omarchy-dictation-use <backend>`，后者会停止之前的后端并保存所选后端。
- 后端名称使用小写字母、数字和连字符。
- 通过 Omarchy 菜单扩展在 `setup.dictation.engine` 下添加一个菜单项，以调用该选择器。
- 可选的桌面集成可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`。
