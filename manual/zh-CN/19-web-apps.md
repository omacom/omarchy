# 网页应用

网页应用就是在自己的无边框窗口中运行的网站，在 Omarchy 菜单和应用网格中拥有自己的条目，如果你愿意，还可以有自己的快捷键。它感觉像一个应用，但底层是你的浏览器。Omarchy 自带一组网页应用，你也可以添加任何网站。

## 添加你自己的

使用 Omarchy 菜单（`Super + Space`）中的 _Install > Web App_ 添加网页应用。它会要求你提供应用名称、应用 URL，以及图标 URL（如果它无法从网站本身获取图标）。你可以在 [Dashboard Icons](https://dashboardicons.com) 上为许多热门网页应用找到出色的 PNG 图标。

之后就可以通过 Omarchy 菜单（`Super + Space`）访问它。要为它分配快捷键，或更改现有的快捷键，请前往 _Setup > Keyboard > Keybindings_。

如果你想删除一个网页应用，只需前往 Omarchy 菜单中的 _Remove > Web App_。

有两件事要知道：

- 最好先使用常规浏览器登录你所有的账户，再使用网页应用。无边框窗口与 1Password 的配合并不好，所以提前登录会更方便。
- 在网页应用中，你可以使用 `Alt + Shift + L` 将当前 URL 复制到剪贴板。

## 预装的网页应用

| 网页应用 | 快捷键 | 它是什么 |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E`（`Super + Shift + Alt + E` 用于新建邮件） | 一种邮件服务，对于厌倦了 Gmail、Outlook 或 Apple Mail 的人来说，是一个很好的替代选择。它由 [37signals](https://37signals.com/) 出品，Omarchy 就起源于那里 |
| HEY Calendar | `Super + Shift + C` | HEY 附带的日历 |
| [Basecamp](https://basecamp.com/) | Omarchy 菜单 | 一种项目管理服务，可帮助小团队更快地推进工作，所有内容都集中在一个地方，而不是 Trello、Slack、Asana、Notion 或其他什么东西的大杂烩。同样由 37signals 出品 |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | 全球最受欢迎的 AI 聊天机器人 |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI 的聊天机器人 |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | 全球最受欢迎的消息服务之一。它会通过 Omarchy 的 WhatsApp Slim 扩展打开，让它跟随你的主题，并在窗口较窄时折叠聊天列表 |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy 菜单 | |
| X | `Super + Shift + X`（`Super + Shift + Alt + X` 用于发布新帖子） | 新闻爆发之地 |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | 全球最受欢迎的视频平台 |
| [Netflix](https://www.netflix.com/) | Omarchy 菜单 | 新安装中包含 |
| [Zoom](https://zoom.us/) | Omarchy 菜单 | 美国使用最广泛的视频聊天系统。Omarchy 封装了 Zoom 的网页客户端，Zoom 会议链接会直接在其中打开。无需付费账户即可举行 40 分钟的会议 |
| [Discord](https://discord.com/) | Omarchy 菜单 | 大多数游戏和开源社区聚集的地方，包括 [Omarchy 自己的](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) 也是一个网页应用，快捷键为 `Super + Shift + M`。中国版将无法在中国大陆使用的服务替换为本地服务；请参阅[启动应用](10-hotkeys.md#launching-apps)。

## Microsoft 应用

选择 _Install > Service > Microsoft_，将 Outlook、Word、Excel、PowerPoint、Teams 和 OneDrive 添加为网页应用。每个应用都有自己的启动器，并会直接打开，使用商用 Microsoft 365 URL 和你现有的浏览器配置文件。它们会在与 Omarchy 其他网页应用相同的无边框窗口中打开；它们不会安装单独的 Teams for Linux 客户端。

使用 _Remove > Services > Microsoft_ 删除该套件，或使用 _Remove > Web App_ 删除单个应用。你也可以只通过 _Install > Web App_ 安装你想要的应用。

### 其他 Microsoft 云和工作配置文件

对于政府云或主权云，请使用你的组织提供的 URL，编辑 `~/.local/share/applications/` 下相关启动器中 `Exec=` 一行上的 URL，例如 `Microsoft Teams.desktop`。该行中的任何字面 `%` 都要写为 `%%`。更改将在下次启动时生效。再次运行套件安装程序会将其启动器替换为默认 URL。

要将工作登录保持独立，请将浏览器数据目录追加到每个启动器的 `Exec=` 行：

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

将示例目录替换为你选择的绝对路径，并为全部六个启动器使用相同路径，以便在它们之间共享工作登录。网页应用使用 Omarchy 所选的受支持浏览器；当默认浏览器不受支持时，会回退到 Chrome，然后是 Chromium。
