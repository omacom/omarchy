# Windows VM

当你有一个绝对离不开的 Windows 程序时，比如 Microsoft Office，你可以直接在 Omarchy 桌面上用虚拟机 (VM) 运行 Windows 11。它是为普通应用准备的：没有 GPU 直通，所以不适合游戏或视频编辑。它可在 x86_64 和 aarch64 机器上使用（在 aarch64 上安装 Arm 版 Windows 11，包括运行 Omarchy 的 Apple Silicon Mac）。

## 安装

开始之前，检查两件事：

- **虚拟化。** 你的机器需要 KVM，也就是 Linux 内置的虚拟化技术，大多数机器都支持。在 x86_64 上，它有时会在 BIOS 中被关闭；在 aarch64 上，Linux 启动时必须能访问 hypervisor 模式 (EL2)。如果 KVM 不可用，安装程序会告诉你。
- **磁盘空间。** 你需要你分配给 Windows 的空间，另外再加上约 10GB 给镜像本身。

然后：

1. 从 Omarchy 菜单 (`Super + Space`) 中选择 _Install > Windows_。
2. 回答要分配多少 RAM、多少个 CPU 核心，以及多少磁盘空间（64GB 或更多是合理的下限）。
3. 选择一个 Windows 用户名和密码。如果留空，你会得到 `docker` / `admin`。
4. 等待下载完成。10-15 分钟很正常，你可以在浏览器中打开 `http://127.0.0.1:8006` 查看进度。浏览器在打开控制台之前，会要求输入相同的用户名和密码。

![一个在 Omarchy 窗口中运行的 Windows 桌面，Outlook 已打开](images/windows-vm.webp)

## 使用它

安装完成后，从 Omarchy 菜单 (`Super + Space`) 中启动 _Windows_。如果 VM 尚未运行，它会启动 VM，并通过 RDP（Windows 自带的远程桌面协议）全屏连接到它。冷启动时给它 15-30 秒。

会话会带上声音、你的麦克风和共享剪贴板，所以在 Linux 和 Windows 之间复制文本直接就能用。分辨率会跟随你的窗口，Omarchy 还会把你的显示缩放传递过去，所以在 HiDPI 屏幕上不会糊成一片。

关闭窗口时，VM 会自动关机。如果你更想让它继续运行，比如里面有个东西正在干活，那就改用 `omarchy windows vm launch --keep-alive` 启动它。

其余控制都在同一个命令上：

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## 共享文件

你主目录中的 `~/Windows` 目录会自动与 VM 共享。如果你想让 Windows 能访问某些文件，就把它们放在那里。VM 自己的虚拟磁盘位于 `~/.windows`。

Windows 无法访问你文件系统上的其他任何内容，所以你不用担心 Windows 那边有什么恶意东西。你的网络上的任何东西也无法访问 Windows：它的端口只在 localhost 上响应，8006 端口上的 Web 控制台还会要求输入 Windows 用户名和密码，所以另一个本地帐户无法操控这个 VM。

这两个文件夹都可以是指向你自己拥有的目录的符号链接，当你想把虚拟磁盘放在一个更大的驱动器上时，这很方便。安装程序会测量实际存放 `~/.windows` 的那个文件系统上的可用空间。请把这两个目录保持为相互独立的目录，不要把一个放在另一个里面：移除操作会清空磁盘目录并保留共享目录，如果 Omarchy 分不清这两个目录，它会拒绝移除任何内容。

## 许可

安装的版本是 Windows 11 Pro，未激活。你需要自己的许可证密钥才能使用受许可限制的功能。

如果这台电脑出厂时预装了 Windows，即使安装了 Omarchy 后，OEM 密钥仍在固件里。用 `omarchy windows key` 把它打印出来。该密钥与这台机器绑定。它可以激活在这台硬件上重新安装的 Windows，但通常无法激活这个 VM。

## 修改或移除它

之后想修改资源分配，在终端中运行 `omarchy windows vm install`，它会根据你的回答重写 VM 的配置。

VM 的 Docker Compose 文件位于 `/var/lib/omarchy/windows/docker-compose.yml`，且归 root 所有，所以以你的身份运行的进程无法重写它。如果你需要手动编辑它（例如挂载一个 USB 设备），用 `sudo` 编辑它，并在 [Dockur Windows 项目](https://github.com/dockur/windows) 查看所有选项。

想把这一整套东西去掉，从 Omarchy 菜单中使用 _Remove > Windows_。这会删除 `~/.windows` 中的 VM 磁盘以及 Windows 内部安装的一切，所以先把你需要的任何东西从 VM 里复制出来。你共享的 `~/Windows` 文件夹不会被动。
