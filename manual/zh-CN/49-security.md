# 安全

Omarchy 对安全极其重视。这是一个你可以在_现实世界_中做_真正的工作_的操作系统，在这里，丢了一台笔记本电脑不能变成一场安全紧急事件。开箱即用，你什么都不用设置：

- **当前的 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，这是 Linux 的标准磁盘加密。你的磁盘密码可以保护你的文件，以防电脑丢失或被盗。较旧的安装可能是在没有加密的情况下设置的。
- **防火墙是开启的。** 除家庭网络需要的那一点点流量外，所有入站流量都会被阻止。见[防火墙](#the-firewall)。
- **安全修复来得很快。** Arch，也就是 Omarchy 所基于的发行版，是一个滚动发行版，所以任何漏洞的修复只要打包完成就能立刻获得。运行 `omarchy update`，你就有了它。
- **你的软件来自一份很短的来源列表。** 见[你的软件来自哪里](#where-your-software-comes-from)。

本章其余部分讲的是你可以更改的内容：你的密码、机器什么时候向你索要密码、如何转交一台机器，以及 Secure Boot。有关指纹和 FIDO2 登录，见[硬件认证](38-hardware-authentication.md)。

## 更改你的密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。安装程序会把它们设成相同，而 Omarchy 菜单（`Super + Space`）中的 _Update > Password_ 会同时更改两者，所以它们保持相同。它会先要求当前的驱动器密码，然后要求新密码，更改驱动器的密码，然后把你的登录密码设为与之匹配。

- 在没有驱动器加密的机器上，它只更改你的登录密码。
- 如果更改被中断，再次运行 _Update > Password_。它会要求现在能解锁驱动器的密码，完成更改，并把你的登录密码设为该密码。
- 要更改另一个加密驱动器的密码，在终端中运行 `omarchy drive password`。

## 无密码 sudo

有时候你会希望 `sudo` 不再询问，最常见的是当一个 AI agent 正在为你做一长段系统工作的时候。_Setup > Security > Passwordless Sudo_ 会询问允许访问多长时间：**15 分钟**、**1 小时**、**1 天**，或**永久**。访问处于活动状态时，顶栏的其他指示器旁边会出现一个红色警告图标。点击它或再次运行该命令即可关闭访问。你也可以用 `omarchy security passwordless sudo 30` 传入你自己的分钟数（从 1 到 1440），或使用 `omarchy security passwordless sudo permanent`。

定时访问会自动过期，包括在跨过期时间挂起后恢复时立即过期。重启电脑会提前结束它。永久访问会在重启后保留，并保持启用，直到你禁用它。

一次 Omarchy 更新可能会提前结束定时访问。如果该命令报告授权或清理错误，在再次尝试之前先解决它：出现错误并不意味着无密码访问已关闭。

对这一点要清醒：它开启时，任何以你的用户身份运行的东西都可以以 root 身份做任何事而不会被询问。这正是它的全部意义所在，也是它的全部风险所在。

## 无密码登录

有些机器启动时旁边没有人来输入磁盘密码：一台远程机器、一台家庭服务器，或一台你已经交给 agent 的机器。_Setup > Security > Passwordless Login_ 会把一把能解锁磁盘的密钥放进启动镜像中，这样机器就会直接启动到你的桌面，适用于**下一次启动**、**接下来 3 次启动**，或**始终**。从睡眠中唤醒时也不再向你索要密码。再次运行它即可关闭，这会从磁盘中移除密钥。

它开启时，加密就不再能保护机器免受拿到它的人的侵害：密钥是随机器一起走的。只在你需要的时间里开启它。（有关这类机器的无人值守安装，见[无人值守安装](06-unattended-installs.md)。）

## SSH 密钥

每台带有 TPM 的电脑，也就是 2016 年以来大多数笔记本电脑内置的安全芯片，都可以有一把属于它自己的 SSH 密钥，并与该芯片绑定。任何秘密都永远不会在你的电脑之间复制，而丢失一台笔记本电脑意味着移除一把密钥。运行 `omarchy security ssh key` 查看这台电脑的公钥。第一次运行时，它会创建一把。

这把密钥无需口令或提示即可工作，它的文件在任何其他机器上都无用，所以它无法被复制出去并在别处使用。在这台电脑上以你的身份运行的程序在运行时仍然可以使用它。TPM 密钥是 ECDSA，不是 Ed25519，GitHub 和 OpenSSH 都接受它。

没有 TPM 的电脑，例如 Apple Silicon Mac，不会从 Omarchy 获得密钥。自己带一把，并加上口令。

要在你的电脑之间使用这把密钥，用 `gh auth login` 登录，以在 SSH 菜单中显示 Publish 和 Revoke。

1. 在每台电脑上选择 _Setup > Security > SSH > Publish SSH Key to GitHub_，或运行 `omarchy security ssh publish`。如果还没有密钥，它会创建一把，复制它，并打开 GitHub 添加它的页面。用电脑的名字给它起标题，这样你就能区分它们。这也是让你能通过 SSH 进行 `git push` 的原因。
2. 在你想登录到的电脑上，选择 _Setup > Security > SSH > Allow SSH Logins_，并选择从 GitHub 抓取你的密钥。
3. 当你添加或停用一台电脑时，在你会登录到的那些电脑上选择 _Setup > Security > SSH > Sync SSH Keys from GitHub_（或运行 `omarchy security ssh sync`）。它会添加自那以后发布的密钥，并移除你在 GitHub 上已删除的密钥。你手动添加的密钥不会被动。每个账户都会固定到其 GitHub 账户 ID，所以如果其他人接管了你的用户名，同步会拒绝，而不是让他们的密钥进来。在重命名你自己的账户之后，同步新名字。

要停用一台电脑，或切断一台你已丢失的电脑，选择 _Setup > Security > SSH > Revoke SSH Key on GitHub_（或运行 `omarchy security ssh revoke`）。它会打开 GitHub 上你的密钥页面，并显示这台电脑的指纹，这样你就能删除正确的那一把，然后按步骤 3 同步。如果你删除了 GitHub 账户上的最后一把密钥，同步会拒绝，而不是把你锁在外面，所以请手动从 `~/.ssh/authorized_keys` 中移除它的 `github:` 行。

如果同步账户上的每把密钥都已经有本地 SSH 限制，同步会把它的 GitHub 账户 ID 记录在 `~/.ssh/authorized_keys` 中的 `# omarchy-ssh-sync` 注释里。移除该注释即可在保留你的受限密钥的同时停止同步。

GitHub 会移除一年内没有与它一起使用过的密钥。一台只登录到你的其他电脑的电脑会以这种方式掉线，下一次同步会移除它的访问权限。

## SSH 代理

在带有 TPM 的电脑上，Omarchy 开箱即用地运行一个 SSH 代理：TPM 代理，它持有这台电脑的密钥。你用 `ssh-add` 添加的其他密钥会转到它后面的 OpenSSH 自己的代理上，所以一个代理同时服务两者，并且你每次登录只需输入一次密钥口令。

如果你以前设置了较旧的 gcr 代理，Omarchy 会让它保持原样。选择 _Setup > Security > SSH > Switch SSH to TPM_ 来切换过去，然后注销并重新登录。它会创建这台电脑的密钥，如果 `~/.ssh/config` 把 ssh 发送到 gcr，它会把那一行指向 TPM 代理，并把旧文件保留为 `~/.ssh/config.bak`。每次登录后运行 `ssh-add path/to/private-key` 来解锁一把 gcr 过去从你的钥匙串解锁的密钥。

如果你使用 1Password 做 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行会把 ssh 发送得绕过这台电脑的密钥，而 `omarchy security ssh key` 会这么说。移除那一行以使用 TPM 密钥，或两者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 展示了如何让 TPM 代理也能访问 1Password 的密钥。

## 防火墙

防火墙默认开启并阻止所有入站流量，只有少数例外：

| 允许入站 | 原因 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| Multicast DNS (port 5353) | 让打印机和你网络上的其他设备互相找到彼此。它还会在那里公布你的电脑名称。 |
| Ping, DHCP, and UPnP discovery | UFW 的标准允许项，包括从你的路由器获取一个地址 |
| DNS queries from Docker containers | 仅在 Docker 桥接地址 (172.17.0.1) 处接受，这是电脑自己的解析器，来自 Docker 给其容器的私有地址范围 |

还有两件你可能以为会开放的东西也被锁定了：

- **SSH 是关闭的**，直到你通过 _Setup > Security > SSH > Allow SSH Logins_ 将其开启，它会授权你的 SSH 密钥，关闭密码登录，然后才打开端口 22（速率限制以防暴力破解）。同一菜单中的 _Stop SSH Logins_ 会再次关闭它。
- **Docker 不能意外地向世界开放端口。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 设置来防止你的容器被暴露。

## 你的软件来自哪里

默认情况下，Omarchy 只依赖来自 Arch 自己的 core/extra/multilib 仓库的软件包（ARM 机器上是 Arch Linux ARM 的），以及它自己的 Omarchy Package Repository。你可以从 AUR 安装软件，但基本安装不会。只有少数可选安装，例如第三方浏览器，会从 AUR 拉取。

Omarchy 的分发基础设施（ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare 的 CDN 上，在其 DDoS 防护之后，这使它保持可用。一切都已签名，见[签名密钥](#signing-keys)。

## 转交一台你已经用过的机器

如果你要把你的机器交给其他人，你不必重装它。在 Omarchy 菜单中运行 _Remove > Factory Reset_，输入 `reset` 确认，如果被询问则输入你的驱动器加密密码，然后重启。

这会抹除每个用户账户以及 `/home` 中的一切，丢弃你自安装以来所做的所有软件包和系统更改，并清除机器的身份：网络连接、主机密钥，等等全部。重新启动起来的是首次启动时的设置向导，已准备好让它的新主人输入他们自己的名字和密码，如果驱动器已加密，这也会解锁驱动器。

先要知道三件事：

- 它通过恢复安装程序拍摄的基线[快照](48-system-snapshots.md)来工作，所以它只在从 Omarchy ISO 安装的机器上可用。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上，它会删除你的文件，而在加密的驱动器上，它会更改密码而不重新加密已存在的内容。如果数据是敏感的，在重装并转交机器之前，使用驱动器制造商的安全擦除程序。
- 如果你开启了 Secure Boot，在重置之前[关闭它](#turn-off-secure-boot)。一台为 Secure Boot 而被移到 systemd-boot 的机器会回到它原来的引导加载程序，所以它的下一任主人会从头开始设置 Secure Boot。

## 签名密钥

每个 Omarchy ISO 和软件包都已签名，所以你可以检查你下载的东西就是 Omarchy 发布的东西。所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含它，并且是任何未来密钥变更传达至你的机器的方式。

你可以通过给任何 ISO 发布版的 URL 添加 `.sig` 来找到它的签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 以 `omarchy-cn` 开头，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 让你的电脑在启动引导加载程序（启动 Omarchy 的小小程序）和内核之前，检查它们是否已签名，所以任何被篡改的东西都无法在启动时加载。日常使用你不需要它，但有些游戏需要，像 [Fortnite](23-gaming.md#fortnite)。

它在大多数 Intel 和 AMD PC 上工作，也在带有 TPM 2.0、ARM SMMU 和已签名的 ARM64 内核（`linux-omarchy-efi-signed`，例如受支持的 Snapdragon 笔记本电脑）的 UEFI ARM64 机器上工作。它在 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或没有 TPM 2.0 或 UEFI Secure Boot 密钥管理的 ARM 机器上不可用。ZBook 需要一个与 Secure Boot 冲突的睡眠变通办法。

设置它最简单的方法是 Omarchy 菜单（`Super + Space`）中的 _Setup > Security > Secure Boot_，它会引导你完成下面的一切，并在每次重启后重新打开。如果那个菜单项不在那里，Secure Boot 在这次安装上不可用。下面的步骤是用手做同样的事情。

有几个步骤发生在你的 UEFI 设置中，也就是过去被称为 BIOS 的固件设置屏幕。`systemctl reboot --firmware-setup` 会直接重启进入它。

### 开始之前

知道你会放弃什么：

- Secure Boot 开启时，休眠不能工作。
- 一些较旧的快照无法被恢复。

然后检查以下每一项：

- **Windows with BitLocker？** 在更改你的 UEFI 设置中的任何东西之前，[暂停 BitLocker](#windows-and-bitlocker)。
- **是最新的吗？** 运行 `omarchy update`，如果它要求你重启，那就重启。
- **TPM 2.0 和 IOMMU 开启了吗？** 在你的 UEFI 设置中，开启 **TPM 2.0**，即你电脑中的安全芯片（通常称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它会隔离设备在内存中能访问的内容（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须让你这样做。一些笔记本电脑，例如许多 Razer Blades，不能，因此还不能使用 Secure Boot。
- **还在带有 MBR 磁盘的 Limine 上吗？** 在 Omarchy 能为 Secure Boot 切换到 systemd-boot 之前，持有你的 EFI 系统分区的磁盘必须使用 GPT。如果它发现 MBR (`dos`)，切换会在做出更改之前停止。
- **是哪个引导加载程序？** 运行 `omarchy boot backend`。如果它说 `limine`，你必须使用菜单而不是下面的步骤，因为它会先把你的电脑移到 systemd-boot，即 Secure Boot 需要的引导加载程序。这需要两次重启，且无法撤销。这次移动会删除你较旧的快照，而且 Windows 可能会从启动菜单上掉下去，所以在开始之前确保你电脑自己的启动菜单能启动 Windows。

### 开启 Secure Boot

1. 检查你的电脑是否已准备就绪。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什么都不打印，你已准备就绪。如果它报告一个问题，修复它（见[故障排除](#troubleshooting)）并再次运行检查。

2. 如果你已经设置了 Omarchy Secure Boot 并保留了它的密钥，或者你用 `sbctl` 管理你的密钥，跳到步骤 3。如果你依赖其他自定义 Secure Boot 密钥，在这里停下，并与管理那些密钥的人确认。清除它们可能会让另一个操作系统无法启动。否则，用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，如下表所示清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy 中，注册 Secure Boot 密钥：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，用 `systemctl reboot --firmware-setup` 直接重启进入 UEFI 设置，并在启动 Omarchy 之前把 **Secure Boot** 设为 **Enabled**。在紧接着 **Clear All Secure Boot Keys** 之后的首次启动时，HP 固件可能会抹掉一次新注册的密钥（即使直接进入 UEFI 时也是如此）；如果 UEFI 仍然显示 **Platform Key: Not Enrolled**，在不保存的情况下退出，再注册一次，然后在 UEFI 中启用 **Secure Boot**。在其他型号上，正常重启。

4. 大多数电脑在此之后会自行打开 Secure Boot。如果你的没有，在你的 UEFI 设置中打开它。在 ASUS 主板上，还要把 **OS Type** 设为 **Windows UEFI Mode**。

5. 检查它是否正在工作。每一行都应该说 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，启动进入 Windows 并[重新开启它](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择清除**所有**密钥的选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。菜单名称因型号而异，所以如果你找不到，查一下你电脑的手册。

| 品牌 | 在哪里找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。保持 Custom Mode 开启。如果之后一台带有显卡的台式机在启动时屏幕保持黑屏，把显示器插到主板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 不会清除所有密钥。 |
| **ASUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：把 **Secure Boot Mode** 设为 **Custom**，关闭 **Provision Factory Default Keys**，然后 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，回答否。 |
| **ASRock** | _Security > Secure Boot_：把 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 开启。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动设置更改时它可能要求它的恢复密钥。所以如果你也使用带有 BitLocker 的 Windows，在你设置 Secure Boot 时暂停它。（在这里暂停就足够了。在 Windows 旁边安装 Omarchy 是不一样的：为此，BitLocker 必须被[完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，把你的 48 位恢复密钥保存在这台电脑以外的地方。然后，在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备重新开启 BitLocker 时，从你电脑自己的启动菜单启动 Windows 并在管理员终端中运行这个。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你使用带有 BitLocker 的 Windows，先[暂停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并把 **Secure Boot** 设为 **Disabled**。
3. 回到 Omarchy 中，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，启动进入 Windows 并[重新开启它](#windows-and-bitlocker)。

### 故障排除

| 问题 | 解决方法 |
|---|---|
| 检查提到 DKMS 模块 | DKMS 模块是你的电脑自己构建的驱动程序，Secure Boot 不能加载它们。移除它点名的 `-dkms` 软件包及它在 `/var/lib/dkms` 中留下的文件夹，或把它替换为 Omarchy 的已签名版本，例如为 `nvidia-open-dkms` 使用 `linux-omarchy-nvidia-open`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。已签名的驱动程序需要 `linux-omarchy` 是你唯一的内核，并且没有被拦住不让更新。 |
| TPM 2.0 缺失 | 在你的 UEFI 设置中打开 **TPM 2.0** (Intel PTT 或 AMD fTPM)。如果有 PCR 库设置，选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中打开 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重启。 |
| 注册期间出现 `immutable` 密钥错误 | 你的固件可能只清除了一把密钥。如果你正在用新密钥设置，使用清除**所有** Secure Boot 密钥的选项。 |
| 重启后 `SecureBoot=0` | 在你的 UEFI 设置中打开 **Secure Boot**。在 ASUS 主板上，还要把 **OS Type** 设为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，例如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行上列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误点名内核，用 `sudo pacman -S linux-omarchy` 重新安装它。如果它点名加载程序，运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要在 Omarchy 的文件上使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |
