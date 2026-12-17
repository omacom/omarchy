# 故障排查

本章适用于出现故障的时候。在下面找到你的症状。关于“如何做……”的问题，请参阅[常见问题](51-faq.md)。

如果这里没有你的问题，请在终端中运行 `omarchy debug`。选择 _Upload log_，并在 [Discord](https://omarchy.org/discord) 的 #omarchy-help 中分享链接。如果处于离线状态，请选择 _Save in current directory_，并在重新联网后分享该日志。

## 安装和启动

### U 盘无法启动

在从 U 盘启动之前，请在 UEFI 设置（固件设置界面，也称为 BIOS）中关闭 **Secure Boot**，但保持 **TPM 2.0** 开启。Secure Boot 开启时安装程序无法启动。Omarchy 安装完成后，你可以再次[设置 Secure Boot](49-security.md#secure-boot)。请参阅[安装 Omarchy](02-getting-started.md)。

### 启动时无法输入磁盘密码

你可能正在使用 Bluetooth 键盘。启动时无法使用 Bluetooth 键盘输入磁盘密码，就像无法使用 Bluetooth 键盘在 PC 上进入 BIOS 一样。请使用有线键盘或带 2.4GHz 接收器的键盘。请参阅[安装 Omarchy](02-getting-started.md)。

### Windows 从启动菜单中消失了

运行 `omarchy boot backend` 查看你使用的是哪种引导加载程序。使用 `systemd-boot` 时，在计算机启动时按住 `Space` 显示菜单；如果列表中没有 Windows，则改为从计算机自身的启动菜单中选择 Windows Boot Manager。使用 `limine` 时，运行 `limine-scan` 添加 Windows。请参阅[双启动](04-dual-boot-install.md#choosing-your-os-at-boot)。

### Windows 要求提供 BitLocker 恢复密钥

当从 Omarchy 的启动菜单启动启用了 BitLocker 的 Windows 时，就会出现这种情况。改为从计算机自身的启动菜单启动它。请参阅[双启动](04-dual-boot-install.md#turning-bitlocker-back-on)。

### Secure Boot 设置失败或报告错误

请参阅 [Secure Boot 故障排查表](49-security.md#troubleshooting)。

## 更新

### 更新损坏了我的系统

回滚到更新前刚刚创建的快照：请参阅[系统快照](48-system-snapshots.md)。如果这样仍无法修复，请运行 `omarchy debug`，选择 _Upload log_，并在 [Discord](https://omarchy.org/discord) 的 #omarchy-help 中分享链接。作为最后手段，`omarchy reinstall` 会恢复所有默认软件包和配置，并覆盖你自己的配置更改。请参阅[重置为默认设置](44-dotfiles.md#resetting-to-the-defaults)。

## 登录

### 我的密码在登录或 sudo 时被拒绝

你可能输错了十次密码，因此被锁定了。锁定会在两分钟后自行解除。

如果你有另一个管理员账户，请按 `Ctrl + Alt + F2` 在文本控制台中登录该账户，并运行 `sudo faillock --reset --user <your-username>`。否则，请等待锁定解除后再重试。

### 我的密码被接受，但我又回到了登录界面

损坏的会话环境文件可能会阻止桌面启动，即使你的密码是正确的。编辑 `~/.config/uwsm/env.d/` 后尤其值得检查这一点。

按 `Ctrl + Alt + F2`，使用你的普通用户名和密码登录，并检查当前启动的用户日志：

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

查找指出你的某个环境文件的错误，并在再次尝试登录之前将该文件移出 `env.d`。例如，如果错误指出的是 `99-custom`：

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

覆盖文件运行时出现致命错误可能会阻止桌面启动。系统快照回滚会保留 `/home` 中的这些文件，不做更改。

能够登录后，请先修复保存的副本，再将其移回。`bash -n` 可以捕获语法错误，而不会运行该文件。测试更改时，请保持一个可用的终端打开。

### 桌面无法启动，或者机器内存太少，无法运行桌面

Tiny 是去除了窗口管理器以外一切组件的 Omarchy。你可以使用带有你的快捷键和真实窗口的 Hyprland、一个带有工作区、时钟和电池的小型状态栏，以及位于 `Super + Space` 的小型启动器，它可以打开应用以及重启或关机。顶部栏、面板、通知和动画都保持关闭。

有两种情况下你会想使用它：当完整桌面无法启动时，作为重新进入系统的方法；或者在内存非常少的机器上运行它（一台 2 GB 内存的笔记本电脑、一台 Raspberry Pi），或者在一台应将所有内存都用于一项工作的机器上运行它，例如运行本地模型。

当桌面损坏时，如需仅进入一次：

1. 在计算机启动时打开启动菜单。在 systemd-boot 上，按住 `Space`。在 Limine 上，在它出现时立即按任意键。（`omarchy boot backend` 在一切正常时已经告诉你使用的是哪一种；如果你不知道，两种都试一下。）
2. 在 systemd-boot 上，选择 _Tiny Omarchy_。在 Limine 上，在 Omarchy 条目上按 `e`，并在内核命令行的末尾添加 `omarchy.tiny`。
3. 登录，打开终端，并修复损坏的内容。下一次启动将再次进入完整桌面。

如需一直留在 Tiny 中，直到你另行指示：

1. 打开 System 菜单（`Super + Escape`），按住 `Ctrl`，_Reboot_ 就会变成 _Reboot into Tiny_。或者运行 `omarchy system tiny on`。
2. 要返回，请运行 `omarchy system tiny off`，它会重启进入完整桌面。

`omarchy system tiny status` 会告诉你当前处于哪一种，以及下一次启动将进入哪一种。

在 Tiny 中，有几件事的工作方式不同，因为通常负责它们的组件没有运行：

- 使用 `Super + Ctrl + L` 锁定、合上盖子或挂起会将你注销并返回登录界面。机器闲置时不会锁定，但在笔记本电脑上，如果十分钟内没有打字或移动指针，屏幕会关闭（仅滚动、点击或触摸不算），按任意键即可重新打开。视频和游戏会保持屏幕开启。
- 没有通知。
- Wi-Fi 和 Bluetooth 从终端设置：Wi-Fi 使用 `nmtui`，在使用 `omarchy bluetooth` 之前，使用 `omarchy bluetooth start` 打开 Bluetooth。
- 任何通常会弹出密码提示的操作，都需要在终端中改用 `sudo`。
- 主题使用 `omarchy theme set` 更改。

## 键盘和显示屏

### 我的所有 Super 快捷键都停止工作了

在某些 ASUS ROG 和 TUF 笔记本电脑上，`Fn + Super` 是一个容易忽略的组合键，它会切换固件 Windows 键锁定（专为游戏设计，以免你不小心退出游戏）。屏幕上不会有任何提示告诉你发生了这种情况。锁定时，Super 完全不发出任何信号，因此每个使用 Super 的 Omarchy 快捷键都会停止工作，看起来就像 Hyprland 坏了一样。

在深入研究 `~/.config/hypr/` 之前，先按一次 `Fn + Super`；如果这样不能恢复 Super，请再按一次，以免保持锁定状态。这不是 Fn 锁定，Fn 锁定只会改变 F 键行的作用。

### 某些应用在我的显示屏上显得非常大

GTK 和 X11 应用最初按 2x 显示屏绘制。如果你在 1x 显示屏上，请在显示面板（`Super + Ctrl + D`）中为它选择 1x，然后重启任何尺寸过大的应用。请参阅[显示器](34-monitors.md#when-some-apps-come-out-oversized)。

对于 Spotify，你可以使用 `Ctrl + Minus` 缩小 UI（使用 `Ctrl + Plus` 放大）。

## 硬件

### 我的所有硬件都在正常工作吗？

在终端中运行 `omarchy rollcall`。它会检查在新硬件或不常见硬件上容易缺失的项目，并为每项给出通过、失败或跳过，以及原因：

| 检查项 | 通过条件 |
| --- | --- |
| `wifi` | Wi-Fi 适配器有驱动程序，且 NetworkManager 可以使用它 |
| `bluetooth` | Bluetooth 控制器有驱动程序且已通电 |
| `audio-output` | 扬声器或耳机可以接入声音系统 |
| `audio-input` | 内置麦克风也可以（笔记本电脑） |
| `panel` | 内置屏幕已连接（笔记本电脑） |
| `backlight` | 可以设置内置屏幕的亮度（笔记本电脑） |
| `touchpad` | 已检测到内置触控板（笔记本电脑） |
| `graphics` | 桌面由 GPU 而不是 CPU 绘制 |
| `battery` | 可以读取电池电量和健康状况 |
| `services` | 没有系统服务失败 |

你的机器没有的硬件会被跳过，你自己关闭的无线电设备也会被跳过。存在但没有可用驱动程序的硬件会被判定为失败。

指定检查名称可以只运行其中一些，例如 `omarchy rollcall wifi bluetooth`。它不会更改任何内容，也不需要密码。

该报告会省略任何个人信息，例如网络名称、序列号和你的用户名，因此你可以将其直接粘贴到 [GitHub issue](https://github.com/omacom/omarchy/issues) 或 Discord 的 #omarchy-help 中。

### Wi-Fi、Bluetooth、音频或触控板突然停止工作了

在重启之前，请先尝试单独重启出问题的组件。Omarchy 菜单（`Super + Space`）中的 _Update > Hardware_ 包含 Wi-Fi、Bluetooth、Audio 和 Trackpad，重新加载其中之一可以解决大多数“五分钟前还能用”的情况：无法重新连接的 Bluetooth 耳机、挂起后失效的触控板、拔下显示器时消失的声音。

### 我的外接扬声器没有播放声音

可能是因为它们没有被设置为主要输出。点击顶部栏右侧的扬声器图标，它会打开音量面板，你可以在其中选择输出设备（还可以混合每个应用的音量）。

### 我的笔记本电脑扬声器听起来不对劲

在某些笔记本电脑上，Omarchy 会自动应用扬声器调音，以校正内置扬声器的频率响应。`omarchy audio tuning status` 会告诉你你的机器上是否有调音正在生效，`omarchy audio tuning off` 会将其关闭，如果你更愿意听扬声器的原始声音。

### 挂起或休眠工作不可靠

并非所有硬件都能良好睡眠。你可以使用 `omarchy toggle suspend` 隐藏挂起，并使用 `omarchy hibernation remove` 移除休眠。请参阅[电源、睡眠和休眠](37-system-sleep.md)。

### 我的 Intel Mac 上的摄像头没有出现

Mac 联网后会下载其固件。请参阅 [FaceTime HD 摄像头](05-mac-support.md#the-facetime-hd-camera)。

## 应用

### 1Password 的 SSH agent 或 CLI 授权提示不出现

有两种可能的原因：

1. 硬件加速已关闭。要显示丰富的批准提示，必须在 1Password 中打开 _Settings > Advanced > Use Hardware Acceleration_。这需要重启才能开始生效。
2. 你自启动以来还没有启动过 1Password。启动它，提示就会出现。

![1Password 的 Advanced 设置，其中 Use Hardware Acceleration 已勾选](images/troubleshooting-1password.webp)
