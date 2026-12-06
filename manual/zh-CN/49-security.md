# 安全

Omarchy 非常重视安全。这是一个你可以在_现实世界_中用来做_真正工作_的操作系统，在那里，丢失一台笔记本电脑绝不能演变成一场安全紧急事件。开箱即用，无需你做任何设置：

- **当前的 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，即标准的 Linux 磁盘加密。如果你的计算机丢失或被盗，你的磁盘密码会保护你的文件。较旧的安装可能是在没有加密的情况下设置的。
- **防火墙已开启。** 除家庭网络需要的那一点流量外，所有传入流量都会被阻止。参见[防火墙](#the-firewall)。
- **安全修复到得很及时。** Arch 是 Omarchy 所基于的发行版，它是一个滚动发行版，所以任何漏洞的修复在打包完成后就会立刻提供。运行 `omarchy update`，你就能得到它。
- **你的软件来自一小份来源列表。** 参见[你的软件从哪来](#where-your-software-comes-from)。

本章的其余部分是你能改动的内容：你的密码、机器在什么时候向你要密码、如何转交一台机器，以及 Secure Boot。有关指纹和 FIDO2 登录，参见[硬件身份验证](38-hardware-authentication.md)。

## 修改你的密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。安装程序会让它们保持相同，而 Omarchy 菜单（`Super + Space`）中的 _Update > Password_ 会同时修改两者，所以它们仍然保持相同。它会先要求当前的驱动器密码，然后要求新密码，修改驱动器的密码，然后将你的登录密码设置为与之匹配。

- 在没有驱动器加密的机器上，它只修改你的登录密码。
- 如果修改被中断，再次运行 _Update > Password_。它会要求现在能解锁驱动器的密码，完成修改，并将你的登录密码设置为该密码。
- 要修改另一个加密驱动器的密码，在终端中运行 `omarchy drive password`。

## 无密码 sudo

有时你希望 `sudo` 不再反复询问，最常见的是当一个 AI agent 正在为你做一长段系统工作时。_Setup > Security > Passwordless Sudo_ 会询问允许访问多长时间：**15 分钟**、**1 小时**、**1 天**或**永久**。访问处于活动状态时，顶栏的其他指示器旁边会出现一个红色警告图标。单击它或再次运行该命令即可关闭访问。你也可以通过 `omarchy security passwordless sudo 30` 传入你自己的分钟数（从 1 到 1440），或者使用 `omarchy security passwordless sudo permanent`。

定时访问会自动过期，包括在跨过期期限的挂起之后恢复时立即过期。重启计算机会提前结束它。永久访问会在重启后保留，一直保持启用，直到你将其禁用。

Omarchy 更新可能会提前结束定时访问。如果该命令报告授权或清理错误，请在重试之前先解决它：出现错误并不意味着无密码访问已关闭。

对这一点要心里有数：开启它时，以你的用户身份运行的任何东西都可以以 root 身份做任何事情，无需被询问。这正是它的全部意义所在，也是它的全部风险所在。

## 无密码登录

有些机器启动时旁边不能有人来输入磁盘密码：一台远程机器、一台家庭服务器，或者一台你已经交给 agent 的机器。_Setup > Security > Passwordless Login_ 会将一把解锁磁盘的密钥放入启动镜像中，所以机器会直接启动到你的桌面，供**下一次启动**、**接下来 3 次启动**或**始终**使用。从睡眠中唤醒时也不再向你要密码。再次运行它即可关闭，这会从磁盘中删除该密钥。

在它开启时，加密无法再保护机器抵御拿到它的人：密钥会随机器一起走。只在你需要的时间里开启它。（有关此类机器的无人值守安装，参见[无人值守安装](06-unattended-installs.md)。）

## SSH agent

如果你的 SSH 密钥有密码短语，你每次 `ssh` 或 `git push` 时都会被要求输入它。SSH agent 会为你保存已解锁的密钥，所以你只需要输入一次密码短语。Omarchy 开箱即用并不运行一个，但开启它只需要一步：

1. 在 Omarchy 菜单中选择 _Setup > Security > SSH Agent_。
2. 注销并重新登录，这样每个应用都能知道它。

当你第一次使用带密码短语的密钥时，会出现一个对话框要求输入它，并提供将其记住在你的钥匙串中的选项，这样你就不会再被询问了。

要关闭它，选择 _Remove > Services > SSH Agent_，然后注销并重新登录。

如果你用 1Password 管理你的 SSH 密钥，你不需要这个。1Password 有自己的 agent。

## 防火墙

防火墙默认开启，并阻止所有传入流量，有几项例外：

| 允许入站 | 原因 |
| --- | --- |
| 端口 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| 组播 DNS（端口 5353） | 让打印机和网络上的其他设备互相找到彼此。它还会在那里公布你的计算机名称。 |
| Ping、DHCP 和 UPnP 发现 | UFW 的标准允许项，包括从你的路由器获取地址 |
| 来自 Docker 容器的 DNS 查询 | 仅在 Docker 网桥地址 (172.17.0.1) 上接受，即计算机自身的解析器，源自 Docker 分配给其容器的私有地址范围 |

还有两件你也许以为会开放的东西被锁定了：

- **SSH 处于关闭状态**，直到你通过 _Setup > Security > SSHD_ 将其开启；该操作会授权你的 SSH 密钥、关闭密码登录，并且只在这之后才开放 22 号端口（针对暴力破解有限速）。
- **Docker 无法意外地向全世界开放端口。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 设置来防止你的容器被暴露。

## 你的软件从哪来

默认情况下，Omarchy 只依赖 Arch 自家的 core/extra/multilib 仓库（在 ARM 机器上是 Arch Linux ARM 的仓库）以及它自己的 Omarchy Package Repository 中的软件包。你可以从 AUR 安装软件，但基础安装不会这样做。只有少数可选安装，如第三方浏览器，会从 AUR 拉取。

Omarchy 的分发基础设施（这些 ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare 的 CDN 上，受其 DDoS 防护保护，因此始终可用。所有内容都经过签名，参见[签名密钥](#signing-keys)。

## 转交你已经用过的机器

如果你要把机器交给其他人，你不必重装它。在 Omarchy 菜单中运行 _Remove > Factory Reset_，输入 `reset` 确认，如果被询问，输入你的驱动器加密密码，然后重启。

这会抹除每个用户帐户和 `/home` 中的一切，丢弃你自安装以来所做的所有软件包和系统更改，并清除机器的身份：网络连接、主机密钥，无一保留。重新启动后出现的是首次启动时的设置向导，它已准备好让新主人输入他们自己的名字和密码；如果驱动器已加密，该密码也会解锁驱动器。

先知道这三件事：

- 它的工作原理是恢复安装程序所做的基线[快照](48-system-snapshots.md)，所以它只适用于从 Omarchy ISO 安装的机器。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上它会删除你的文件，在已加密的驱动器上它会更改密码，而不会重新加密已存在的内容。如果数据敏感，在重装并转交机器之前，使用驱动器制造商的安全擦除程序。
- 如果你已开启 Secure Boot，在重置之前[关闭它](#turn-off-secure-boot)。已为了 Secure Boot 移至 systemd-boot 的机器将恢复到其原始引导加载程序，所以它的下一位主人要从头开始设置 Secure Boot。

## 签名密钥

每个 Omarchy ISO 和软件包都经过签名，所以你可以检查你下载的内容是否就是 Omarchy 发布的内容。所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。 `omarchy/omarchy-keyring` 软件包也包含它，它也是任何未来的密钥更改到达你的机器的方式。

你可以通过向任何 ISO 发布版的 URL 添加 `.sig` 来找到它的签名，如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 以 `omarchy-cn` 开头，而非如此，如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 让你的计算机在启动引导加载程序（启动 Omarchy 的那个小程序）和内核之前检查它们是否已签名，所以任何被篡改过的东西都无法在启动时加载。日常使用并不需要它，但有些游戏需要，如 [Fortnite](23-gaming.md#fortnite)。

它适用于大多数 Intel 和 AMD PC，以及具有 TPM 2.0、ARM SMMU 和已签名的 ARM64 内核（`linux-omarchy-efi-signed`，例如受支持的 Snapdragon 笔记本电脑）的 UEFI ARM64 机器。它不适用于 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或没有 TPM 2.0 或 UEFI Secure Boot 密钥管理的 ARM 机器。ZBook 需要一种与 Secure Boot 冲突的睡眠变通方法。

最简单的设置方式是 Omarchy 菜单（`Super + Space`）中的 _Setup > Security > Secure Boot_，它会引导你完成下面的所有内容，并在每次重启后重新打开。如果没有这个菜单项，则说明本次安装无法使用 Secure Boot。下面的步骤是手动完成同样的事情。

有几个步骤发生在你的 UEFI 设置中，即曾经被称为 BIOS 的固件设置屏幕。`systemctl reboot --firmware-setup` 会直接重启进入它。

### 开始之前

知道你会放弃什么：

- Secure Boot 开启时，休眠功能无法工作。
- 一些较旧的快照无法被恢复。

然后检查以下每一项：

- **是否使用带 BitLocker 的 Windows？** 在更改你的 UEFI 设置中的任何内容之前，[暂停 BitLocker](#windows-and-bitlocker)。
- **是否已是最新？** 运行 `omarchy update`，如果它要求你重启，那就重启。
- **TPM 2.0 和 IOMMU 是否已开启？** 在你的 UEFI 设置中，开启 **TPM 2.0**，即计算机中的安全芯片（通常称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它会隔离设备在内存中能触及的范围（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须允许你这样做。有些笔记本电脑，如许多 Razer Blade，就不允许，因此尚无法使用 Secure Boot。
- **用的是哪个引导加载程序？** 运行 `omarchy boot backend`。如果它说是 `limine`，你必须使用菜单而不是下面的步骤，因为它会先将你的计算机移至 systemd-boot，即 Secure Boot 所需的引导加载程序。这需要重启两次，且无法撤销。这一迁移会删除你的较旧快照，而且 Windows 可能会从启动菜单中消失，所以在开始之前，确保你的计算机自带的启动菜单能启动 Windows。

### 开启 Secure Boot

1. 检查你的计算机是否已准备好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什么都不打印，说明你已准备好。如果它报告一个问题，修复它（参见[故障排除](#troubleshooting)），然后再次运行检查。

2. 如果你已设置过 Omarchy Secure Boot 并保留了它的密钥，或者你使用 `sbctl` 管理你的密钥，跳到第 3 步。如果你依赖其他自定义 Secure Boot 密钥，请到此为止，并咨询管理那些密钥的人。清除它们可能会让另一个操作系统无法启动。否则，使用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，按下表所示清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy，登记 Secure Boot 密钥：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，使用 `systemctl reboot --firmware-setup` 直接重启进入 UEFI 设置，并在启动 Omarchy 之前将 **Secure Boot** 设置为 **Enabled**。在 **Clear All Secure Boot Keys** 之后紧接着的第一次启动时，HP 固件可能会抹除一次新登记的密钥（即使直接进入 UEFI）；如果 UEFI 仍然显示 **Platform Key: Not Enrolled**，在不保存的情况下退出，再登记一次，然后在 UEFI 中启用 **Secure Boot**。在其他型号上，正常重启。

4. 大多数计算机在此之后会自动开启 Secure Boot。如果你的没有，在你的 UEFI 设置中开启它。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。

5. 检查它是否正在工作。每一行都应显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，启动进入 Windows 并[重新开启它](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择能清除**所有**密钥的选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。菜单名称因型号而异，所以如果你找不到它，查阅你的计算机手册。

| 品牌 | 在哪里找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。保持 Custom Mode 开启。如果之后一台带显卡的台式机在启动时屏幕一直是黑的，将显示器改插到主板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 并不会清除全部密钥。 |
| **ASUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，关闭 **Provision Factory Default Keys**，然后 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，回答否。 |
| **ASRock** | _Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 开启。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动设置更改时，它可能会要求恢复密钥。所以如果你同时使用带 BitLocker 的 Windows，在设置 Secure Boot 期间暂停它。（在这里，暂停就足够了。将 Omarchy 安装在 Windows 旁边则不同：在那种情况下，BitLocker 必须被[完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，将你的 48 位恢复密钥保存在这台计算机之外的地方。然后，在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开终端，并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备好重新开启 BitLocker 时，从你的计算机自带的启动菜单中启动 Windows，并在管理员终端中运行这一命令。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你使用带 BitLocker 的 Windows，先[暂停它](#windows-and-bitlocker)。
2. 使用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并将 **Secure Boot** 设置为 **Disabled**。
3. 回到 Omarchy，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，启动进入 Windows 并[重新开启它](#windows-and-bitlocker)。

### 故障排除

| 问题 | 解决方法 |
|---|---|
| 检查提到 DKMS 模块 | DKMS 模块是你的计算机自行构建的驱动程序，Secure Boot 无法加载它们。删除它指名的 `-dkms` 软件包及其在 `/var/lib/dkms` 中的残留文件夹，或者将其替换为 Omarchy 的已签名版本，例如将 `nvidia-open-dkms` 替换为 `linux-omarchy-nvidia-open`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。已签名的驱动程序要求 `linux-omarchy` 是你唯一的内核，并且不被阻止更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 设置中开启 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 设置，选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重启。 |
| 登记过程中出现 `immutable` 密钥错误 | 你的固件可能只清除了一个密钥。如果你正在用新密钥进行设置，使用能清除**所有** Secure Boot 密钥的选项。 |
| 重启后出现 `SecureBoot=0` | 在你的 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行上列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误指名的是内核，用 `sudo pacman -S linux-omarchy` 重新安装它。如果它指名的是加载程序，运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要在 Omarchy 的文件上使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |
