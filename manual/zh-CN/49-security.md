# 安全

Omarchy 对安全极为重视。这是一个设计用于在_真实世界_中完成_真实工作_的操作系统，在这里，丢失一台笔记本电脑不能演变成一场安全紧急事件。开箱即用，无需你进行任何设置：

- **当前的 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，这是 Linux 的标准磁盘加密方案。如果你的电脑丢失或被盗，磁盘密码会保护你的文件。较旧的安装可能是在没有加密的情况下设置的。
- **防火墙已开启。** 除家庭网络所需的一小部分流量外，所有传入流量都会被阻止。参见[防火墙](#the-firewall)。
- **安全修复会快速送达。** Arch 是 Omarchy 所基于的发行版，它是一个滚动发行版，因此任何漏洞的修复在打包完成后即可获得。运行 `omarchy update`，你就能得到它。
- **你的软件来自一份简短的来源列表。** 参见[你的软件来自哪里](#where-your-software-comes-from)。

本章的其余部分介绍你可以更改的内容：你的密码、机器何时要求输入密码、如何将机器转交给他人，以及 Secure Boot。有关指纹和 FIDO2 登录，请参见[硬件身份验证](38-hardware-authentication.md)。

## 更改你的密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。安装设置会使它们相同，而 Omarchy 菜单（`Super + Space`）中的_更新 > 密码_会同时更改两者，因此它们保持相同。它会要求输入当前的驱动器密码，然后输入新密码，更改驱动器的密码，然后将你的登录密码设置为与之匹配。

- 在没有驱动器加密的机器上，它只更改你的登录密码。
- 如果更改被中断，请再次运行_更新 > 密码_。它会要求输入现在能解锁驱动器的密码，完成更改，并将你的登录密码设置为该密码。
- 要更改另一个加密驱动器的密码，请在终端中运行 `omarchy drive password`。

## 免密码 sudo

有时你希望 `sudo` 不再反复询问，最常见的情况是 AI agent 正在为你长时间执行系统工作。_设置 > 安全 > 免密码 Sudo_ 会询问允许访问的时长：**15 分钟**、**1 小时**、**1 天**或**永久**。访问处于活动状态时，顶栏的其他指示器旁会出现一个红色警告图标。点击它或再次运行该命令即可关闭访问。你也可以使用 `omarchy sudo passwordless 30` 传入你自己的分钟数（从 1 到 1440），或使用 `omarchy sudo passwordless permanent`。

定时访问会自动到期，包括从跨越截止时间的挂起中恢复后立即到期。重启电脑会提前结束它。永久访问在重启后依然保留，并保持启用，直到你将其禁用。

Omarchy 更新可能会提前结束定时访问。如果该命令报告授权或清理错误，请在重试之前解决它：出现错误并不意味着免密码访问已关闭。

对此要清醒认识：开启期间，任何以你的用户身份运行的程序都可以在不被询问的情况下以 root 身份执行任何操作。这正是它的全部目的，也是它的全部风险。

## 免密码登录

有些机器启动时必须无人输入磁盘密码：远程机器、家用服务器，或者你已交给 agent 的机器。_设置 > 安全 > 免密码登录_会将一把解锁磁盘的密钥放入启动镜像中，因此机器会直接启动到你的桌面，可选为**下一次启动**、**接下来 3 次启动**或**始终**。从睡眠中唤醒时也不再要求输入你的密码。再次运行它即可将其关闭，这会从磁盘中移除该密钥。

开启期间，加密不再保护机器免受拿到它的人的侵害：密钥会随机器一起。只在你需要的时间内开启它。（有关此类机器的无人值守安装，请参见[无人值守安装](06-unattended-installs.md)。）

## SSH agent

如果你的 SSH 密钥设有密码短语，每次你 `ssh` 或 `git push` 时都会被要求输入它。SSH agent 会为你保管已解锁的密钥，因此你只需输入一次密码短语。Omarchy 开箱即用不会运行一个，但只需一步即可开启：

1. 在 Omarchy 菜单中选择_设置 > 安全 > SSH Agent_。
2. 注销并重新登录，以便每个应用都能知道它。

第一次使用带有密码短语的密钥时，会出现一个对话框要求输入它，并提供将其记住在你的钥匙环中的选项，这样你就不会再被询问。

要关闭它，请选择_移除 > 服务 > SSH Agent_，然后注销并重新登录。

如果你使用 1Password 管理你的 SSH 密钥，则不需要这个。1Password 有它自己的 agent。

## 防火墙

防火墙默认开启，并阻止所有传入流量，只有少数例外：

| 允许入站 | 原因 |
| --- | --- |
| 端口 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| 多播 DNS（端口 5353） | 让打印机和网络上的其他设备能够相互发现。它也会在那里公布你的电脑名称。 |
| Ping、DHCP 和 UPnP 发现 | UFW 的标准允许项，包括从你的路由器获取地址 |
| 来自 Docker 容器的 DNS 查询 | 仅在 Docker 网桥地址 (172.17.0.1)，即电脑自身的解析器处接受，来源为 Docker 分配给其容器的私有地址范围 |

还有两件你可能以为会开放的东西也被锁定了：

- **SSH 已关闭**，直到你通过_设置 > 安全 > SSHD_将其开启，该操作会授权你的 SSH 密钥，关闭密码登录，然后才打开端口 22（对暴力破解进行速率限制）。
- **Docker 无法意外向世界开放端口。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 设置来防止你的容器被暴露。

## 你的软件来自哪里

默认情况下，Omarchy 仅依赖来自 Arch 自身的 core/extra/multilib 仓库（在 ARM 机器上为 Arch Linux ARM 的仓库）及其自身的 Omarchy Package Repository 的软件包。你可以从 AUR 安装软件，但基础安装不会这样做。只有少数可选安装，如第三方浏览器，会从 AUR 拉取。

Omarchy 的分发基础设施（ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare 的 CDN 上，位于其 DDoS 保护之后，这使其保持可用。一切都经过签名，参见[签名密钥](#signing-keys)。

## 转交一台你已经使用过的机器

如果你要将机器交给其他人，你不必重新安装它。在 Omarchy 菜单中运行_移除 > 恢复出厂设置_，输入 `reset` 以确认，如果被询问则输入你的驱动器加密密码，然后重启。

这会擦除每个用户账户和 `/home` 中的一切，丢弃自安装以来你所做的所有软件包和系统更改，并清除机器的身份：网络连接、主机密钥等等。重新启动后出现的是首次启动时的设置向导，准备让其新所有者输入他们自己的姓名和密码，如果驱动器已加密，该密码也会解锁驱动器。

首先要知道的三件事：

- 它通过恢复安装程序拍摄的基线[快照](48-system-snapshots.md)来工作，因此它仅适用于从 Omarchy ISO 安装的机器。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上它会删除你的文件，在已加密的驱动器上它会更改密码而不重新加密曾经在那里的内容。如果数据敏感，请在重新安装并转交机器之前，使用驱动器制造商的安全擦除程序。
- 如果你开启了 Secure Boot，请在重置之前[将其关闭](#turn-off-secure-boot)。为 Secure Boot 而移至 systemd-boot 的机器将恢复到其原始引导加载程序，因此其下一位所有者将从头开始设置 Secure Boot。

## 签名密钥

每个 Omarchy ISO 和软件包都经过签名，因此你可以检查你下载的内容是否是 Omarchy 发布的内容。所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含它，并且是任何未来密钥更改送达你的机器的方式。

你可以通过在其 URL 后添加 `.sig` 来找到任何 ISO 发行版的签名，如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 则以 `omarchy-cn` 开头，如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 使你的电脑在启动引导加载程序（启动 Omarchy 的小程序）和内核之前，检查它们是否经过签名，因此任何被篡改的内容都无法在启动时加载。你日常使用并不需要它，但有些游戏需要，如 [Fortnite](23-gaming.md#fortnite)。

它可在大多数 Intel 和 AMD PC 上工作，也可在具有 TPM 2.0、ARM SMMU 以及签名 ARM64 内核（`linux-omarchy-efi-signed`，如受支持的 Snapdragon 笔记本电脑）的 UEFI ARM64 机器上工作。它不适用于 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或没有 TPM 2.0 或 UEFI Secure Boot 密钥管理的 ARM 机器。ZBook 需要一个与 Secure Boot 冲突的睡眠变通方法。

最简单的设置方法是在 Omarchy 菜单（`Super + Space`）中选择_设置 > 安全 > Secure Boot_，它会引导你完成下面的所有内容，并在每次重启后重新打开。如果该菜单项不在那里，则 Secure Boot 在此安装上不可用。下面的步骤是手动完成同样的事情。

有几个步骤发生在你的 UEFI 设置中，即过去称为 BIOS 的固件设置屏幕。`systemctl reboot --firmware-setup` 会直接重启进入它。

### 开始之前

了解你会放弃什么：

- Secure Boot 开启时，休眠不起作用。
- 一些较旧的快照无法恢复。

然后检查以下每一项：

- **Windows 与 BitLocker？** 在更改 UEFI 设置中的任何内容之前，[暂停 BitLocker](#windows-and-bitlocker)。
- **已是最新？** 运行 `omarchy update`，如果它要求你重启，则重启。
- **TPM 2.0 和 IOMMU 已开启？** 在你的 UEFI 设置中，开启 **TPM 2.0**，即电脑中的安全芯片（常被称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它会隔离设备在内存中可以访问的内容（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须允许你这样做。一些笔记本电脑，如许多 Razer Blades，不允许，因此尚不能使用 Secure Boot。
- **哪个引导加载程序？** 运行 `omarchy boot backend`。如果它显示 `limine`，你必须使用菜单而不是下面的步骤，因为它会先将你的电脑移至 systemd-boot，即 Secure Boot 所需的引导加载程序。这需要两次重启，且无法撤销。这一迁移会删除你的较旧快照，并且 Windows 可能会从启动菜单中消失，因此在开始之前，请确保你的电脑自身的启动菜单可以启动 Windows。

### 开启 Secure Boot

1. 检查你的电脑是否已准备就绪。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什么都不打印，你已准备就绪。如果它报告问题，修复它（参见[故障排除](#troubleshooting)）并再次运行检查。

2. 如果你已经设置了 Omarchy Secure Boot 并保留了其密钥，或者你使用 `sbctl` 管理你的密钥，跳至步骤 3。如果你依赖其他自定义 Secure Boot 密钥，请到此为止，并向管理这些密钥的人确认。清除它们可能会阻止另一个操作系统启动。否则，使用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，如下表所示清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy 中，注册 Secure Boot 密钥：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，使用 `systemctl reboot --firmware-setup` 直接重启进入 UEFI 设置，并在启动 Omarchy 之前将 **Secure Boot** 设置为 **Enabled**。在 **Clear All Secure Boot Keys** 之后立即进行的首次启动时，HP 固件可能会擦除一次新注册的密钥（即使直接进入 UEFI 也如此）；如果 UEFI 仍显示 **Platform Key: Not Enrolled**，请不保存退出，再次注册一次，然后在 UEFI 中启用 **Secure Boot**。在其他型号上，正常重启。

4. 大多数电脑在此之后会自动开启 Secure Boot。如果你的没有，请在你的 UEFI 设置中开启它。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。

5. 检查它是否正在工作。每一行都应显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，启动进入 Windows 并[将其重新开启](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择清除**所有**密钥的选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。菜单名称因型号而异，因此如果你找不到它，请查阅你的电脑手册。

| 品牌 | 在哪里找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。保持 Custom Mode 开启。如果之后台式机带显卡在启动时屏幕保持黑屏，请将显示器插到主板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 不会清除它们全部。 |
| **ASUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，关闭 **Provision Factory Default Keys**，然后 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，请回答否。 |
| **ASRock** | _Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 开启。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动设置更改时，它可能会要求其恢复密钥。因此如果你还将 Windows 与 BitLocker 一起使用，在设置 Secure Boot 时暂停它。（在此暂停就足够了。在 Windows 旁安装 Omarchy 是不同的：为此，BitLocker 必须[完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，将你的 48 位恢复密钥保存在这台电脑之外的某个地方。然后，在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备重新开启 BitLocker 时，从你的电脑自身的启动菜单启动 Windows，并在管理员终端中运行这个。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你将 Windows 与 BitLocker 一起使用，请先[暂停它](#windows-and-bitlocker)。
2. 使用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并将 **Secure Boot** 设置为 **Disabled**。
3. 回到 Omarchy 中，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，启动进入 Windows 并[将其重新开启](#windows-and-bitlocker)。

### 故障排除

| 问题 | 修复 |
|---|---|
| 检查提及 DKMS 模块 | DKMS 模块是你的电脑自己构建的驱动程序，Secure Boot 无法加载它们。移除它命名的 `-dkms` 软件包及其在 `/var/lib/dkms` 中的残留文件夹，或将其替换为 Omarchy 的签名版本，如针对 `nvidia-open-dkms` 的 `linux-omarchy-nvidia-open`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。签名驱动程序需要 `linux-omarchy` 是你唯一的内核，并且不被阻止更新。 |
| TPM 2.0 缺失 | 在你的 UEFI 设置中开启 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 设置，选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重启。 |
| 注册期间出现 `immutable` 密钥错误 | 你的固件可能只清除了一个密钥。如果你正在使用新密钥进行设置，请使用清除**所有** Secure Boot 密钥的选项。 |
| 重启后 `SecureBoot=0` | 在你的 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。 |
| `extra signature` 错误 | 另一个工具，如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行上列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误命名了内核，使用 `sudo pacman -S linux-omarchy` 重新安装它。如果它命名了加载程序，运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要对 Omarchy 的文件使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |
