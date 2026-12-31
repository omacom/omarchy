# 安全

Omarchy 对安全极其重视。这是一个设计用来在_真实世界_中做_真正的工作_的操作系统，在这里丢失一台笔记本电脑不能演变成一场安全紧急事件。开箱即用，无需你做任何设置：

- **当前的 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，即标准的 Linux 磁盘加密。你的磁盘密码会在电脑丢失或被盗时保护你的文件。较旧的安装可能在设置时没有启用加密。
- **防火墙已开启。** 除家庭网络所需的一小部分外，所有入站流量都会被阻止。参见[防火墙](#the-firewall)。
- **安全修复推送很快。** Arch，也就是 Omarchy 所基于的发行版，是一个滚动发行版，因此任何漏洞的修复在打包完成后即可获得。运行 `omarchy update`，你就能得到它。
- **你的软件来自一份很短的来源列表。** 参见[你的软件来自哪里](#where-your-software-comes-from)。

本章其余部分讲的是你可以更改的内容：你的密码、机器何时向你索要密码、如何把机器转交他人，以及 Secure Boot。有关指纹和 FIDO2 登录，参见[硬件身份验证](38-hardware-authentication.md)。

## 修改你的密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。安装程序会把它们设为相同，而 Omarchy 菜单（`Super + Space`）中的 _Update > Password_ 会同时更改两者，所以它们会保持一致。它会询问当前的驱动器密码，然后询问新密码，更改驱动器的密码，然后把你的登录密码设为与之匹配。

- 在没有驱动器加密的机器上，它只更改你的登录密码。
- 如果更改被中断，再次运行 _Update > Password_。它会询问现在能解锁驱动器的密码，完成更改，并把你的登录密码设为该密码。
- 要更改另一个加密驱动器的密码，在终端中运行 `omarchy drive password`。

## 无密码 sudo

有时你希望 `sudo` 不再询问，最常见的情况是 AI 智能体正在为你做一段很长的系统工作。_Setup > Security > Passwordless Sudo_ 会开启它，而且它会一直保持开启，包括重启之后，直到你关闭它。一个警告图标在大多数主题中是红色的，整段时间内都会坐在顶栏的其他指示器旁边。点击它，或再次运行该命令，即可关闭无密码 sudo。在终端中，它是 `omarchy security passwordless sudo`。

如果该命令报告授权或清理错误，在再次尝试之前先解决它：出现错误并不意味着无密码 sudo 已关闭。

对这一点要清醒：当它开启时，任何以你的用户身份运行的程序都可以不经询问就以 root 身份做任何事。这正是它的全部意义，也是它的全部风险。

## 磁盘锁定

在带有 TPM 2.0 安全芯片的电脑上，_Setup > Security > Disk Lock_ 会把你的加密磁盘绑定到这台电脑。你在启动时仍输入相同的磁盘密码，但它只能与芯片配合起作用，所以有人把磁盘取出来或复制它，也无法仅凭密码打开它。新安装通常会在电脑支持时自行开启它，但对于你自己准备的加密磁盘，它会保持关闭。

开启它会给你一个恢复密钥，除非磁盘已经有一个。把它保存在你的密码管理器中：如果芯片以后被重置或更换，它能打开磁盘。再次选择 Disk Lock 即可关闭它，在把磁盘移到另一台电脑或更换主板之前，你应该这样做。在终端中，`omarchy security tpm` 效果相同。

## 无密码登录

有些机器必须在无人输入磁盘密码的情况下启动：远程机器、家庭服务器，或者你已交给某个智能体的机器。_Setup > Security > Passwordless Login_ 会把一把能解锁磁盘的密钥放进启动镜像中，所以机器会直接启动到你的桌面。从睡眠中唤醒时也不再询问你的密码。它会一直保持开启，顶栏中带有一个警告图标，直到你点击该图标或再次运行它来关闭它，关闭时，它会从磁盘中移除该密钥。

当它开启时，加密不再能保护机器免受拿到它的人的侵害：密钥随它一起走。只在你需要的那段时间里开启它。（有关这类机器的无人值守安装，参见[无人值守安装](06-unattended-installs.md)。）

## SSH 密钥

每台带有 TPM 的电脑，也就是自 2016 年以来大多数笔记本电脑内置的安全芯片，都可以拥有自己的一把 SSH 密钥，并与该芯片绑定。任何秘密都不会在你的电脑之间复制，丢失一台笔记本电脑意味着移除一把密钥。运行 `omarchy security ssh key` 查看这台电脑的公钥。第一次运行时，它会创建一把。

该密钥无需密码短语或提示即可工作，而且它的文件在任何其他机器上都无用，所以它无法被复制出去并在别处使用。以你的身份在这台电脑上运行的程序在运行时仍可使用它。TPM 密钥是 ECDSA，而不是 Ed25519，GitHub 和 OpenSSH 都接受它。

没有 TPM 的电脑，例如 Apple Silicon Mac，不会从 Omarchy 获得密钥。自己带一把，并带密码短语。

要在你的电脑之间使用该密钥，用 `gh auth login` 登录，以在 SSH 菜单中显示 Publish 和 Revoke。

1. 在每台电脑上选择 _Setup > Security > SSH > Publish Key to GitHub_，或运行 `omarchy security ssh publish`。如果还没有密钥，它会创建一把，复制它，并打开 GitHub 的添加页面。用电脑的名称给它命名，这样你就能区分它们。这也能让你通过 SSH 执行 `git push`。
2. 在你希望登录的电脑上，选择 _Setup > Security > SSH > Allow Logins_，然后选择从 GitHub 获取你的密钥。
3. 当你添加或退役一台电脑时，在你要登录的电脑上选择 _Setup > Security > SSH > Sync Keys from GitHub_（或运行 `omarchy security ssh sync`）。它会添加自上次以来发布的密钥，并删除你已从 GitHub 删除的密钥。你手动添加的密钥会保持不变。每个帐户都固定在其 GitHub 帐户 ID 上，所以如果别人以后接管了你的用户名，同步会拒绝，而不是让他们的密钥进来。重命名你自己的帐户后，同步新名称。

要退役一台电脑，或切断一台你已丢失的电脑，选择 _Setup > Security > SSH > Revoke Key on GitHub_（或运行 `omarchy security ssh revoke`）。它会打开 GitHub 的你的密钥页面，并显示这台电脑的指纹，这样你就能删除正确的那一把，然后按步骤 3 同步。如果你删除了 GitHub 帐户上的最后一把密钥，同步会拒绝以免把你锁在外面，所以请手动从 `~/.ssh/authorized_keys` 中删除它的 `github:` 行。

如果同步帐户上的每把密钥都已经有本地 SSH 限制，同步会在 `~/.ssh/authorized_keys` 的 `# omarchy-ssh-sync` 注释中记录其 GitHub 帐户 ID。删除该注释即可在保留你的受限密钥的同时停止同步。

GitHub 会删除一年未曾用于它的密钥。一台只登录到你其他电脑的电脑会以这种方式掉线，下一次同步会移除它的访问权限。

## SSH 智能体

在带有 TPM 的电脑上，Omarchy 开箱即用地运行一个 SSH 智能体：TPM 智能体，它持有这台电脑的密钥。你用 `ssh-add` 添加的其他密钥会转到它后面的 OpenSSH 自己的智能体上，所以一个智能体会同时服务两者，而且你每次登录只需输入一次密钥的密码短语。

如果你以前设置了较旧的 gcr 智能体，Omarchy 会让它保持不变。选择 _Setup > Security > SSH > Switch to TPM_ 进行迁移，然后注销并重新登录。它会创建这台电脑的密钥，而且如果 `~/.ssh/config` 把 ssh 指向 gcr，它会把那一行指向 TPM 智能体，并把旧文件保留为 `~/.ssh/config.bak`。每次登录后运行 `ssh-add path/to/private-key` 来解锁一把过去由 gcr 从你的密钥环中解锁的密钥。

如果你用 1Password 管理 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行会把 ssh 引向这台电脑的密钥之外，而且 `omarchy security ssh key` 会这么说。删除那一行以使用 TPM 密钥，或两者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 演示了如何让 TPM 智能体也能访问 1Password 的密钥。

## 防火墙

防火墙默认开启并阻止所有入站流量，但有几个例外：

| 允许入站 | 原因 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| Multicast DNS (port 5353) | 让打印机和你网络上的其他设备互相找到对方。它也会在那里公布你电脑的名称。 |
| Ping, DHCP, and UPnP discovery | UFW 的标准允许项，包括从你的路由器获取一个地址 |
| DNS queries from Docker containers | 只在 Docker 网桥地址 (172.17.0.1) 处接受，也就是电脑自己的解析器，来自 Docker 给其容器的私有地址范围 |

还有另外两件你可能以为会开放的事被锁定了：

- **SSH 已关闭**，直到你通过 _Setup > Security > SSH > Allow Logins_ 开启它，它会授权你的 SSH 密钥，关闭密码登录，然后才打开端口 22（针对暴力破解进行速率限制）。同一菜单中的 _Stop Logins_ 会再次关闭它。
- **Docker 不能不小心把端口开放给全世界。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 配置来防止你的容器被暴露。

## 你的软件来自哪里

默认情况下，Omarchy 只依赖 Arch 自己的 core/extra/multilib 仓库（在 ARM 机器上是 Arch Linux ARM 的仓库）中的软件包，以及其自己的 Omarchy Package Repository。内置的浏览器和编辑器安装程序也会使用这些仓库。你仍然可以使用 _Install > AUR_ 从 AUR 安装软件。

Omarchy 的分发基础设施（ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare 的 CDN 上，位于其 DDoS 保护之后，这样它就能保持可用。一切都经过签名，参见[签名密钥](#signing-keys)。

## 把你已经用过的机器转交他人

如果你要把你的机器交给别人，你不必重新安装。运行 Omarchy 菜单中的 _Remove > Factory Reset_，输入 `reset` 确认，如果系统询问，输入你的驱动器加密密码，然后重启。

那会清除每个用户帐户和 `/home` 中的一切，丢弃你自安装以来所做的所有软件包和系统更改，并清除机器的身份：网络连接、主机密钥等所有内容。重新启动后出现的是首次启动时的设置向导，它已准备好让新主人输入他们自己的名字和密码，如果驱动器已加密，那个密码也会解锁它。

先要知道三件事：

- 它通过恢复安装程序所做的基准[快照](48-system-snapshots.md)来工作，所以它只在从 Omarchy ISO 安装的机器上可用。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上，它会删除你的文件；在加密的驱动器上，它会在不重新加密现有内容的情况下更改密码。如果数据敏感，在重新安装并交出机器之前，使用驱动器制造商的安全擦除程序。
- 如果你开启了 Secure Boot，在重置之前[关闭它](#turn-off-secure-boot)。为 Secure Boot 而被切换到 systemd-boot 的机器会回到它原来的引导加载程序，所以它的下一位主人要从头开始设置 Secure Boot。

## 签名密钥

每个 Omarchy ISO 和软件包都经过签名，所以你可以确认你下载的就是 Omarchy 发布的。所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含它，它也是未来任何密钥更改到达你的机器的方式。

你可以通过给任何 ISO 发布版的 URL 加上 `.sig` 来找到它的签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 则以 `omarchy-cn` 开头，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 让你的电脑在启动引导加载程序（启动 Omarchy 的那个小程序）和内核之前，检查它们是否已签名，所以在启动时无法加载任何被篡改的东西。日常使用你不需要它，但有些游戏需要，像 [Fortnite](23-gaming.md#fortnite)。

它可在大多数 Intel 和 AMD PC 上工作，也可在带有 TPM 2.0、ARM SMMU 和已签名的 ARM64 内核（`linux-omarchy-efi-signed`，例如受支持的 Snapdragon 笔记本电脑）的 UEFI ARM64 机器上工作。它在 Mac、Raspberry Pi、Steam Deck 上不可用，在没有 TPM 2.0 或 UEFI Secure Boot 密钥管理的 ARM 机器上也不可用。

最简单的设置方法是在 Omarchy 菜单（`Super + Space`）中选择 _Setup > Security > Secure Boot_，它会引导你完成设置，并在每次重启后重新打开。如果那个菜单项不存在，Secure Boot 在这次安装上就不可用。下面的步骤是手动做同一件事。在 MSI 主板上，还要检查[开启 Secure Boot](#turn-on-secure-boot)步骤 4 中的固件预设。

有几个步骤发生在你的 UEFI 设置中，也就是过去称为 BIOS 的固件设置屏幕。`systemctl reboot --firmware-setup` 会直接重启进入它。

### 开始之前

知道你会放弃什么：

- Secure Boot 开启时，休眠无法工作。
- 一些较旧的快照无法恢复。

然后逐项检查这些：

- **与 Windows 一起使用 BitLocker？** 在更改 UEFI 设置中的任何东西之前，[暂停 BitLocker](#windows-and-bitlocker)。
- **是否最新？** 运行 `omarchy update`，如果它要求你重启，那就重启。
- **TPM 2.0 和 IOMMU 已开启？** 在你的 UEFI 设置中，开启 **TPM 2.0**，即你电脑中的安全芯片（常称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它会隔离设备在内存中可访问的范围（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须允许你这样做。有些笔记本电脑，例如许多 Razer Blades，不允许，所以还不能使用 Secure Boot。
- **仍在使用 Limine 且磁盘是 MBR？** 在 Omarchy 能为 Secure Boot 切换到 systemd-boot 之前，承载你的 EFI 系统分区的磁盘必须使用 GPT。如果切换发现 MBR（`dos`），它会在做出任何更改之前停下。
- **哪个引导加载程序？** 运行 `omarchy boot backend`。如果它显示 `limine`，你必须使用菜单而不是下面的步骤，因为它首先会把你的电脑切换到 systemd-boot，也就是 Secure Boot 需要的引导加载程序。这需要重启两次，而且无法撤销。该切换会删除你较旧的快照，而且 Windows 可能会从启动菜单中消失，所以在开始之前，确保你的电脑自己的启动菜单能启动 Windows。

### 开启 Secure Boot

1. 检查你的电脑是否已准备好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什么都不打印，你就准备好了。如果它报告一个问题，修复它（参见[故障排除](#troubleshooting)），然后再次运行检查。

2. 如果你已经设置了 Omarchy Secure Boot 并保留了它的密钥，或者你用 `sbctl` 管理你的密钥，跳到步骤 3。如果你依赖其他自定义 Secure Boot 密钥，停在这里，并向管理那些密钥的人确认。更改它们可能会让另一个操作系统无法启动。否则，用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并按照下面针对你的固件的步骤进入 Setup Mode。保存你的最终更改，并启动 Omarchy。

3. 回到 Omarchy，注册 Secure Boot 密钥：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，用 `systemctl reboot --firmware-setup` 直接重启进入 UEFI 设置，并在启动 Omarchy 之前把 **Secure Boot** 设为 **Enabled**。在 **Clear All Secure Boot Keys** 之后立即首次启动时，HP 固件可能会抹掉一次新注册的密钥（即使直接进入 UEFI 也是如此）；如果 UEFI 仍显示 **Platform Key: Not Enrolled**，不保存就退出，再重新注册一次，然后在 UEFI 中启用 **Secure Boot**。在其他型号上，正常重启。

4. 大多数电脑在此之后会自行开启 Secure Boot。如果你的没有，在你的 UEFI 设置中开启它。在 ASUS 主板上，还要把 **OS Type** 设为 **Windows UEFI Mode**。

   在 MSI 主板上，如果你的 UEFI 设置有 **Secure Boot Preset** 选项，确保它设为 **Maximum Security**，即使 Secure Boot 是自动开启的也是如此。如果你暂停了 BitLocker，在恢复它之前做这件事。**Hardware/OS Compatibility** 预设可能会允许未通过签名检查的启动组件。

5. 检查它是否在工作。每一行都应显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，启动进入 Windows 并[重新开启它](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

使用针对你的固件的步骤进入 Setup Mode。在其他品牌上，选择清除**所有** Secure Boot 密钥的选项。只在那些步骤要求时才选择 **Restore Factory Keys**。避免 **Reset All Keys** 和 **Reset BIOS Defaults**。不同型号的菜单名称各不相同，所以如果你找不到该选项，查看你电脑的手册。

| 品牌 | 在哪里找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。让 Custom Mode 保持开启。在带有 InsydeH2O _Security_ 菜单的型号上（例如 XPS 13 DX13260），把 **Secure Boot** 设为 **Enabled**，把 **Select Secure Mode** 设为 **Audit Mode**，然后在 _Expert Key Management_ 下启用 **Custom Mode**，并把 **Delete all Keys** 设为 **YES**；接受重启时显示的任何确认代码。参见[故障排除](#troubleshooting)。如果之后在带有显卡的台式机上启动时屏幕保持黑色，把显示器插到主板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 不会清除全部密钥。 |
| **ASUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：把 **Secure Boot Mode** 设为 **Custom**，关闭 **Provision Factory Default Keys**，然后 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，回答否。 |
| **ASRock** | _Security > Secure Boot_：把 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（在 OmniBook 上是 _Boot Options_）：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > PK Options_：只删除 **Platform Key (PK)**。删除 PK 时让 **Enforce Secure Boot** 保持原样。避免 **Erase all Secure Boot Settings**，它会让受影响的固件向 Linux 隐藏 Secure Boot 状态。如果你已经擦除了密钥，关闭 **Enforce Secure Boot**，选择 **Restore Secure Boot to Factory Settings**，然后保存并启动一次 Omarchy。回到固件删除 PK，并让 **Enforce Secure Boot** 保持关闭，直到 Omarchy 注册它的密钥。注册并重启后，如果 Secure Boot 仍保持关闭，在 UEFI 中重新开启 **Enforce Secure Boot**。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动配置发生变化时，它可能会索要它的恢复密钥。所以如果你也与 Windows 一起使用 BitLocker，在你设置 Secure Boot 时暂停它。（在这里暂停就足够了。把 Omarchy 安装在 Windows 旁边是另一回事：那样做，BitLocker 必须[完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，把你的 48 位恢复密钥保存在这台电脑以外的地方。然后，在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开一个终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备重新开启 BitLocker 时，从你电脑自己的启动菜单启动 Windows，并在管理员终端中运行这个。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你与 Windows 一起使用 BitLocker，先[暂停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并把 **Secure Boot** 设为 **Disabled**。
3. 回到 Omarchy，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，启动进入 Windows 并[重新开启它](#windows-and-bitlocker)。

### 故障排除

| 问题 | 解决方法 |
|---|---|
| 检查提到 DKMS modules | DKMS 模块是你电脑自己构建的驱动程序，Secure Boot 无法加载它们。删除它指名的 `-dkms` 软件包及其在 `/var/lib/dkms` 中的残留文件夹，或把它换成 Omarchy 的已签名版本，例如用 `linux-omarchy-nvidia-open` 替换 `nvidia-open-dkms`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。已签名的驱动程序需要 `linux-omarchy` 是你唯一的内核，而且不能被阻止更新。 |
| TPM 2.0 缺失 | 在你的 UEFI 设置中开启 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 设置，选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重启。 |
| 注册期间出现 `immutable` 密钥错误 | 一个现有的固件密钥可能在阻止注册。如果你要用新密钥设置，按照[针对你的固件的说明](#clearing-secure-boot-keys)进入 Setup Mode。 |
| 设置不断要求你清除密钥，或 UEFI 只提供 **Audit Mode** | 在受影响的 Dell 固件上，清除所有 Secure Boot 密钥并在 UEFI 中选择 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 固件（_Security_ 选项卡）上，把 **Secure Boot** 设为 **Enabled**，把 **Select Secure Mode** 设为 **Audit Mode**，然后在 _Expert Key Management_ 下把 **Custom Mode** 设为 **Enabled**，把 **Delete all Keys** 设为 **YES**，并接受重启时显示的确认代码。当固件处于 Audit Mode 时，Secure Boot 强制执行会保持关闭。启动 Omarchy 并打开 _Setup > Security > Secure Boot_。如果提供了 **Re-enroll Secure Boot keys**，选择它，然后确认 **Enable Secure Boot now?** 并按照向导的重启指示操作。 |
| 重启后 `SecureBoot=0` | 在你的 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要把 **OS Type** 设为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，例如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行上列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误指名的是内核，用 `sudo pacman -S linux-omarchy` 重新安装它。如果它指名的是加载程序，运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要对 Omarchy 的文件使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |
