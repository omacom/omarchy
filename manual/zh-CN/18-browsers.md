# 浏览器

Omarchy 默认自带 [Google Chrome](https://www.google.com/chrome/) 作为默认浏览器。`Super + Shift + Return`（或 `Super + Shift + B`）打开它，`Super + Shift + Alt + B` 打开隐私窗口。它已应用主题以匹配系统其他部分，而且每一个[网页应用](19-web-apps.md)都在它里面运行。

![以 Omarchy 主题显示 omarchy.org 的 Google Chrome](images/browsers-chrome.webp)

Chrome 直接打开到浏览器窗口：没有欢迎屏幕或登录提示，使用统计和崩溃报告不会发送给 Google，广告隐私提示也已关闭。只要你想同步，仍然可以随时从个人资料按钮登录你的 Google 账号。

如果 Chrome 不合你的口味，你也不必被它困住。在 Omarchy 菜单的 _Install > Browser_ 下，你会找到 [Chromium](https://www.chromium.org/)（Chrome 所基于的朴素开源构建版本）、Edge、Brave、Brave Origin、Firefox、[Zen](https://zen-browser.app/) 和 [Ladybird](https://ladybird.org/)（Edge 仅限 x86 机器）。选一个，Omarchy 就会安装它，用合理的默认设置把它设置好，并把你当前的主题应用到它。

## 将其中一个设为默认浏览器

安装浏览器并不会把它提升为默认浏览器。要切换，前往 _Setup > Defaults > Browser_ 并选一个。当前默认浏览器会标有对勾，而且选择你还没有的浏览器时会先安装它。

在终端中运行：

```bash
omarchy default browser firefox
```

不带参数运行它，它会告诉你当前默认浏览器。这会为整个系统设置默认浏览器，所以不只是 Omarchy 的快捷键会跟着走。任何打开链接的东西，从聊天应用到终端命令，都会前往你选择的浏览器。

## 复制 URL 和下载视频

Chromium 家族的浏览器（Chromium 本身、Chrome、Edge、Brave 和 Brave Origin）附带三个 Omarchy 扩展：其中两个能伸出浏览器之外，进入系统其他部分，另一个则负责整理 WhatsApp。

**Copy URL** 用 `Alt + Shift + L` 把当前标签页的地址放进你的剪贴板。这比点进地址栏再复制更快，而且因为它经过系统剪贴板而不是浏览器的剪贴板，你会收到一条 Omarchy 通知来确认，而且该 URL 会立即可在[剪贴板历史](11-unified-clipboard-history.md)和每个其他应用中使用。还有一个工具栏按钮，如果你更喜欢点击的话。

**Download Video** 用 `Alt + Shift + D` 抓取你正在查看的页面上播放的视频。它把 URL 交给 [yt-dlp](https://github.com/yt-dlp/yt-dlp)，所以它的适用范围远不止 YouTube，而且下载文件会落在 `~/Videos` 里。一条通知会跟进下载，显示其名称和大小，并在结束时点击它就会播放视频。如果下载失败，它会说明原因并提供重试的选项。如果你希望文件放到其他地方，设置 `OMARCHY_YTDLP_DIR`。环境变量应该放在哪里，参见 [FAQ](51-faq.md)。

这两个扩展都通过一个小助手与 Omarchy 通信，该助手会随浏览器一起为你安装。正是这一组件让网页的视频能够进入你的主目录，让 URL 能够进入你的剪贴板历史，而这是普通扩展单靠自己做不到的。

**WhatsApp Slim** 让 WhatsApp Web 跟随你的系统主题，并在窗口狭窄时折叠其聊天列表。

这些仅限 Chromium 家族。Firefox 和 Zen 不会获得它们。

## Firefox 和 Zen

Firefox 和 Zen 属于不同的家族，所以待遇也不同：Omarchy 会用合理的默认设置设置它们，并将它们切换到原生 Wayland 模式（Wayland 是 Omarchy 运行所依赖的显示系统），这是分数缩放和平滑触控板滚动所需要的。

它们不会获得上面的 Chromium 扩展，也不会由 Omarchy 应用主题，所以这些部分的体验就由你自己来设置了。

## Ladybird

Ladybird 是一个从零编写的浏览器，拥有自己的引擎，而不是 Chromium 或 Firefox 的引擎。它仍处于 alpha 阶段，所以要预期有些网站还不能工作，而且 Omarchy 按其原样安装它：没有扩展，没有主题，没有策略。它也没有隐私窗口，所以 `Super + Shift + Alt + B` 会用一个临时配置文件打开它，该配置文件会在你关闭它时被删除。[网页应用](19-web-apps.md)会继续在 Chrome 或 Chromium 中运行。

## 再次移除一个浏览器

这些浏览器中的任何一个，包括 Chrome，都可以在 _Remove > Browser_ 下再次卸下。如果另一个浏览器仍已安装，链接随后会前往 Chrome 或 Chromium。
