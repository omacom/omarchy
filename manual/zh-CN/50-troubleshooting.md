# 故障排除

本章适用于出现故障时。在下方找到你的症状。对于“我该如何……”类问题，请参阅 [FAQ](51-faq.md)。

如果你的问题不在这里，请在终端中运行 `omarchy debug`。选择_上传日志_，并在 [Discord](https://omarchy.org/discord) 的 #omarchy-help 中分享链接。如果你处于离线状态，请选择_保存在当前目录_，并在重新联网后分享该日志。

## 安装与启动

### U 盘无法启动

从 U 盘启动之前，请在 UEFI 设置（固件设置界面，也称为 BIOS）中关闭 **Secure Boot**，但保持 **TPM 2.0** 开启。开启 Secure Boot 时，安装程序无法启动。安装 Omarchy 后，你可以[重新设置 Secure Boot](49-security.md#secure-boot)。请参阅[安装 Omarchy](02-getting-started.md)。

### 启动时无法输入磁盘密码

你可能正在使用 Bluetooth 键盘。启动时无法用 Bluetooth 键盘输入磁盘密码，就像在 PC 上无法用 Bluetooth 键盘进入 BIOS 一样。请使用有线键盘或带 2.4GHz 接收器的键盘。请参阅[安装 Omarchy](02-getting-started.md)。

### Windows 从启动菜单中消失了

运行 `omarchy boot backend` 查看你使用的是哪种引导加载程序。使用 `systemd-boot` 时，在电脑启动时按住 `Space` 显示菜单；如果没有列出 Windows，请改用电脑自带的启动菜单中的 Windows Boot Manager。使用 `limine` 时，请运行 `limine-scan` 添加 Windows。请参阅[双启动](04-dual-boot-install.md#choosing-your-os-at-boot)。

### Windows 要求提供 BitLocker 恢复密钥

从 Omarchy 的启动菜单启动启用了 BitLocker 的 Windows 时，就会发生这种情况。请改用电脑自带的启动菜单启动它。请参阅[双启动](04-dual-boot-install.md#turning-bitlocker-back-on)。

### Secure Boot 设置失败或报告错误

请参阅 [Secure Boot 故障排除表](49-security.md#troubleshooting)。

## 更新

### 某次更新损坏了我的系统

回滚到更新前刚刚创建的快照：请参阅[系统快照](48-system-snapshots.md)。如果这样仍无法修复，请运行 `omarchy debug`，选择_上传日志_，并在 [Discord](https://omarchy.org/discord) 的 #omarchy-help 中分享链接。作为最后手段，`omarchy reinstall` 会恢复所有默认软件包和配置，并覆盖你自己的配置更改。请参阅[重置为默认设置](44-dotfiles.md#resetting-to-the-defaults)。

## 登录

### 我的密码在登录或 sudo 时被拒绝

你可能输错了十次，因此被锁定了。锁定会在两分钟后自行解除。

如果你有另一个管理员账户，请按 `Ctrl + Alt + F2` 在文本控制台中登录该账户，并运行 `sudo faillock --reset --user <your-username>`。否则，请等待锁定解除后再试。

### 我的密码被接受了，但我又回到了登录界面

即使密码正确，损坏的会话环境文件也可能阻止桌面启动。编辑 `~/.config/uwsm/env.d/` 后尤其值得检查这一点。

按 `Ctrl + Alt + F2`，用你的普通用户名和密码登录，并检查当前启动的用户日志：

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

查找指出某个环境文件的错误，并把该文件移出 `env.d` 后再尝试登录。例如，如果错误指出的是 `99-custom`：

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

覆盖设置运行时出现的致命错误可能会阻止桌面启动。回滚系统快照会让 `/home` 中的这些文件保持原样。

能够登录后，请先修复保存的副本，再把它移回去。`bash -n` 可以在不运行文件的情况下发现语法错误。测试更改时请保留一个可用的终端窗口打开。

### 桌面无法启动，或者机器内存不足以运行桌面

Tiny 是去除了窗口管理器以外一切内容的 Omarchy。你会得到带有快捷键和真实窗口的 Hyprland、一个带有工作区、时钟和电池信息的小型状态栏，以及一个用 `Super + Space` 打开的小型启动器，它可以打开应用、重启或关机。顶栏、面板、通知和动画都保持关闭。

你会在两种情况下想要用它：当完整桌面无法启动时，用它作为重返系统的途径；或者在一台内存非常少的机器（2 GB 笔记本电脑、Raspberry Pi）上运行，或者一台应该把全部内存都给一项工作（例如本地模型）的机器上运行。

当桌面损坏时，这样进入一次启动：

1. 电脑启动时调出启动菜单。在 systemd-boot 上，按住 `Space`。在 Limine 上，它一出现就按任意键。（以前系统正常时，`omarchy boot backend` 已经告诉你用的是哪一个；如果你不知道，就两个都试试。）
2. 在 systemd-boot 上，选择 _Tiny Omarchy_。在 Limine 上，在 Omarchy 条目上按 `e`，并在内核命令行末尾添加 `omarchy.tiny`。
3. 登录，打开终端，修复损坏的问题。下一次启动又会是完整桌面。

这样一直留在 Tiny 中，直到你另行说明：

1. 打开系统菜单（`Super + Escape`），按住 `Ctrl`，_重启_会变成_重启到 Tiny_。或者运行 `omarchy system tiny on`。
2. 要返回，请运行 `omarchy system tiny off`，它会重启进入完整桌面。

`omarchy system tiny status` 会告诉你当前处于哪一个，以及下一次启动会进入哪一个。

在 Tiny 中，有几件事的工作方式不同，因为通常负责它们的部件没有运行：

- 用 `Super + Ctrl + L` 锁定、合上笔记本盖子或挂起都会让你退出到登录界面。机器闲置时不会锁定，但在笔记本电脑上，如果十分钟内没有打字或移动指针，屏幕会关闭（仅滚动、点击或触摸不算），按任意键就会重新点亮。视频和游戏会让屏幕保持开启。
- 没有通知。
- Wi-Fi 和 Bluetooth 从终端设置：用 `nmtui` 设置 Wi-Fi，用 `omarchy bluetooth start` 打开 Bluetooth 后再使用 `omarchy bluetooth`。
- 任何本会弹出密码提示的操作，改为需要在终端中使用 `sudo`。
- 主题用 `omarchy theme set` 更改。

## 键盘与显示

### 我的所有 Super 快捷键都停止工作了

在某些 ASUS ROG 和 TUF 笔记本电脑上，`Fn + Super` 是一个容易被忽略的组合键，它会切换固件的 Windows 键锁定（本意是用于游戏，这样你就不会误按离开游戏）。屏幕上不会有任何提示告诉你发生了这件事。锁定时，Super 完全不会发出任何信号，所以每个使用 Super 的 Omarchy 快捷键都会直接失灵，看起来像是 Hyprland 坏了。

在深入研究 `~/.config/hypr/` 之前，先按一次 `Fn + Super`；如果这样没有让 Super 恢复，再按一次，以免一直开着锁定。这不是 Fn-lock，Fn-lock 只会改变 F 键行的功能。

### 某些应用在我的显示器上太大或太小

GTK 和 X11 应用在所有显示器上共用一个缩放比例。连接了多个屏幕时，应用在像素密度更高的那块屏幕上可能显得很小。如果应用过大，请检查 `~/.config/hypr/monitors.lua` 中是否有 `GDK_SCALE` 覆盖设置。在显示面板（`Super + Ctrl + D`）中为你的显示器选择一个缩放比例，并重启受影响的应用。请参阅[显示器](34-monitors.md#when-some-apps-come-out-oversized)。

对于 Spotify，你可以用 `Ctrl + Minus` 缩小界面（用 `Ctrl + Plus` 放大界面）。

## 硬件

### 我的所有硬件都在正常工作吗？

在终端中运行 `omarchy rollcall`。它会检查在新硬件或不常见硬件上容易缺失的东西，并为每一项说明通过、失败或跳过及原因：

| 检查 | 通过条件 |
| --- | --- |
| `wifi` | Wi-Fi 适配器有驱动程序，且 NetworkManager 可以使用它 |
| `bluetooth` | Bluetooth 控制器有驱动程序且已通电 |
| `audio-output` | 扬声器或耳机能接入声音系统 |
| `audio-input` | 内置麦克风也能接入声音系统（笔记本电脑） |
| `panel` | 内置屏幕已连接（笔记本电脑） |
| `backlight` | 可以设置内置屏幕的亮度（笔记本电脑） |
| `touchpad` | 检测到内置触控板（笔记本电脑） |
| `graphics` | 桌面由 GPU 而非 CPU 绘制 |
| `battery` | 可以读取电池电量和健康状况 |
| `services` | 没有系统服务失败 |

你的机器没有的硬件会被跳过，你自己关闭的无线设备也会被跳过。存在但没有可用驱动程序的硬件会被判为失败。

指定检查名称可以只运行其中一些，例如 `omarchy rollcall wifi bluetooth`。它不会更改任何内容，也不需要密码。

该报告会省略任何个人信息，例如网络名称、序列号和你的用户名，所以你可以把它直接粘贴到 [GitHub issue](https://github.com/omacom/omarchy/issues) 或 Discord 的 #omarchy-help 中。

### Wi-Fi、Bluetooth、音频或触控板突然停止工作了

重启之前，先试着单独重启出问题的那一部分。Omarchy 菜单（`Super + Space`）中的_更新 > 硬件_包含 Wi-Fi、Bluetooth、音频和触控板，重新加载其中一项就能解决大多数“五分钟前还好好的”情况：无法重新连接的 Bluetooth 耳机、挂起后失效的触控板、拔掉显示器后消失的声音。

### 我的外接扬声器没有播放声音

这可能因为它们没有被设为主要输出。点击顶栏右侧的扬声器图标，它会打开音量面板，你可以在那里选择输出设备（还可以混合各应用的音量）。

### 我的笔记本扬声器听起来不对劲

在某些笔记本电脑上，Omarchy 会自动应用扬声器调音，以校正内置扬声器的频率响应。`omarchy audio tuning status` 会告诉你你的机器上是否启用了调音，`omarchy audio tuning off` 会关闭它，如果你更喜欢听扬声器未经处理的声音。

### 挂起或休眠工作不可靠

不是所有硬件都能良好睡眠。你可以用 `omarchy toggle suspend` 隐藏挂起，并用 `omarchy hibernation remove` 移除休眠。请参阅[电源、睡眠与休眠](37-system-sleep.md)。

### 我的 Intel Mac 上的摄像头不显示

Mac 联网后，就会下载它的固件。请参阅 [FaceTime HD 摄像头](05-mac-support.md#the-facetime-hd-camera)。

## 应用

### 1Password 的 SSH agent 或 CLI 授权提示不出现

可能有两个原因：

1. 硬件加速已关闭。要显示功能完整的批准提示，必须在 1Password 中打开_设置 > 高级 > 使用硬件加速_。这需要重启后才能开始生效。
2. 开机后你还没有启动过 1Password。启动它，提示就会出现。

![1Password 的高级设置，已勾选使用硬件加速](images/troubleshooting-1password.webp)
