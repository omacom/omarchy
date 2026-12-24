# 网络

要连接 Wi-Fi，点击[顶部栏](09-the-top-bar.md)中的网络图标，或按 `Super + Ctrl + N`。该面板会扫描 Wi-Fi 网络、显示信号强度并进行连接。以太网则完全不需要任何操作：插上网线即可使用。

如果你更愿意待在终端里，`nmtui` 提供了相同的控制功能，还有一个 `omarchy network` 命令组，详见[下文](#networking-from-the-terminal)。这一切的背后是 NetworkManager，这是 Linux 的标准网络服务。

## 登录酒店和机场的 Wi-Fi

酒店、机场和咖啡馆通常允许你加入它们的 Wi-Fi，但在你于网页上登录或接受其条款之前，会阻止访问互联网。Omarchy 会注意到网络何时出现这种情况。

1. 照常从网络面板（`Super + Ctrl + N`）连接到该网络。
2. 该网络会被标记为_需要登录_，面板会显示一个_登录网络_按钮。点击它。
3. 该网络的登录页面会在一个小型浮动窗口中打开。登录或接受条款。
4. 一旦你上线，该窗口会自动关闭。

如果你使用 [Tailscale](#tailscale) 出口节点，Omarchy 会在你登录期间暂停它，因为登录页面无法通过隧道访问，并在你上线后重新开启同一个出口节点。它执行这两项操作时都会发送通知告知你。

如果面板显示的是_互联网访问受限_，则该网络没有可提供的登录页面。它已连接，但其背后的互联网没有响应。

## 共享你的 Wi-Fi

与其大声念出一个长密码，不如在连接到 Wi-Fi 时，在 Omarchy 菜单（`Super + Space`）中运行_设置 > 网络 > QR Code_。这样屏幕上会出现一个 QR 码，任何手机相机都可以扫描它来加入网络。一旦你知道它在那里，你会发现自己使用它的频率比预想的要高。

如果你确实需要密码本身，`omarchy network password <interface>` 会打印出来。

## 工作和大学 Wi-Fi

对于 eduroam 或工作 Wi-Fi，请遵循你所在机构的 Linux 设置说明。使用它提供的连接配置文件，或在 NetworkManager 中配置它指定的身份验证方法、可信证书和服务器名称。

Omarchy 网络面板及其 Wi-Fi 命令可以根据用户名和密码创建一个 PEAP/MSCHAPv2 配置文件。两者都会将服务器证书设置留空，因此你的计算机无法验证该网络是否属于你的机构。

## 隐藏网络

不广播名称的网络不会出现在列表中，因此你需要从终端按名称加入它：

```
nmcli --ask device wifi connect "Basement" hidden yes
```

如果出现提示，请输入 Wi-Fi 密码。NetworkManager 会保存该连接以供下次使用。

## 以太网静态 IP

以太网会自动获取地址。如果你需要固定地址，例如用于服务器或没有 DHCP 的网络，请从终端设置：

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` 可恢复自动寻址，`omarchy network ethernet status` 可显示链路速度和当前地址。如果你使用 `--dns` 设置了 DNS，有线连接配置文件会保留该设置。要在整个系统中恢复自动 DNS，请选择_设置 > 网络 > DNS > DHCP_。

## 从终端管理网络

网络面板能做的一切都有对应的命令，这也是你的 agent 所使用的：

| 命令 | 功能 |
| --- | --- |
| `omarchy network wifi status` | 无线电、连接、信号、频段和 IP |
| `omarchy network wifi list --rescan` | 附近的网络（`--known` 表示已保存的网络） |
| `omarchy network wifi connect <ssid>` | 加入一个网络 |
| `omarchy network wifi disconnect` | 离开当前网络 |
| `omarchy network wifi forget <ssid>` | 删除一个已保存的网络 |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi 无线电 |
| `omarchy network ethernet status` | 有线接口、链路速度和 IP |
| `omarchy network ethernet static`, `dhcp` | 固定地址或自动地址 |

为其中大多数命令添加 `--json`，即可获得脚本可读取的输出。

## DNS

Omarchy 使用你的网络通过 DHCP 提供的任何 DNS。你可以在_设置 > 网络 > DNS_下为整台机器覆盖它，在那里 Cloudflare 和 Google 都只需点击一下即可选择。选择_自定义_可输入你自己的服务器。

在终端中，`omarchy dns` 会打印当前提供商，`omarchy dns Cloudflare` 可设置一个提供商。

## 固定 Wi-Fi 频段

如果你的路由器将 2.4GHz、5GHz 和 6GHz 放在同一个网络名称下，你的笔记本电脑有时会死守速度较慢的那个。`omarchy network band` 会显示你当前所在的频段，`omarchy network band 5` 可将其固定。使用 `auto` 可让它再次自动选择。

这固定的是频段，而不是某个特定的接入点，因此你仍然可以在各个 AP 之间正常漫游。

## 速度有多快？

_触发 > 测速 > 网络测速_会用一对表盘测量你的实际上传和下载速度。在终端中，它是 `omarchy network speedtest down` 或 `up`。它针对 Omarchy 自身的服务进行测量，并且只计算其自身的测试传输量，因此同时运行的其他下载会降低结果速度，但不会被计入其中。（该菜单中紧挨着它还有一个磁盘速度测试，如果你正在为另一个瓶颈做基准测试的话。）

## 重命名你的计算机

你的计算机名称是其他机器在网络上和 Tailscale 中看到的名称。你在设置期间选择了它，你可以在 Omarchy 菜单中通过_设置 > 网络 > Hostname_更改它，或在终端中运行 `omarchy setup hostname workshop`。

名称可以使用字母、数字和连字符，最长 63 个字符，并且不能以连字符开头或结尾。

## 防火墙

防火墙默认开启，并阻止所有传入流量，只有一个例外：端口 53317，以便 LocalSend 文件共享（见[图形界面](20-guis.md)）开箱即用。

SSH 用于远程登录到这台机器，在你通过_设置 > 安全 > SSH > 允许 SSH 登录_开启它之前一直处于关闭状态；开启后会启动服务、开放受暴力破解速率限制的端口 22，并授权一个密钥。Docker 也同样被锁定，因此容器无法意外地将自身暴露给全世界。完整说明见[安全](49-security.md#the-firewall)。

## Tailscale

[Tailscale](https://tailscale.com/) 是一种网状 VPN，它让通过互联网访问你的所有计算机和服务器变得简单而安全。通过_安装 > 服务 > Tailscale_安装它。

这会在顶部栏中为你提供一个 Tailscale 面板，它可以连接和断开你的 tailnet（Tailscale 对你的私有机器网络的称呼）、切换帐户，并选择一个出口节点。你自己的机器和 Mullvad 地区都会出现在该列表中。

该面板还会浏览你的机器，而 Taildrop，也就是 Tailscale 的文件发送功能，就位于那里：

| 键 | 对所选机器的操作 |
| --- | --- |
| `s` | 向其发送文件 |
| `c` | 复制其 IP |
| `n` | 复制其名称 |
| `d` | 复制其完整的 DNS 名称 |

终端中等效的命令是 `omarchy tailscale send <machine> [file...]`。发送给你的文件会自动落入 `~/Downloads`，而宣布文件到达的通知会一直等待，直到你点击将其打开或将其关闭，因此在你离开期间到达的文件，在你回来时仍会在那里。

安装它还会添加一个用于 Tailscale 管理控制台的 Web 应用。

### 访问另一个 tailnet

Tailscale 一次只能位于一个 tailnet 上，因此从你的家庭 tailnet 访问工作机器意味着来回切换。桥接可以帮你省去这一步。在 Tailscale 面板中选择另一个连接并按 `b`（或其桥接按钮），在浏览器中登录它，它的机器就会通过 ssh 在 `<machine>.<tailnet>.local` 响应，而 Tailscale 保持原位：

```
ssh server.example.com.local
```

这涵盖了所有通过 ssh 的东西，如 git、rsync、scp 和远程终端。像 `https://server.example.com/app.git` 这样的 Git 远程仓库也可以工作，使用标准端口。它的网站会在桥接后浏览器重启时，在 Chromium、Chrome 和 Brave 中以它们自己的名称打开，如 `https://server.example.com` 或该机器的 `ts.net` 名称，Omarchy 会主动提议为你重启浏览器。当桥接关闭时，这些站点会直接连接，因此当 Tailscale 本身位于该 tailnet 上时，它们仍可打开。该桥接会以其自身机器的身份出现在另一个 tailnet 中，名称以这台机器的名称为基础，并在末尾加上 `-bridge`，它会在每次登录时再次启动，直到你再次按 `b`。再次按 `b` 会将其退出登录，这会使它以离线状态留在另一个 tailnet 的机器列表中，直到有人在管理控制台中将其移除。它的机器还会显示在面板的 Machines 下，以 ssh 访问它们时所用的名称显示，并且 Taildrop 与你在那里的自有设备双向工作：从面板向它们发送文件，它们发送给桥接的内容也会像其他文件一样落入 `~/Downloads`。终端中等效的命令是 `omarchy tailscale bridge add|remove|list`。

## 其他 VPN

Tailscale 和 NordVPN 在_安装 > 服务_下有安装程序（见[商业应用和服务](22-commercial-apps-services.md)）。对于你的雇主或提供商以配置文件形式交给你的 VPN，你可以直接从终端使用 NetworkManager。网络面板不会列出 VPN 连接，因此开启和关闭它们也在那里进行。

**WireGuard** 无需安装任何东西。使用你获得的 `.conf` 文件：

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

该连接以文件命名。NetworkManager 会为导入的隧道启用自动连接。对于你想手动启动的连接，运行 `nmcli connection modify work connection.autoconnect no`。请将原始配置文件保持私密，因为它包含你的私钥。

**OpenVPN** 首先需要 NetworkManager 的插件，它并未预装：

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

如果 VPN 需要用户名和密码，`--ask` 会提示你输入。`nmtui` 也可以在_激活连接_下开启和关闭这两种连接。

## 当它停止工作时

在重启之前，尝试单独重启出问题的部分：Omarchy 菜单中的_更新 > 硬件 > Wi-Fi_。见[故障排除](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working)。

要检查 Wi-Fi 和蓝牙硬件是否在正常工作，运行 `omarchy rollcall`。见[我的所有硬件都正常工作吗？](50-troubleshooting.md#is-all-my-hardware-working)。
