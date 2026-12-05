# GUI 应用

## Files

Files (Folio) 是图形文件管理器。`Super + Shift + F` 打开它，`Super + Shift + Alt + F` 则会在终端当前所在的目录中打开它，能省下大量点击。`Ctrl + L` 让你输入路径，在任意文件上按 `Space` 即可全尺寸预览它，无需打开它。

插入 USB 闪存盘或 SD 卡后，它会自动挂载，直接出现在侧边栏中。要做更复杂的操作——格式化驱动器、检查 SMART 健康状况、创建分区——请从应用启动器（`Super + Space`）启动 _Disks_。

加密驱动器在插入时会要求输入其密码。要让某个驱动器自行解锁，用 `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` 为它添加一个密钥文件，并将该密钥文件放在 `~/.config/omarchy/drive-keys/<UUID>`，以 `lsblk -dno UUID /dev/sdX1` 为该加密分区打印的 UUID 命名，且仅供你自己读取（`chmod 600`）。如果该密钥文件缺失或被拒绝，系统会照常要求你输入密码。

双击遵循合理的默认设置：图片、视频和音乐在 Omaview 中打开，PDF 在 Document Viewer 中打开，Markdown 在 Omawrite 中打开，纯文本在你的编辑器中打开，默认为 Plain，除非你在 _Setup > Defaults > Editor_ 下另选其他编辑器。

## Disktree

当驱动器被占满，而你完全不知道是什么在吃空间时，从应用启动器（`Super + Space`）启动 [Disktree](https://github.com/tobi/disktree)。它会显示主目录的图形化树状图。方块越大，占用空间越多；用键盘或鼠标进入目录，标记要删除的内容，并在删除任何内容之前检查你的选择。运行 `disktree --disk` 可扫描整个磁盘。

## Obsidian

[Obsidian](https://obsidian.md/) 是一款免费且高度可扩展的笔记应用，使用简单的 Markdown 文件进行存储。

Obsidian 适用于所有用途，包括个人、商业和非营利用途，全部免费。

Obsidian 还提供[用于同步的商业附加服务](https://obsidian.md/sync)，可与 iOS 和 Android 上的移动应用同步。(https://obsidian.md/pricing)。

用 `Super + Shift + O` 启动 Obsidian。要使用主题同步，你必须在设置中选择 `Omarchy` 主题。

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) 是 Omarchy 自家的极简 Markdown 写作应用。没有库，没有插件，只有你和文字。

用 `Super + Shift + W` 启动 Omawrite。

## Plain

[Plain](https://github.com/omacom/plain) 是 Omarchy 自家的极简文本编辑器，用于编辑配置文件，支持 `Ctrl + S`、`Ctrl + Z` 和 `Ctrl + F` 等常规按键。它是新安装中的默认编辑器，所以配置文件和文本文件都会用它打开，除非你在 _Setup > Defaults > Editor_ 下另选其他编辑器。

用 `Super + Shift + N` 启动 Plain，或通过应用启动器（`Super + Space`）以 _Text Editor_ 启动它。

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) 利用 Omarchy 的[本地模型](17-ai.md#local-models)，在你自己的机器上制作图片、视频片段和歌曲。描述一幅画面，然后看它出现，接着说出应该修改什么来改变它。

通过应用启动器（`Super + Space`）启动 Fantasi。

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) 会无尽地播放你所选风格的音乐，由本地音乐模型在你自己的机器上生成。

通过应用启动器（`Super + Space`）启动 Flowtunes。

## Pinta

[Pinta](https://www.pinta-project.com/) 是一款基础图像编辑工具，非常适合裁剪、调整大小和其他基础操作。只是别指望它能替代 Photoshop。但它仍然有 Magic Wand 和图层！

通过应用启动器（`Super + Space`）启动 Pinta。

## Aether

[Aether](https://github.com/bjarneo/aether) 是一款主题应用，可以从背景图片中提取颜色，并将其转化为一套完整、协调的主题。这是[制作你自己的主题](43-making-your-own-theme.md)最简单的方法。

通过应用启动器（`Super + Space`）启动 Aether。

## LocalSend

[LocalSend](https://localsend.org/) 让你向同一网络上运行该应用的其他设备发送文件，就像 Apple 的 AirDrop 一样。不过它是跨平台的，所以你可以与 Windows、macOS、Android、iOS，当然还有 Linux，互传文件。

你可以用 `Super + Ctrl + S` 打开 Share 菜单，或在 Omarchy 菜单的 _Trigger > Share_ 下打开。它提供四个选项：

- **Clipboard** 将你复制的任何内容作为文本文件发送。非常适合把链接或代码片段传到手机上，不用给自己发邮件。
- **File** 打开文件选择器，你可以一次选择多个文件。
- **Folder** 发送整个目录。
- **Receive** 打开 LocalSend 本体，以便其他设备向你发送内容。

在终端中也能实现同样的功能，使用 `omarchy share clipboard`、`omarchy share file [path]` 和 `omarchy share folder [path]`。省略路径，就会打开选择器。

你也可以直接从文件管理器发送：在 Files 中右键点击任意选中的内容，用 LocalSend 分享它。

Omarchy 的防火墙默认关闭，仅开放 LocalSend 的端口，所以这在全新安装上开箱即用。参见[安全](48-security.md)。

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) 是一套完整的办公套件，包括文字处理、电子表格、演示文稿、绘图应用等等。它兼容 Microsoft Office 的文件，所以这是打开那些 Word 文档的好办法。

通过应用启动器（`Super + Space`）启动 LibreOffice。

## Hype

[Hype](https://github.com/omacom/hype) 是 Omarchy 自家的极简演示应用。你的演示文稿是一个单独的 Markdown 文件，其图片和视频放在旁边：在实时预览下方编写每一张幻灯片，拖动幻灯片调整顺序，然后全屏演示或导出为 PDF 和 PowerPoint。它甚至会采用你的 Omarchy 主题。

通过应用启动器（`Super + Space`）启动 Hype。在里面按 `?` 查看所有快捷键。

## Signed

[Signed](https://github.com/omacom/signed) 是 Omarchy 自家极简的 PDF 签名和填写工具。将你保存的签名、文本和今天的日期放在页面上的任意位置，然后在原文件旁边保存一份已签名的副本。操作方法参见[填写 PDF](27-filling-out-pdfs.md)。

通过应用启动器（`Super + Space`）启动 Signed，或从文件管理器中用它打开 PDF。

## Game Vibes

Game Vibes 位于应用启动器（`Super + Space`）中，是 Omarchy 小游戏的所在地：Checkmate，一款可与朋友或内置对手对弈的 3D 国际象棋游戏；Cards，Klondike 纸牌接龙；Death Wish，一款像素级精确的平台游戏，有十个满是尖刺和锯齿的房间；还有 Neon Swarm，一款街机射击游戏。每款游戏都是一个单独的网页，会跟随你的主题。用方向键和 `Enter` 选择一款游戏，在游戏标题画面按 `Esc` 或在暂停时按 `Q` 返回列表。它以全屏打开：`Super + F` 将其变为窗口，`Super + W` 将其关闭。在列表中按 `N` 可与你的智能体开始一局新游戏，或在一款游戏上按 `V` 将其打开，并在旁边显示智能体聊天，以便实时继续开发它。

你与智能体一起制作的游戏也会出现在这里：在智能体面板中选择 _Make something cool → Game_ 并描述一款游戏，或点名 Game Vibes 中已有的游戏以继续开发它。智能体会将其复制到 `~/Games/vibes`，在那里它归你所有，可以随意修改，完成后还会打开它。你也可以用 `omarchy games vibes copy <game>` 自己完成这份复制。别人分享的游戏安装方式与主题类似：选择 _Install > Gaming > Game Vibes_ 并粘贴其 git 地址，或运行 `omarchy games vibes install <git-repo-url>`。_Remove > Gaming_ 可再次移除一款游戏，_Update > Game Vibes Games_ 可获取新版本。游戏使用 Omarchy 自带的 three.js 副本，所以无需网络连接即可游玩。

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) 是 Omarchy 自家的极简计算器，以浮动窗口打开。

用 `Super + Shift + Q` 启动 Omacalc（如果你的键盘有计算器键，也可以用那个键）。

## Signal

[Signal](https://signal.org/) 是 E2E 加密消息的先驱，对于任何不想通过大型科技集团通信的人来说，都是一个绝佳的通信选择。

用 `Super + Shift + G` 启动 Signal。它不在基础安装中，所以你第一次按下该快捷键时，Omarchy 会提供为你安装它（它也位于 Omarchy 菜单的 _Install > Service_ 下）。

## Omaview

[Omaview](https://github.com/omacom/omaview) 是 Omarchy 自家的极简图片查看器和媒体播放器：一个窗口即可查看你的照片、视频和音乐。打开一张照片后，方向键可浏览其所在文件夹的其余内容，`N` 和 `P` 对任何内容都适用，`Ctrl + M` 则将整个文件夹显示为网格。它也能显示 HEIC、AVIF 和 JPEG XL 照片，并且在任何长内容中都能从你上次离开的地方继续。

按 `F` 全屏，按 `E` 在 Omasnap 中编辑图片或在 Omacut 中修剪视频，按 `Ctrl + P` 打印图片，按 `Delete` 将文件移至 Trash（`Ctrl + Z` 可将其恢复）。在里面按 `?` 查看所有快捷键。

通过应用启动器（`Super + Space`）以 _Media Viewer_ 启动 Omaview，或直接在文件管理器中双击图片、视频或歌曲。

## Omacut

[Omacut](https://github.com/omacom-io/omacut) 是 Omarchy 自家的极简视频修剪工具。当你只需要剪掉片段的开头和结尾时，它比启动完整的视频编辑器强多了。

通过应用启动器（`Super + Space`）启动 Omacut。

## Monologue

[Monologue](https://github.com/omacom/monologue) 是 Omarchy 自家的极简网络摄像头录制工具。只需选择一次摄像头和麦克风，然后按 `Space` 录制，再次按 `Space` 暂停并继续同一次录制。它始终以摄像头最高分辨率录制，并提供实时麦克风电平表，让你在开始前检查音量。

停止录制后，它会立即在内置编辑器中打开。双击片段将其分割，拖动手柄修剪每一部分，并删除你不想要的部分。然后将其保存为 MP4。你的原始录制会一直保留，直到你丢弃它，所以你随时可以回来以不同的方式剪辑。

通过应用启动器（`Super + Space`）启动 Monologue。
