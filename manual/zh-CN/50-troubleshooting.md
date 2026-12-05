# 故障排查

本章适用于出现故障的情况。在下方找到你的症状。对于“我该如何……”类问题，请参阅[常见问题](51-faq.md)。

如果你的问题不在这里，请在终端中运行 `omarchy debug`。选择_上传日志_，并在 [Discord](https://omarchy.org/discord) 的 #omarchy-help 中分享链接。如果离线，请选择_保存在当前目录_，等恢复联网后再分享日志。

## 安装与启动

### U 盘无法启动

在从 U 盘启动之前，请在 UEFI 设置（固件设置界面，也称为 BIOS）中关闭 **Secure Boot**，但保持 **TPM 2.0** 开启。Secure Boot 开启时，安装程序无法启动。安装 Omarchy 后，你可以再次[设置 Secure Boot](49-security.md#secure-boot)。请参阅[安装 Omarchy](02-getting-started.md)。

### 启动时无法输入磁盘密码

你可能用的是 Bluetooth 键盘。启动时无法用 Bluetooth 键盘输入磁盘密码，就像在 PC 上无法用 Bluetooth 键盘进入 BIOS 一样。请使用有线键盘或带 2.4GHz 接收器的键盘。请参阅[安装 Omarchy](02-getting-started.md)。

### Windows 从启动菜单中消失了

运行 `omarchy boot backend` 查看你使用的是哪种引导程序。使用 `systemd-boot` 时，在计算机启动时按住 `Space` 显示菜单；如果列表中没有 Windows，则改为从计算机自身的启动菜单中选择 Windows Boot Manager。使用 `limine` 时，运行 `limine-scan` 添加 Windows。请参阅[双启动](04-dual-boot-install.md#choosing-your-os-at-boot)。

### Windows 要求提供 BitLocker 恢复密钥

当从 Omarchy 的启动菜单启动启用了 BitLocker 的 Windows 时，就会出现这种情况。请改为从计算机自身的启动菜单启动它。请参阅[双启动](04-dual-boot-install.md#turning-bitlocker-back-on)。

### Secure Boot 设置失败或报告错误

请参阅 [Secure Boot 故障排查表](49-security.md#troubleshooting)。

## 更新

### 一次更新损坏了我的系统

回滚到更新前刚刚创建的快照：请参阅[系统快照](48-system-snapshots.md)。如果这样仍无法修复，请运行 `omarchy debug`，选择_上传日志_，并在 [Discord](https://omarchy.org/discord) 的 #omarchy-help 中分享链接。万不得已时，`omarchy reinstall` 会恢复所有默认软件包和配置，并覆盖你自己的配置更改。请参阅[重置为默认设置](44-dotfiles.md#resetting-to-the-defaults)。

## 登录

### 登录或使用 sudo 时我的密码被拒绝

你很可能连续输错了十次，因此被锁定。锁定会在两分钟后自动解除。

如果你有另一个管理员账户，请按 `Ctrl + Alt + F2` 在文本控制台中登录该账户，并运行 `sudo faillock --reset --user <your-username>`。否则，请等待锁定解除后再试。

### 密码正确，但我又回到了登录屏幕

即使密码正确，损坏的会话环境文件也可能阻止桌面启动。编辑 `~/.config/uwsm/env.d/` 后尤其值得检查这一点。

按 `Ctrl + Alt + F2`，使用你的普通用户名和密码登录，并检查当前启动的用户日志：

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

查找指出某个环境文件出错的错误，例如 `bad substitution`，它就出现在提示未找到 env 输出标记的消息之前。在再次尝试登录之前，将该文件移出 `env.d`。例如，如果错误指出的是 `99-custom`：

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM 是启动桌面的会话管理器；它会跳过有语法错误的文件，但像 `bad substitution` 这样只在文件运行时才出现的致命错误，仍然可能阻止桌面启动。回滚系统快照无法修复这些文件，因为 `/home` 不会被回滚。

能够登录后，请先修复保存的副本，再将其移回。`sh -n` 可以在不运行文件的情况下捕获语法错误，但无法捕获所有在引入文件时发生的错误。测试更改时，请保持一个可用的终端打开。

### 桌面无法启动，或者机器内存太少，无法运行桌面

Tiny 是去掉了窗口管理器之外一切内容的 Omarchy。你可以使用带有快捷键和真实窗口的 Hyprland、一个带有工作区、时钟和电池信息的小状态栏，以及一个通过 `Super + Space` 打开的小启动器，用于打开应用、重新启动或关机。顶栏、面板、通知和动画都会保持关闭。

你会在两种情况下需要它：当完整桌面无法启动时，用它作为重新进入系统的途径；或者在内存非常少的机器（2 GB 笔记本电脑、Raspberry Pi）上运行，又或者在一台应将所有内存都给一项工作（例如本地模型）的机器上运行。

当桌面损坏时，如需仅进入一次：

1. 在计算机启动时打开启动菜单。在 systemd-boot 上按住 `Space`。在 Limine 上，在它一出现时按任意键。（以前一切正常时，`omarchy boot backend` 已经告诉过你用的是哪一种；如果你不知道，两种都试试。）
2. 在 systemd-boot 上选择 _Tiny Omarchy_。在 Limine 上，在 Omarchy 条目上按 `e`，并将 `omarchy.tiny` 添加到内核命令行的末尾。
3. 登录，打开终端，并修复损坏的内容。下一次启动将再次进入完整桌面。

如需一直留在 Tiny 中，直到你另行说明：

1. 打开系统菜单（`Super + Escape`），按住 `Ctrl`，_重新启动_将变为_重新启动进入 Tiny_。或者运行 `omarchy system tiny on`。
2. 如需返回，请运行 `omarchy system tiny off`，它将重新启动进入完整桌面。

`omarchy system tiny status` 会告诉你当前处于哪一种模式，以及下一次启动将进入哪一种模式。

在 Tiny 中，有几件事的工作方式不同，因为通常负责它们的部件并未运行：

- 使用 `Super + Ctrl + L` 锁定、合上盖子或挂起，都会将你注销并返回登录屏幕。机器空闲时不会有任何锁定。
- 没有通知。
- Wi-Fi 和 Bluetooth 通过终端设置：使用 `nmtui` 设置 Wi-Fi，并先使用 `omarchy bluetooth start` 打开 Bluetooth，然后再使用 `omarchy bluetooth`。
- 任何通常会弹出密码提示的操作，都改为需要在终端中使用 `sudo`。
- 主题使用 `omarchy theme set` 更改。

## 键盘与显示

### 我的所有 Super 快捷键都停止工作了

在某些 ASUS ROG 和 TUF 笔记本电脑上，`Fn + Super` 是一个容易被忽视的组合键，它会切换固件的 Windows 键锁定（这是为游戏设计的，这样你就不会误触离开游戏）。屏幕上不会有任何提示告诉你发生了这件事。锁定开启时，Super 完全不会发出任何信号，因此每个使用 Super 的 Omarchy 快捷键都会停止工作，看起来就像 Hyprland 坏了。

在深入研究 `~/.config/hypr/` 之前，先按一次 `Fn + Super`；如果这样没能让 Super 恢复，再按一次，以免让锁定保持开启。这不是 Fn-lock，Fn-lock 只会改变 F 键行的作用。

### 某些应用在我的显示器上显得巨大

GTK 和 X11 应用最初是按 2x 显示器绘制的。如果你使用的是 1x 显示器，请在显示面板（`Super + Ctrl + D`）中为它选择 1x，然后重新启动任何过大的应用。请参阅[显示器](34-monitors.md#when-some-apps-come-out-oversized)。

对于 Spotify，你可以使用 `Ctrl + Minus` 缩小界面（并使用 `Ctrl + Plus` 放大界面）。

## 硬件

### 我的所有硬件都在正常工作吗？

在终端中运行 `omarchy rollcall`。它会检查新硬件或不常见硬件上容易缺失的项目，并为每项给出通过、失败或跳过的结果及原因：

| 检查项 | 通过条件 |
| --- | --- |
| `wifi` | Wi-Fi 适配器有驱动程序，并且 NetworkManager 可以使用它 |
| `bluetooth` | Bluetooth 控制器有驱动程序，并且已通电 |
| `audio-output` | 扬声器或耳机能够接入声音系统 |
| `audio-input` | 内置麦克风也可以（笔记本电脑） |
| `panel` | 内置屏幕已连接（笔记本电脑） |
| `backlight` | 可以设置内置屏幕的亮度（笔记本电脑） |
| `touchpad` | 检测到内置触控板（笔记本电脑） |
| `graphics` | 桌面由 GPU 而不是 CPU 绘制 |
| `battery` | 可以读取电池电量和健康状况 |
| `services` | 没有系统服务失败 |

你的机器没有的硬件会被跳过，你自己关闭的无线设备也会被跳过。确实存在但没有可用驱动程序的硬件会被判定为失败。

指定要运行的检查项可以仅运行其中一部分，例如 `omarchy rollcall wifi bluetooth`。它不会更改任何内容，也不需要密码。

报告会省略任何个人信息，例如网络名称、序列号和你的用户名，因此你可以将其直接粘贴到 [GitHub issue](https://github.com/omacom/omarchy/issues) 或 Discord 的 #omarchy-help 中。

### Wi-Fi、Bluetooth、音频或触控板突然停止工作了

在重新启动之前，先尝试单独重新启动出问题的部分。Omarchy 菜单（`Super + Space`）中的_更新 > 硬件_包含 Wi-Fi、Bluetooth、音频和触控板，重新加载其中任何一项都能解决大多数“五分钟前还好好的”情况：无法重新连接的 Bluetooth 耳机、挂起后失效的触控板、拔下显示器后消失的声音。

### 我的外接扬声器没有播放声音

这很可能是因为它们没有被设置为主要输出。点击顶栏右侧的扬声器图标，它会打开音量面板，你可以在其中选择输出设备（还可以混合每个应用的音量）。

### 我的笔记本电脑扬声器听起来不对劲

在某些笔记本电脑上，Omarchy 会自动应用扬声器调音，校正内置扬声器的频率响应。`omarchy audio tuning status` 会告诉你你的机器上是否有调音正在生效，而 `omarchy audio tuning off` 则可以关闭它，如果你更想听到扬声器未经处理的声音。

### 挂起或休眠工作不可靠

并非所有硬件都能良好睡眠。你可以使用 `omarchy toggle suspend` 隐藏挂起，并使用 `omarchy hibernation remove` 移除休眠。请参阅[电源、睡眠与休眠](37-system-sleep.md)。

### 我的 Intel Mac 上的摄像头没有显示

Mac 联网后会下载其固件。请参阅 [FaceTime HD 摄像头](05-mac-support.md#the-facetime-hd-camera)。

## 应用

### 1Password 的 SSH agent 或 CLI 授权提示没有出现

可能有两个原因：

1. 硬件加速已关闭。要显示丰富的批准提示，1Password 中的_设置 > 高级 > 使用硬件加速_必须开启。这需要重新启动后才能开始生效。
2. 自启动以来你还没有启动过 1Password。启动它，提示就会出现。

![1Password 的高级设置，已勾选使用硬件加速](images/troubleshooting-1password.webp)
