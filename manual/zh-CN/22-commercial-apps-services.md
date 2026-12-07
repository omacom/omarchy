# 商业应用与服务

Omarchy 主要专注于提供免费、开源的软件，但它对此并不教条。有时最好的解决方案就是商业产品，这完全没问题。以下是 Omarchy 提供了简便安装方式的一些选项。大多数位于 Omarchy 菜单（`Super + Space`）的 _Install > Service_ 下。

## 1Password

将密码保存在密码管理器中是一种最佳实践。如果你与团队协作，更是如此。而 [1Password](https://1password.com/) 是一个很棒的解决方案，它还附带一个命令行工具，可在脚本中集成密钥查询。

使用 `Super + Shift + /` 启动 1Password。如果尚未安装，该快捷键会先启动安装（你也可以使用 Omarchy 菜单中的 _Install > Service > 1Password_）。安装程序还会安装 1Password 命令行工具，并为 Chrome 和 Chromium 设置 1Password 扩展；重启浏览器以加载它。

## Bitwarden

[Bitwarden](https://bitwarden.com/) 是密码管理器领域的开源替代方案，其免费套餐可满足大多数个人使用需求。通过 Omarchy 菜单中的 _Install > Service > Bitwarden_ 安装它，它还会一并安装 Bitwarden 命令行工具。

## Spotify

[Spotify](https://spotify.com/) 是全球最受欢迎的流媒体音乐服务。Omarchy 将它作为[网页应用](19-web-apps.md)提供，它为你提供完整的播放器、媒体键和 Spotify Connect，但不支持离线下载。使用 `Super + Shift + M` 启动它。

## Slack

[Slack](https://slack.com/) 是许多团队进行聊天的地方，既包括公司内部，也包括与外部协作者的沟通。通过 Omarchy 菜单中的 _Install > Service > Slack_ 安装它，安装就绪后它会立即打开。

## Notion

[Notion](https://www.notion.com/) 是一个用于笔记、文档和项目的工作空间。通过 Omarchy 菜单中的 _Install > Service > Notion_ 安装它的桌面应用。

## WeChat

[WeChat](https://www.wechat.com/) 是中国大多数人都在使用的即时通讯应用，用于聊天、通话，以及与任何生活在那里的人保持联系。通过 Omarchy 菜单中的 _Install > Service > WeChat_ 安装 Tencent 的官方 Linux 客户端，安装就绪后它会立即打开。它仅适用于 x86 计算机。

## Dropbox

[Dropbox](https://www.dropbox.com/) 是一种在机器之间同步文件、同时在云端保留备份的绝佳方式。要设置它，请从 Omarchy 菜单中选择 _Install > Service > Dropbox_。它会在顶部栏添加一个 Dropbox 图标：点击它进行登录，然后使用同一面板查看你的存储空间并打开最近同步的文件。

## Tailscale

[Tailscale](https://tailscale.com/) 是一种 mesh VPN：它将你所有的计算机和服务器加入一个专用网络，即你的 tailnet，使它们能够通过互联网安全地相互访问。要设置它，请从 Omarchy 菜单中选择 _Install > Service > Tailscale_。

它会在[顶部栏中获得一个面板](09-the-top-bar.md#tailscale-and-dropbox)，一个用于管理控制台的网页应用，以及用于在你的机器之间发送文件的 Taildrop。参见[网络](36-networking.md)。

## ONCE

[ONCE](https://once.com/) 是 37signals 的一次性买断软件产品线，你购买后在自己的服务器上运行，例如 Campfire 聊天系统。从 Omarchy 菜单中选择 _Install > Service > ONCE_ 来安装它，它会启用其后台服务，并将你带入 ONCE 终端界面，以便你从那里继续操作。

## NordVPN

[NordVPN](https://nordvpn.com/) 是一种标准 VPN 服务，可让你的互联网流量从世界各地的大多数地区发出。要设置它，请从 Omarchy 菜单中选择 _Install > Service > NordVPN_。在它要求重启后，运行 `nordvpn login` 进行身份验证。
