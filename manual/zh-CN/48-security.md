# 安全

Omarchy 对安全极为重视。这是一个能让你在_现实世界_中从事_真正工作_的操作系统。在这里，丢失一台笔记本电脑不至于引发安全紧急事件。以下是我们采取的措施：

1. *全盘加密始终开启*：这是保护数据物理安全最重要的一步。如果你的电脑丢失或被盗，数据会使用标准的 LUKS (Linux Unified Key Setup) 进行完全加密。
2. *防火墙默认启用*：默认阻止所有传入流量，仅有少数例外：供 [LocalSend](https://localsend.org/) 使用的 53317 端口；发往电脑自身解析器、位于 Docker 网桥地址 (172.17.0.1) 的 DNS 查询，且仅接受来自 Docker 分配给其容器的私有地址范围的查询；以及多播 DNS（5353 端口），它让打印机和网络上的其他设备能够相互发现，也会在那里宣告你的电脑名称。除此之外，防火墙还保留了 UFW 对 ping、从路由器获取地址 (DHCP) 和 UPnP 发现的标准放行。甚至 ssh 也处于关闭状态，直到你通过 _Setup > Security > SSHD_ 将其开启；该操作会授权你的 SSH 密钥、关闭密码登录，然后才打开 22 端口（并针对暴力破解进行速率限制）。我们甚至使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 设置来锁定 Docker 访问，防止你的容器意外暴露给全世界。
3. *Arch 始终拥有最新更新*：Arch 是 Omarchy 所基于的底层发行版，是一个滚动发行版。这意味着，任何软件包中发现并修复的安全漏洞，都能很快通过 `omarchy-update` 安装。你因此始终运行所有软件的最新、最安全版本。
4. *Omarchy 维护自己的软件包和镜像*：默认情况下，Omarchy 只依赖 Arch 自己的 core/extra/multilib 仓库（在 ARM 机器上是 Arch Linux ARM 的仓库）以及它自己的 Omarchy Package Repository 中的软件包。你可以直接从 AUR 安装软件，但基础安装不会这样做——只有少数可选安装（例如第三方浏览器）会从 AUR 拉取。
5. *Cloudflare 保护我们免受 DDoS 攻击*：Omarchy 的分发基础设施——ISO、Omarchy 软件包、Arch 镜像——都受到 Cloudflare 强大的 DDoS 防护盾保护，并托管在其 CDN 上。这提供了出色的可用性。

## 更改你的密码

在加密安装中，你有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。Setup 会将它们设为相同。Omarchy 菜单中的 _Update > Password_ 会同时更改两者，使它们保持一致：它会要求输入当前的驱动器密码，然后输入新密码，先更改驱动器的密码，再将你的登录密码设为与之匹配。没有驱动器加密时，它只更改你的登录密码。如果更改被中断，请再次运行 _Update > Password_：它会要求输入现在能解锁驱动器的密码，完成更改，并将你的登录密码设为该密码。要更改另一个加密驱动器的密码，请在终端中运行 `omarchy-drive-password`。

## 转交一台你已经使用过的机器

如果你要把机器交给其他人，不必重新安装。运行 Omarchy 菜单中的 _Remove > Factory Reset_，输入 `reset` 进行确认，如果系统要求，输入你的驱动器加密密码，然后重启。这会擦除每个用户帐户和 `/home` 中的所有内容，丢弃你自安装以来添加的所有软件包和系统更改，并清除机器的身份信息——网络连接、主机密钥等等。重新启动后出现的是首次启动时的设置向导，新所有者可以输入自己的姓名和密码；如果驱动器已加密，该密码也会解锁驱动器。

它的工作原理是恢复安装程序拍摄的基线快照，因此仅在从 Omarchy ISO 安装的机器上可用。而在未加密安装的驱动器上（旧版安装程序曾允许这样做），重置只是删除而不是安全擦除，因此如果数据敏感，请改为进行全新安装。

## 无密码 sudo

有时你希望 `sudo` 不再反复询问，最常见的情况是 AI agent 正在为你长时间执行系统工作。_Setup > Security > Passwordless Sudo_ 会询问允许访问的时长：**15 minutes**、**1 Hour**、**1 Day** 或 **Permanently**。访问处于活动状态时，菜单栏其他指示器旁会出现一个红色警告图标。点击它或再次运行该命令即可关闭访问。你也可以使用 `omarchy-sudo-passwordless 30` 传入你自己的分钟数（从 1 到 1440），或使用 `omarchy-sudo-passwordless permanent`。

定时访问会自动过期，包括在跨越截止时间的挂起恢复后立即过期。重启电脑会提前终止它。永久访问会在重启后保留，并一直保持启用，直到你将其禁用。

更新或移除 Omarchy 的设置软件包会在临时授权的到期支持发生变化之前终止任何临时授权。如果该命令报告授权或清理错误，请在尝试启用另一个授权之前先解决它；出现错误并不意味着无密码访问处于未激活状态。

对此要清醒认识：开启期间，任何以你的用户身份运行的程序都可以在不被询问的情况下以 root 身份执行任何操作。这正是它的全部意义所在，也是它的全部风险所在。

## 无密码登录

有些机器必须在无人输入磁盘密码的情况下启动：远程机器、家庭服务器，或者你交给 agent 的机器。_Setup > Security > Passwordless Login_ 会将一把解锁磁盘的密钥放入启动映像中，使机器直接启动到你的桌面，可选期限为 **Next boot**、**Next 3 boots** 或 **Always**。从睡眠中唤醒时也不再要求输入你的密码。再次运行它即可将其关闭，这会从磁盘中移除该密钥。

开启期间，加密不再保护机器免受拿到它的人的侵害：密钥会随机器一起移动。仅在你需要的时间内开启它。

## Secure Boot

Secure Boot 让你的电脑在启动引导加载程序和内核之前检查它们是否已签名。有些游戏需要它，例如 [Fortnite](26-gaming.md#fortnite)。它适用于大多数 Intel 和 AMD PC。Mac、Steam Deck 和 HP ZBook Ultra G3a 16 被排除在外。ZBook 需要一个与 Secure Boot 冲突的睡眠变通方案。

### 开始之前

- 如果你还将 Windows 与 BitLocker 一起使用，在更改 UEFI 设置中的任何内容之前，先[暂停 BitLocker](#windows-and-bitlocker)。
- 运行 `omarchy update`，如果它要求你重启，请重启。
- 在 UEFI 设置中，开启 **TPM 2.0**（通常称为 Intel PTT 或 AMD fTPM）和 **IOMMU**（Intel VT-d 或 AMD-Vi）。
- 运行 `omarchy-boot-backend`。如果它显示 `limine`，请先通过 Omarchy 菜单 (`Super + Space`) 中的 _Update > Secure Bootloader_ 切换到 systemd-boot，并在系统要求时重启两次。切换会删除你的旧快照，而且 Windows 可能会从启动菜单中消失（你仍可从电脑自身的启动菜单启动它）。如果没有该菜单项，则此安装无法使用 Secure Boot。
- 你的 UEFI 设置必须允许你清除 Secure Boot 密钥。有些笔记本电脑（例如许多 Razer Blade）不允许，因此还无法使用 Secure Boot。
- Secure Boot 开启期间，休眠无法工作，而且某些较旧的快照无法恢复。

### 开启 Secure Boot

1. 检查你的电脑是否已准备就绪。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它没有输出任何内容，说明你已准备就绪。如果它报告问题，请修复它（参阅[故障排除](#troubleshooting)），然后再次运行检查。

2. 如果你已经设置了 Omarchy Secure Boot 并保留了其密钥，或者你使用 `sbctl` 管理密钥，请跳到第 3 步。如果你依赖其他自定义 Secure Boot 密钥，请在此停下，并咨询管理这些密钥的人。清除它们可能会阻止另一个操作系统启动。否则，使用 `systemctl reboot --firmware-setup` 重启进入 UEFI 设置，按照下表所示清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy，开启 Secure Boot 并重启：

   ```bash
   sudo omarchy boot secure enable
   ```

4. 大多数电脑在此之后会自动开启 Secure Boot。如果你的电脑没有，请在 UEFI 设置中开启它。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。

5. 检查它是否正常工作。每一行都应显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，请启动进入 Windows 并[重新开启它](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择清除**所有**密钥的选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。菜单名称因型号而异，因此如果找不到，请查阅你的电脑手册。

| 品牌 | 在哪里找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后选择 **Delete All Keys**。保持 Custom Mode 开启。如果之后在带显卡的台式机上启动时屏幕一直黑屏，请将显示器插到主板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 并不会清除所有密钥。 |
| **ASUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后选择 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，关闭 **Provision Factory Default Keys**，然后选择 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后选择 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，请选择否。 |
| **ASRock** | _Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后选择 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 开启。 |

### Windows 和 BitLocker

如果你还将 Windows 与 BitLocker 一起使用，请将你的 48 位恢复密钥保存在这台电脑之外的地方。在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备重新开启 BitLocker 时，从电脑自身的启动菜单启动 Windows，并在管理员终端中运行以下命令。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你将 Windows 与 BitLocker 一起使用，请先[暂停它](#windows-and-bitlocker)。
2. 使用 `systemctl reboot --firmware-setup` 重启进入 UEFI 设置，并将 **Secure Boot** 设置为 **Disabled**。
3. 回到 Omarchy，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，请启动进入 Windows 并[重新开启它](#windows-and-bitlocker)。

### 故障排除

| 问题 | 解决方法 |
|---|---|
| 检查提到 DKMS 模块 | Secure Boot 无法加载你的电脑自行构建的驱动程序。删除它指名的 `-dkms` 软件包及其在 `/var/lib/dkms` 中的残留文件夹，或将其替换为 Omarchy 的签名版本，例如用 `linux-omarchy-nvidia-open` 替换 `nvidia-open-dkms`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。签名驱动程序要求 `linux-omarchy` 是你唯一的内核，并且未被阻止更新。 |
| 缺少 TPM 2.0 | 在 UEFI 设置中开启 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 设置，请选择 **SHA-256**。 |
| IOMMU 不可用 | 在 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy-boot-rebuild` 并重启。 |
| 注册期间出现 `immutable` 密钥错误 | 你的固件可能只清除了一个密钥。如果你要使用新密钥进行设置，请使用清除**所有** Secure Boot 密钥的选项。 |
| 重启后出现 `SecureBoot=0` | 在 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具（例如 `sbctl sign`）重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行中列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误指名内核，请使用 `sudo pacman -S linux-omarchy` 重新安装它。如果它指名加载程序，请运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy-boot-rebuild`。不要在 Omarchy 的文件上使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 请先[关闭 Secure Boot](#turn-off-secure-boot)。 |

## 签名密钥

所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含此密钥，并将用于无缝推出任何潜在更新。

你可以通过在其 URL 后添加 `.sig` 来找到任何 ISO 版本的签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`。
