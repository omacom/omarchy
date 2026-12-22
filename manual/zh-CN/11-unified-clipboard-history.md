# 剪贴板

Omarchy 为你提供一套（几乎）在任何地方都能用的剪贴板快捷键，包括终端在内，外加一份同时保存文本和图片的剪贴板历史。

| 快捷键 | 功能 |
| ------- | ----------- |
| `Super + A` | 全选 |
| `Super + C` | 复制 |
| `Super + X` | 剪切 |
| `Super + V` | 粘贴 |
| `Super + Ctrl + V` | 剪贴板历史 |

通常在 Linux 上，你在终端里得用 `Ctrl + Shift + C/V` 来复制粘贴，在其他地方则得用 `Ctrl + C/V`。对任何不是在 Linux 上土生土长的人来说，这都很难习惯！如果你是从 Mac 转过来的，从 Super 切换到 Ctrl 也同样别扭。这套统一的快捷键把这两个问题都解决了。

先用 `Super + A`，再用 `Super + C`，就能复制聚焦的文本字段或支持 `Ctrl + A` 的其他应用里的全部内容。在终端里，`Ctrl + A` 是移到命令行开头，而不是选中其中的文本。

_请注意，大多数[编程智能体](32-ai.md)会用 `Ctrl + V` 粘贴图片，但用 `Super + V` 粘贴文本。_

### 剪贴板历史

`Super + Ctrl + V` 会打开剪贴板历史，它由 Omarchy shell 提供，文本和图片都能用。

| Key | 功能 |
| --- | --- |
| `Return` | 将该条目直接粘贴到你之前所在的应用程序中 |
| `Shift + Return` | 仅将其复制到剪贴板 |
| `Alt + Return` | 打开它 |
| `Delete` | 将它从历史记录中删除 |
| `Shift + Delete` | 清空全部历史记录 |

![剪贴板历史，列出最近复制的内容，并预览选中的一项](images/clipboard-history.webp)

你也可以直接开始输入来搜索历史记录：

![通过输入 "reminder" 将剪贴板历史筛选为一条记录](images/clipboard-history-search.webp)
