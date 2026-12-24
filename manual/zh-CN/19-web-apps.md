# 网页应用

网页应用就是一个放在自己无边框窗口里的网站，它在 Omarchy 菜单和应用网格中拥有自己的条目，如果你愿意，还可以给它设置自己的快捷键。它用起来感觉像一个应用，但底层其实还是你的浏览器。Omarchy 自带一组这样的应用，你也可以添加任何网站。

## 添加你自己的

通过 Omarchy 菜单（`Super + Space`）中的_安装 > 网页应用_来添加网页应用。如果无法从网站本身获取图标，它会要求你输入应用名称、应用 URL 和图标 URL。你可以在 [Dashboard Icons](https://dashboardicons.com) 上找到许多流行网页应用的高质量 PNG 图标。

添加之后，就可以通过 Omarchy 菜单（`Super + Space`）访问它。要给它分配快捷键，或者修改现有的某个快捷键，请前往_设置 > 键盘 > 快捷键绑定_。

如果你想移除某个网页应用，只需前往 Omarchy 菜单中的_移除 > 网页应用_。

有两件事需要知道：

- 最好在使用网页应用之前，先用普通浏览器登录你的所有帐户。无边框窗口与 1Password 的配合不太好，所以提前登录会更方便。
- 在网页应用中，你可以使用 `Alt + Shift + L` 将当前 URL 复制到剪贴板。

## 预装的网页应用

| 网页应用 | 快捷键 | 它是什么 |
| --- | --- | --- |
| [HEY](https://www.hey.com/) 邮件 | `Super + Shift + E`（`Super + Shift + Alt + E` 用于新建邮件） | 一项邮件服务，是给那些用腻了 Gmail、Outlook 或 Apple Mail 的人的绝佳替代品。它由 [37signals](https://37signals.com/) 开发，Omarchy 也起源于那里 |
| HEY 日历 | `Super + Shift + C` | HEY 附带的日历 |
| [Basecamp](https://basecamp.com/) | Omarchy 菜单 | 一项项目管理服务，帮助小团队更快地推进工作，所有内容都集中在一个地方，而不是 Trello、Slack、Asana、Notion 或其他乱七八糟的工具混在一起。同样由 37signals 开发 |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | 世界上最受欢迎的 AI 聊天机器人 |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI 的聊天机器人 |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | 世界上最受欢迎的消息服务之一。它打开时会启用 Omarchy 的 WhatsApp Slim 扩展，让它跟随你的主题，并在窗口较窄时折叠聊天列表 |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy 菜单 | |
| X | `Super + Shift + X`（`Super + Shift + Alt + X` 用于发布新帖子） | 新闻最先爆发的地方 |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | 世界上最受欢迎的视频平台 |
| [Netflix](https://www.netflix.com/) | Omarchy 菜单 | 新安装中包含 |
| [Zoom](https://zoom.us/) | Omarchy 菜单 | 美国最常用的视频聊天系统。Omarchy 封装了 Zoom 的网页客户端，Zoom 会议链接会直接在其中打开。没有付费帐户也可以举行 40 分钟的会议 |
| [Discord](https://discord.com/) | Omarchy 菜单 | 大多数游戏和开源社区聚集的地方，包括 [Omarchy 自己的社区](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) 也是一个网页应用，快捷键为 `Super + Shift + M`。中国版会将无法在中国大陆使用的服务替换为本地服务；请参阅[启动应用](10-hotkeys.md#launching-apps)。

## Microsoft 应用

选择_安装 > 服务 > Microsoft_，将 Outlook、Word、Excel、PowerPoint、Teams 和 OneDrive 添加为网页应用。每个应用都有自己的启动器，可以直接打开，使用商业版 Microsoft 365 URL 和你现有的浏览器配置文件。它们会在与其他 Omarchy 网页应用相同的无边框窗口中打开；它们不会安装单独的 Teams for Linux 客户端。

使用_移除 > 服务 > Microsoft_移除整个套件，或使用_移除 > 网页应用_移除单个应用。你也可以通过_安装 > 网页应用_只安装你想要的应用。

### 其他 Microsoft 云和工作配置文件

对于政府云或主权云，请编辑 `~/.local/share/applications/` 下相关启动器中 `Exec=` 一行上的 URL，例如 `Microsoft Teams.desktop`，并使用你的组织提供的 URL。在该行中，任何字面意义的 `%` 都应写成 `%%`。更改会在下次启动时生效。再次运行套件安装程序会将其启动器替换为默认 URL。

要将工作登录状态分开保存，请向每个启动器的 `Exec=` 一行追加一个浏览器数据目录：

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

将示例目录替换为你选择的绝对路径，并为全部六个启动器使用相同的路径，以便在它们之间共享工作登录状态。当默认浏览器不受支持时，这些网页应用会使用 Omarchy 所选的受支持浏览器，并依次回退到 Chrome、Chromium。
