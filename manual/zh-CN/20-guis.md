# 桌面应用

这些是 Omarchy 附带的图形应用，适合用来处理那些你不太想在终端里做的事情。大多数应用从 Omarchy 菜单启动（`Super + Space`，然后输入名称），而你日常会用的那些则有自己的快捷键。浏览器有[专门的章节](18-browsers.md)，[网页应用](19-web-apps.md)和[终端应用](29-tuis.md)也一样。

## 文件和磁盘

### Files

Files (Folio) 是图形文件管理器。`Super + Shift + F` 打开它，`Super + Shift + Alt + F` 则在你的终端当前所在的目录中打开它，这样能省去很多点击。`Ctrl + L` 让你输入路径，在任意文件上按 `Space` 可以在不打开文件的情况下以完整大小预览它。

![Files 以分栏方式显示 Pictures 文件夹，并显示所选图片的预览和详细信息](images/guis-folio.webp)

插入 USB 闪存盘或 SD 卡后，它会自动挂载，直接显示在侧边栏中。要做更复杂的操作——格式化驱动器、检查 SMART 健康状况、创建分区——从 Omarchy 菜单（`Super + Space`）启动 _Disks_。SMART 是驱动器自身的健康报告。

加密驱动器在插入时会要求输入密码。要让某个驱动器自动解锁：

1. 使用 `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` 向它添加一个密钥文件。
2. 使用 `lsblk -dno UUID /dev/sdX1` 查找加密分区的 UUID。
3. 将密钥文件放在 `~/.config/omarchy/drive-keys/<UUID>`，并设置为只有你能读取（`chmod 600`）。

如果该密钥文件缺失或被拒绝，系统会像往常一样要求你输入密码。

双击遵循合理的默认设置：图片、视频和音乐在 Omaview 中打开，PDF 在 Document Viewer 中打开，Markdown 在 Omawrite 中打开，纯文本在你的编辑器中打开，默认为 Plain，除非你在 _Setup > Defaults > Editor_ 下选择了其他编辑器。

#### 其他计算机、网络共享和手机

你 [Tailscale](36-networking.md#tailscale) 网络中的机器会自动显示在 Files 的侧边栏中，并通过 SFTP 打开。这是访问你自己的计算机最简单的方式。

Windows 共享或 NAS 需要先在终端中执行一条命令。Omarchy 附带了挂载它们所需的工具，但 Files 没有为此提供按钮：

```
gio mount smb://nas.local/photos
```

如果共享需要用户名和密码，系统会要求你输入。随后，该共享会作为一个文件夹出现在 `/run/user/$UID/gvfs/` 下，你可以在 Files 中按 `Ctrl + L` 并输入该路径来打开它，并用 `Ctrl + P` 将它固定，这样下次只需点一下。NFS 的用法相同，使用 `nfs://server/path`。`gio mount -u smb://nas.local/photos` 可断开它的连接。

Android 手机通过 USB 线缆的用法相同。当手机询问线缆用途时，将它设置为 _File transfer_，然后运行 `gio mount -li` 查看它的地址（以 `mtp://` 开头），用 `gio mount` 挂载该地址，它的存储空间就会出现在同一个文件夹中。

iPhone 不支持通过线缆连接。改用 [LocalSend](#localsend)，它适用于连接同一 Wi-Fi 的任何手机，完全不需要线缆。

#### 在其他应用中打开文件

要在默认应用之外的其他应用中打开某个文件，在 Files 中右键点击它（或按 `Alt + Enter`），然后选择用其他应用打开。

你的浏览器、终端和编辑器在 Omarchy 菜单的 _Setup > Defaults_ 下选择，每个应用都会遵循该选择。

对于任何其他类型的文件，你可以在终端中更改默认设置。比如你想让 PDF 在 Chrome 中打开，而不是在 Document Viewer 中打开：

1. 查询它是什么类型的文件：`xdg-mime query filetype ~/Documents/report.pdf` 会回答 `application/pdf`。
2. 查找应用的名称：`ls /usr/share/applications ~/.local/share/applications` 会以 `.desktop` 文件的形式列出每个应用，Chrome 的是 `google-chrome.desktop`。
3. 将两者组合起来：`xdg-mime default google-chrome.desktop application/pdf`。

`xdg-mime query default application/pdf` 显示当前设置了什么。

### Disktree

当驱动器满了，而你完全不知道是什么在占用空间时，从 Omarchy 菜单（`Super + Space`）启动 [Disktree](https://github.com/tobi/disktree)。它会显示你的主目录的图形化树状图。块越大，占用空间越大；用键盘或鼠标进入目录，标记应删除的内容，并在删除任何内容之前检查你的选择。运行 `disktree --disk` 可扫描整个磁盘。

## 写作和办公

### Plain

[Plain](https://github.com/omacom/plain) 是 Omarchy 自家的极简文本编辑器，用于编辑配置文件，快捷键就是常见的 `Ctrl + S`、`Ctrl + Z` 和 `Ctrl + F`。它在新安装中是默认编辑器，所以配置文件和文本文件默认都由它打开，除非你在 _Setup > Defaults > Editor_ 下选择了其他编辑器。

![Plain 正在编辑一个 Lua 配置文件，侧边栏中有文件列表](images/guis-plain.webp)

你可以使用 `Super + Shift + N` 启动 Plain，也可以通过 Omarchy 菜单（`Super + Space`）以 _Text Editor_ 的名称启动它。

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) 是 Omarchy 自家的极简 Markdown 写作应用。没有库，没有插件，只有你和文字。

你可以使用 `Super + Shift + W` 启动 Omawrite。

### Obsidian

[Obsidian](https://obsidian.md/) 是一个免费且高度可扩展的笔记应用，它使用简单的 Markdown 文件来存储笔记。

Obsidian 可免费用于所有用途，包括个人、商业和非营利用途。它还提供了一个[用于同步的商业附加服务](https://obsidian.md/sync)，可与 iOS 和 Android 上的移动应用同步（参见[定价](https://obsidian.md/pricing)）。

你可以使用 `Super + Shift + O` 启动 Obsidian。要让它遵循你的 Omarchy 主题，在应用内通过 _Appearance > Themes_ 选择 Omarchy 主题。

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) 是一个完整的办公套件，包含文字处理、电子表格、演示文稿、绘图应用等等。它兼容 Microsoft Office 的文件，所以这是打开那些 Word 文档的好办法。

你可以通过 Omarchy 菜单（`Super + Space`）启动 LibreOffice。

### Hype

[Hype](https://github.com/omacom/hype) 是 Omarchy 自家的演示应用。你的演示文稿是一个单独的 Markdown 文件，图片和视频放在它旁边：在实时预览下方编写每张幻灯片，拖动幻灯片调整顺序，然后全屏演示或导出为 PDF 和 PowerPoint。它甚至会采用你的 Omarchy 主题。

![Hype 正在编辑一张幻灯片，左侧是幻灯片缩略图，预览下方是该幻灯片的 Markdown](images/guis-hype.webp)

你可以通过 Omarchy 菜单（`Super + Space`）启动 Hype。在里面按 `?` 查看所有快捷键。

### Signed

[Signed](https://github.com/omacom/signed) 是 Omarchy 自家的 PDF 签名和填写工具。将你保存的签名、文字和今天的日期放在页面的任何位置，然后在原文件旁边保存一个已签名的副本。具体做法参见[填写 PDF](21-filling-out-pdfs.md)。

![Signed 中一份租赁协议已填写日期并签名](images/guis-signed.webp)

你可以通过 Omarchy 菜单（`Super + Space`）启动 Signed，或者从文件管理器中用它打开一个 PDF。

## 图片、视频和音乐

### Omaview

[Omaview](https://github.com/omacom/omaview) 是 Omarchy 自家的图片查看器和媒体播放器：用一个窗口查看你的照片、视频和音乐。打开一张照片后，用方向键浏览其所在文件夹的其余内容，`N` 和 `P` 对任何内容都管用，`Ctrl + M` 以网格形式显示整个文件夹。它也能显示 HEIC、AVIF 和 JPEG XL 照片，对于任何长内容都能从你上次离开的地方继续播放。

![Omaview 以缩略图网格形式显示一个装有图片的文件夹](images/guis-omaview.webp)

按 `F` 全屏，按 `E` 在 Omasnap 中编辑图片或在 Omacut 中裁剪视频，按 `Ctrl + P` 打印图片，按 `Delete` 将文件移至 Trash（按 `Ctrl + Z` 将它恢复）。在里面按 `?` 查看所有快捷键。

你可以通过 Omarchy 菜单（`Super + Space`）以 _Media Viewer_ 的名称启动 Omaview，或者直接在文件管理器中双击一张图片、一段视频或一首歌曲。

### Omacut

[Omacut](https://github.com/omacom-io/omacut) 是 Omarchy 自家的视频裁剪工具。当你只需要剪掉一个片段的开头和结尾时，用它比启动一个完整的视频编辑器强多了。

你可以通过 Omarchy 菜单（`Super + Space`）启动 Omacut。

### Monologue

[Monologue](https://github.com/omacom/monologue) 是 Omarchy 自家的摄像头录制工具。只需选择一次摄像头和麦克风，然后按 `Space` 开始录制，再按一次可暂停并继续同一次录制。它始终以你摄像头的最高分辨率录制，并带有实时麦克风电平表，让你在开始前检查音量。

停止录制后，它会立即在内置编辑器中打开。双击一个片段将其拆分，拖动把手裁剪每个片段，然后删除你不想要的部分。然后将它保存为 MP4。你的原始录制会保留，直到你丢弃它为止，所以你随时可以回来换一种方式剪辑。

你可以通过 Omarchy 菜单（`Super + Space`）启动 Monologue。

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) 利用 Omarchy 的[本地模型](32-ai.md#local-models)在你自己的机器上制作图片、视频片段和歌曲。描述一幅画面，然后看着它出现，再说出应该改变什么来修改它。

![Fantasi 显示一幅生成的图片，侧边列着先前的结果](images/guis-fantasi.webp)

你可以通过 Omarchy 菜单（`Super + Space`）启动 Fantasi。

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) 播放你所选风格的无尽音乐，由本地音乐模型在你自己的机器上制作。

![Flowtunes 正在播放一首 lo-fi 曲子，带有波形和播放控件](images/guis-flowtunes.webp)

你可以通过 Omarchy 菜单（`Super + Space`）启动 Flowtunes。

## 共享和消息传递

### LocalSend

[LocalSend](https://localsend.org/) 让你向同一网络上运行该应用的其他设备发送文件，就像 Apple 的 AirDrop 一样。不过它还是跨平台的，所以你可以在 Windows、macOS、Android、iOS 以及当然还有 Linux 之间互传文件。

你可以使用 `Super + Ctrl + S` 打开 Share 菜单，或者在 Omarchy 菜单的 _Trigger > Share_ 下打开。它为你提供四个选项：

- **Clipboard** 将你复制的任何内容作为文本文件发送。非常适合把一个链接或一段代码片段弄到你的手机上，而不必给自己发电子邮件。
- **File** 打开一个文件选择器，你可以在其中一次选择多个文件。
- **Folder** 发送整个目录。
- **Receive** 打开 LocalSend 本体，这样另一台设备就可以向你发送内容。

同样的事情也可以在终端中完成，使用 `omarchy share clipboard`、`omarchy share file [path]` 和 `omarchy share folder [path]`。省略路径，就会得到文件选择器。

你也可以直接从文件管理器发送：在 Files 中右键点击任何选择并通过 LocalSend 共享它。

Omarchy 的防火墙默认是封闭的，只对 LocalSend 的端口例外，所以这在全新安装上就能开箱即用地工作。参见[安全](49-security.md)。

### Signal

[Signal](https://signal.org/) 是端到端加密消息传递的先驱，对任何不想通过某家大型科技集团通信的人来说，它是一个很好的通信选择。

你可以使用 `Super + Shift + G` 启动 Signal。它不在基础安装中，所以你第一次按那个快捷键时，Omarchy 会主动为你安装它（它也在 Omarchy 菜单的 _Install > Service_ 下）。

## 实用工具和游戏

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) 是 Omarchy 自家的计算器，它会在一个浮动窗口中打开。

你可以使用 `Super + Shift + Q` 启动 Omacalc（或者如果你的键盘有计算器键，使用那个键）。

### Aether

[Aether](https://github.com/bjarneo/aether) 是一个主题应用，它可以从背景图片中提取颜色并将它们变成一个完整、协调的主题。这是[制作你自己的主题](43-making-your-own-theme.md)最简单的方式。

你可以通过 Omarchy 菜单（`Super + Space`）启动 Aether。

### Game Vibes

Omarchy 菜单（`Super + Space`）中的 Game Vibes 是 Omarchy 小游戏的所在。每个游戏都是一个遵循你的主题的单独网页：

![Game Vibes 启动器，选中了 Cards，右侧有更多游戏](images/guis-game-vibes.webp)

- **Checkmate** 是一个 3D 国际象棋游戏，可以与朋友对战或与内置对手对战。
- **Cards** 是 Klondike 接龙。
- **Death Wish** 是一个需要像素级精确操作的平台游戏，包含十个布满尖刺和锯子的房间。
- **Neon Swarm** 是一个街机射击游戏。

Game Vibes 全屏打开：`Super + F` 将它变成窗口，`Super + W` 关闭它。

| 按键 | 功能 |
| --- | --- |
| 方向键和 `Return` | 选择一个游戏 |
| 在游戏标题画面按 `Esc`，或者在暂停时按 `Q` | 返回列表 |
| 在列表中按 `N` | 与你的 [agent](32-ai.md) 一起开始一个新游戏 |
| 在一个游戏上按 `V` | 打开它，旁边显示 agent 聊天，并实时继续开发它 |

你使用 agent 制作的游戏也会显示在这里：在 agents 面板中选择 _Make something cool > Game_ 并描述一个游戏，或者说出 Game Vibes 中已有的一个游戏的名称以继续开发它。agent 会将它复制到 `~/Games/vibes`，在那里它归你所有，你可以随意更改，完成时 agent 会打开它。你可以使用 `omarchy games vibes copy <game>` 自己制作该副本。

别人共享的一个游戏像主题一样安装：选择 _Install > Gaming > Game Vibes_ 并粘贴它的 git 地址，或者运行 `omarchy games vibes install <git-repo-url>`。_Remove > Gaming_ 再次删除一个游戏，_Update > Game Vibes Games_ 获取新版本。游戏使用 Omarchy 附带的 three.js 副本，所以它们无需网络连接就能玩。
