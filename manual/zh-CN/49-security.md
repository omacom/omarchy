# 安全

Omarchy 对安全极为认真。这注定是一个你可以在_真实世界_中做_真实工作_的操作系统，在那里丢失一台笔记本电脑不能演变成一场安全紧急事件。开箱即用，你无需做任何设置：

- **当前的 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，即标准的 Linux 磁盘加密。如果你的电脑丢失或被盗，你的磁盘密码会保护你的文件。较旧的安装可能是在没有加密的情况下设置的。
- **防火墙已开启。** 除家庭网络需要的一小部分流量外，所有入站流量都会被阻止。参见[防火墙](#the-firewall)。
- **安全修复到得很迅速。** Arch，即 Omarchy 所基于的发行版，是一个滚动发行版，所以任何漏洞的修复在打包完成后立即可用。运行 `omarchy update`，你就能得到它。
- **你的软件来自一份很短的来源列表。** 参见[你的软件来自哪里](#where-your-software-comes-from)。

本章的其余部分讲的是你可以更改的内容：你的密码、机器何时向你索要密码、如何转交一台机器，以及 Secure Boot。关于指纹和 FIDO2 登录，参见[硬件身份验证](38-hardware-authentication.md)。

## 更改你的密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。安装程序让它们保持相同，而 Omarchy 菜单（`Super + Space`）中的 _Update > Password_ 会同时更改两者，所以它们保持相同。它会要求你输入当前的驱动器密码，然后输入新密码，更改驱动器的密码，然后将你的登录密码设置为与之相同。

- 在没有驱动器加密的机器上，它只更改你的登录密码。
- 如果更改被中断，再次运行 _Update > Password_。它会要求输入现在能解锁驱动器的密码，完成更改，并将你的登录密码设置为该密码。
- 要更改另一个加密驱动器的密码，在终端中运行 `omarchy drive password`。

## 无密码 sudo

有时你想让 `sudo` 停止询问，最常见的情形是 AI agent 正在为你做一长段系统工作时。_Setup > Security > Passwordless Sudo_ 会询问允许访问多长时间：**15 分钟**、**1 小时**、**1 天**或**永久**。访问处于活动状态时，顶栏的其他指示器旁会出现一个红色警告图标。点击它或再次运行该命令可关闭访问。你也可以用 `omarchy security passwordless sudo 30` 传入你自己的分钟数（从 1 到 1440），或使用 `omarchy security passwordless sudo permanent`。

限时访问会自动过期，包括在跨过截止时间的挂起恢复后立即过期。重启电脑会提前结束它。永久访问会在重启后保留，并保持启用，直到你将其禁用。

Omarchy 更新可能会提前结束限时访问。如果该命令报告授权或清理错误，请在再次尝试前解决它：出现错误并不意味着无密码访问已关闭。

对这一点要清醒：当它开启时，任何以你的用户身份运行的东西都可以以 root 身份做任何事，无需询问。这正是它的全部意义，也正是它的全部风险。

## 免密码登录

有些机器必须在无人输入磁盘密码的情况下启动：一台远程机器、一台家庭服务器，或一台你已交给 agent 的机器。_Setup > Security > Passwordless Login_ 会把一把能解锁磁盘的密钥放入启动镜像中，所以机器会直接启动到你的桌面，可用于**下一次启动**、**接下来 3 次启动**或**始终**。从睡眠中唤醒时也不再向你索要密码。再次运行它可将其关闭，这会从磁盘中移除该密钥。

当它开启时，加密不再保护机器免受拿到它的人的侵害：密钥随机器一同移动。只在你需要的时间内开启它。（关于此类机器的无人值守安装，参见[无人值守安装](06-unattended-installs.md)。）

## SSH 密钥

每台带有 TPM 的电脑，即自 2016 年以来大多数笔记本电脑内置的安全芯片，都可以拥有一把属于它自己的 SSH 密钥，并与那块芯片绑定。任何秘密信息都不会在你的电脑之间复制，丢失一台笔记本电脑意味着移除一把密钥。运行 `omarchy security ssh key` 可查看这台电脑的公钥。第一次运行时，它会创建一把。

该密钥无需密码短语或提示即可工作，它的文件在任何其他机器上都毫无用处，所以无法被复制出去并在别处使用。在这台电脑上以你的身份运行的程序在运行时仍然可以使用它。TPM 密钥是 ECDSA，而不是 Ed25519，GitHub 和 OpenSSH 都接受它。

没有 TPM 的电脑，例如 Apple Silicon Mac，不会从 Omarchy 得到密钥。自带一把，并使用密码短语。

要在你的电脑之间使用该密钥，用 `gh auth login` 登录，以在 SSH 菜单中显示 Publish 和 Revoke。

1. 在每台电脑上选择 _Setup > Security > SSH > Publish SSH Key to GitHub_，或运行 `omarchy security ssh publish`。如果还没有，它会创建密钥，复制它，并打开 GitHub 用于添加它的页面。用电脑的名称给它命名，这样你就能把它们区分开。这也是让你能通过 SSH 执行 `git push` 的原因。
2. 在你想要登录到的电脑上，选择 _Setup > Security > SSH > Allow SSH Logins_，并选择从 GitHub 获取你的密钥。
3. 当你添加或退役一台电脑时，在你登录到的电脑上选择 _Setup > Security > SSH > Sync SSH Keys from GitHub_（或运行 `omarchy security ssh sync`）。它会添加此后发布的密钥，并移除你已从 GitHub 删除的密钥。你手动添加的密钥不会被动。每个帐户都固定到其 GitHub 帐户 ID 上，所以如果其他人接管了你的用户名，同步会拒绝，而不是让他们的密钥进入。重命名你自己的帐户后，同步新名称。

要退役一台电脑，或切断一台你已丢失的电脑的访问，选择 _Setup > Security > SSH > Revoke SSH Key on GitHub_（或运行 `omarchy security ssh revoke`）。它会打开 GitHub 上你的密钥页面，并显示这台电脑的指纹，这样你就能删除正确的那一把，然后按步骤 3 同步。如果你删除了 GitHub 帐户上的最后一把密钥，同步会拒绝，而不是把你锁在外面，所以请手动从 `~/.ssh/authorized_keys` 中移除它的 `github:` 行。

如果同步帐户上的每把密钥都已有了本地 SSH 限制，同步会将其 GitHub 帐户 ID 记录在 `~/.ssh/authorized_keys` 中的一条 `# omarchy-ssh-sync` 注释中。移除该注释可停止同步，同时保留你受限制的密钥。

GitHub 会移除一年内没有用它用过的密钥。一台只登录到你的其他电脑的电脑会以这种方式掉线，下一次同步会移除它的访问。

## SSH 代理

在带有 TPM 的电脑上，Omarchy 开箱即用地运行一个 SSH 代理：TPM 代理，它持有这台电脑的密钥。你用 `ssh-add` 添加的其他密钥会进入它背后的 OpenSSH 自己的代理，所以一个代理同时服务两者，你每次登录只需输入一次密钥的密码短语。

如果你之前设置了较旧的 gcr 代理，Omarchy 会让它保持不变。选择 _Setup > Security > SSH > Switch SSH to TPM_ 进行迁移，然后注销并重新登录。它会创建这台电脑的密钥，如果 `~/.ssh/config` 将 ssh 发送给 gcr，它会将该行指向 TPM 代理，并将旧文件保留为 `~/.ssh/config.bak`。每次登录后运行 `ssh-add path/to/private-key`，以解锁一把以前由 gcr 从你的钥匙串中解锁的密钥。

如果你将 1Password 用于 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行会让 ssh 绕过这台电脑的密钥，`omarchy security ssh key` 会如此说明。移除该行以使用 TPM 密钥，或保留两者：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 演示了如何让 TPM 代理也能访问 1Password 的密钥。

## 防火墙

防火墙默认开启，并阻止所有入站流量，有几个例外：

| 允许入站 | 原因 |
| --- | --- |
| 端口 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| 组播 DNS（端口 5353） | 让打印机和网络上的其他设备互相找到对方。它也会在那里公布你的电脑的名称。 |
| Ping、DHCP 和 UPnP 发现 | UFW 的标准允许项，包括从你的路由器获取地址 |
| 来自 Docker 容器的 DNS 查询 | 仅在 Docker 桥接地址（172.17.0.1），即电脑自己的解析器处接受，且来自 Docker 给其容器的私有地址范围 |

还有两件事被锁定了，而你可能以为它们是开启的：

- **SSH 关闭**，直到你通过 _Setup > Security > SSH > Allow SSH Logins_ 开启它；它会授权你的 SSH 密钥，关闭密码登录，然后才打开 22 端口（受速率限制以防暴力破解）。同一菜单中的 _Stop SSH Logins_ 会再次将其关闭。
- **Docker 不能意外地向世界打开端口。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 设置来防止你的容器被暴露。

## 你的软件来自哪里

默认情况下，Omarchy 只依赖来自 Arch 自己的 core/extra/multilib 仓库的软件包（在 ARM 机器上是 Arch Linux ARM 的仓库）以及它自己的 Omarchy Package Repository。你可以从 AUR 安装软件，但基础安装不会这样做。只有少数可选安装，例如第三方浏览器，才会从 AUR 拉取。

Omarchy 的分发基础设施（ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare 的 CDN 上，在其 DDoS 防护之后，这使它保持可用。一切都经过签名，参见[签名密钥](#signing-keys)。

## 转交你已经用过的机器

如果你要把机器交给其他人，你不必重新安装它。在 Omarchy 菜单中运行 _Remove > Factory Reset_，输入 `reset` 确认，如果被问到则输入你的驱动器加密密码，然后重启。

这会擦除所有用户帐户和 `/home` 中的一切，丢弃你自安装以来所做的所有软件包和系统更改，并清除机器的身份：网络连接、主机密钥，全部。它重新出现时是首次启动的设置向导，已为它的新主人准备好输入他们自己的名称和密码；如果驱动器已加密，该密码也会解锁驱动器。

先知道这三件事：

- 它通过恢复安装程序拍摄的基准[快照](48-system-snapshots.md)来工作，所以它只在从 Omarchy ISO 安装的机器上可用。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上，它会删除你的文件；在加密的驱动器上，它会在不重新加密原有内容的情况下更改密码。如果数据敏感，请在重新安装并转交机器前使用驱动器制造商的安全擦除过程。
- 如果你开启了 Secure Boot，请在重置前[将其关闭](#turn-off-secure-boot)。为 Secure Boot 移至 systemd-boot 的机器会回到它原来的引导加载程序，所以它的下一位主人从头开始设置 Secure Boot。

## 签名密钥

每个 Omarchy ISO 和软件包都经过签名，所以你可以检查你下载的是 Omarchy 发布的。所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包里也包含它，它也是任何未来的密钥变更到达你的机器的方式。

你可以通过在其 URL 后添加 `.sig` 来找到任何 ISO 版本的签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 以 `omarchy-cn` 开头，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 让你的电脑在启动引导加载程序（启动 Omarchy 的小组程序）和内核前检查它们是否已签名，所以被篡改的任何东西都不能在启动时加载。日常使用你不需要它，但有些游戏需要，像 [Fortnite](23-gaming.md#fortnite)。

它在大多数 Intel 和 AMD PC 上工作，也在带有 TPM 2.0、ARM SMMU 和已签名的 ARM64 内核（`linux-omarchy-efi-signed`，例如受支持的 Snapdragon 笔记本电脑）的 UEFI ARM64 机器上工作。它在 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16 上不可用，也在没有 TPM 2.0 或 UEFI Secure Boot 密钥管理的 ARM 机器上不可用。ZBook 需要一种与 Secure Boot 冲突的睡眠变通方法。

设置它最简单的方式是 Omarchy 菜单（`Super + Space`）中的 _Setup > Security > Secure Boot_，它会引导你完成下面的全部内容，并在每次重启后重新打开。如果该菜单项不存在，则 Secure Boot 在此安装上不可用。下面的步骤是用手做同样的事情。

几个步骤发生在你的 UEFI 设置中，即曾经被称为 BIOS 的固件设置屏幕中。`systemctl reboot --firmware-setup` 会直接重启进入它。

### 开始之前

知道你放弃了什么：

- Secure Boot 开启时，休眠不起作用。
- 一些较旧的快照无法恢复。

然后检查以下每一项：

- **带 BitLocker 的 Windows？** 在更改你的 UEFI 设置中的任何内容前[暂停 BitLocker](#windows-and-bitlocker)。
- **是最新的吗？** 运行 `omarchy update`，如果它要求你则重启。
- **TPM 2.0 和 IOMMU 开启了吗？** 在你的 UEFI 设置中，开启 **TPM 2.0**，即你电脑中的安全芯片（常被称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它会限制设备能在内存中访问什么（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须允许你这样做。一些笔记本电脑，例如许多 Razer Blades，不允许，所以还不能使用 Secure Boot。
- **还在带有 MBR 磁盘的 Limine 上吗？** 在 Omarchy 能为 Secure Boot 切换到 systemd-boot 之前，持有你的 EFI 系统分区的磁盘必须使用 GPT。如果它发现 MBR（`dos`），切换会在做出更改前停止。
- **哪个引导加载程序？** 运行 `omarchy boot backend`。如果它说 `limine`，你必须使用菜单而不是下面的步骤，因为它会先将你的电脑移至 systemd-boot，即 Secure Boot 所需的引导加载程序。这需要两次重启，且不能撤销。此举会删除你的较旧快照，Windows 可能会从启动菜单中掉线，所以在开始前确保你的电脑自己的启动菜单能启动 Windows。

### 开启 Secure Boot

1. 检查你的电脑是否已准备好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什么都不打印，你已准备好。如果它报告一个问题，修复它（参见[故障排除](#troubleshooting)）并再次运行检查。

2. 如果你已设置了 Omarchy Secure Boot 并保留了其密钥，或者你用 `sbctl` 管理你的密钥，跳到步骤 3。如果你依赖其他自定义 Secure Boot 密钥，请到此为止，并向管理那些密钥的人确认。清除它们可能会阻止另一个操作系统启动。否则，用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，按下表清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy 中，注册 Secure Boot 密钥：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，用 `systemctl reboot --firmware-setup` 直接重启进入 UEFI 设置，并在启动 Omarchy 前将 **Secure Boot** 设置为 **Enabled**。在紧接 **Clear All Secure Boot Keys** 后的第一次启动时，HP 固件可能会清掉一次新注册的密钥（即使直接进入 UEFI 时也是如此）；如果 UEFI 仍显示 **Platform Key: Not Enrolled**，不要保存就退出，再注册一次，然后在 UEFI 中启用 **Secure Boot**。在其他型号上，正常重启。

4. 大多数电脑在此之后会自己打开 Secure Boot。如果你的没有，在你的 UEFI 设置中打开它。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。

5. 检查它是否正在工作。每一行都应说 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，启动进入 Windows 并[将其重新开启](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择清除**所有**密钥的选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。菜单名称因型号而异，所以如果你找不到它，请查阅你的电脑手册。

| 品牌 | 在哪里找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。让 Custom Mode 保持开启。在带有 InsydeH2O _Security_ 菜单的型号上（例如 XPS 13 DX13260），将 **Secure Boot** 设置为 **Enabled**，**Select Secure Mode** 设置为 **Audit Mode**，然后在 _Expert Key Management_ 下启用 **Custom Mode**，并将 **Delete all Keys** 设置为 **YES**；接受重启时显示的任何确认码。参见[故障排除](#troubleshooting)。如果此后在带有显卡的台式机上启动时屏幕保持黑色，请将显示器插入主板。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 并不会清除全部密钥。 |
| **ASUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，关闭 **Provision Factory Default Keys**，然后 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，选择否。 |
| **ASRock** | _Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。让 **Enforce Secure Boot** 保持开启。 |

### Windows 与 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动设置更改时，它可能会要求其恢复密钥。所以如果你也将 Windows 与 BitLocker 一起使用，在设置 Secure Boot 时暂停它。（在此处暂停就足够了。与此不同，将 Omarchy 安装在 Windows 旁边：那样做时，BitLocker 必须[完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，将你的 48 位恢复密钥保存在这台电脑之外的某处。然后，在更改任何 UEFI 设置前，在 Windows 中以管理员身份打开终端，并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备好重新开启 BitLocker 时，从你的电脑自己的启动菜单启动 Windows，并在管理员终端中运行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你将 Windows 与 BitLocker 一起使用，先[暂停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并将 **Secure Boot** 设置为 **Disabled**。
3. 回到 Omarchy 中，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，启动进入 Windows 并[将其重新开启](#windows-and-bitlocker)。

### 故障排除

| 问题 | 修复方法 |
|---|---|
| 检查提到了 DKMS 模块 | DKMS 模块是你电脑自己构建的驱动程序，Secure Boot 无法加载它们。移除它点名的 `-dkms` 软件包及其在 `/var/lib/dkms` 中残留的文件夹，或将其替换为 Omarchy 的已签名版本，例如用 `linux-omarchy-nvidia-open` 替换 `nvidia-open-dkms`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。已签名的驱动程序需要 `linux-omarchy` 是你唯一的内核，且不被阻止更新。 |
| TPM 2.0 缺失 | 在你的 UEFI 设置中开启 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 设置，选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重启。 |
| 注册时出现 `immutable` 密钥错误 | 你的固件可能只清除了一个密钥。如果你是用新密钥设置，请使用清除**所有** Secure Boot 密钥的选项。 |
| 设置不断要求你清除密钥，或 UEFI 只提供 **Audit Mode** | 在受影响的 Dell 固件上，清除所有 Secure Boot 密钥并在 UEFI 中选择 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 固件上（_Security_ 标签页），将 **Secure Boot** 设置为 **Enabled**，**Select Secure Mode** 设置为 **Audit Mode**，然后在 _Expert Key Management_ 下将 **Custom Mode** 设置为 **Enabled**，将 **Delete all Keys** 设置为 **YES**，并接受重启时显示的确认码。固件处于 Audit Mode 时，Secure Boot 强制执行保持关闭。启动 Omarchy 并打开 _Setup > Security > Secure Boot_。如果提供，选择 **Re-enroll Secure Boot keys**，然后确认 **Enable Secure Boot now?** 并按照向导的重启指示操作。 |
| 重启后是 `SecureBoot=0` | 在你的 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，例如 `sbctl sign`，对 Omarchy 的启动文件重新签了名。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行上列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误点名的是内核，用 `sudo pacman -S linux-omarchy` 重新安装它。如果它点名的是加载程序，运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要在 Omarchy 的文件上使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |
