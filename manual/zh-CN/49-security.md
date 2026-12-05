# 安全

Omarchy 对安全极为重视。这是一个可用于在_真实世界_中做_真实工作_的操作系统，即使笔记本电脑丢失也不会引发安全紧急事件。开箱即用，无需你进行任何设置：

- **当前 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，即标准的 Linux 磁盘加密。你的磁盘密码可在计算机丢失或被盗时保护你的文件。较旧的安装可能是在没有加密的情况下设置的。
- **防火墙已开启。** 所有传入流量均被阻止，家庭网络所需的少量流量除外。参见[防火墙](#the-firewall)。
- **安全修复推送迅速。** Arch 是 Omarchy 所基于的发行版，是滚动发行版，因此任何漏洞的修复在打包完成后即可获得。运行 `omarchy update` 即可拥有它。
- **你的软件来自一份简短的来源列表。** 参见[你的软件来自哪里](#where-your-software-comes-from)。

本章其余部分介绍你可以更改的内容：你的密码、机器何时要求输入密码、如何转交机器，以及 Secure Boot。有关指纹和 FIDO2 登录，请参见[硬件身份验证](38-hardware-authentication.md)。

## 更改密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。安装时将它们设置为相同，而 Omarchy 菜单（`Super + Space`）中的 _Update > Password_ 会同时更改两者，因此它们保持一致。它会要求输入当前驱动器密码，然后输入新密码，更改驱动器密码，然后将你的登录密码设置为与之匹配。

- 在没有驱动器加密的机器上，它只更改你的登录密码。
- 如果更改被中断，请再次运行 _Update > Password_。它会要求输入当前解锁驱动器的密码，完成更改，并将你的登录密码设置为该密码。
- 要更改另一个加密驱动器的密码，请在终端中运行 `omarchy drive password`。

## 无密码 sudo

有时你希望 `sudo` 不再询问，最常见的情况是 AI agent 正在为你进行长时间的系统工作。_Setup > Security > Passwordless Sudo_ 会询问允许访问多长时间：**15 分钟**、**1 小时**、**1 天**或**永久**。访问处于活动状态时，顶栏的其他指示器旁会出现一个红色警告图标。点击它或再次运行该命令即可关闭访问。你也可以使用 `omarchy sudo passwordless 30` 传入你自己的分钟数（从 1 到 1440），或使用 `omarchy sudo passwordless permanent`。

定时访问会自动过期，包括在跨越截止时间的挂起恢复后立即过期。重新启动计算机将提前结束它。永久访问在重新启动后仍然有效，并保持启用，直到你禁用它为止。

Omarchy 更新可能会提前结束定时访问。如果该命令报告授权或清理错误，请在重试之前解决它：出现错误并不意味着无密码访问已关闭。

对此要清醒认识：当它开启时，任何以你的用户身份运行的程序都可以在不被询问的情况下以 root 身份执行任何操作。这正是它的全部目的，也是它的全部风险。

## 无密码登录

有些机器必须在无人输入磁盘密码的情况下启动：远程机器、家庭服务器，或你已交给 agent 的机器。_Setup > Security > Passwordless Login_ 会将解锁磁盘的密钥放入启动映像中，因此机器会直接启动到你的桌面，适用于**下一次启动**、**接下来 3 次启动**或**始终**。从睡眠中唤醒时也不再要求输入密码。再次运行它将其关闭，这将从磁盘中移除密钥。

开启时，加密不再保护机器免受拿到它的人的侵害：密钥随它一起移动。仅在需要时才开启它。（有关此类机器的无人值守安装，请参见[无人值守安装](06-unattended-installs.md)。）

## SSH agent

如果你的 SSH 密钥有密码短语，每次你 `ssh` 或 `git push` 时都会被要求输入它。SSH agent 为你保存已解锁的密钥，因此你只需输入一次密码短语。Omarchy 开箱即用时不运行它，但只需一步即可开启：

1. 在 Omarchy 菜单中选择 _Setup > Security > SSH Agent_。
2. 注销并重新登录，以便每个应用都知道它。

首次使用带密码短语的密钥时，会弹出一个对话框要求输入它，并提供将其记住在密钥环中的选项，这样你就不会再被询问。

要关闭它，请选择 _Remove > Services > SSH Agent_，然后注销并重新登录。

如果你使用 1Password 管理 SSH 密钥，则不需要此功能。1Password 有自己的 agent。

## 防火墙

防火墙默认开启并阻止所有传入流量，但有几个例外：

| 允许传入 | 原因 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| Multicast DNS (port 5353) | 让打印机和网络上的其他设备相互发现。它还会在那里公布你的计算机名称。 |
| Ping、DHCP 和 UPnP 发现 | UFW 的标准允许项，包括从路由器获取地址 |
| 来自 Docker 容器的 DNS 查询 | 仅在 Docker 网桥地址 (172.17.0.1) 接受，即计算机自身的解析器，来自 Docker 为其容器提供的私有地址范围 |

还有两项你可能以为会开放的内容也被锁定了：

- **SSH 已关闭**，直到你通过 _Setup > Security > SSHD_ 打开它，该操作会授权你的 SSH 密钥、关闭密码登录，然后才打开 port 22（针对暴力破解进行速率限制）。
- **Docker 无法意外向世界开放端口。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 设置来防止你的容器被暴露。

## 你的软件来自哪里

默认情况下，Omarchy 仅依赖来自 Arch 自己的 core/extra/multilib 仓库（ARM 机器上为 Arch Linux ARM 的仓库）及其自己的 Omarchy Package Repository 的软件包。你可以从 AUR 安装软件，但基本安装不会这样做。只有少数可选安装，如第三方浏览器，会从 AUR 拉取。

Omarchy 的分发基础设施（ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare 的 CDN 上，受其 DDoS 防护保护，从而保持可用。一切都经过签名，参见[签名密钥](#signing-keys)。

## 转交你已经使用过的机器

如果你将机器交给其他人，则不必重新安装它。在 Omarchy 菜单中运行 _Remove > Factory Reset_，输入 `reset` 确认，如果要求则输入你的驱动器加密密码，然后重新启动。

这将清除每个用户帐户和 `/home` 中的所有内容，丢弃自安装以来你所做的所有软件包和系统更改，并清除机器的身份：网络连接、主机密钥等等。重新启动后出现的是首次启动时的设置向导，准备让新所有者输入自己的姓名和密码，如果驱动器已加密，这也会解锁驱动器。

先要知道三件事：

- 它通过恢复安装程序所拍摄的基线[快照](48-system-snapshots.md)来工作，因此仅适用于从 Omarchy ISO 安装的机器。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上它会删除你的文件，在加密的驱动器上它会更改密码而不重新加密已有内容。如果数据敏感，请在重新安装并转交机器之前使用驱动器制造商的安全擦除程序。
- 如果你打开了 Secure Boot，请在重置之前[将其关闭](#turn-off-secure-boot)。已为 Secure Boot 迁移到 systemd-boot 的机器将恢复到其原始引导加载程序，因此其下一位所有者将从头设置 Secure Boot。

## 签名密钥

每个 Omarchy ISO 和软件包都经过签名，因此你可以检查你下载的内容是否为 Omarchy 发布的内容。所有 ISO 签名和 Omarchy 仓库软件包的公钥为 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含它，并且是未来任何密钥更改到达你的机器的方式。

你可以通过在其 URL 后添加 `.sig` 来找到任何 ISO 版本的签名，如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。China edition 的 ISO 则以 `omarchy-cn` 开头，如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 使你的计算机在启动引导加载程序（启动 Omarchy 的小程序）和内核之前检查它们是否已签名，因此任何被篡改的内容都无法在启动时加载。你日常使用不需要它，但有些游戏需要它，如 [Fortnite](23-gaming.md#fortnite)。

它可在大多数 Intel 和 AMD PC 上工作。它在 ARM 机器（RTX Spark 笔记本电脑、DGX Spark、Snapdragon 笔记本电脑、Raspberry Pi）、Mac、Steam Deck 或 HP ZBook Ultra G3a 16 上不可用。ZBook 需要一个与 Secure Boot 冲突的睡眠解决方法。

设置它的最简单方法是在 Omarchy 菜单（`Super + Space`）中选择 _Setup > Security > Secure Boot_，它将引导你完成以下所有步骤，并在每次重新启动后重新打开。如果该菜单项不存在，则此安装上无法使用 Secure Boot。以下步骤是用手动方式完成同样的事情。

有几个步骤在你的 UEFI 设置中进行，即过去称为 BIOS 的固件设置屏幕。`systemctl reboot --firmware-setup` 会直接重新启动进入其中。

### 开始之前

知道你会放弃什么：

- Secure Boot 开启时，休眠无法工作。
- 一些较旧的快照无法恢复。

然后检查以下每一项：

- **使用带 BitLocker 的 Windows？** 在更改 UEFI 设置中的任何内容之前，[暂停 BitLocker](#windows-and-bitlocker)。
- **已是最新？** 运行 `omarchy update`，如果它要求你重新启动，则重新启动。
- **TPM 2.0 和 IOMMU 已开启？** 在你的 UEFI 设置中，打开 **TPM 2.0**，即计算机中的安全芯片（通常称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它隔离设备在内存中可访问的范围（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须允许你这样做。一些笔记本电脑，如许多 Razer Blade，不允许，因此尚无法使用 Secure Boot。
- **哪个引导加载程序？** 运行 `omarchy boot backend`。如果它显示 `limine`，你必须使用菜单而不是下面的步骤，因为它首先将你的计算机迁移到 systemd-boot，即 Secure Boot 所需的引导加载程序。这需要两次重新启动且无法撤销。此迁移会删除你的较旧快照，并且 Windows 可能会从启动菜单中消失，因此在开始之前，请确保计算机自身的启动菜单可以启动 Windows。

### 打开 Secure Boot

1. 检查你的计算机是否已准备就绪。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它没有打印任何内容，你已准备就绪。如果它报告问题，请修复它（参见[故障排除](#troubleshooting)）并再次运行检查。

2. 如果你已经设置了 Omarchy Secure Boot 并保留了其密钥，或者你使用 `sbctl` 管理密钥，请跳至步骤 3。如果你依赖其他自定义 Secure Boot 密钥，请到此为止，并向管理这些密钥的人确认。清除它们可能会阻止另一个操作系统启动。否则，使用 `systemctl reboot --firmware-setup` 重新启动进入你的 UEFI 设置，按下表所示清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy，打开 Secure Boot 并重新启动：

   ```bash
   sudo omarchy boot secure enable
   ```

4. 大多数计算机在此之后会自动打开 Secure Boot。如果你的没有，请在你的 UEFI 设置中打开它。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。

5. 检查它是否正常工作。每一行都应显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，请启动进入 Windows 并[将其重新打开](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择清除**所有**密钥的选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。不同型号的菜单名称各不相同，因此如果找不到，请查阅计算机手册。

| 品牌 | 在哪里找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后选择 **Delete All Keys**。保持 Custom Mode 开启。如果之后在带显卡的台式机上启动时屏幕保持黑屏，请将显示器插入主板。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 并不会清除所有密钥。 |
| **ASUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后选择 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，关闭 **Provision Factory Default Keys**，然后选择 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后选择 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，请回答否。 |
| **ASRock** | _Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后选择 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_：**Clear All Secure Boot Keys**，然后在重新启动时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 开启。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动设置更改时，它可能会要求恢复密钥。因此，如果你同时使用带 BitLocker 的 Windows，请在设置 Secure Boot 时暂停它。（在此处暂停就足够了。将 Omarchy 安装在 Windows 旁边则不同：为此，BitLocker 必须[完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，将你的 48 位恢复密钥保存到这台计算机以外的某个地方。然后，在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备重新打开 BitLocker 时，从计算机自身的启动菜单启动 Windows，并在管理员终端中运行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你使用带 BitLocker 的 Windows，请先[暂停它](#windows-and-bitlocker)。
2. 使用 `systemctl reboot --firmware-setup` 重新启动进入你的 UEFI 设置，并将 **Secure Boot** 设置为 **Disabled**。
3. 回到 Omarchy，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，请启动进入 Windows 并[将其重新打开](#windows-and-bitlocker)。

### 故障排除

| 问题 | 修复方法 |
|---|---|
| 检查提到 DKMS 模块 | DKMS 模块是你的计算机自行构建的驱动程序，Secure Boot 无法加载它们。删除它指出的 `-dkms` 软件包及其在 `/var/lib/dkms` 中的残留文件夹，或将其替换为 Omarchy 的签名版本，如用 `linux-omarchy-nvidia-open` 替换 `nvidia-open-dkms`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。签名驱动程序需要 `linux-omarchy` 是你唯一的内核，并且不被阻止更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 设置中打开 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 设置，请选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中打开 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重新启动。 |
| 注册期间出现 `immutable` 密钥错误 | 你的固件可能只清除了一个密钥。如果你使用新密钥进行设置，请使用清除**所有** Secure Boot 密钥的选项。 |
| 重新启动后出现 `SecureBoot=0` | 在你的 UEFI 设置中打开 **Secure Boot**。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行中列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误指出内核，请使用 `sudo pacman -S linux-omarchy` 重新安装它。如果它指出加载程序，请运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要对 Omarchy 的文件使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |
