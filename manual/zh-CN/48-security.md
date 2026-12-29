# 安全

Omarchy 对安全极其重视。这旨在成为一个你可以在_真实世界_里做_真实工作_的操作系统。丢失一台笔记本电脑不能导致一场安全紧急事件。所以我们这样做：

1. *全盘加密始终开启*：这是保护你的数据物理安全最重要的一步。如果你的计算机丢失或被盗，数据会使用标准 LUKS (Linux Unified Key Setup) 完全加密。
2. *防火墙默认启用*：所有入站流量默认都会被阻止，只有少数例外：供 [LocalSend](https://localsend.org/) 使用的 53317 端口；发往该计算机自身位于 Docker 网桥地址 (172.17.0.1) 的解析器的 DNS 查询，这类查询从 Docker 分配给其容器的私有地址范围接受；以及多播 DNS（5353 端口），它让打印机和你网络上的其他设备互相发现，也会在那里宣告你的计算机名称。在此之外，防火墙还保留了 UFW 对 ping、从你的路由器获取地址 (DHCP) 以及 UPnP 发现的标准放行。甚至 ssh 在你通过 _Setup > Security > SSHD_ 开启它之前也是关闭的，该操作会授权你的 SSH 密钥、关闭密码登录，然后才打开 22 端口（并进行限速以防暴力破解）。我们甚至使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 设置来锁定 Docker 访问，防止你的容器意外暴露给全世界。
3. *Arch 始终拥有最新更新*：Arch 是 Omarchy 所基于的底层发行版，它是一个滚动发行版。这意味着在任何软件包中发现并修复的任何安全漏洞，都可以很快通过 `omarchy-update` 安装。这样你始终运行着一切的最新、最安全版本。
4. *Omarchy 维护自己的软件包和镜像*：Omarchy 默认只依赖来自 Arch 自己的 core/extra/multilib 仓库（ARM 机器上是 Arch Linux ARM 的仓库）以及其自己的 Omarchy Package Repository 的软件包。你可以直接从 AUR 安装软件，但基础安装不会这样做——只有少数可选安装，比如第三方浏览器，才会从 AUR 拉取。
5. *Cloudflare 保护我们免受 DDoS*：Omarchy 的分发基础设施——ISO、Omarchy 软件包、Arch 镜像——都受到 Cloudflare 强大的 DDoS 防护，并托管在其 CDN 上。这提供了出色的可用性。

## 更改你的密码

在加密安装上你有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。Setup 会让它们相同。Omarchy 菜单中的 _Update > Password_ 会同时更改两者，所以它们保持相同：它会询问当前的驱动器密码，然后询问新密码，更改驱动器的密码，然后将你的登录密码设为与其匹配。没有驱动器加密时，它只更改你的登录密码。如果更改被中断，请再次运行 _Update > Password_：它会询问现在解锁驱动器的密码，完成更改，并将你的登录密码设为它。要更改另一个加密驱动器的密码，请在终端中运行 `omarchy-drive-password`。

## 转交一台你已经使用过的机器

如果你要把机器交给其他人，你不必重新安装它。在 Omarchy 菜单中运行 _Remove > Factory Reset_，输入 `reset` 确认，如果被要求则输入你的驱动器加密密码，然后重启。这会擦除每一个用户帐户以及 `/home` 中的一切，丢弃自安装以来你所做的所有软件包和系统更改，并清除这台机器的身份——网络连接、主机密钥，全都清除。重新启动后出现的是首次启动时的设置向导，它已准备好让新主人输入他们自己的姓名和密码，如果驱动器已加密，该密码也会解锁驱动器。

它的工作原理是恢复安装程序所拍摄的基线快照，所以它仅适用于从 Omarchy ISO 安装的机器。而在没有加密安装的驱动器上，如较旧的安装程序所允许的那样，重置是删除而非安全擦除，所以如果数据敏感，请改为做一次全新安装。如果你开启了 Secure Boot，请在重置前[将其关闭](#turn-off-secure-boot)。一台为 Secure Boot 而被移至 systemd-boot 的机器会回到其原始引导加载程序，所以它的下一任主人从头开始设置 Secure Boot。

## 无密码 sudo

有时你希望 `sudo` 不再询问，最常见的情况是当一个 AI agent 正在为你做一段长时间的系统工作时。_Setup > Security > Passwordless Sudo_ 会询问允许访问多长时间：**15 分钟**、**1 小时**、**1 天**或**永久**。访问处于活动状态时，其他菜单栏指示器旁边会出现一个红色警告图标。点击它或再次运行该命令即可关闭访问。你也可以用 `omarchy-sudo-passwordless 30` 传入你自己的分钟数（从 1 到 1440），或使用 `omarchy-sudo-passwordless permanent`。

限时访问会自动过期，包括从一次跨过截止时间的挂起中恢复后立即过期。重启计算机也会提前结束它。永久访问会在重启后保留，并保持启用，直到你将其禁用。

更新或移除 Omarchy 的 settings 软件包会在临时授权的过期支持更改之前结束任何临时授权。如果该命令报告授权或清理错误，请在尝试启用另一个授权之前先解决它；出现错误并不意味着无密码访问处于非活动状态。

对这一点要清醒：当它开启时，任何以你的用户身份运行的东西都可以以 root 身份做任何事而无需被询问。这正是其全部意义所在，也是其全部风险所在。

## 无密码登录

有些机器启动时必须没有人在那里输入磁盘密码：远程机器、家庭服务器，或者你交给某个 agent 的机器。_Setup > Security > Passwordless Login_ 会将一把解锁磁盘的密钥放入启动镜像中，所以机器会直接启动到你的桌面，适用于**下一次启动**、**接下来 3 次启动**或**始终**。从睡眠中唤醒时也不再询问你的密码。再次运行它将其关闭，这会从磁盘中移除该密钥。

当它开启时，加密不再保护这台机器免受拿走它的人的侵害：密钥随它一起走。只在你需要的时间内开启它。

## Secure Boot

Secure Boot 让你的计算机在启动引导加载程序和内核之前检查它们是否已签名。有些游戏需要它，比如 [Fortnite](26-gaming.md#fortnite)。它适用于大多数 Intel 和 AMD PC。它在 ARM 机器（RTX Spark 笔记本电脑、DGX Spark、Snapdragon 笔记本电脑、Raspberry Pi）、Mac、Steam Deck 或 HP ZBook Ultra G3a 16 上不可用。ZBook 需要一个与 Secure Boot 冲突的睡眠变通方法。

### 开始之前

- 如果你还将 Windows 与 BitLocker 一起使用，在更改你的 UEFI 设置中的任何内容之前，先[暂停 BitLocker](#windows-and-bitlocker)。
- 运行 `omarchy update`，如果它要求你重启则重启。
- 在你的 UEFI 设置中，开启 **TPM 2.0**（通常称为 Intel PTT 或 AMD fTPM）和 **IOMMU**（Intel VT-d 或 AMD-Vi）。
- 你的 UEFI 设置必须允许你清除 Secure Boot 密钥。有些笔记本电脑，比如许多 Razer Blades，不允许，因此尚不能使用 Secure Boot。
- 最简单的方法是 Omarchy 菜单（`Super + Space`）中的 _Setup > Security > Secure Boot_，它会引导你完成下面的每一步，并在每次重启后重新打开。如果没有那个菜单项，则 Secure Boot 在此安装上不可用。
- 先运行 `omarchy-boot-backend`。如果它显示 `limine`，你必须使用该菜单，因为它会先将你的计算机移至 systemd-boot，这是 Secure Boot 需要的引导加载程序。这需要两次重启，且无法撤销。此移动会删除你的较旧快照，而且 Windows 可能会从启动菜单中消失，所以在开始之前，请确保你计算机自己的启动菜单可以启动 Windows。
- Secure Boot 开启时休眠无法工作，而且某些较旧的快照无法恢复。

### 开启 Secure Boot

1. 检查你的计算机是否已准备好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什么都不打印，你已准备好。如果它报告问题，请修复它（参见[故障排除](#troubleshooting)）并再次运行该检查。

2. 如果你已经设置了 Omarchy Secure Boot 并保留了其密钥，或者你用 `sbctl` 管理你的密钥，请跳至第 3 步。如果你依赖其他自定义 Secure Boot 密钥，请在此停下，并咨询管理这些密钥的人。清除它们可能会阻止另一个操作系统启动。否则，用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，如下表所示清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy 中，开启 Secure Boot 并重启：

   ```bash
   sudo omarchy boot secure enable
   ```

4. 大多数计算机在此之后会自行开启 Secure Boot。如果你的没有，请在你的 UEFI 设置中开启它。在 ASUS 主板上，还要将 **OS Type** 设为 **Windows UEFI Mode**。

5. 检查它是否正在工作。每一行都应显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，请启动进入 Windows 并[将其重新开启](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择能清除**所有**密钥的选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。不同型号的菜单名称各不相同，所以如果你找不到它，请查阅你计算机的手册。

| 品牌 | 在哪里找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。保持 Custom Mode 开启。如果之后在带显卡的台式机上启动时屏幕保持黑色，请改将显示器插入主板。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 并不会清除全部密钥。 |
| **ASUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：将 **Secure Boot Mode** 设为 **Custom**，关闭 **Provision Factory Default Keys**，然后 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，请回答否。 |
| **ASRock** | _Security > Secure Boot_：将 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 开启。 |

### Windows 和 BitLocker

如果你还将 Windows 与 BitLocker 一起使用，请把你的 48 位恢复密钥保存在这台计算机之外的地方。在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备好重新开启 BitLocker 时，从你计算机自己的启动菜单启动 Windows 并在管理员终端中运行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你将 Windows 与 BitLocker 一起使用，请先[暂停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并将 **Secure Boot** 设为 **Disabled**。
3. 回到 Omarchy 中，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，请启动进入 Windows 并[将其重新开启](#windows-and-bitlocker)。

### 故障排除

| 问题 | 解决方法 |
|---|---|
| 检查提到 DKMS 模块 | Secure Boot 无法加载你的计算机自己构建的驱动程序。移除它所命名的 `-dkms` 软件包及其在 `/var/lib/dkms` 中残留的文件夹，或者将其替换为 Omarchy 的签名版本，例如用 `linux-omarchy-nvidia-open` 替换 `nvidia-open-dkms`。对于 Xbox 控制器，请运行 `omarchy install gaming xbox-controllers`。签名驱动程序需要 `linux-omarchy` 是你唯一的内核，并且不被阻止更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 设置中开启 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 设置，请选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy-boot-rebuild` 并重启。 |
| 注册期间出现 `immutable` 密钥错误 | 你的固件可能只清除了一个密钥。如果你正在用新密钥设置，请使用能清除**所有** Secure Boot 密钥的选项。 |
| 重启后 `SecureBoot=0` | 在你的 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要将 **OS Type** 设为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，例如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行上列出的每个路径使用 `sudo sbctl remove-file <path>`。如果该错误提到内核，请用 `sudo pacman -S linux-omarchy` 重新安装它。如果它提到加载程序，请运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy-boot-rebuild`。不要对 Omarchy 的文件使用 `sbctl sign`。 |
| Factory reset 或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |

## 签名密钥

所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含此密钥，并将用于无缝推出任何潜在更新。

你可以将 `.sig` 添加到任何 ISO 发布版的 URL 后面来找到其签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 改以 `omarchy-cn` 开头，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。
