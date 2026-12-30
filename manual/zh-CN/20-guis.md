# 桌面应用

这些是 Omarchy 附带的图形应用，适合用来处理那些你不想在终端里做的事情。大多数应用都可以从 Omarchy 菜单启动（`Super + Space`，然后输入名称），而你每天都会用到的那些应用都有自己的快捷键。浏览器有[单独的章节](18-browsers.md)，[网络应用](19-web-apps.md)和[终端应用](29-tuis.md)也是如此。

## 文件和磁盘

### Files

Files（Folio）是图形文件管理器。`Super + Shift + F` 可以打开它，而 `Super + Shift + Alt + F` 可以在你的终端当前所在的目录中打开它，这样能省去很多点击。`Ctrl + L` 可以让你输入路径，而在任何文件上按 `Space` 都可以全尺寸预览它，无需打开它。

![Files 以分栏方式显示 Pictures 文件夹，其中有选中图片的预览和详细信息](images/guis-folio.webp)

插入 U 盘或 SD 卡后，它会被自动挂载，所以它会直接出现在侧边栏中。对于更复杂的操作——格式化驱动器、检查 SMART 健康状况、创建分区——请从 Omarchy 菜单（`Super + Space`）启动 _Disks_。SMART 是驱动器自己的健康报告。

加密驱动器在插入时会要求输入密码。要让某个驱动器自行解锁：

1. 用 `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` 给它添加一个密钥文件。
2. 用 `lsblk -dno UUID /dev/sdX1` 查找加密分区的 UUID。
3. 把密钥文件放在 `~/.config/omarchy/drive-keys/<UUID>`，并让它只有你自己可读（`chmod 600`）。

如果该密钥文件缺失或被拒绝，系统会照常要求你输入密码。

双击遵循合理的默认设置：图片、视频和音乐在 Omaview 中打开，PDF 在 Document Viewer 中打开，Markdown 在 Omawrite 中打开，纯文本在你的编辑器中打开，除非你在 _Setup > Defaults > Editor_ 下另选编辑器，否则默认编辑器就是 Plain。

#### 其他电脑、网络共享和手机

位于你的 [Tailscale](36-networking.md#tailscale) 网络上的机器会自行出现在 Files 的侧边栏中，并通过 SFTP 打开。这是访问你自己的电脑最简单的方法。

Windows 共享或 NAS 需要先在终端中运行一条命令。Omarchy 附带了挂载它们所需的工具，但 Files 中没有用于此操作的按钮：

```
gio mount smb://nas.local/photos
```

如果共享需要用户名和密码，它会向你询问。该共享随后会作为一个文件夹出现在 `/run/user/$UID/gvfs/` 下，你可以在 Files 中按 `Ctrl + L` 并输入该路径来打开它，并用 `Ctrl + P` 将其固定，这样下次只需点一下就行。NFS 的用法相同，使用 `nfs://server/path`。`gio mount -u smb://nas.local/photos` 可以断开它。

Android 手机通过 USB 数据线也能用同样的方法。手机询问数据线用途时，将手机设为 _File transfer_，然后运行 `gio mount -li` 查看它的地址（以 `mtp://` 开头），用 `gio mount` 挂载该地址，它的存储空间就会出现在同一个文件夹中。

iPhone 不支持通过数据线连接。改用 [LocalSend](#localsend) 吧，它适用于处于同一 Wi-Fi 上的任何手机，而且完全不需要数据线。

#### 在其他应用中打开文件

要用默认应用之外的应用打开某个文件，在 Files 中右击它（或按 `Alt + Enter`），然后选择用其他应用打开它。

你的浏览器、终端和编辑器是在 Omarchy 菜单的 _Setup > Defaults_ 下选择的，每个应用都会遵循该选择。

对于其他任何类型的文件，你要从终端更改默认应用。比如你想让 PDF 在 Chrome 中打开，而不是在 Document Viewer 中打开：

1. 查询它是什么类型的文件：`xdg-mime query filetype ~/Documents/report.pdf` 会回答 `application/pdf`。
2. 查找应用的名称：`ls /usr/share/applications ~/.local/share/applications` 会把每个应用都列为一个 `.desktop` 文件，而 Chrome 的文件是 `google-chrome.desktop`。
3. 把两者组合起来：`xdg-mime default google-chrome.desktop application/pdf`。

`xdg-mime query default application/pdf` 会显示当前设置的是什么。

### Disktree

当驱动器被占满，而你完全不知道是什么在占用它时，从 Omarchy 菜单（`Super + Space`）启动 [Disktree](https://github.com/tobi/disktree)。它会显示你的主目录的图形树状图。越大的块占用的空间越多；用键盘或鼠标进入目录，标记应该删除的内容，并在删除任何内容之前查看你的选择。运行 `disktree --disk` 可以扫描整个磁盘。

## 写作和办公

### Plain

[Plain](https://github.com/omacom/plain) 是 Omarchy 自己的极简文本编辑器，适用于配置文件，并使用 `Ctrl + S`、`Ctrl + Z` 和 `Ctrl + F` 等常规按键。它是新安装系统上的默认编辑器，所以除非你在 _Setup > Defaults > Editor_ 下另选编辑器，否则打开配置和文本文件的就是它。

![Plain 正在编辑一个 Lua 配置文件，侧边栏中有一个文件列表](images/guis-plain.webp)

你可以用 `Super + Shift + N` 启动 Plain，或通过 Omarchy 菜单（`Super + Space`）以 _Text Editor_ 的名称启动它。

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) 是 Omarchy 自己的极简 Markdown 写作应用。没有库，没有插件，只有你和文字。

你可以用 `Super + Shift + W` 启动 Omawrite。

### Obsidian

[Obsidian](https://obsidian.md/) 是一款免费且高度可扩展的笔记应用，它使用简单的 Markdown 文件来存储。

Obsidian 可免费用于所有用途，包括个人、商业和非营利用途。它还提供了一个用于与 iOS 和 Android 上的移动应用同步的[商业附加组件](https://obsidian.md/sync)（请参阅[定价](https://obsidian.md/pricing)）。

你可以用 `Super + Shift + O` 启动 Obsidian。要让它跟随你的 Omarchy 主题，请在应用内通过 _Appearance > Themes_ 选择 Omarchy 主题。

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) 是一个完整的办公套件，包含文字处理器、电子表格、演示文稿、绘图应用等等。它与 Microsoft Office 的文件兼容，所以这是打开那些 Word 文档的好办法。

你可以通过 Omarchy 菜单（`Super + Space`）启动 LibreOffice。

### Hype

[Hype](https://github.com/omacom/hype) 是 Omarchy 自己的演示应用。你的幻灯片是一个单独的 Markdown 文件，其图片和视频就放在它旁边：在实时预览下方编写每张幻灯片，把幻灯片拖动排序，然后全屏演示或导出为 PDF 和 PowerPoint。它甚至会采用你的 Omarchy 主题。

![Hype 正在编辑一张幻灯片，左侧是幻灯片缩略图，预览下方是该幻灯片的 Markdown 内容](images/guis-hype.webp)

你可以通过 Omarchy 菜单（`Super + Space`）启动 Hype。在应用内按 `?` 可以查看每个快捷键。

### Signed

[Signed](https://github.com/omacom/signed) 是 Omarchy 自己的签署 PDF 并填写它们的方法。把你保存的签名、文本和今天的日期放在页面上的任何位置，然后在原文件旁边保存一份已签署的副本。操作方法请参阅[填写 PDF](21-filling-out-pdfs.md)。

![Signed 中有一份租赁协议，已经填入日期并签了名](images/guis-signed.webp)

你可以通过 Omarchy 菜单（`Super + Space`）启动 Signed，或从文件管理器中用它打开一个 PDF。

## 图片、视频和音乐

### Omaview

[Omaview](https://github.com/omacom/omaview) 是 Omarchy 自己的图片查看器和媒体播放器：一个窗口就能处理你的照片、视频和音乐。打开一张照片后，方向键可以逐步浏览其文件夹中的其他内容，`N` 和 `P` 可以对任何内容做到这一点，而 `Ctrl + M` 可以把整个文件夹显示为网格。它也能显示 HEIC、AVIF 和 JPEG XL 照片，而且对于任何较长的内容，它都能从你上次停下的地方继续。

![Omaview 将一个图片文件夹显示为缩略图网格](images/guis-omaview.webp)

按 `F` 可以全屏，按 `E` 可以在 Omasnap 中编辑图片或在 Omacut 中修剪视频，按 `Ctrl + P` 可以打印图片，按 `Delete` 可以把文件移到 Trash（`Ctrl + Z` 可以把它恢复）。在应用内按 `?` 可以查看每个快捷键。

你可以通过 Omarchy 菜单（`Super + Space`）以 _Media Viewer_ 的名称启动 Omaview，或直接在文件管理器中双击一张图片、一段视频或一首歌曲。

### Omacut

[Omacut](https://github.com/omacom-io/omacut) 是 Omarchy 自己的视频修剪工具。当你只需要剪掉一个片段的开头和结尾时，它比启动一个完整的视频编辑器更方便。

你可以通过 Omarchy 菜单（`Super + Space`）启动 Omacut。

### Monologue

[Monologue](https://github.com/omacom/monologue) 是 Omarchy 自己的网络摄像头录制工具。只需选择一次你的摄像头和麦克风，然后按 `Space` 录制，再按一次即可暂停并继续同一次录制。它始终以你摄像头的最高分辨率录制，并带有实时麦克风电平表，这样你就可以在开始之前检查你的电平。

停止录制后，它会立即在内置编辑器中打开。双击一个片段将其拆分，拖动手柄来修剪每个片段，并删除你不想要的部分。然后将其保存为 MP4。在你丢弃原始录制内容之前，它会一直保留，所以你随时可以回来用不同的方式剪辑它。

你可以通过 Omarchy 菜单（`Super + Space`）启动 Monologue。

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) 利用 Omarchy 的[本地模型](32-ai.md#local-models) 在你自己的机器上制作图片、视频片段和歌曲。描述一幅画面，然后看着它出现，接着说出应该改变什么来对它进行修改。

![Fantasi 显示一张生成的图片，侧边排列着早先的结果](images/guis-fantasi.webp)

你可以通过 Omarchy 菜单（`Super + Space`）启动 Fantasi。

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) 可以播放你选择的流派的无尽音乐，这些音乐由本地音乐模型在你自己的机器上生成。

![Flowtunes 正在播放一首 lo-fi 曲目，带有波形和播放控件](images/guis-flowtunes.webp)

你可以通过 Omarchy 菜单（`Super + Space`）启动 Flowtunes。

## 共享和消息

### LocalSend

[LocalSend](https://localsend.org/) 可以让你向同一网络上运行该应用的其他设备发送文件，就像 Apple 的 AirDrop 一样。不过，它是跨平台的，所以你可以向 Windows、macOS、Android、iOS 以及当然还有 Linux 发送文件，也可以从这些系统接收文件。

你可以用 `Super + Ctrl + S` 打开 Share 菜单，或在 Omarchy 菜单的 _Trigger > Share_ 下打开它。它为你提供四个选项：

- **Clipboard** 将你复制的任何内容作为文本文件发送。这非常适合把链接或代码片段弄到你的手机上，而无需给自己发电子邮件。
- **File** 打开文件选择器，你可以在其中一次选择几个文件。
- **Folder** 发送整个目录。
- **Receive** 打开 LocalSend 本身，这样其他设备就可以向你发送内容了。

同样的事情也可以从终端用 `omarchy share clipboard`、`omarchy share file [path]` 和 `omarchy share folder [path]` 完成。省略路径后，你会得到选择器。

你也可以直接从文件管理器发送：在 Files 中右击任何所选内容，并用 LocalSend 共享它。

Omarchy 的防火墙默认是关闭的，只对 LocalSend 的端口例外，所以在全新安装的系统上，这开箱即用。请参阅[安全](49-security.md)。

### Signal

[Signal](https://signal.org/) 是端到端加密消息的先驱，对于任何宁愿不通过大型科技集团的人来说，它都是一个出色的通信选择。

你可以用 `Super + Shift + G` 启动 Signal。它不是基础安装的一部分，所以你第一次按下该快捷键时，Omarchy 会主动提出为你安装它（它也在 Omarchy 菜单的 _Install > Service_ 下）。

## 工具和游戏

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) 是 Omarchy 自己的计算器，它会在一个悬浮窗口中打开。

你可以用 `Super + Shift + Q` 启动 Omacalc（如果你的键盘上有计算器键，也可以使用它）。

### Aether

[Aether](https://github.com/bjarneo/aether) 是一款主题应用，它可以从背景图片中提取颜色，并把它们变成一个完整、协调的主题。这是[制作你自己的主题](43-making-your-own-theme.md)最简单的方法。

你可以通过 Omarchy 菜单（`Super + Space`）启动 Aether。

### Game Vibes

Omarchy 菜单（`Super + Space`）中的 Game Vibes 是 Omarchy 的小游戏所在之处。每个游戏都是一个遵循你的主题的单独网页：

![Game Vibes 启动器，选中了 Cards，右侧有更多游戏](images/guis-game-vibes.webp)

- **Checkmate** 是一款 3D 国际象棋游戏，你可以与朋友或内置对手对弈。
- **Cards** 是 Klondike 接龙。
- **Death Wish** 是一款像素精确的平台游戏，包含十个布满尖刺和锯子的房间。
- **Neon Swarm** 是一款街机射击游戏。

Game Vibes 会以全屏方式打开：`Super + F` 可以把它变成窗口，`Super + W` 可以关闭它。

| 按键 | 功能 |
| --- | --- |
| 方向键和 `Return` | 选择一个游戏 |
| 在游戏的标题画面按 `Esc`，或在暂停时按 `Q` | 返回列表 |
| 在列表中按 `N` | 与你的[智能体](32-ai.md)开始一局新游戏 |
| 在列表中按 `T` | 切换启动器的主题：Cracktro、Synthwave、Arcade 或 Terminal |
| 在一个游戏上按 `V` | 打开它，并在旁边显示智能体聊天，以便继续实时处理它 |

你用智能体制作的游戏也会出现在这里：在 agents 面板中选择 _Vibe Studios > Game_ 并描述一个，或说出一个已经在 Game Vibes 中的游戏名称，以便继续处理它。智能体会把它复制到 `~/Games/vibes`，在那里它就是你的，可以随意更改，并在完成后打开它。你可以用 `omarchy games vibes copy <game>` 自己进行该复制。

别人共享的游戏的安装方式和主题一样：选择 _Install > Gaming > Game Vibes_ 并粘贴它的 git 地址，或运行 `omarchy games vibes install <git-repo-url>`。_Remove > Gaming_ 可以再次删除一个游戏，而 _Update > Game Vibes Games_ 可以获取新版本。游戏使用 Omarchy 附带的 three.js 副本，所以它们无需联网就能玩。
