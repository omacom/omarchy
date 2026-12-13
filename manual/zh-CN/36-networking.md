# 网络

要连接 Wi-Fi，点击[顶部栏](09-the-top-bar.md)中的网络图标，或按 `Super + Ctrl + N`。该面板会扫描 Wi-Fi 网络、显示信号强度并进行连接。以太网则完全不需要任何操作：插上就能用。

如果你更愿意待在终端里，`nmtui` 提供了相同的控制功能，还有一个 `omarchy network` 命令组，详见[下文](#networking-from-the-terminal)。这一切背后的服务是 NetworkManager，也就是 Linux 的标准网络服务。

## 登录酒店和机场 Wi-Fi

酒店、机场和咖啡馆通常允许你加入它们的 Wi-Fi，但在你通过网页登录或接受其条款之前，会阻止你访问互联网。Omarchy 能识别出网络存在这种情况。

1. 照常从网络面板（`Super + Ctrl + N`）连接到该网络。
2. 该网络会被标记为_需要登录_，面板会显示一个_登录网络_按钮。点击它。
3. 该网络的登录页面会在一个小浮动窗口中打开。登录或接受条款。
4. 一旦你上线，窗口就会自行关闭。

如果你使用 [Tailscale](#tailscale) 出口节点，Omarchy 会在你登录期间暂停它，因为登录页面无法通过隧道访问，并在你上线后重新开启同一个出口节点。这两个动作发生时都会有通知告诉你。

如果面板反而显示_互联网访问受限_，则说明该网络没有可提供的登录页面。它已经连接上了，但它背后的互联网没有响应。

## 分享你的 Wi-Fi

与其大声把长密码读出来，不如在你连接着 Wi-Fi 时，在 Omarchy 菜单（`Super + Space`）中运行 _Setup > Network > QR Code_。这样屏幕上就会出现一个二维码，任何手机摄像头扫描后都能加入。用过之后你会发现，它比你预想的更常用。

如果你确实需要密码本身，`omarchy network password <interface>` 会把它打印出来。

## 工作和大学 Wi-Fi

对于 eduroam 或工作 Wi-Fi，请遵循你所在机构的 Linux 设置说明。使用它提供的连接配置文件，或在 NetworkManager 中配置它指定的身份验证方法、可信证书和服务器名称。

Omarchy 网络面板及其 Wi-Fi 命令可以根据用户名和密码创建 PEAP/MSCHAPv2 配置文件。两者都会将服务器证书设置留空，因此你的计算机无法验证该网络是否属于你的机构。

## 隐藏网络

不广播其名称的网络不会出现在列表中，因此你要从终端按名称加入它：

```
nmcli --ask device wifi connect "Basement" hidden yes
```

如果出现提示，请输入 Wi-Fi 密码。NetworkManager 会保存该连接以供下次使用。

## 以太网静态 IP

以太网会自动获取其地址。如果你需要一个固定地址，例如用于服务器或没有 DHCP 的网络，请从终端进行设置：

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` 会恢复自动寻址，`omarchy network ethernet status` 会显示链路速度和当前地址。如果你用 `--dns` 设置了 DNS，有线配置文件会保留该设置。要在整个系统中恢复自动 DNS，请选择 _Setup > Network > DNS > DHCP_。

## 从终端进行网络操作

网络面板能做的一切都有对应的命令，这也是你的 agent 所使用的：

| 命令 | 功能 |
| --- | --- |
| `omarchy network wifi status` | 无线电、连接、信号、频段和 IP |
| `omarchy network wifi list --rescan` | 附近的网络（`--known` 表示已保存的网络） |
| `omarchy network wifi connect <ssid>` | 加入一个网络 |
| `omarchy network wifi disconnect` | 离开当前网络 |
| `omarchy network wifi forget <ssid>` | 删除一个已保存的网络 |
| `omarchy network wifi on`、`off`、`toggle` | Wi-Fi 无线电 |
| `omarchy network ethernet status` | 有线接口、链路速度和 IP |
| `omarchy network ethernet static`、`dhcp` | 固定地址或自动地址 |

给其中大多数命令加上 `--json`，就能得到脚本可读取的输出。

## DNS

Omarchy 使用你的网络通过 DHCP 下发的任何 DNS。你可以在 _Setup > Network > DNS_ 下为整台机器覆盖这一设置，在那里 Cloudflare 和 Google 都只需一次点击即可选用。选择 _Custom_ 即可输入你自己的服务器。

在终端中，`omarchy dns` 会打印当前提供商，`omarchy dns Cloudflare` 会设置一个提供商。

## 锁定 Wi-Fi 频段

如果你的路由器把 2.4GHz、5GHz 和 6GHz 放在同一个网络名称下，你的笔记本有时会黏在慢的那个上。`omarchy network band` 会显示你当前所在的频段，`omarchy network band 5` 会将其锁定。使用 `auto` 可让它重新自行选择。

这锁定的是频段而不是某个特定的接入点，因此你仍然可以在各个 AP 之间正常漫游。

## 速度有多快？

_Trigger > Speed Test > Network Speed Test_ 会用一对仪表盘测量你实际的上传和下载速度。在终端中则是 `omarchy network speedtest down` 或 `up`。它测量的是与 Omarchy 自有服务之间的速度，并且只计算它自己的测试传输，因此同时运行的其他下载可能会拖慢结果，但不会被计入结果。（该菜单中紧挨着它还有一个磁盘速度测试，如果你测的是另一个瓶颈的话。）

## 重命名你的计算机

你的计算机名称是其他机器在网络上和 Tailscale 中看到的名称。你在安装设置时选定了它，你可以在 Omarchy 菜单中用 _Setup > Network > Hostname_ 更改它，或在终端中用 `omarchy setup hostname workshop` 更改它。

名称可以使用字母、数字和连字符，最长 63 个字符，且不能以连字符开头或结尾。

## 防火墙

防火墙默认开启并阻止所有传入流量，只有一个例外：53317 端口，这样 LocalSend 文件共享（参见 [GUI](20-guis.md)）开箱即用。

SSH，也就是远程登录到这台机器的功能，是关闭的，直到你用 _Setup > Security > SSH > Allow SSH Logins_ 打开它为止；它会启动服务，以速率限制方式开放 22 端口以抵御暴力破解，并授权一个密钥。Docker 也同样被锁定，因此容器无法意外地将自己暴露给全世界。完整内容参见[安全](49-security.md#the-firewall)。

## Tailscale

[Tailscale](https://tailscale.com/) 是一个网状 VPN，它让你通过互联网访问你的所有计算机和服务器变得简单而安全。用 _Install > Service > Tailscale_ 安装它。

这样你就会在顶部栏得到一个 Tailscale 面板，它可以连接和断开你的 tailnet（Tailscale 对你的私有机器网络的称呼）、切换账户，并选择出口节点。你自己的机器和 Mullvad 区域都会出现在该列表中。

该面板还可以浏览你的机器，Taildrop（Tailscale 的文件发送功能）也在这里：

| 键 | 对所选机器的操作 |
| --- | --- |
| `s` | 向它发送文件 |
| `c` | 复制它的 IP |
| `n` | 复制它的名称 |
| `d` | 复制它的完整 DNS 名称 |

终端中等效的命令是 `omarchy tailscale send <machine> [file...]`。发送给你的文件会自动落入 `~/Downloads`，宣布文件到达的通知会一直等到你点击打开或将其关闭，因此在你离开期间到达的文件在你回来时仍会在那里。

安装它还会添加一个用于 Tailscale 管理控制台的 web 应用。

## 其他 VPN

Tailscale 和 NordVPN 在 _Install > Service_ 下有安装程序（参见[商业应用和服务](22-commercial-apps-services.md)）。对于你的雇主或提供商以配置文件形式给你的 VPN，你需要直接从终端使用 NetworkManager。网络面板不列出 VPN 连接，因此打开和关闭它们也需要在终端中进行。

**WireGuard** 无需安装任何东西。使用你拿到的 `.conf` 文件：

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

连接以该文件命名。NetworkManager 会为导入的隧道启用自动连接。对于你希望手动启动的连接，请运行 `nmcli connection modify work connection.autoconnect no`。请将原始配置文件保密，因为它包含你的私钥。

**OpenVPN** 首先需要 NetworkManager 的插件，它并未预装：

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

如果 VPN 需要，`--ask` 会提示输入用户名和密码。`nmtui` 也可以在 _Activate a connection_ 下打开和关闭这两种连接。

## 当它停止工作时

在重启之前，先尝试单独重启出问题的那个部分：Omarchy 菜单中的 _Update > Hardware > Wi-Fi_。参见[故障排除](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working)。

要检查 Wi-Fi 和 Bluetooth 硬件是否在工作，请运行 `omarchy rollcall`。参见[我的所有硬件都在工作吗？](50-troubleshooting.md#is-all-my-hardware-working)。
