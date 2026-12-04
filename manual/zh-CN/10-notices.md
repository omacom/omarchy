# 通知

通知会出现在当前聚焦显示器的右上角。你也可以通过快捷键通知快速查看日期和时间、电池状态以及当前天气。

## 通知

来自同一应用或网站的通知会堆叠成一组，因此热闹的 Slack 频道不会把你的构建失败通知挤出屏幕。将鼠标悬停在一组通知上即可将其展开；当你正在阅读时，不会有新通知滑到你的指针下方。点击卡片可跳转到它的来源，右键点击、中键点击或点击 ✕ 即可将其关闭。

卡片会提供其所携带的操作：用于验证码的 _复制代码_（不会进入[剪贴板历史](08-unified-clipboard-history.md)，并会在一分钟后清除），以及应用提供的任何按钮。点击通知文本中的链接即可打开。

`Super + ,` 会关闭最新通知，或者在它提供该操作时打开它指向的内容，`Super + Alt + ,` 仅关闭最后一条，`Super + Shift + ,` 关闭全部通知，而 `Super + Shift + Alt + ,` 则打开历史记录。要在不使用鼠标的情况下操作它们，请按 `Super + Ctrl + ,`。最新通知会被选中，其按钮会被编号：按数字键使用相应按钮，按 `Enter` 点击通知，按 `↑` 和 `↓` 在通知之间移动，按 `Delete` 关闭一条，按 `Esc` 释放键盘。它还会在空闲几秒后自动释放。

静默通知会将它们拦下，但 Omarchy 自身的确认、紧急警报和验证码除外，这些都是你刚才主动请求的。当某个显示器上有窗口处于全屏状态时，通知同样会被拦下，因此游戏或视频不会被打断。使用 `Super + Shift + Alt + ,` 可将最近几条重新放回屏幕，无论它们是否曾被拦下。历史记录会保留一天。

## 快捷键通知

### 日期与时间

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### 天气

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

位置会根据你的 IP 地址检测，通常足够接近，但并非总是如此。你可以使用 `omarchy weather location --set Malibu` 将其固定，或者通过添加坐标来精确指定：`omarchy weather location --set Malibu 34.0259,-118.7798`。单独运行 `omarchy weather location` 可查看它认为你所在的位置，使用 `--clear` 则可恢复自动检测。

当保存了固定地点时，单位会遵循该地点所属的国家，而选择搜索建议则会为你保存其国家。从 CLI 传入两位字母代码：`omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` 即使在 wttr.in 不可用时，也能让 Melbourne 在 `en_US` 会话中保持使用 °C。如果没有保存国家，单位会依次遵循 wttr.in 报告的国家，然后是会话的区域设置。

### 电池

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
