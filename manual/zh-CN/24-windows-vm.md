# Windows VM

当你有一个绝对必须使用的 Windows 程序（比如 Microsoft Office）时，你可以直接在 Omarchy 桌面上用虚拟机（VM）运行 Windows 11。它是为普通应用准备的：没有 GPU 直通，因此不适合游戏或视频编辑。它仅适用于 x86_64 机器。

## 安装

开始之前，先检查两件事：

- **虚拟化。** 你的机器需要 KVM，也就是 Linux 内置的虚拟化技术，大多数机器都支持。它有时会在 BIOS 中被关闭，安装程序会告诉你是否属实。
- **磁盘空间。** 你需要你分给 Windows 的空间，外加约 10GB 用于镜像本身。

然后：

1. 从 Omarchy 菜单（`Super + Space`）中选择 _Install > Windows_。
2. 回答要分出多少 RAM、多少个 CPU 核心以及多少磁盘空间（64GB 或更多是合理的下限）。
3. 选择一个 Windows 用户名和密码。留空的话，你将得到 `docker` / `admin`。
4. 等待下载。10-15 分钟很正常，你可以在浏览器中打开 `http://127.0.0.1:8006` 跟踪进度。浏览器会在打开控制台之前提示输入相同的用户名和密码。

![一个 Windows 桌面，Outlook 已打开，在 Omarchy 的一个窗口中运行](images/windows-vm.webp)

## 使用

安装完成后，从 Omarchy 菜单（`Super + Space`）启动 _Windows_。如果 VM 尚未运行，这会将它启动，并通过 RDP（Windows 自带的远程桌面协议）全屏连接到它。冷启动时，给它 15-30 秒。

该会话会传递声音、你的麦克风和共享剪贴板，因此在 Linux 和 Windows 之间复制文本直接就能用。分辨率会跟随你的窗口，Omarchy 会透传你的显示缩放，因此在 HiDPI 屏幕上不会模糊成一团。

关闭窗口时，VM 会自动关机。如果你更想让它一直运行，比如里面有东西正在干活，改用 `omarchy windows vm launch --keep-alive` 来启动它。

其余控制都在同一个命令上：

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## 共享文件

你主目录中的 `~/Windows` 目录会自动与 VM 共享。想让 Windows 能访问文件，就把文件放在那里。VM 自身的虚拟磁盘位于 `~/.windows`。

Windows 无法访问你文件系统上的其他任何东西，因此 Windows 那边有任何恶意东西，你也是安全的。你网络上的任何东西同样无法访问 Windows：它的端口只在 localhost 上响应，8006 端口上的 Web 控制台会要求输入 Windows 用户名和密码，因此另一个本地账户无法操控这个 VM。

这两个文件夹都可以是指向你自有目录的符号链接，当你想把虚拟磁盘放在一块更大的驱动器上时，这非常方便。安装程序会测量实际存放 `~/.windows` 的那个文件系统上的可用空间。让这两个目录保持彼此独立，不要把一个放进另一个里面：移除时会清空磁盘目录并保留共享目录，如果 Omarchy 无法区分这两个目录，它会拒绝移除任何东西。

## 授权

安装的版本是未激活的 Windows 11 Pro。你需要有自己的许可证密钥，才能使用那些受限制的功能。

如果这台电脑出厂时就附带 Windows，即使安装了 Omarchy，OEM 密钥仍保留在固件中。用 `omarchy windows key` 将它打印出来。该密钥与这台机器绑定。它可以激活在这台硬件上重新安装的 Windows，但通常无法激活 VM。

## 修改或移除

之后要更改资源分配，在终端中运行 `omarchy windows vm install`，它会根据你的回答重写 VM 的配置。

VM 的 Docker Compose 文件位于 `/var/lib/omarchy/windows/docker-compose.yml`，且由 root 拥有，因此以你的身份运行的进程无法重写它。如果你需要手动编辑它（例如挂载一个 USB 设备），使用 `sudo` 编辑它，并在 [Dockur Windows 项目](https://github.com/dockur/windows) 上查看所有选项。

要彻底删除这一切，从 Omarchy 菜单使用 _Remove > Windows_。这会删除 `~/.windows` 中的 VM 磁盘以及 Windows 内部安装的一切，因此请先把你需要的任何东西从 VM 中复制出来。你的共享 `~/Windows` 文件夹不会被动。
