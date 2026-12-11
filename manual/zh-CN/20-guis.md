# 桌面应用

这些是 Omarchy 附带的图形应用，用于处理那些你不太想在终端里做的事情。大多数应用从 Omarchy 菜单（`Super + Space`，然后输入名称）启动，你每天都会用到的那些应用则有自己的快捷键。浏览器有[自己的章节](18-browsers.md)，[网页应用](19-web-apps.md)和[终端应用](29-tuis.md)也有各自的章节。

## 文件和磁盘

### Files

Files (Folio) 是图形文件管理器。按 `Super + Shift + F` 打开它，按 `Super + Shift + Alt + F` 则在你的终端当前所在的目录中打开它，这样可以省去很多点击。按 `Ctrl + L` 可以输入路径，在任意文件上按 `Space` 即可全尺寸预览它，而无需打开它。

![Files 在分栏视图中显示 Pictures 文件夹，并带有选中图片的预览和详细信息](images/guis-folio.webp)

插入 USB 闪存盘或 SD 卡后，它会被自动挂载，因此会直接显示在侧边栏中。对于更复杂的操作——格式化驱动器、检查 SMART 健康状况、创建分区——从 Omarchy 菜单（`Super + Space`）启动 _Disks_。SMART 是驱动器自身的健康报告。

加密驱动器在插入时会要求输入其密码。要让某个驱动器自行解锁：

1. 使用 `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` 向它添加一个密钥文件。
2. 使用 `lsblk -dno UUID /dev/sdX1` 查找加密分区的 UUID。
3. 将密钥文件放在 `~/.config/omarchy/drive-keys/<UUID>`，并设为只有你可读（`chmod 600`）。

如果该密钥文件缺失或被拒绝，系统会照常要求你输入密码。

双击遵循合理的默认设置：图片、视频和音乐在 Omaview 中打开，PDF 在 Document Viewer 中打开，Markdown 在 Omawrite 中打开，纯文本则在你的编辑器中打开，除非你在 _Setup > Defaults > Editor_ 下选择了其他编辑器，否则默认使用 Plain。

#### 其他计算机、网络共享和手机

你的 [Tailscale](36-networking.md#tailscale) 网络上的计算机都会自行显示在 Files 的侧边栏中，并通过 SFTP 打开。这是访问你自己的计算机最简单的方式。

Windows 共享或 NAS 需要先在终端中运行一条命令。Omarchy 附带了挂载它们所需的工具，但 Files 没有为此提供按钮：

```
gio mount smb://nas.local/photos
```

如果共享需要用户名和密码，系统会向你索取。然后，该共享会作为一个文件夹显示在 `/run/user/$UID/gvfs/` 下，你可以按 `Ctrl + L` 并输入该路径在 Files 中打开它，再按 `Ctrl + P` 将其固定，这样下次只需点一下即可。NFS 以同样的方式工作，使用 `nfs://server/path`。`gio mount -u smb://nas.local/photos` 可以断开它。

Android 手机也可以通过 USB 线缆以同样的方式工作。当手机询问线缆用途时，将手机设为 _File transfer_，然后运行 `gio mount -li` 查看它的地址（以 `mtp://` 开头），使用 `gio mount` 挂载该地址，它的存储空间就会显示在同一个文件夹中。

iPhone 不支持通过线缆连接。改用 [LocalSend](#localsend)，它可以在同一 Wi-Fi 上的任何手机上使用，完全不需要线缆。

#### 在其他应用中打开文件

要在默认应用之外的某个应用中打开一个文件，在 Files 中右键点击它（或按 `Alt + Enter`），然后选择使用其他应用打开它。

你的浏览器、终端和编辑器是在 Omarchy 菜单的 _Setup > Defaults_ 下选择的，每个应用都会遵循这一选择。

对于任何其他类型的文件，你可以从终端更改默认设置。假设你想让 PDF 在 Chrome 中打开，而不是在 Document Viewer 中打开：

1. 询问它是什么类型的文件：`xdg-mime query filetype ~/Documents/report.pdf` 会回答 `application/pdf`。
2. 查找应用的名称：`ls /usr/share/applications ~/.local/share/applications` 会将每个应用列为一个 `.desktop` 文件，Chrome 的文件是 `google-chrome.desktop`。
3. 将两者结合起来：`xdg-mime default google-chrome.desktop application/pdf`。

`xdg-mime query default application/pdf` 会显示当前设置的是什么。

### Disktree

当驱动器满了，而你完全不知道是什么在占用空间时，从 Omarchy 菜单（`Super + Space`）启动 [Disktree](https://github.com/tobi/disktree)。它会显示你的主目录的图形树状图。较大的块占用更多空间；使用键盘或鼠标进入目录，标记应该删除的内容，并在删除任何内容之前检查你的选择。运行 `disktree --disk` 可以扫描整个磁盘。

## 写作和办公

### Plain

[Plain](https://github.com/omacom/plain) 是 Omarchy 自家的极简文本编辑器，用于编辑配置文件，并带有 `Ctrl + S`、`Ctrl + Z` 和 `Ctrl + F` 等常规按键。它是新安装中的默认编辑器，因此除非你在 _Setup > Defaults > Editor_ 下选择了其他编辑器，否则配置文件和文本文件都会用它打开。

![Plain 正在编辑一个 Lua 配置文件，侧边栏中显示文件列表](images/guis-plain.webp)

你可以使用 `Super + Shift + N` 启动 Plain，或在 Omarchy 菜单（`Super + Space`）中作为 _Text Editor_ 启动它。

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) 是 Omarchy 自家的极简 Markdown 写作应用。没有库，没有插件，只有你和文字。

你可以使用 `Super + Shift + W` 启动 Omawrite。

### Obsidian

[Obsidian](https://obsidian.md/) 是一个免费且高度可扩展的笔记应用，使用简单的 Markdown 文件进行存储。

Obsidian 可免费用于所有目的，包括个人、商业和非营利用途。它还提供了一个[用于同步的商业附加组件](https://obsidian.md/sync)，可与 iOS 和 Android 上的移动应用配合使用（参阅[定价](https://obsidian.md/pricing)）。

你可以使用 `Super + Shift + O` 启动 Obsidian。要让它遵循你的 Omarchy 主题，请在应用内通过 _Appearance > Themes_ 选择 Omarchy 主题。

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) 是一个完整的办公套件，包含文字处理、电子表格、演示文稿、绘图应用等。它与 Microsoft Office 的文件兼容，因此这是打开那些 Word 文档的好方法。

你可以通过 Omarchy 菜单（`Super + Space`）启动 LibreOffice。

### Hype

[Hype](https://github.com/omacom/hype) 是 Omarchy 自家的演示应用。你的幻灯片是一个单独的 Markdown 文件，其图片和视频位于旁边：在实时预览下方写下每张幻灯片，将幻灯片拖动排序，然后全屏演示或导出为 PDF 和 PowerPoint。它甚至会采用你的 Omarchy 主题。

![Hype 正在编辑一张幻灯片，左侧有幻灯片缩略图，预览下方有该幻灯片的 Markdown](images/guis-hype.webp)

你可以通过 Omarchy 菜单（`Super + Space`）启动 Hype。在里面按 `?` 查看每个快捷键。

### Signed

[Signed](https://github.com/omacom/signed) 是 Omarchy 自家的签署 PDF 并填写它们的方式。将你保存的签名、文本和今天的日期放在页面上的任意位置，然后在原文件旁边保存一份已签名的副本。有关方法，请参阅[填写 PDF](21-filling-out-pdfs.md)。

![Signed 中有一份已填写日期并签名的租赁协议](images/guis-signed.webp)

你可以通过 Omarchy 菜单（`Super + Space`）启动 Signed，或从文件管理器中使用它打开一个 PDF。

## 图片、视频和音乐

### Omaview

[Omaview](https://github.com/omacom/omaview) 是 Omarchy 自家的图片查看器和媒体播放器：一个窗口用于你的照片、视频和音乐。打开一张照片后，方向键可以逐步浏览其文件夹中的其余照片，`N` 和 `P` 对任何内容都可以这样做，`Ctrl + M` 则将整个文件夹显示为网格。它还可以显示 HEIC、AVIF 和 JPEG XL 照片，并可以在任何长内容中从你上次离开的地方继续。

![Omaview 将一个图片文件夹显示为缩略图网格](images/guis-omaview.webp)

按 `F` 全屏，按 `E` 在 Omasnap 中编辑图片或在 Omacut 中裁剪视频，按 `Ctrl + P` 打印图片，按 `Delete` 将文件移至 Trash（按 `Ctrl + Z` 可以将其恢复）。在里面按 `?` 查看每个快捷键。

你可以从 Omarchy 菜单（`Super + Space`）将 Omaview 作为 _Media Viewer_ 启动，或直接在文件管理器中双击一张图片、一段视频或一首歌曲。

### Omacut

[Omacut](https://github.com/omacom-io/omacut) 是 Omarchy 自家的视频裁剪工具。当你只需要剪掉一个片段的开头和结尾时，它胜过启动一个完整的视频编辑器。

你可以通过 Omarchy 菜单（`Super + Space`）启动 Omacut。

### Monologue

[Monologue](https://github.com/omacom/monologue) 是 Omarchy 自家的网络摄像头录像机。选择一次你的摄像头和麦克风，然后按 `Space` 开始录制，再按一次即可暂停并继续同一段录制。它始终以你的摄像头最高分辨率录制，并带有一个实时麦克风电平表，这样你就可以在开始之前检查你的电平。

停止录制后，它会立即在一个内置编辑器中打开。双击一个片段将其拆分，拖动控制点裁剪每个片段，并删除你不需要的部分。然后将其保存为 MP4。你的原始录像会保留到你丢弃它为止，因此你随时可以回来以不同的方式剪辑它。

你可以通过 Omarchy 菜单（`Super + Space`）启动 Monologue。

### Pinta

[Pinta](https://www.pinta-project.com/) 是一个基本的图片编辑工具，非常适合裁剪、调整大小和其他基本操作。只是不要指望它是 Photoshop 的替代品。但它仍然有 Magic Wand 和图层！

你可以通过 Omarchy 菜单（`Super + Space`）启动 Pinta。

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) 使用 Omarchy 的[本地模型](32-ai.md#local-models)在你自己的机器上制作图片、视频片段和歌曲。描述一张图片并看它出现，然后通过说出应该改变什么来改变它。

![Fantasi 显示一张生成的图片，侧边有较早的结果](images/guis-fantasi.webp)

你可以通过 Omarchy 菜单（`Super + Space`）启动 Fantasi。

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) 播放你选择的流派的无尽音乐，由本地音乐模型在你自己的机器上制作。

![Flowtunes 正在播放一首 lo-fi 曲子，带有波形和播放控件](images/guis-flowtunes.webp)

你可以通过 Omarchy 菜单（`Super + Space`）启动 Flowtunes。

## 分享和消息

### LocalSend

[LocalSend](https://localsend.org/) 让你将文件发送到同一网络上运行该应用的其他设备，类似于 Apple 的 AirDrop。不过，它是跨平台的，因此你可以与 Windows、macOS、Android、iOS 以及当然还有 Linux 互发文件。

你可以在 `Super + Ctrl + S` 上打开 Share 菜单，或在 Omarchy 菜单的 _Trigger > Share_ 下打开它。它为你提供四个选项：

- **Clipboard** 将你已复制的任何内容作为文本文件发送。非常适合将链接或代码片段发送到你的手机上，而无需给自己发电子邮件。
- **File** 打开一个文件选择器，你可以在其中一次选择多个文件。
- **Folder** 发送整个目录。
- **Receive** 打开真正的 LocalSend，以便另一台设备可以向你发送内容。

同样的功能也可以从终端使用 `omarchy share clipboard`、`omarchy share file [path]` 和 `omarchy share folder [path]`。省略路径，你就会得到选择器。

你还可以直接从文件管理器发送：在 Files 中右键点击任何选择，并使用 LocalSend 分享它。

Omarchy 的防火墙默认关闭，只有 LocalSend 的端口例外，因此这在新安装中开箱即用。参阅[安全](49-security.md)。

### Signal

[Signal](https://signal.org/) 是端到端加密消息的先驱，对于任何不愿意通过某个大型科技集团的人来说，它都是一个出色的通信选择。

你可以使用 `Super + Shift + G` 启动 Signal。它不是基本安装的一部分，因此你第一次按下那个组合键时，Omarchy 会主动为你安装它（它也位于 Omarchy 菜单的 _Install > Service_ 下）。

## 实用工具和游戏

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) 是 Omarchy 自家的计算器，在一个浮动窗口中打开。

你可以使用 `Super + Shift + Q` 启动 Omacalc（或者计算器键，如果你的键盘有这个键）。

### Aether

[Aether](https://github.com/bjarneo/aether) 是一个主题应用，可以从背景图片中提取颜色，并将它们转化为一个完整、协调的主题。这是[制作你自己的主题](43-making-your-own-theme.md)最简单的方式。

你可以通过 Omarchy 菜单（`Super + Space`）启动 Aether。

### Game Vibes

Game Vibes 位于 Omarchy 菜单（`Super + Space`）中，是 Omarchy 的小游戏所在之处。每个游戏都是一个遵循你的主题的单独网页：

![Game Vibes 启动器，选中了 Cards，右侧还有更多游戏](images/guis-game-vibes.webp)

- **Checkmate** 是一个与朋友或内置对手对弈的 3D 国际象棋游戏。
- **Cards** 是 Klondike 纸牌接龙。
- **Death Wish** 是一个像素级精确的平台游戏，有十个满是尖刺和锯子的房间。
- **Neon Swarm** 是一个街机射击游戏。

Game Vibes 全屏打开：`Super + F` 将其变为窗口，`Super + W` 将其关闭。

| Key | Function |
| --- | --- |
| Arrows and `Return` | 选择一个游戏 |
| `Esc` from a game's title screen, or `Q` while it's paused | 返回列表 |
| `N` in the list | 使用你的[智能体](32-ai.md)开始一个新游戏 |
| `V` on a game | 打开它，并将智能体聊天放在旁边，实时继续开发它 |

你使用智能体制作的游戏也会显示在这里：在智能体面板中选择 _Make something cool > Game_ 并描述一个，或说出一个已经在 Game Vibes 中的游戏名称以继续开发它。智能体会将它复制到 `~/Games/vibes`，在那里它归你所有，可以更改，并在完成后打开它。你可以自己使用 `omarchy games vibes copy <game>` 制作该副本。

别人分享的游戏安装方式与主题类似：选择 _Install > Gaming > Game Vibes_ 并粘贴其 git 地址，或运行 `omarchy games vibes install <git-repo-url>`。_Remove > Gaming_ 可以再次删除一个游戏，_Update > Game Vibes Games_ 可以获取新版本。游戏使用 Omarchy 附带的 three.js 副本，因此无需连接即可游玩。
