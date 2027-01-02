# Web 应用

Web 应用就是在一个独立的无边框窗口中运行的网站，在 Omarchy 菜单和应用网格中都有自己的条目，如果你愿意，还可以有自己的快捷键。它看起来像一个应用，但底层是你的浏览器。Omarchy 附带了一组这样的应用，你也可以添加任何网站。

## 添加你自己的

使用 Omarchy 菜单（`Super + Space`）中的 _Install > Web App_ 来添加 Web 应用。它会要求你输入应用名称、应用 URL，以及图标 URL（如果它无法从网站本身获取图标）。你可以在 [Dashboard Icons](https://dashboardicons.com) 上为许多热门 Web 应用找到很棒的 PNG 图标。

之后就可以通过 Omarchy 菜单（`Super + Space`）访问它。要为它设置快捷键，或更改现有的某个快捷键，请前往 _Setup > Keyboard > Keybindings_。

如果你想移除某个 Web 应用，只需前往 Omarchy 菜单中的 _Remove > Web App_。

有两点需要知道：

- 最好先使用普通浏览器登录你的所有账户，再使用 Web 应用。无边框窗口与 1Password 配合得不好，所以提前登录会更方便。
- 当你在 Web 应用中时，可以使用 `Alt + Shift + L` 将当前 URL 复制到剪贴板。

## 预装的 Web 应用

| Web 应用 | 快捷键 | 是什么 |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E`（`Super + Shift + Alt + E` 用于新建邮件） | 一款电子邮件服务，对于厌倦了 Gmail、Outlook 或 Apple Mail 的人来说是个很棒的替代选择。它由 [37signals](https://37signals.com/) 开发，Omarchy 也起源于那里 |
| HEY Calendar | `Super + Shift + C` | HEY 附带的日历 |
| [Basecamp](https://basecamp.com/) | Omarchy 菜单 | 一款项目管理服务，帮助小团队更快推进工作，所有内容都集中在一处，而不是 Trello、Slack、Asana、Notion 或其他什么工具的大杂烩。同样由 37signals 开发 |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | 全球最受欢迎的 AI 聊天机器人 |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI 的聊天机器人 |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | 全球最受欢迎的消息服务之一。它会通过 Omarchy 的 WhatsApp Slim 扩展打开，该扩展让它跟随你的主题，并在窗口较窄时折叠聊天列表 |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X`（`Super + Shift + Alt + X` 用于发布新帖子） | 新闻第一时间出现的地方 |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | 全球最受欢迎的视频平台 |
| [Netflix](https://www.netflix.com/) | Omarchy 菜单 | 新安装时包含 |
| [Zoom](https://zoom.us/) | Omarchy 菜单 | 美国最常用的视频聊天系统。Omarchy 封装了 Zoom 的网页客户端，Zoom 会议链接会直接在其中打开。无需付费账户即可举行 40 分钟的会议 |
| [Discord](https://discord.com/) | Omarchy 菜单 | 大多数游戏和开源社区聚集的地方，包括 [Omarchy 自己的社区](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) 也是一个 Web 应用，使用 `Super + Shift + M` 打开。中国版将无法在中国大陆使用的服务替换为本地服务；详见[启动应用](10-hotkeys.md#launching-apps)。

## Google 应用

新安装会在 Omarchy 菜单中附带一个 _Google Services_ 启动器。打开它后，它会被下面的 Web 应用替换。

选择 _Install > Service > Google_，可将 Gmail、Calendar、Contacts、Docs、Drive、Meet、Messages、Photos、Sheets 和 Slides 添加为 Web 应用。使用 _Remove > Service > Google_ 可移除整个套件，或使用 _Remove > Web App_ 移除单个应用。_Remove > Preinstalls_ 会保留该套件。

其中两个有快捷键，无论你是否已安装该套件，都能打开对应网站：`Super + Shift + Ctrl + G` 用于 Messages，`Super + Shift + P` 用于 Photos。

## Microsoft 应用

选择 _Install > Service > Microsoft_，可将 Outlook、Word、Excel、PowerPoint、Teams 和 OneDrive 添加为 Web 应用。每个应用都有自己的启动器并可直接打开，使用商用 Microsoft 365 URL 和你现有的浏览器配置文件。它们会在与 Omarchy 其他 Web 应用相同的无边框窗口中打开；它们不会安装单独的 Teams for Linux 客户端。

使用 _Remove > Service > Microsoft_ 可移除整个套件，或使用 _Remove > Web App_ 移除单个应用。你也可以通过 _Install > Web App_ 只安装你想要的应用。

### 其他 Microsoft 云和工作配置文件

对于政府云或主权云，请编辑 `~/.local/share/applications/` 下相关启动器中 `Exec=` 行上的 URL，例如 `Microsoft Teams.desktop`，使用你的组织提供的 URL。该行中的任何字面 `%` 都要写为 `%%`。更改将在下次启动时生效。再次运行套件安装程序会将其启动器替换为默认 URL。

要将工作登录保持独立，请将浏览器数据目录附加到每个启动器的 `Exec=` 行：

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

将示例目录替换为你选择的绝对路径，并为全部六个启动器使用相同路径，以便在它们之间共享工作登录。这些 Web 应用使用 Omarchy 所选的受支持浏览器，当默认浏览器不受支持时，会依次回退到 Chrome，然后是 Chromium。
