# 文字提取与听写

有两种不用打字就能获取文字的方法：从屏幕上的任何内容中把它提取出来，或者把它说出来。

### 文字提取

按下 `Super + Ctrl + Print Screen` 在屏幕上选择一个区域进行文字提取。然后，Tesseract 这个开源 OCR（文字识别）引擎会迅速将所选内容转换为文字，并将其放到剪贴板上。接着你只需按下 `Super + V` 粘贴即可。它也位于 Omarchy 菜单的 _Trigger > Capture_ 下，与其他[捕获工具](14-screenshots-recording.md)放在一起。

这对于从图片页脚中抓取地址，或提取嵌入在网站标题中的电话号码，非常有帮助。

![一条通知，确认已将所选内容中的文字复制到剪贴板](images/text-extraction.webp)

### 听写

按住 `Right Alt` 并说话，松开按键后，听写的文字就会出现在当前聚焦的输入区域。或者按下 `Alt + Space` 开始听写，再次按下则停止。

支持三种听写后端（负责转写的程序），而且同一组快捷键适用于每一个后端。通过 Omarchy 菜单中的 _Setup > Defaults > Dictation_ 选择一个后端。选择后端时，如有需要会安装它，并将其设为听写的默认后端。

| 后端 | 工作方式 | 设置 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 全新安装时的默认选项，使用云端处理，无需下载离线模型 | 它自己的设置窗口，可在其中选择云端或本地处理。它由 `omarchy update` 保持更新 |
| [Voxtype](https://voxtype.io/) | 在你的机器上运行。加载一个占用 150MB 的基础英语模型 | 使用 `voxtype setup model` 更改模型，其他设置位于 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的机器上运行。在设置期间下载其语音模型，并作为 `hex.service` 用户服务运行 | 从顶栏的托盘图标打开其窗口，或运行 `hex` 来更改模型和其他设置 |

运行 `omarchy default dictation` 查看当前选择的是哪一个。

关于这些按键，有几点需要了解：

- `Right Alt` 与另一个修饰键一起使用时也会启动听写，因此需要 Alt 的快捷键请使用 `Left Alt`。
- 在 `Right Alt` 为 AltGr 的键盘布局上，包括你切换到的这类布局，单独按住它片刻即可听写。AltGr 与另一个键一起按下时，仍会输入其字符。
- 选择 Superwhisper 会禁用它自己的按住快捷键，并将其自己的切换快捷键设置为 `Ctrl + Alt + Space`，使其与 Omarchy 的录音按键分开。Superwhisper 要求至少有一个自己的录音快捷键，其取消快捷键仍可使用。在 `~/.config/hypr/` 中无需进行 Superwhisper 配置。
- 如果你在 `Alt + Space` 成为默认设置之前就设置了听写，你可能仍在使用 `F9` 进行按住说话，或使用 `Super + Ctrl + X` 切换听写。agents 面板也使用 `Super + Ctrl + X`。要将这些按键释放给应用和该面板，请在 _Setup > Keyboard > Keybindings_ 下删除所有旧版听写绑定。

对于你自己的快捷键和脚本，请使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所选后端负责录音和转写。

### 添加另一个后端

无需更改 Omarchy，即可集成其他后端：

- 在 `PATH` 上提供一个名为 `omarchy-dictation-<backend>` 的可执行文件，它接受 `start`、`stop` 和 `toggle`，并迅速返回，失败时返回非零状态。当提供程序空闲或不可用时，`stop` 必须成功。
- 提供 `omarchy-install-dictation-<backend>` 用于设置；`omarchy default dictation <backend>` 会启动它。它负责配置提供程序，并在设置成功后调用 `omarchy-dictation-use <backend>`，该命令会停止之前的后端并保存选择。
- 后端名称使用小写字母、数字和连字符。
- 通过 Omarchy 菜单扩展添加一个 Defaults 菜单条目，以调用该选择器。
- 可选的桌面集成可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` 中。
