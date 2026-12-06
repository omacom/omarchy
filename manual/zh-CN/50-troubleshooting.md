# 故障排查

本章适用于出现故障时。在下方找到你的症状。对于“我该如何……”类问题，请参阅[常见问题](51-faq.md)。

如果此处没有你的问题，请在终端中运行 `omarchy debug`。选择 _Upload log_，并在 [Discord](https://omarchy.org/discord) 的 #omarchy-help 中分享链接。如果你处于离线状态，请选择 _Save in current directory_，等重新上线后再分享日志。

## 安装与启动

### U 盘无法启动

在从 U 盘启动之前，请在 UEFI 设置（固件设置界面，也称为 BIOS）中关闭 **Secure Boot**，但保持 **TPM 2.0** 开启。Secure Boot 开启时，安装程序无法启动。Omarchy 安装完成后，你可以再次[设置 Secure Boot](49-security.md#secure-boot)。请参阅[安装 Omarchy](02-getting-started.md)。

### 启动时无法输入磁盘密码

你用的很可能是 Bluetooth 键盘。启动时无法用 Bluetooth 键盘输入磁盘密码，就像在 PC 上无法用 Bluetooth 键盘进入 BIOS 一样。请使用有线键盘或带 2.4GHz 接收器的键盘。请参阅[安装 Omarchy](02-getting-started.md)。

### Windows 从启动菜单中消失了

运行 `omarchy boot backend` 查看你使用的是哪种引导加载程序。使用 `systemd-boot` 时，在电脑启动时按住 `Space` 以显示菜单；如果列表中没有 Windows，请改从电脑自带的启动菜单中选择 Windows Boot Manager。使用 `limine` 时，运行 `limine-scan` 添加 Windows。请参阅[双启动](04-dual-boot-install.md#choosing-your-os-at-boot)。

### Windows 要求提供 BitLocker 恢复密钥

当启用了 BitLocker 的 Windows 从 Omarchy 的启动菜单启动时，就会出现这种情况。请改从电脑自带的启动菜单启动它。请参阅[双启动](04-dual-boot-install.md#turning-bitlocker-back-on)。

### Secure Boot 设置失败或报错

请参阅 [Secure Boot 故障排查表](49-security.md#troubleshooting)。

## 更新

### 一次更新损坏了我的系统

回滚到更新前刚刚创建的快照：请参阅[系统快照](48-system-snapshots.md)。如果这样无法解决问题，请运行 `omarchy debug`，选择 _Upload log_，并在 [Discord](https://omarchy.org/discord) 的 #omarchy-help 中分享链接。作为最后手段，`omarchy reinstall` 会恢复所有默认软件包和配置，并覆盖你自己的配置更改。请参阅[重置为默认值](44-dotfiles.md#resetting-to-the-defaults)。

## 登录

### 登录或使用 sudo 时密码被拒绝

你很可能输错了十次，从而被锁定。锁定会在两分钟后自动解除。

如果你有另一个管理员帐户，请按 `Ctrl + Alt + F2` 在文本控制台中登录该帐户，并运行 `sudo faillock --reset --user <your-username>`。否则，请等待锁定解除后再试。

### 密码被接受，但我又回到了登录界面

损坏的会话环境文件可能会阻止桌面启动，即使你的密码是正确的。在编辑过 `~/.config/uwsm/env.d/` 之后，尤其值得检查这一点。

按 `Ctrl + Alt + F2`，使用你平时的用户名和密码登录，并检查当前这次启动的用户日志：

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

查找在一条提示未找到 env output mark 的消息之前出现的、指明你某个环境文件名称的错误，例如 `bad substitution`。在再次尝试登录之前，将该文件移出 `env.d`。例如，如果错误指明的是 `99-custom`：

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM 是启动桌面的会话管理器，它会跳过存在语法错误的文件，但像 `bad substitution` 这样只有在文件运行时才会出现的致命错误，仍可能阻止桌面启动。系统快照回滚不会修复这些文件，因为 `/home` 不会被回滚。

一旦能够登录，请先修复保存的副本，再将其移回。`sh -n` 可以在不运行文件的情况下发现语法错误，但无法发现文件被载入时出现的每一个错误。测试更改时，请保持一个可用的终端处于打开状态。

### 桌面无法启动，或机器内存不足以运行桌面

Tiny 是去掉了窗口管理器之外一切内容的 Omarchy。你会得到带有你的快捷键和真实窗口的 Hyprland、一个带有工作区、时钟和电池信息的小状态栏，以及一个通过 `Super + Space` 打开的小型启动器，它可以打开应用以及重启或关机。顶栏、面板、通知和动画都会保持关闭。

你会在两种情况下需要它：当完整桌面无法启动时，作为重新进入系统的方法；或者在内存非常少的机器上运行（2 GB 内存的笔记本电脑、Raspberry Pi），或在一台应该把全部内存都给一项工作（例如本地模型）的机器上运行。

当桌面损坏时，要仅进入一次：

1. 在电脑启动时调出启动菜单。在 systemd-boot 上，按住 `Space`。在 Limine 上，它一出现就按任意键。（`omarchy boot backend` 在一切正常时已经告诉过你使用的是哪一个；如果你不知道，两个都试试。）
2. 在 systemd-boot 上，选择 _Tiny Omarchy_。在 Limine 上，在 Omarchy 条目上按 `e`，并将 `omarchy.tiny` 添加到内核命令行的末尾。
3. 登录，打开终端，修复损坏的内容。下次启动又会是完整桌面。

要一直停留在 Tiny 中，直到你另行决定：

1. 打开 System 菜单（`Super + Escape`），按住 `Ctrl`，_Reboot_ 就会变成 _Reboot into Tiny_。或者运行 `omarchy system tiny on`。
2. 要返回，请运行 `omarchy system tiny off`，它会重启进入完整桌面。

`omarchy system tiny status` 会告诉你当前处于哪一个，以及下次启动会进入哪一个。

在 Tiny 中，有几件事的工作方式有所不同，因为通常负责它们的部件并未运行：

- 使用 `Super + Ctrl + L` 锁定、合上盖子或挂起，都会将你注销到登录界面。机器闲置时不会有任何锁定，但在笔记本电脑上，如果十分钟没有打字或移动指针（仅滚动、点击或触摸不算），屏幕会关闭，按任意键都会重新打开它。视频和游戏会让屏幕保持开启。
- 没有通知。
- Wi-Fi 和 Bluetooth 从终端设置：Wi-Fi 使用 `nmtui`，Bluetooth 则先用 `omarchy bluetooth start` 将其打开，然后再使用 `omarchy bluetooth`。
- 任何本会弹出密码提示的操作，都改为在终端中使用 `sudo`。
- 主题使用 `omarchy theme set` 更改。

## 键盘与显示器

### 我的所有 Super 快捷键都停止工作了

在某些 ASUS ROG 和 TUF 笔记本电脑上，`Fn + Super` 是一个容易被忽略的组合键，它会切换固件中的 Windows 键锁定（本是为游戏设计的，避免你意外离开游戏）。屏幕上不会有任何提示告诉你它已切换。锁定开启时，Super 完全不发出任何信号，因此每一个使用 Super 的 Omarchy 快捷键都会直接停止工作，看起来就像 Hyprland 坏了一样。

在深入检查 `~/.config/hypr/` 之前，先按一次 `Fn + Super`；如果这样没有让 Super 恢复，再按一次，以免让锁定保持开启。这不是 Fn-lock，Fn-lock 只会改变 F 键行的作用。

### 某些应用在我的显示器上显得巨大

GTK 和 X11 应用最初是按 2x 显示器绘制的。如果你使用的是 1x 显示器，请在显示面板（`Super + Ctrl + D`）中为它选择 1x，然后重启任何尺寸过大的应用。请参阅[显示器](34-monitors.md#when-some-apps-come-out-oversized)。

对于 Spotify，你可以使用 `Ctrl + Minus` 缩小界面（使用 `Ctrl + Plus` 则将其放大）。

## 硬件

### 我的所有硬件都在工作吗？

在终端中运行 `omarchy rollcall`。它会检查在新硬件或不常见硬件上容易缺失的部件，并对每一项给出 pass、fail 或 skip 以及原因：

| 检查项 | 通过条件 |
| --- | --- |
| `wifi` | Wi-Fi 适配器有驱动程序且 NetworkManager 可以使用它 |
| `bluetooth` | Bluetooth 控制器有驱动程序且已开启电源 |
| `audio-output` | 扬声器或耳机能够接入声音系统 |
| `audio-input` | 内置麦克风也可以（笔记本电脑） |
| `panel` | 内置屏幕已连接（笔记本电脑） |
| `backlight` | 内置屏幕的亮度可以设置（笔记本电脑） |
| `touchpad` | 检测到内置触摸板（笔记本电脑） |
| `graphics` | 桌面由 GPU 而非 CPU 绘制 |
| `battery` | 可以读取电池电量和健康状况 |
| `services` | 没有系统服务失败 |

你的机器没有的硬件会被跳过，你自己关闭的无线设备也会被跳过。存在但没有可用驱动程序的硬件则为失败。

指定检查名称可只运行其中一些，例如 `omarchy rollcall wifi bluetooth`。它不会更改任何内容，也不需要密码。

该报告不会包含任何个人信息，例如网络名称、序列号和你的用户名，因此你可以直接将其粘贴到 [GitHub issue](https://github.com/omacom/omarchy/issues) 或 Discord 上的 #omarchy-help 中。

### Wi-Fi、Bluetooth、音频或触控板刚刚停止工作了

在重启之前，先试着单独重启出问题的部件。Omarchy 菜单（`Super + Space`）中的 _Update > Hardware_ 包含 Wi-Fi、Bluetooth、Audio 和 Trackpad，重新加载其中之一可以解决大多数“五分钟前还能用”的情况：Bluetooth 耳机无法重新连接、触控板在挂起后失灵、拔掉显示器后声音消失。

### 我的外置扬声器没有声音

很可能是因为它们没有被设置为主要输出设备。点击顶栏右侧的扬声器图标，它会打开音量面板，在那里你可以选择输出设备（还可以分别调整每个应用的音量）。

### 我的笔记本电脑扬声器听起来不对劲

在某些笔记本电脑上，Omarchy 会自动应用扬声器调音，校正内置扬声器的频率响应。`omarchy audio tuning status` 会告诉你你的机器上是否有调音处于活动状态，`omarchy audio tuning off` 则可以将其关闭，如果你更愿意听扬声器的原始声音。

### 挂起或休眠工作不可靠

并非所有硬件都能良好地睡眠。你可以使用 `omarchy toggle suspend` 隐藏挂起，并使用 `omarchy hibernation remove` 移除休眠。请参阅[电源、睡眠与休眠](37-system-sleep.md)。

### 我的 Intel Mac 上的摄像头不显示

它的固件会在 Mac 上线后下载。请参阅 [FaceTime HD 摄像头](05-mac-support.md#the-facetime-hd-camera)。

## 应用

### 用于 SSH agent 或 CLI 的 1Password 授权提示不出现

有两种可能的原因：

1. 硬件加速已关闭。要让完整的批准提示出现，必须在 1Password 中开启 _Settings > Advanced > Use Hardware Acceleration_。这需要重启后才能开始生效。
2. 你自启动以来还没有启动过 1Password。启动它，提示就会出现。

![1Password 的 Advanced 设置，其中 Use Hardware Acceleration 已勾选](images/troubleshooting-1password.webp)
