# 通知

通知会出现在当前聚焦显示器的右上角。你也可以使用快捷键通知快速查看日期和时间、电池状态以及当前天气。

## 通知

来自同一应用或网站的通知会堆叠成一叠，因此话痨的 Slack 频道不会把你的构建失败通知挤出屏幕。将鼠标悬停在一叠通知上即可将其展开；你阅读时，不会有新通知滑到指针下方。点击卡片可跳转到它的来源，右键点击、中键点击或点击 ✕ 即可关闭它。

卡片会提供其所携带的操作：验证码可使用 _复制代码_（不会进入[剪贴板历史](08-unified-clipboard-history.md)，并在一分钟后清除），此外还有应用提供的任何按钮。点击通知文本中的链接即可打开。

`Super + ,` 关闭最新通知，或者在它提供该操作时打开它所指向的内容，`Super + Alt + ,` 仅关闭最后一条，`Super + Shift + ,` 关闭全部通知，`Super + Shift + Alt + ,` 打开历史记录。若要不用鼠标操作它们，按 `Super + Ctrl + ,`。最新通知会被选中，其按钮会被编号：按数字即可使用对应按钮，按 `Enter` 点击通知，按 `↑` 和 `↓` 在通知之间移动，按 `Delete` 关闭一条，按 `Esc` 交还键盘控制。它也会在闲置几秒后自动退出。

静默通知会将它们暂缓显示，Omarchy 自身的确认、紧急警报和你刚刚请求的验证码除外。使用 `Super + Shift + Alt + ,` 可将最近几条重新显示到屏幕上，无论它们是否被暂缓。历史记录保留一天。

## 快捷键通知

### 日期和时间

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### 天气

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

位置是根据你的 IP 地址检测的，通常足够接近，但并不总是准确。你可以使用 `omarchy weather location --set Malibu` 将其固定，或者通过添加坐标来精确指定：`omarchy weather location --set Malibu 34.0259,-118.7798`。单独运行 `omarchy weather location` 可查看它认为你所在的位置，使用 `--clear` 可恢复自动检测。

当保存了固定地点时，单位会跟随该地点的国家，你选择搜索建议时会自动保存其国家。从 CLI 传递两位字母代码：`omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` 可让 Melbourne 在 `en_US` 会话中保持使用 °C，即使 wttr.in 不可用。没有保存国家时，单位会先跟随 wttr.in 报告的国家，然后跟随会话的区域设置。

### 电池

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
