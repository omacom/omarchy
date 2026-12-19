# 浏览器

Omarchy 默认搭载 [Google Chrome](https://www.google.com/chrome/) 作为默认浏览器。按 `Super + Shift + Return`（或 `Super + Shift + B`）可打开它，按 `Super + Shift + Alt + B` 可打开隐私窗口。它的主题与你系统的其他部分相匹配，而且每个[网页应用](19-web-apps.md)都在其中运行。

![采用 Omarchy 主题并显示 omarchy.org 的 Google Chrome](images/browsers-chrome.webp)

Chrome 打开后会直接进入浏览器窗口：没有欢迎界面或登录提示，使用情况统计和崩溃报告不会发送给 Google，广告隐私提示也已关闭。只要你想同步，随时都可以通过个人资料按钮登录你的 Google 帐户。

如果 Chrome 不合你的口味，你也不必一直使用它。在 Omarchy 菜单的 _Install > Browser_ 下，你可以找到 [Chromium](https://www.chromium.org/)（制作 Chrome 所用的原版开源构建）、Edge、Brave、Brave Origin、Firefox、[Zen](https://zen-browser.app/) 和 [Ladybird](https://ladybird.org/)（Edge 仅适用于 x86 机器）。选一个，Omarchy 就会安装它，以合理的默认设置完成配置，并将你当前的主题应用到它上面。

## 将某个浏览器设为默认浏览器

安装浏览器并不会将它提升为默认浏览器。如需切换，请前往 _Setup > Defaults > Browser_ 并选择一个。当前默认浏览器会标有对勾，而选择一个你尚未安装的浏览器时会先安装它。

在终端中，命令是：

```bash
omarchy default browser firefox
```

运行它时不带任何参数，它会告诉你当前的默认浏览器。这会为整个系统设置默认浏览器，因此跟随变化的不只是 Omarchy 的快捷键。从聊天应用到终端命令，任何打开链接的操作都会前往你所选的浏览器。

## Copy URL 和 Download Video

Chromium 系浏览器（Chromium 本身、Chrome、Edge、Brave 和 Brave Origin）附带三个 Omarchy 扩展：其中两个能从浏览器延伸到你系统的其他部分，还有一个能整理 WhatsApp。

**Copy URL** 可通过 `Alt + Shift + L` 将当前标签页的地址放到你的剪贴板上。这比点进地址栏再复制更快，而且因为它经过的是系统剪贴板而非浏览器的剪贴板，你会收到一条 Omarchy 通知进行确认，该 URL 也会立即出现在[剪贴板历史](11-unified-clipboard-history.md)和所有其他应用中。如果你更喜欢点击，也有工具栏按钮可用。

**Download Video** 可通过 `Alt + Shift + D` 抓取你正在查看的页面上播放的视频。它会将 URL 交给 [yt-dlp](https://github.com/yt-dlp/yt-dlp)，因此适用于远不止 YouTube 的网站，下载内容会存入 `~/Videos`。进度会显示在音量和亮度所使用的同一个屏幕显示中，并就地更新，而不是不断堆积通知。如果你希望文件放到其他位置，请设置 `OMARCHY_YTDLP_DIR`。有关在哪里设置环境变量，请参阅 [FAQ](51-faq.md)。

这两个扩展都通过一个小助手与 Omarchy 通信，这个小助手会随浏览器一起为你安装。正是这个组件让网页视频能进入你的主目录，让 URL 能进入你的剪贴板历史，而普通的扩展自己是做不到这些的。

**WhatsApp Slim** 可让 WhatsApp Web 跟随你的系统主题，并在窗口较窄时折叠其聊天列表。

这些扩展仅适用于 Chromium 系浏览器。Firefox 和 Zen 没有这些扩展。

## Firefox 和 Zen

Firefox 和 Zen 属于不同系列，因此会得到不同处理：Omarchy 会用合理的默认设置来配置它们，并将它们切换为原生 Wayland 模式（Wayland 是 Omarchy 所运行的显示系统），这正是实现分数缩放和平滑触控板滚动所需要的。

它们没有上述 Chromium 扩展，也不会由 Omarchy 应用主题，因此这几部分的体验需要你自己配置。

## Ladybird

Ladybird 是一个从零开始编写的浏览器，拥有自己的引擎，而非 Chromium 或 Firefox 的引擎。它仍处于 alpha 阶段，所以请做好有些网站尚不能正常工作的心理预期，Omarchy 也会按其原样安装：没有扩展、没有主题、没有策略。它也没有隐私窗口，因此按 `Super + Shift + Alt + B` 会使用一个临时配置文件打开它，并在关闭时删除该配置文件。[网页应用](19-web-apps.md)会继续在 Chrome 或 Chromium 中运行。

## 再次移除浏览器

这些浏览器中的任意一个（包括 Chrome）都可以在 _Remove > Browser_ 下再次卸载。如果 Chrome 和 Chromium 中的另一个仍已安装，链接随后会前往 Chrome 或 Chromium。
