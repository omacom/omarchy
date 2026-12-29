# 故障排除

### 我更新后把系统弄坏了！

首先尝试[将系统回滚](47-system-snapshots.md)到最近一次更新之前的版本。如果不起作用，请使用 `omarchy-debug` 在 Discord 的 #omarchy-help 频道分享你的问题。如果这些都失败了，你可以使用 `omarchy-reinstall` 重新安装默认配置和软件包。

### 为什么有些应用在我的显示器上这么大？

Omarchy 为 GTK 和 X11 应用假定使用 2x 高分辨率显示器，因此它会将 `GDK_SCALE` 设置为 2，直到你在显示面板（`Super + Ctrl + D`）中选择缩放比例。如果你在 1x 显示器上，GTK 或 X11 应用显示过大，请在显示面板中为它选择 1x，或者将 `hl.env("GDK_SCALE", "1")` 添加到 `~/.config/hypr/monitors.lua`（然后重启任何显示过大的应用）。请参阅[显示器手册](33-monitors.md)。

对于 Spotify，你可以使用 `Ctrl + Minus` 缩小 UI（使用 `Ctrl + Plus` 使其变大）。

### 为什么我所有的 Super 键绑定都停止工作了？

在某些 ASUS ROG 和 TUF 笔记本电脑上，`Fn + Super` 是一个容易忽略的组合键，它会切换固件 Windows 键锁定（本意是用于游戏，这样你就不会意外离开游戏）。屏幕上不会有任何提示告诉你发生了这件事。锁定开启时，Super 完全不发出任何输入——因此每一个使用 Super 的 Omarchy 绑定都会停止工作，看起来像是 Hyprland 坏了。

在深入研究 `~/.config/hypr/` 之前，先按一次 `Fn + Super`，如果这没有让 Super 恢复，再按一次，这样你就不会让锁定保持开启状态。这不是 Fn-lock，Fn-lock 只改变 F 键行的功能。

### 我的 Wi-Fi、Bluetooth、音频或触控板突然停止工作了

在重启之前，尝试单独重启出问题的子系统。Omarchy 菜单中的 _Update > Hardware_ 有 Wi-Fi、Bluetooth、Audio 和 Trackpad，重新加载其中之一可以解决大多数“五分钟前还能用”的情况——Bluetooth 耳机无法重新连接、触控板在挂起后失灵、拔掉显示器时声音消失了。

### 为什么我的外接扬声器没有播放声音？

可能因为它们没有被设置为主要输出。点击栏右侧的扬声器图标，它会打开音量弹出窗口，在那里你可以选择输出设备（也可以混合每个应用的音量）。

### 我的笔记本扬声器听起来不对劲

在某些笔记本电脑上，Omarchy 会自动应用扬声器调音，以校正内置扬声器的频率响应。`omarchy audio tuning status` 会告诉你你的机器上是否有调音处于活动状态，`omarchy audio tuning off` 可以关闭它，如果你更愿意听到扬声器的原始声音。

### 为什么我不能用我的密码登录或 sudo？

你可能输错了十次，然后被锁定了。锁定会在两分钟后自动解除。如果你等不了，而且这发生在锁屏界面，你可以按 `CTRL + ALT + F2` 启动一个新的 TTY，在那里以 root 身份登录，然后运行 `faillock --reset --user [your-username]`。这将重置锁定，然后你就可以继续了。

### 我的密码被接受了，但我又回到了登录屏幕

损坏的会话环境文件可能会阻止桌面启动，即使你的密码是正确的。在编辑 `~/.config/uwsm/env.d/` 之后，这一点尤其值得检查。

按 `Ctrl + Alt + F2`，使用你的普通用户名和密码登录，并检查当前启动的用户日志：

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

寻找一个指明你的某个环境文件的错误，例如 `bad substitution`，就在一条提示未找到 env 输出标记的消息之前。在再次尝试登录之前，将该文件移出 `env.d`。例如，如果错误指明的是 `99-custom`：

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM 会跳过有语法错误的文件，但只在文件运行时才出现的致命错误，如 `bad substitution`，仍然可能阻止桌面启动。系统快照回滚不会修复这些文件，因为 `/home` 不会被回滚。

一旦你可以登录，在将保存的副本移回之前先修复它。`sh -n` 可以在不运行文件的情况下捕获语法错误，但无法捕获每个在它被 source 时发生的错误。在测试更改时保持一个可用的终端打开。

### 为什么我的 1Password SSH Agent / CLI 的 1Password 授权提示没有出现？

这可能有 2 个原因：

为了让丰富的批准提示出现，Settings > Advanced > Use Hardware Acceleration 必须开启。_注意：这需要重启才能开始工作。_

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

或者如果你自启动以来还没有启动 1Password，提示将不会出现。
