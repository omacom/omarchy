# 网络

要连上 Wi-Fi，请点击[顶栏](09-the-top-bar.md)中的网络图标，或按 `Super + Ctrl + N`。该面板会扫描 Wi-Fi 网络、显示信号强度并进行连接。以太网则完全不需要任何操作：插上网线就能用。

如果你更愿意一直待在终端里，`nmtui` 为你提供了相同的控制功能，而且还有一个 `omarchy network` 命令组，详见[下文](#networking-from-the-terminal)。这一切的背后是 NetworkManager，这是 Linux 的标准网络服务。

## 登录酒店和机场 Wi-Fi

酒店、机场和咖啡店通常允许你加入它们的 Wi-Fi，但在你登录或在网页上接受它们的条款之前，会阻止你访问互联网。Omarchy 会注意到某个网络正在这样做。

1. 照常从网络面板（`Super + Ctrl + N`）连接到该网络。
2. 该网络会被标记为_需要登录_，并且面板会显示一个_登录网络_按钮。点击它。
3. 该网络的登录页面会在一个小浮动窗口中打开。登录或接受条款。
4. 一旦你上线，该窗口会自动关闭。

如果你使用 [Tailscale](#tailscale) 出口节点，Omarchy 会在你登录期间暂停它，因为通过隧道无法访问登录页面，并在你上线后重新开启同一个出口节点。通知会告诉你它何时执行了这两项操作。

如果面板改为显示_互联网访问受限_，则说明该网络没有可提供的登录页面。它已连接，但它背后的互联网没有回应。

## 共享你的 Wi-Fi

与其大声读出一个长密码，不如在你连着 Wi-Fi 时，在 Omarchy 菜单（`Super + Space`）中运行_设置 > 网络 > QR Code_。这样屏幕上会出现一个 QR 码，任何手机相机都可以扫描它来加入。这是那种一旦你知道它在那里，就会比你预期的用得更多的东西之一。

如果你确实需要密码本身，`omarchy network password <interface>` 会打印它。

## 工作和大学 Wi-Fi

对于 eduroam 或工作 Wi-Fi，请按照你所在机构的 Linux 设置说明操作。使用它提供的连接配置文件，或者在 NetworkManager 中配置它指定的身份验证方法、受信任证书和服务器名称。

Omarchy 网络面板及其 Wi-Fi 命令可以根据用户名和密码短语创建一个 PEAP/MSCHAPv2 配置文件。两者都会将服务器证书设置留空，因此你的计算机无法验证该网络是否属于你的机构。

## 隐藏网络

一个不广播其名称的网络不会出现在列表中，因此你从终端按名称加入它：

```
nmcli --ask device wifi connect "Basement" hidden yes
```

如果出现提示，请输入 Wi-Fi 密码。NetworkManager 会保存该连接以备下次使用。

## 以太网上的静态 IP

以太网会自动获取其地址。如果你需要固定地址，例如用于服务器或用于没有 DHCP 的网络，可以从终端进行设置：

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` 会恢复自动寻址，`omarchy network ethernet status` 会显示链路速度和当前地址。如果你用 `--dns` 设置了 DNS，有线配置文件会保留该设置。要在整个系统中恢复自动 DNS，请选择_设置 > 网络 > DNS > DHCP_。

## 从终端管理网络

网络面板所做的每件事都有对应的命令，这也是你的 agent 所使用的：

| 命令 | 作用 |
| --- | --- |
| `omarchy network wifi status` | 无线电、连接、信号、频段和 IP |
| `omarchy network wifi list --rescan` | 附近的网络（`--known` 用于查看已保存的网络） |
| `omarchy network wifi connect <ssid>` | 加入一个网络 |
| `omarchy network wifi disconnect` | 离开当前网络 |
| `omarchy network wifi forget <ssid>` | 删除一个已保存的网络 |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi 无线电 |
| `omarchy network ethernet status` | 有线接口、链路速度和 IP |
| `omarchy network ethernet static`, `dhcp` | 固定或自动地址 |

给其中大多数命令加上 `--json`，即可获得脚本可以读取的输出。

## DNS

Omarchy 使用你的网络通过 DHCP 提供的任何 DNS。你可以在_设置 > 网络 > DNS_下为整台机器覆盖这一设置，在那里 Cloudflare 和 Google 只需点击一下即可。选择_自定义_可以输入你自己的服务器。

从终端，`omarchy dns` 会打印当前提供商，`omarchy dns Cloudflare` 会设置一个提供商。

## 固定 Wi-Fi 频段

如果你的路由器将 2.4GHz、5GHz 和 6GHz 放在同一个网络名称上，你的笔记本电脑有时会死守速度慢的那个。`omarchy network band` 会显示你当前所在的频段，`omarchy network band 5` 会将其固定。使用 `auto` 可以让它重新自行选择。

这固定的是频段，而不是特定的接入点，因此你仍然可以像平常一样在各个 AP 之间漫游。

## 速度有多快？

_触发 > 速度测试 > 网络速度测试_通过一对仪表盘测量你实际的上传和下载速度。从终端则是 `omarchy network speedtest down` 或 `up`。它针对 Omarchy 自己的服务进行测量，并且只统计它自己的测试传输，因此同时运行的其他下载会拖慢结果，但不会被计入其中。（如果你正在为另一个瓶颈做基准测试，该菜单中紧挨着它还有一个磁盘速度测试。）

## 重命名你的计算机

你的计算机名称是其他机器在网络上和在 Tailscale 中看到的名称。你在设置期间挑选了它，你可以通过 Omarchy 菜单中的_设置 > 网络 > 主机名_更改它，或者在终端中运行 `omarchy setup hostname workshop`。

名称可以使用字母、数字和连字符，最多 63 个字符，并且不能以连字符开头或结尾。

## 防火墙

防火墙默认开启并阻止所有入站流量，只有一个例外：53317 端口，因此 LocalSend 文件共享（见[图形界面](20-guis.md)）开箱即用。

SSH 用于远程登录到这台机器，在你通过_设置 > 安全 > SSHD_开启它之前一直处于关闭状态，开启后会启动该服务、打开 22 端口并对暴力破解进行速率限制，还会授权一个密钥。Docker 也被严格锁定，因此容器无法意外地将自己暴露给全世界。整个来龙去脉见[安全](49-security.md#the-firewall)。

## Tailscale

[Tailscale](https://tailscale.com/) 是一个网状 VPN，它使通过互联网访问你的所有计算机和服务器变得简单而安全。通过_安装 > 服务 > Tailscale_安装它。

这样会在顶栏中为你提供一个 Tailscale 面板，它可以连接和断开你的 tailnet（Tailscale 对你的私有机器网络的称呼）、切换帐户并选择一个出口节点。你自己的机器和 Mullvad 地区都会显示在该列表中。

该面板还会浏览你的机器，而 Taildrop（Tailscale 的文件发送功能）就在那里：

| 按键 | 对所选机器执行的操作 |
| --- | --- |
| `s` | 发送文件给它 |
| `c` | 复制它的 IP |
| `n` | 复制它的名称 |
| `d` | 复制它的完整 DNS 名称 |

终端中的等效命令是 `omarchy tailscale send <machine> [file...]`。发送给你的文件会自动落入 `~/Downloads`，并且宣布有文件到达的通知会一直等到你点击打开它或将其关闭为止，因此在你外出期间到达的文件在你回来时仍然会在那里。

安装它还会为 Tailscale 管理控制台添加一个网页应用。

## 其他 VPN

Tailscale 和 NordVPN 在_安装 > 服务_下有安装程序（见[商业应用和服务](22-commercial-apps-services.md)）。对于你的雇主或提供商以配置文件形式交给你的 VPN，你可以直接从终端使用 NetworkManager。网络面板不会列出 VPN 连接，因此开启和关闭它们也要在那里进行。

**WireGuard** 无需安装任何东西。使用你拿到的 `.conf` 文件：

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

该连接以该文件命名。NetworkManager 会为导入的隧道启用自动连接。对于你想手动启动的连接，请运行 `nmcli connection modify work connection.autoconnect no`。请将原始配置文件保持私密，因为它包含你的私钥。

**OpenVPN** 首先需要 NetworkManager 的插件，它不是预装的：

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

如果 VPN 需要用户名和密码，`--ask` 会提示输入它们。`nmtui` 也可以在_激活连接_下开启和关闭这两种连接。

## 当它停止工作时

在重启之前，尝试单独重启出问题的那个部分：Omarchy 菜单中的_更新 > 硬件 > Wi-Fi_。见[故障排查](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working)。

要检查 Wi-Fi 和 Bluetooth 硬件是否根本在工作，请运行 `omarchy rollcall`。见[我的所有硬件都在工作吗？](50-troubleshooting.md#is-all-my-hardware-working)。
