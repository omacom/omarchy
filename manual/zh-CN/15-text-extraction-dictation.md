# 文本提取与语音听写

不用打字就能获取文本的两种方法：从屏幕上的任何内容中提取出来，或者直接说出来。

### 文本提取

按 `Super + Ctrl + Print Screen` 在屏幕上选择一个区域进行文本提取。随后，Tesseract 这个开源 OCR（文本识别）引擎会迅速将所选内容转换成文本并放入剪贴板。然后你只需按 `Super + V` 就能粘贴。它也位于 Omarchy 菜单的 _Trigger > Capture_ 下，与其他[捕获工具](14-screenshots-recording.md)放在一起。

这对于抓取图片页脚中的地址，或网站标题中嵌入的电话号码非常有帮助。

![一条通知，确认已将所选区域中的文本复制到剪贴板](images/text-extraction.webp)

### 语音听写

按住 `Right Alt` 并说话，松开后，听写出的文本就会出现在当前聚焦的输入区域中。或者按 `Alt + Space` 开始听写，再按一次停止。

系统支持四种听写后端（负责转录的程序），而且同一组快捷键适用于每一种。通过 Omarchy 菜单中的 _Setup > Defaults > Dictation_ 选择一种。选择某个后端后，如有需要，系统会安装它，并将其设为听写的默认后端。

| 后端 | 工作方式 | 设置 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 全新安装时的默认选项，使用云端处理，无需下载离线模型 | 它有自己的设置窗口，你可以在其中选择云端处理或本地处理。它由 `omarchy update` 保持更新 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 完全在你的机器上运行，无需账号或后台服务。需要下载 430MB，在 Intel Panther Lake 上还需约 440MB，在该平台上它运行于 NPU 上。还会去掉“嗯”之类的口头语和说了一半又重说的开头 | 无需任何设置。聆听期间，音乐和视频会暂停，顶栏会显示一个麦克风图标，窗口底部会有一道光晕跟随你的声音 |
| [Voxtype](https://voxtype.io/) | 在你的机器上运行。加载一个基础英语模型，占用 150MB | 使用 `voxtype setup model` 更换模型，其他设置位于 `~/.config/voxtype/config.toml` 中 |
| [Hex](https://anoma.ly/hex/) | 在你的机器上运行。在设置过程中下载其语音模型，并作为 `hex.service` 用户服务运行 | 从顶栏的托盘图标打开它的窗口，或运行 `hex`，以更改模型和其他设置 |

运行 `omarchy default dictation` 查看当前选择的是哪一种。

关于这些按键，有几点需要了解：

- `Right Alt` 与另一个修饰键一起使用时也会启动听写，因此需要 Alt 的快捷键请使用 `Left Alt`。
- 在 `Right Alt` 为 AltGr 的键盘布局上，包括你切换到的这类布局，单独按住它片刻即可听写。AltGr 与另一个按键一起按下时，仍会输入其字符。
- 选择 Superwhisper 后，会禁用它自己的按住式快捷键，并将其切换快捷键设为 `Ctrl + Alt + Space`，使其与 Omarchy 的录音按键分开。Superwhisper 要求至少保留一个它自己的录音快捷键，其取消快捷键仍可使用。在 `~/.config/hypr/` 中无需进行任何 Superwhisper 配置。
- 如果你在 `Alt + Space` 成为默认按键之前就设置了听写，你可能仍保留着用于按住说话的 `F9`，或用于切换听写的 `Super + Ctrl + X`。agents 面板也使用 `Super + Ctrl + X`。要将这些按键释放给应用和该面板，请在 _Setup > Keyboard > Keybindings_ 下删除任何遗留的听写绑定。

对于你自己的快捷键和脚本，请使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所选后端会处理录音和转录。

### 添加另一个后端

无需修改 Omarchy，其他后端也能集成进来：

- 在 `PATH` 上提供一个名为 `omarchy-dictation-<backend>` 的可执行文件，它接受 `start`、`stop` 和 `toggle`，并迅速返回，失败时返回非零状态码。当提供程序处于空闲或不可用状态时，`stop` 必须成功。
- 提供 `omarchy-install-dictation-<backend>` 用于设置；`omarchy default dictation <backend>` 会启动它。它负责配置提供程序，并在设置成功后调用 `omarchy-dictation-use <backend>`，该命令会停止上一个后端并保存所选后端。
- 后端名称使用小写字母、数字和连字符。
- 通过 Omarchy 菜单扩展添加一个 Defaults 菜单条目，以调用该选择器。
- 可选的桌面集成可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` 中。
