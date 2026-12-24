# 安全

Omarchy 对安全极其重视。这本该是一个你可以在_现实世界_里用来做_真正的工作_的操作系统，在这里丢失一台笔记本电脑不能引发安全紧急事件。开箱即用，无需你做任何设置：

- **当前的 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，这是 Linux 的标准磁盘加密。你的磁盘密码会在电脑丢失或被盗时保护你的文件。较旧的安装可能是在没有加密的情况下设置的。
- **防火墙已开启。** 所有传入流量都会被阻止，家庭网络所需的那一点点除外。请参阅[防火墙](#the-firewall)。
- **安全修复推送得很快。** Arch，也就是 Omarchy 所基于的发行版，是一个滚动发行版，所以任何漏洞的修复在打包完成后即可获得。运行 `omarchy update` 你就有了。
- **你的软件来自一小份来源列表。** 请参阅[你的软件来自哪里](#where-your-software-comes-from)。

本章其余部分讲的是你可以更改的内容：你的密码、机器何时向你索要密码、如何把一台机器转交他人，以及 Secure Boot。关于指纹和 FIDO2 登录，请参阅[硬件认证](38-hardware-authentication.md)。

## 更改你的密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。初始设置会让它们相同，而 Omarchy 菜单（`Super + Space`）中的 _Update > Password_ 会同时更改两者，所以它们保持相同。它会先询问当前的驱动器密码，然后询问新密码，更改驱动器的密码，然后把你的登录密码设为与之匹配。

- 在没有驱动器加密的机器上，它只更改你的登录密码。
- 如果更改中途被打断，请再次运行 _Update > Password_。它会询问当前能解锁驱动器的密码，完成更改，并把你的登录密码设为该密码。
- 要更改另一块加密驱动器的密码，请在终端中运行 `omarchy drive password`。

## 免密码 sudo

有时你想让 `sudo` 不再询问，最常见的是当一个 AI agent 正在为你做一长段系统工作时。_Setup > Security > Passwordless Sudo_ 会开启它，而且它会一直保持开启，即使重启后也是如此，直到你将其关闭。只要它开着，顶部栏的其他指示器旁就会有一个红色警告图标。点击它，或者再次运行该命令，就可以关闭免密码 sudo。从终端运行的话，命令是 `omarchy security passwordless sudo`。

如果该命令报告了授权或清理错误，请在再次尝试前先解决它：出现错误并不意味着免密码 sudo 已经关闭。

对这一点要清醒：只要它开着，任何以你的用户身份运行的程序都可以不经询问就以 root 身份做任何事。这正是它的全部意义，也正是它的全部风险。

## 磁盘锁定

在一台带有 TPM 2.0 安全芯片的电脑上，_Setup > Security > Disk Lock_ 会把你的加密磁盘与这台电脑绑定。你在启动时仍输入相同的磁盘密码，但它只能与芯片配合工作，所以有人把磁盘取出或复制走后，无法仅凭密码打开它。新的安装通常会在电脑支持时自行开启这一功能，但对于你自己准备的加密磁盘，它会保持关闭。

开启它会给你一个恢复密钥，除非磁盘已经有一个。请把它保存在你的密码管理器里：如果芯片被重置或更换，它可以打开磁盘。再次选择 Disk Lock 可以将其关闭，在把磁盘移到另一台电脑或更换主板之前，你应该这样做。在终端中，`omarchy security tpm` 做的是同一件事。

## 免密码登录

有些机器启动时旁边没有人输入磁盘密码：一台远程机器、一台家用服务器，或者一台你交给 agent 的机器。_Setup > Security > Passwordless Login_ 会把一个解锁磁盘的密钥放进启动映像里，所以机器会直接启动到你的桌面。从睡眠中唤醒时也不再向你索要密码。它会一直保持开启，顶部栏会有一个红色警告图标，直到你点击该图标或再次运行它来将其关闭，那样会从磁盘上移除密钥。

只要它开着，加密就不再能保护机器免受拿到它的人的侵害：密钥会随机器一起走。只在你需要的时间里开启它。（对于这类机器的无人值守安装，请参阅[无人值守安装](06-unattended-installs.md)。）

## SSH 密钥

每台带有 TPM 的电脑——也就是 2016 年以来大多数笔记本电脑内置的安全芯片——都可以拥有一个属于自己的 SSH 密钥，并与该芯片绑定。任何秘密都不会在你的电脑之间复制，丢失一台笔记本电脑就意味着移除一个密钥。运行 `omarchy security ssh key` 可以查看这台电脑的公钥。第一次运行时，它会创建一个。

该密钥无需口令或提示即可工作，而且它的文件在任何其他机器上都毫无用处，所以它无法被复制出去并在别处使用。在这台电脑上以你的身份运行的程序在运行时仍然可以使用它。TPM 密钥是 ECDSA，而不是 Ed25519，GitHub 和 OpenSSH 都接受它。

没有 TPM 的电脑，例如 Apple Silicon Mac，不会从 Omarchy 获得密钥。请自带密钥，并设置口令。

要在你的电脑之间使用该密钥，请用 `gh auth login` 登录，以在 SSH 菜单中显示 Publish 和 Revoke。

1. 在每台电脑上选择 _Setup > Security > SSH > Publish SSH Key to GitHub_，或运行 `omarchy security ssh publish`。如果还没有密钥，它会创建一个，复制它，并打开 GitHub 的添加页面。用电脑的名称给它命名，这样你就能把它们区分开。这也是让你能通过 SSH 进行 `git push` 的原因。
2. 在一台你想登录进去的电脑上，选择 _Setup > Security > SSH > Allow SSH Logins_，然后选择从 GitHub 获取你的密钥。
3. 当你添加或退役一台电脑时，在那些你登录进去的电脑上选择 _Setup > Security > SSH > Sync SSH Keys from GitHub_（或运行 `omarchy security ssh sync`）。它会添加此后发布的密钥，并移除你已从 GitHub 删除的密钥。你手动添加的密钥不会被动。每个账户都会固定到其 GitHub 账户 ID，所以如果其他人接管了你的用户名，同步会拒绝，而不是让他们的密钥进来。在你重命名自己的账户后，请同步新名称。

要退役一台电脑，或切断一台你已丢失的电脑，请选择 _Setup > Security > SSH > Revoke SSH Key on GitHub_（或运行 `omarchy security ssh revoke`）。它会打开 GitHub 上的你的密钥页面，并显示这台电脑的指纹，这样你就可以删除正确的那一个，然后按步骤 3 同步。如果你删除了 GitHub 账户上的最后一个密钥，同步会拒绝而不是把你锁在外面，所以请手动从 `~/.ssh/authorized_keys` 中移除它的 `github:` 行。

如果一个已同步账户上的每个密钥都已经有了本地 SSH 限制，同步会在 `~/.ssh/authorized_keys` 中的一条 `# omarchy-ssh-sync` 注释里记录其 GitHub 账户 ID。移除该注释即可在保留受限密钥的同时停止同步。

GitHub 会移除一年内未与其一起使用过的密钥。一台只登录到你其他电脑的机器会以这种方式掉落，下一次同步会移除它的访问权限。

## SSH agent

在一台带有 TPM 的电脑上，Omarchy 开箱即用地运行一个 SSH agent：TPM agent，它持有这台电脑的密钥。你用 `ssh-add` 添加的其他密钥会进入它背后的 OpenSSH 自己的 agent，所以一个 agent 同时服务两者，你每次登录只需输入一次某个密钥的口令。

如果你之前设置过较旧的 gcr agent，Omarchy 没有动它。选择 _Setup > Security > SSH > Switch SSH to TPM_ 即可切换过去，然后注销并重新登录。它会创建这台电脑的密钥，如果 `~/.ssh/config` 把 ssh 发送到 gcr，它会把那一行指向 TPM agent，并把旧文件保留为 `~/.ssh/config.bak`。每次登录后运行 `ssh-add path/to/private-key`，以解锁一个 gcr 过去从你的密钥环中解锁的密钥。

如果你将 1Password 用于 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行会把 ssh 发送得绕过这台电脑的密钥，`omarchy security ssh key` 会这么告诉你。移除那一行就可以使用 TPM 密钥，或者两者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 展示了如何让 TPM agent 也能接触到 1Password 的密钥。

## 防火墙

防火墙默认开启并阻止所有传入流量，只有少数例外：

| 允许进入 | 原因 |
| --- | --- |
| 端口 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| 组播 DNS（端口 5353） | 让打印机和网络上的其他设备互相找到对方。它还会在那里公布你的电脑名称。 |
| Ping、DHCP 和 UPnP 发现 | UFW 的标准允许项，包括从你的路由器获取地址 |
| 来自 Docker 容器的 DNS 查询 | 仅在 Docker 网桥地址 (172.17.0.1) 接受，也就是电脑自己的解析器，来源是 Docker 给其容器的私有地址范围 |

另外还有两件事被锁定了，你可能以为它们是开启的：

- **SSH 是关闭的**，直到你通过 _Setup > Security > SSH > Allow SSH Logins_ 将其开启，那会授权你的 SSH 密钥，关闭密码登录，然后才打开 22 端口（有速率限制以防暴力破解）。同一菜单中的 _Stop SSH Logins_ 会再次将其关闭。
- **Docker 不能不小心把端口向世界开放。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 设置来防止你的容器被暴露。

## 你的软件来自哪里

默认情况下，Omarchy 只依赖来自 Arch 自己的 core/extra/multilib 仓库的软件包（在 ARM 机器上是 Arch Linux ARM 的），以及它自己的 Omarchy Package Repository。你可以从 AUR 安装软件，但基础安装不会这样做。只有少数可选安装，比如第三方浏览器，才会从 AUR 拉取。

Omarchy 的分发基础设施（ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare 的 CDN 上，在其 DDoS 防护之后，这让它保持可用。一切都经过签名，请参阅[签名密钥](#signing-keys)。

## 转交一台你已经用过的机器

如果你要把机器交给其他人，你不必重新安装它。在 Omarchy 菜单中运行 _Remove > Factory Reset_，输入 `reset` 确认，如果有询问则输入你的驱动器加密密码，然后重启。

那样会抹除每个用户账户和 `/home` 中的一切，丢弃你自安装以来所做的所有软件包和系统更改，并清除机器的身份信息：网络连接、主机密钥等等。重新启动后出现的是首次启动时的设置向导，准备好让新主人输入他们自己的姓名和密码，如果驱动器已加密，那个密码也会解锁驱动器。

先要知道三件事：

- 它的工作原理是恢复安装程序拍摄的基线[快照](48-system-snapshots.md)，所以它只在从 Omarchy ISO 安装的机器上可用。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上，它会删除你的文件，在已加密的驱动器上，它会更改密码而不重新加密已有内容。如果数据敏感，请在重新安装并转交机器之前，使用驱动器制造商的安全擦除程序。
- 如果你开启了 Secure Boot，请在重置前[将其关闭](#turn-off-secure-boot)。一台为 Secure Boot 而被移至 systemd-boot 的机器会回到它原来的引导加载程序，所以它的下一位主人会从一开始设置 Secure Boot。

## 签名密钥

每个 Omarchy ISO 和软件包都经过签名，所以你可以检查你下载的内容是否就是 Omarchy 发布的内容。所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含它，它也是任何未来的密钥变更到达你的机器的方式。

你可以通过给任何 ISO 发布版的 URL 加上 `.sig` 来找到它的签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 以 `omarchy-cn` 开头，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 会让你的电脑在启动引导加载程序（启动 Omarchy 的那个小程序）和内核之前，检查它们是否已签名，所以任何被篡改的东西都无法在启动时加载。日常使用你不需要它，但有些游戏需要，例如 [Fortnite](23-gaming.md#fortnite)。

它在大多数 Intel 和 AMD PC 上工作，也在带有 TPM 2.0、ARM SMMU 和已签名的 ARM64 内核（`linux-omarchy-efi-signed`，例如受支持的 Snapdragon 笔记本电脑）的 UEFI ARM64 机器上工作。它在 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16 上不可用，在没有 TPM 2.0 或 UEFI Secure Boot 密钥管理的 ARM 机器上也不可用。ZBook 需要一个与 Secure Boot 冲突的睡眠变通方法。

最简单的设置方法是在 Omarchy 菜单（`Super + Space`）中选择 _Setup > Security > Secure Boot_，它会引导你完成设置，并在每次重启后重新打开。如果没有那个菜单项，说明这次安装上 Secure Boot 不可用。下面的步骤是手动做同一件事。在 MSI 主板上，还请检查[开启 Secure Boot](#turn-on-secure-boot) 步骤 4 中的固件预设。

有几个步骤发生在你的 UEFI 设置中，也就是过去被称为 BIOS 的固件设置屏幕。`systemctl reboot --firmware-setup` 会直接重启进入它。

### 开始之前

要知道你会放弃什么：

- Secure Boot 开启时，休眠无法工作。
- 一些较旧的快照无法恢复。

然后逐项检查这些：

- **带有 BitLocker 的 Windows？** 在更改 UEFI 设置中的任何东西之前，[暂停 BitLocker](#windows-and-bitlocker)。
- **是最新的吗？** 运行 `omarchy update`，如果它要求你重启，那就重启。
- **TPM 2.0 和 IOMMU 开启了吗？** 在你的 UEFI 设置中，开启 **TPM 2.0**——你电脑里的安全芯片（通常称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**——它能隔离设备在内存中可以触及的范围（Intel VT-d 或 AMD-Vi）。
- **你可以清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须允许你这样做。有些笔记本电脑，例如许多 Razer Blade，不允许，也就还不能使用 Secure Boot。
- **仍在使用 Limine 且磁盘是 MBR？** 在 Omarchy 能为 Secure Boot 切换到 systemd-boot 之前，承载你的 EFI 系统分区的磁盘必须使用 GPT。如果切换发现是 MBR (`dos`)，它会在做出任何更改之前停下来。
- **用的是哪个引导加载程序？** 运行 `omarchy boot backend`。如果它说是 `limine`，你必须使用菜单而不是下面的步骤，因为它会先把你的电脑移到 systemd-boot，也就是 Secure Boot 需要的引导加载程序。那需要重启两次，而且无法撤销。这一移动会删除你的较旧快照，Windows 可能会从启动菜单中消失，所以在开始之前，确保你的电脑自己的启动菜单可以启动 Windows。

### 开启 Secure Boot

1. 检查你的电脑是否已准备好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什么都不打印，说明你已准备好。如果它报告了问题，请修复它（请参阅[故障排除](#troubleshooting)），然后再次运行检查。

2. 如果你已经设置过 Omarchy Secure Boot 并保留了它的密钥，或者你用 `sbctl` 管理你的密钥，请跳到步骤 3。如果你依赖其他自定义 Secure Boot 密钥，请到此为止，并咨询管理那些密钥的人。清除它们可能会让另一个操作系统无法启动。否则，用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，按下表所示清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy 后，注册 Secure Boot 密钥：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，用 `systemctl reboot --firmware-setup` 直接重启进入 UEFI 设置，并在启动 Omarchy 之前把 **Secure Boot** 设为 **Enabled**。在紧接着 **Clear All Secure Boot Keys** 之后的首次启动时，HP 固件可能会抹除一次新注册的密钥（即使直接进入 UEFI 也是如此）；如果 UEFI 仍显示 **Platform Key: Not Enrolled**，请不保存地退出，再注册一次，然后在 UEFI 中启用 **Secure Boot**。在其他型号上，正常重启即可。

4. 大多数电脑在此之后会自行开启 Secure Boot。如果你的没有，请在 UEFI 设置中开启它。在 ASUS 主板上，还要把 **OS Type** 设为 **Windows UEFI Mode**。

   在 MSI 主板上，如果你的 UEFI 设置中有 **Secure Boot Preset** 选项，请确保它设为 **Maximum Security**，即使 Secure Boot 自动开启了也是如此。如果你暂停了 BitLocker，请在恢复 BitLocker 之前做这件事。**Hardware/OS Compatibility** 预设可能会允许未通过签名检查的启动组件。

5. 检查它是否在工作。每一行都应该显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，请启动进入 Windows 并[将其重新开启](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择清除**所有**密钥的那个选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。不同型号的菜单名称各异，所以如果你找不到，请查看你的电脑手册。

| 品牌 | 在哪里找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。保持 Custom Mode 开启。在带有 InsydeH2O _Security_ 菜单的型号（例如 XPS 13 DX13260）上，把 **Secure Boot** 设为 **Enabled**，把 **Select Secure Mode** 设为 **Audit Mode**，然后在 _Expert Key Management_ 下启用 **Custom Mode** 并把 **Delete all Keys** 设为 **YES**；接受重启时显示的任何确认代码。请参阅[故障排除](#troubleshooting)。如果之后一台带显卡的台式机在启动时屏幕保持黑屏，请把显示器插到主板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 并不会清除全部密钥。 |
| **ASUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：把 **Secure Boot Mode** 设为 **Custom**，关闭 **Provision Factory Default Keys**，然后 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Reset to Setup Mode_。如果它提议 **Reset without saving**，请回答否。 |
| **ASRock** | _Security > Secure Boot_：把 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 开启。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动设置发生变化时，它可能会要求提供恢复密钥。所以，如果你同时使用带有 BitLocker 的 Windows，请在设置 Secure Boot 时暂停它。（在这里暂停就足够了。把 Omarchy 安装在 Windows 旁边是另一回事：那样做，BitLocker 必须[完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，把你的 48 位恢复密钥保存在这台电脑之外的某个地方。然后，在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开一个终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备好重新开启 BitLocker 时，请从你的电脑自己的启动菜单启动 Windows，并在管理员终端中运行这个。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你使用带有 BitLocker 的 Windows，请先[暂停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并把 **Secure Boot** 设为 **Disabled**。
3. 回到 Omarchy 后，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，请启动进入 Windows 并[将其重新开启](#windows-and-bitlocker)。

### 故障排除

| 问题 | 修复 |
|---|---|
| 检查提到了 DKMS 模块 | DKMS 模块是你的电脑自己构建的驱动程序，Secure Boot 无法加载它们。移除它命名的那个 `-dkms` 软件包及其在 `/var/lib/dkms` 中的残留文件夹，或者用 Omarchy 的已签名版本替换它，例如为 `nvidia-open-dkms` 使用 `linux-omarchy-nvidia-open`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。已签名的驱动程序需要 `linux-omarchy` 是你唯一的内核，且不被阻止更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 设置中开启 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 设置，请选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重启。 |
| 注册期间出现 `immutable` 密钥错误 | 你的固件可能只清除了一个密钥。如果你正在用新密钥设置，请使用清除**所有** Secure Boot 密钥的那个选项。 |
| 设置不断要求你清除密钥，或 UEFI 只提供 **Audit Mode** | 在受影响的 Dell 固件上，清除所有 Secure Boot 密钥并在 UEFI 中选择 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 固件（_Security_ 选项卡）上，把 **Secure Boot** 设为 **Enabled**，把 **Select Secure Mode** 设为 **Audit Mode**，然后在 _Expert Key Management_ 下把 **Custom Mode** 设为 **Enabled** 并把 **Delete all Keys** 设为 **YES**，并接受重启时显示的确认代码。固件处于 Audit Mode 时，Secure Boot 强制执行保持关闭。启动 Omarchy 并打开 _Setup > Security > Secure Boot_。如果有提供，请选择 **Re-enroll Secure Boot keys**，然后确认 **Enable Secure Boot now?** 并按照向导的重启说明操作。 |
| 重启后出现 `SecureBoot=0` | 在你的 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要把 **OS Type** 设为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，例如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行上列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误点名的是内核，请用 `sudo pacman -S linux-omarchy` 重新安装它。如果它点名的是加载器，请运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要在 Omarchy 的文件上使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 请先[关闭 Secure Boot](#turn-off-secure-boot)。 |
