# 文本提取与听写

有两种方法让你无需打字就能获得文本：从屏幕上的任何内容中提取出来，或者直接说出来。

### 文本提取

按下 `Super + Ctrl + Print Screen` 选择屏幕上的一个区域进行文本提取。Tesseract 是一个开源的 OCR（文字识别）引擎，它会迅速将所选内容转换成文本，并放到剪贴板上。然后你只需按下 `Super + V` 即可粘贴。它也位于 Omarchy 菜单的 _Trigger > Capture_ 中，与其他[捕获工具](14-screenshots-recording.md)放在一起。

这对于从图片页脚中抓取地址，或从网站标题中嵌入的电话号码，都非常有帮助。

![一条通知，确认所选内容中的文本已复制到剪贴板](images/text-extraction.webp)

### 听写

按住 `Right Alt` 说话，松开按键后，听写出的文本就会出现在当前聚焦的输入区域中。或者按 `Alt + Space` 开始听写，再按一次停止。

系统支持四种听写后端（负责转写的程序），而且同一组快捷键适用于每一个后端。通过 Omarchy 菜单中的 _Setup > Defaults > Dictation_ 选择一个。选择某个后端后，如有需要系统会安装它，并将其设为听写的默认后端。

| Backend | How it works | Settings |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 全新安装时的默认选项，使用云端处理，无需下载离线模型 | 在它自己的设置窗口中，你可以选择云端或本地处理。它由 `omarchy update` 保持更新 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 完全在你的机器上运行，无需账户或后台服务。需要下载 420MB。还能去掉“um”之类的语气词和说了一半的话，仅限英文 | 无需任何设置。聆听时，顶栏会显示一个麦克风图标 |
| [Voxtype](https://voxtype.io/) | 在你的机器上运行。会加载一个基础英文模型，占 150MB | 使用 `voxtype setup model` 更换模型，其他设置位于 `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | 在你的机器上运行。在设置过程中下载其语音模型，并以 `hex.service` 用户服务运行 | 从顶栏的托盘图标打开它的窗口，或运行 `hex` 来更改模型和其他设置 |

运行 `omarchy default dictation` 查看当前选择的是哪一个。

关于这些按键，有几点需要知道：

- `Right Alt` 与另一个修饰键一起使用时也会开始听写，所以需要 Alt 的快捷键请使用 `Left Alt`。
- 在 `Right Alt` 是 AltGr 的键盘布局上，包括切换到这类布局时，单独按住它一会儿即可听写。AltGr 与另一个按键一起按下时，仍然输入它对应的字符。
- 选择 Superwhisper 后会禁用它自己的按住按键，并将其切换按键设为 `Ctrl + Alt + Space`，使其与 Omarchy 的录音按键分开。Superwhisper 至少需要一个属于它自己的录音快捷键，它的取消快捷键仍可用。`~/.config/hypr/` 中不需要任何 Superwhisper 配置。
- 如果你在 `Alt + Space` 成为默认按键之前就设置了听写，你可能仍在使用 `F9` 作为按住说话，或使用 `Super + Ctrl + X` 切换听写。agents 面板也使用 `Super + Ctrl + X`。要将这些按键释放给应用和该面板使用，请在 _Setup > Keyboard > Keybindings_ 中移除任何旧版听写绑定。

对于你自己的快捷键和脚本，请使用 `omarchy dictation start`、`omarchy dictation stop` 和 `omarchy dictation toggle`。所选后端会负责录音和转写。

### 添加其他后端

其他后端无需更改 Omarchy 即可集成进来：

- 在 `PATH` 中提供一个名为 `omarchy-dictation-<backend>` 的可执行文件，它接受 `start`、`stop` 和 `toggle`，并迅速返回，失败时返回非零状态码。当提供方处于空闲或不可用状态时，`stop` 必须成功。
- 提供 `omarchy-install-dictation-<backend>` 用于设置；`omarchy default dictation <backend>` 会启动它。它负责配置提供方，并在设置成功后调用 `omarchy-dictation-use <backend>`，该命令会停止上一个后端并保存所选后端。
- 后端名称使用小写字母、数字和连字符。
- 通过 Omarchy 菜单扩展添加一个 Defaults 菜单项来调用该选择器。
- 可选的桌面集成可以放在 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`。
