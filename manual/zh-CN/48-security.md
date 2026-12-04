# 安全

Omarchy 对安全极其重视。这是一个设计用来让你在_现实世界_中做_真正的工作_的操作系统。在这里，丢了笔记本电脑也不能引发安全紧急事件。下面是我们的做法：

1. *全盘加密始终开启*：这是保护你的数据物理安全的最重要的一步。如果你的电脑丢失或被盗，数据会使用标准的 LUKS（Linux Unified Key Setup）完全加密。
2. *防火墙默认启用*：默认阻止所有传入流量，只有少数例外：为 [LocalSend](https://localsend.org/) 开放的 53317 端口；向位于 Docker 网桥地址（172.17.0.1）的电脑自身解析器发出的 DNS 查询，且仅接受来自 Docker 分配给其容器的私有地址范围的查询；以及多播 DNS（5353 端口），它让打印机和你网络上的其他设备能够相互发现，也会在那里公布你的电脑名称。在此之外，防火墙还保留了 UFW 对 ping、从路由器获取地址（DHCP）和 UPnP 发现的标准放行。甚至 ssh 也是关闭的，直到你通过_设置 > 安全 > SSHD_将其开启，该操作会授权你的 SSH 密钥、关闭密码登录，然后才打开 22 端口（并对暴力破解进行速率限制）。我们甚至使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 配置锁定 Docker 访问，防止你的容器意外暴露到外界。
3. *Arch 始终拥有最新更新*：Arch 是 Omarchy 所基于的底层发行版，是一个滚动发行版。这意味着任何软件包中发现并修复的安全漏洞，都能很快通过 `omarchy-update` 安装。这样，你始终运行着所有软件的最新、最安全的版本。
4. *Omarchy 维护自己的软件包和镜像*：默认情况下，Omarchy 仅依赖 Arch 自己的 core/extra/multilib 仓库（在 ARM 机器上为 Arch Linux ARM 的仓库）和它自己的 Omarchy Package Repository 中的软件包。你可以直接从 AUR 安装软件，但基础安装不会这样做——只有少数可选安装，例如第三方浏览器，才会从 AUR 拉取。
5. *Cloudflare 保护我们免受 DDoS 攻击*：Omarchy 的分发基础设施——ISO、Omarchy 软件包、Arch 镜像——都受到 Cloudflare 强大的 DDoS 防护盾保护，并托管在他们的 CDN 上。这提供了出色的可用性。

## 修改你的密码

在加密安装中，你有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。初始设置会将它们设为相同。Omarchy 菜单中的_更新 > 密码_会同时更改两者，使它们保持一致：它会先要求输入当前的驱动器密码，然后输入新密码，先更改驱动器的密码，然后将你的登录密码设置为与之匹配。如果没有驱动器加密，它只更改你的登录密码。如果更改被中断，再次运行_更新 > 密码_：它会要求输入当前能解锁驱动器的密码，完成更改，并将你的登录密码设置为该密码。要更改另一个加密驱动器的密码，在终端中运行 `omarchy-drive-password`。

## 转交一台你已经用过的机器

如果你要把你的机器交给其他人，你不必重新安装它。在 Omarchy 菜单中运行_移除 > 恢复出厂设置_，输入 `reset` 确认，如果要求则输入你的驱动器加密密码，然后重启。这会清除每个用户账户以及 `/home` 中的所有内容，丢弃你自安装以来所做的所有软件包和系统更改，并清除这台机器的身份信息——网络连接、主机密钥，全部清除。重新启动后出现的是首次启动时的设置向导，它已准备好让新主人输入他们自己的姓名和密码，如果驱动器已加密，该密码也会解锁驱动器。

它通过恢复安装程序所拍摄的基线快照来工作，因此仅适用于从 Omarchy ISO 安装的机器。而且在未加密安装的驱动器上，正如旧版安装程序所允许的那样，重置只是删除而不是安全擦除，所以如果数据敏感，请改为进行全新安装。

## 免密码 sudo

有时你希望 `sudo` 不再询问密码，最常见的情况是当一个 AI agent 正在为你长时间做系统工作时。_设置 > 安全 > 免密码 Sudo_会询问允许访问多长时间：**15 分钟**、**1 小时**、**1 天**或**永久**。在访问处于活动状态时，菜单栏其他指示器旁会出现一个红色警告图标。点击它或再次运行该命令即可关闭访问。你还可以使用 `omarchy-sudo-passwordless 30` 传入你自己的分钟数（从 1 到 1440），或使用 `omarchy-sudo-passwordless permanent`。

定时访问会自动过期，包括在跨越截止时间的挂起中恢复后立即过期。重启电脑会提前结束它。永久访问会在重启后保留，并一直保持启用，直到你禁用它。

在其过期支持发生变化之前，更新或移除 Omarchy 的设置软件包会结束任何临时授权。如果该命令报告授权或清理错误，请在尝试启用另一个授权之前解决它；出现错误并不意味着免密码访问未处于活动状态。

对这一点要清醒：当它开启时，任何以你的用户身份运行的东西都可以以 root 身份做任何事，无需被询问。这就是它的全部目的，也是它的全部风险所在。

## 免密码登录

有些机器必须在无人输入磁盘密码的情况下启动：一台远程机器、一台家庭服务器，或者一台你已交给 agent 的机器。_设置 > 安全 > 免密码登录_会将一个解锁磁盘的密钥放入启动镜像中，使机器直接启动到你的桌面，适用于**下一次启动**、**接下来 3 次启动**或**始终**。从睡眠中唤醒时也不再要求你的密码。再次运行它将其关闭，这会从磁盘中移除该密钥。

当它开启时，加密不再保护这台机器免受拿到它的人的侵害：密钥会随它一起。只在你需要的时间内开启它。

## Secure Boot

Secure Boot 使你的电脑在启动引导加载程序和内核之前，检查它们是否已签名。有些游戏需要它，例如 [Fortnite](26-gaming.md#fortnite)。它适用于大多数 Intel 和 AMD PC。Mac、Steam Deck 和 HP ZBook Ultra G3a 16 除外。ZBook 需要一个与 Secure Boot 冲突的睡眠变通方法。

### 开始之前

- 如果你同时使用带 BitLocker 的 Windows，在更改 UEFI 设置中的任何内容之前，先[暂停 BitLocker](#windows-and-bitlocker)。
- 运行 `omarchy update`，如果它要求你重启，则重启。
- 在你的 UEFI 设置中，开启 **TPM 2.0**（通常称为 Intel PTT 或 AMD fTPM）和 **IOMMU**（Intel VT-d 或 AMD-Vi）。
- 你的 UEFI 设置必须允许你清除 Secure Boot 密钥。有些笔记本电脑，例如许多 Razer Blade 机型，不允许这样做，目前还无法使用 Secure Boot。
- 运行 `omarchy-boot-backend`。如果它显示 `limine`，请改用 Omarchy 菜单（`Super + Space`）中的_设置 > 安全 > Secure Boot_，而不是下面的步骤。它会首先将你的电脑迁移到 systemd-boot，这是 Secure Boot 需要的引导加载程序，这需要两次重启且无法撤销，然后会逐步引导你开启 Secure Boot。此迁移会删除你的旧快照，Windows 可能从启动菜单中消失，因此在开始之前，确保你电脑自身的启动菜单可以启动 Windows。如果该菜单项不在那里，则此安装无法使用 Secure Boot。
- 当 Secure Boot 开启时，休眠无法工作，而且一些旧快照无法恢复。

### 开启 Secure Boot

1. 检查你的电脑是否已准备就绪。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什么都不打印，你就准备好了。如果它报告了一个问题，修复它（参见[故障排除](#troubleshooting)），然后再次运行检查。

2. 如果你已经设置了 Omarchy Secure Boot 并保留了其密钥，或者你使用 `sbctl` 管理你的密钥，请跳到第 3 步。如果你依赖其他自定义 Secure Boot 密钥，请到此为止，并向管理这些密钥的人确认。清除它们可能会阻止另一个操作系统启动。否则，使用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，按照下表所示清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy 中，开启 Secure Boot 并重启：

   ```bash
   sudo omarchy boot secure enable
   ```

4. 大多数电脑在此之后会自动开启 Secure Boot。如果你的没有，在你的 UEFI 设置中开启它。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。

5. 检查它是否正在工作。每一行都应显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，启动进入 Windows 并[将其重新开启](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择清除**所有**密钥的选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。菜单名称因型号而异，因此如果你找不到，请查看你电脑的手册。

| 品牌 | 在哪里找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后选择 **Delete All Keys**。保持 Custom Mode 开启。如果此后在带显卡的台式机上启动时屏幕保持黑屏，改将显示器插到主板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 并不会清除全部密钥。 |
| **ASUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后选择 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，关闭 **Provision Factory Default Keys**，然后选择 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后选择 _Key Management > Reset to Setup Mode_。如果它询问是否 **Reset without saving**，选择否。 |
| **ASRock** | _Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后选择 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 开启。 |

### Windows 和 BitLocker

如果你同时使用带 BitLocker 的 Windows，将你的 48 位恢复密钥保存到这台电脑以外的地方。在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备重新开启 BitLocker 时，从你电脑自身的启动菜单启动 Windows，并在管理员终端中运行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你使用带 BitLocker 的 Windows，先[暂停它](#windows-and-bitlocker)。
2. 使用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并将 **Secure Boot** 设置为 **Disabled**。
3. 回到 Omarchy 中，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，启动进入 Windows 并[将其重新开启](#windows-and-bitlocker)。

### 故障排除

| 问题 | 修复方法 |
|---|---|
| 检查提及 DKMS 模块 | Secure Boot 无法加载你的电脑自行构建的驱动程序。移除它所指出的 `-dkms` 软件包及其在 `/var/lib/dkms` 中的残留文件夹，或将其替换为 Omarchy 的签名版本，例如用 `linux-omarchy-nvidia-open` 替换 `nvidia-open-dkms`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。签名驱动程序需要 `linux-omarchy` 是你唯一的内核，且不被阻止更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 设置中开启 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有一个 PCR bank 设置，选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy-boot-rebuild` 并重启。 |
| 注册期间出现 `immutable` 密钥错误 | 你的固件可能只清除了一个密钥。如果你正在使用新密钥进行设置，使用清除**所有** Secure Boot 密钥的选项。 |
| 重启后出现 `SecureBoot=0` | 在你的 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，例如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行中列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误指出的是内核，使用 `sudo pacman -S linux-omarchy` 重新安装它。如果它指出的是加载程序，运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy-boot-rebuild`。不要对 Omarchy 的文件使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |

## 签名密钥

所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含此密钥，并将被用于无缝推出任何潜在更新。

你可以通过在其 URL 后添加 `.sig` 来找到任何 ISO 版本的签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`。
