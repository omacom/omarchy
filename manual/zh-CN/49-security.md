# 安全

Omarchy 对安全极为重视。这是一套可以在_现实世界_中用来做_真正的工作_的操作系统，即使丢失笔记本电脑也不能引发安全紧急事件。开箱即用，无需你做任何设置：

- **当前 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，这是标准的 Linux 磁盘加密。磁盘密码可在电脑丢失或被盗时保护你的文件。较旧的安装可能是在没有加密的情况下设置的。
- **防火墙已开启。** 除家庭网络需要的一小部分流量外，所有入站流量都被阻止。参见[防火墙](#the-firewall)。
- **安全修复推送迅速。** Arch 是 Omarchy 所基于的发行版，它是一个滚动发行版，因此任何漏洞的修复在打包完成后即可获得。运行 `omarchy update` 即可拥有它。
- **你的软件来自一份简短的来源列表。** 参见[你的软件来自何处](#where-your-software-comes-from)。

本章其余部分讲的是你可以更改的内容：你的密码、机器何时要求输入密码、如何将机器转交他人，以及 Secure Boot。有关指纹和 FIDO2 登录，请参见[硬件认证](38-hardware-authentication.md)。

## 更改你的密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。设置时会让它们保持一致，Omarchy 菜单（`Super + Space`）中的 _Update > Password_ 会同时更改这两个密码，因此它们始终保持一致。它会要求输入当前的驱动器密码，然后输入新密码，更改驱动器的密码，然后将你的登录密码设置为相同的值。

- 在没有驱动器加密的机器上，它只更改你的登录密码。
- 如果更改被中断，请再次运行 _Update > Password_。它会要求输入现在能解锁驱动器的密码，完成更改，并将你的登录密码设置为该密码。
- 要更改另一个加密驱动器的密码，请在终端中运行 `omarchy drive password`。

## 无密码 sudo

有时你会希望 `sudo` 不再询问密码，最常见的情况是 AI agent 正在为你长时间执行系统工作。_Setup > Security > Passwordless Sudo_ 会开启此功能，而且它会一直保持开启，包括重启之后，直到你将其关闭。红色警告图标会一直显示在顶栏的其他指示器旁边。点击它，或再次运行该命令，即可关闭无密码 sudo。在终端中，命令是 `omarchy security passwordless sudo`。

如果该命令报告授权或清理错误，请先解决该错误再重试：出现错误并不意味着无密码 sudo 已关闭。

对这一点要清醒：当它开启时，任何以你的用户身份运行的程序都可以不经询问就以 root 身份做任何事。这正是它的全部意义，也是它的全部风险。

## 磁盘锁定

在配备 TPM 2.0 安全芯片的电脑上，_Setup > Security > Disk Lock_ 会将你的加密磁盘与这台电脑绑定。你仍然在启动时输入相同的磁盘密码，但它只能与芯片配合使用，因此有人即使取出磁盘或复制磁盘，也无法仅凭密码打开它。新安装通常会在电脑支持时自动开启此功能，但对于你自己准备的加密磁盘，它会保持关闭。

开启它时，你会获得一个恢复密钥，除非磁盘已经有一个。将其保存在你的密码管理器中：如果芯片以后被重置或更换，它可以打开磁盘。再次选择 Disk Lock 即可将其关闭，在将磁盘移至另一台电脑或更换主板之前，你应该这样做。在终端中，`omarchy security tpm` 的作用相同。

## 无密码登录

有些机器启动时旁边不能有人输入磁盘密码：远程机器、家庭服务器，或你已交给 agent 的机器。_Setup > Security > Passwordless Login_ 会将一个用于解锁磁盘的密钥放入启动映像中，因此机器会直接启动到你的桌面。从睡眠中唤醒时也不再要求输入你的密码。它会一直保持开启，顶栏中会有一个红色警告图标，直到你点击该图标或再次运行它将其关闭，这会从磁盘中删除该密钥。

当它开启时，加密不再能保护机器免受拿到它的人的侵害：密钥会随机器一起移动。只在你需要的时间内开启它。（有关此类机器的无人值守安装，请参见[无人值守安装](06-unattended-installs.md)。）

## SSH 密钥

每台配备 TPM（自 2016 年以来大多数笔记本电脑内置的安全芯片）的电脑都可以拥有自己绑定到该芯片的 SSH 密钥。任何秘密都不会在你的电脑之间复制，丢失一台笔记本电脑意味着只需删除一个密钥。运行 `omarchy security ssh key` 可查看这台电脑的公钥。第一次运行时，它会创建一个。

该密钥无需密码短语或提示即可工作，其文件在任何其他机器上都毫无用处，因此无法被复制走并在别处使用。在这台电脑上以你的身份运行的程序在运行时仍可使用它。TPM 密钥是 ECDSA，而不是 Ed25519，GitHub 和 OpenSSH 都接受它。

没有 TPM 的电脑，例如 Apple Silicon Mac，不会从 Omarchy 获得密钥。请自备一个，并设置密码短语。

要在你的电脑之间使用该密钥，请用 `gh auth login` 登录，以便在 SSH 菜单中显示 Publish 和 Revoke。

1. 在每台电脑上选择 _Setup > Security > SSH > Publish Key to GitHub_，或运行 `omarchy security ssh publish`。如果尚不存在密钥，它会创建一个，复制它，并打开 GitHub 的添加页面。用电脑的名称为它命名，这样你就能区分它们。这也是让你能通过 SSH 执行 `git push` 的方式。
2. 在你想要登录到的电脑上，选择 _Setup > Security > SSH > Allow Logins_，并选择从 GitHub 获取你的密钥。
3. 当你添加或淘汰一台电脑时，在你登录到的电脑上选择 _Setup > Security > SSH > Sync Keys from GitHub_（或运行 `omarchy security ssh sync`）。它会添加自上次以来发布的密钥，并删除你已从 GitHub 删除的密钥。你手动添加的密钥不会被动。每个账户都会固定到其 GitHub 账户 ID，因此如果将来有人接管了你的用户名，sync 会拒绝同步，而不是让他们的密钥进入。在重命名你自己的账户后，同步新名称。

要淘汰一台电脑，或切断一台你已丢失的电脑，请选择 _Setup > Security > SSH > Revoke Key on GitHub_（或运行 `omarchy security ssh revoke`）。它会打开 GitHub 上你的密钥页面，并显示这台电脑的指纹，以便你删除正确的那个，然后按步骤 3 同步。如果你删除了 GitHub 账户上的最后一个密钥，sync 会拒绝操作而不是把你锁在外面，因此请手动从 `~/.ssh/authorized_keys` 中删除它的 `github:` 行。

如果同步账户上的每个密钥都已具有本地 SSH 限制，sync 会在 `~/.ssh/authorized_keys` 中的 `# omarchy-ssh-sync` 注释中记录其 GitHub 账户 ID。删除该注释即可在保留受限密钥的同时停止同步。

GitHub 会删除一年未曾用于它的密钥。一台只登录到你其他电脑的电脑会以这种方式掉线，下一次 sync 会删除它的访问权限。

## SSH agent

在配备 TPM 的电脑上，Omarchy 开箱即用地运行一个 SSH agent：TPM agent，它持有这台电脑的密钥。你用 `ssh-add` 添加的其他密钥会转到它后面的 OpenSSH 自己的 agent，因此一个 agent 同时服务两者，而且你每次登录只需输入一次密钥的密码短语。

如果你以前设置过较旧的 gcr agent，Omarchy 不会动它。选择 _Setup > Security > SSH > Switch to TPM_ 进行切换，然后注销并重新登录。它会创建这台电脑的密钥，如果 `~/.ssh/config` 将 ssh 发送到 gcr，它会将该行指向 TPM agent，并将旧文件保留为 `~/.ssh/config.bak`。每次登录后运行 `ssh-add path/to/private-key`，以解锁 gcr 以前从你的密钥环中解锁的密钥。

如果你将 1Password 用于 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行会将 ssh 发送到这台电脑的密钥之外，`omarchy security ssh key` 会告知这一点。删除该行以使用 TPM 密钥，或同时保留两者：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 演示了如何让 TPM agent 也能访问 1Password 的密钥。

## 防火墙

防火墙默认开启并阻止所有入站流量，只有少数例外：

| 允许入站 | 原因 |
| --- | --- |
| 端口 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| 多播 DNS（端口 5353） | 让打印机和网络上的其他设备能相互找到。它还会在那里公布你的电脑名称。 |
| Ping、DHCP 和 UPnP 发现 | UFW 的标准允许项，包括从你的路由器获取地址 |
| 来自 Docker 容器的 DNS 查询 | 仅在 Docker 网桥地址 (172.17.0.1) 接受，即电脑自己的解析器，来自 Docker 给予其容器的私有地址范围 |

还有两件事被锁定了，而你可能以为它们是开放的：

- **SSH 处于关闭状态**，直到你通过 _Setup > Security > SSH > Allow Logins_ 开启它，该操作会授权你的 SSH 密钥，关闭密码登录，然后才打开端口 22（针对暴力破解进行速率限制）。同一菜单中的 _Stop Logins_ 会再次将其关闭。
- **Docker 无法意外地向外界打开端口。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 设置来防止你的容器暴露。

## 你的软件来自何处

默认情况下，Omarchy 仅依赖来自 Arch 自己的 core/extra/multilib 仓库（在 ARM 机器上是 Arch Linux ARM 的仓库）和它自己的 Omarchy Package Repository 的软件包。你可以从 AUR 安装软件，但基本安装不会这样做。只有少数可选安装，例如第三方浏览器，会从 AUR 拉取。

Omarchy 的分发基础设施（ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare 的 CDN 上，位于其 DDoS 防护之后，这使它保持可用。一切都经过签名，参见[签名密钥](#signing-keys)。

## 转交一台你已经用过的机器

如果你要将机器交给其他人，你不必重新安装它。在 Omarchy 菜单中运行 _Remove > Factory Reset_，输入 `reset` 进行确认，如有要求则输入你的驱动器加密密码，然后重启。

这会抹除每个用户账户和 `/home` 中的一切，丢弃你自安装以来所做的所有软件包和系统更改，并清除机器的身份：网络连接、主机密钥等等。重新启动后出现的是首次启动时的设置向导，准备让它的新主人输入自己的姓名和密码，如果驱动器已加密，这也会解锁驱动器。

先要知道三件事：

- 它通过恢复安装程序拍摄的基线[快照](48-system-snapshots.md)来工作，因此它仅适用于从 Omarchy ISO 安装的机器。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上它会删除你的文件，在加密的驱动器上它会更改密码而不重新加密已存在的内容。如果数据敏感，请在重新安装并转交机器之前使用驱动器制造商的安全擦除程序。
- 如果你开启了 Secure Boot，请在重置之前[将其关闭](#turn-off-secure-boot)。已为 Secure Boot 切换到 systemd-boot 的机器会回到其原始引导加载程序，因此它的下一任主人会从头设置 Secure Boot。

## 签名密钥

每个 Omarchy ISO 和软件包都经过签名，因此你可以检查你下载的内容是否就是 Omarchy 发布的内容。所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含它，它也是任何未来的密钥更改到达你的机器的方式。

你可以通过在其 URL 后添加 `.sig` 来找到任何 ISO 发行版的签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 以 `omarchy-cn` 开头，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 使你的电脑在启动引导加载程序（启动 Omarchy 的小小程）和内核之前检查它们是否已签名，因此任何被篡改的内容都无法在启动时加载。日常使用并不需要它，但有些游戏需要，例如 [Fortnite](23-gaming.md#fortnite)。

它在大多数 Intel 和 AMD PC 上工作，也在具有 TPM 2.0、ARM SMMU 和已签名的 ARM64 内核（`linux-omarchy-efi-signed`，例如受支持的 Snapdragon 笔记本电脑）的 UEFI ARM64 机器上工作。它在 Mac、Raspberry Pi、Steam Deck 上，或在没有 TPM 2.0 或 UEFI Secure Boot 密钥管理的 ARM 机器上不可用。

最简单的设置方法是在 Omarchy 菜单（`Super + Space`）中选择 _Setup > Security > Secure Boot_，它会引导你完成设置，并在每次重启后重新打开。如果该菜单项不存在，则 Secure Boot 在此安装上不可用。下面的步骤是手动做同一件事。在 MSI 主板上，还要检查[开启 Secure Boot](#turn-on-secure-boot)步骤 4 中的固件预设。

有几个步骤发生在你的 UEFI 设置中，即过去称为 BIOS 的固件设置屏幕。`systemctl reboot --firmware-setup` 会直接重启进入它。

### 开始之前

知道你会放弃什么：

- Secure Boot 开启时，休眠无法工作。
- 一些较旧的快照无法恢复。

然后检查以下每一项：

- **使用带 BitLocker 的 Windows？** 在更改 UEFI 设置中的任何内容之前，[暂停 BitLocker](#windows-and-bitlocker)。
- **已是最新？** 运行 `omarchy update`，如果它要求你重启，请重启。
- **TPM 2.0 和 IOMMU 已开启？** 在你的 UEFI 设置中，开启 **TPM 2.0**，即你电脑中的安全芯片（常称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它会隔离设备在内存中可以访问的内容（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须允许你这样做。有些笔记本电脑，例如许多 Razer Blades，不允许，因此尚无法使用 Secure Boot。
- **仍在使用带 MBR 磁盘的 Limine？** 在 Omarchy 能为 Secure Boot 切换到 systemd-boot 之前，保存你的 EFI 系统分区的磁盘必须使用 GPT。如果发现 MBR（`dos`），切换会在做出更改之前停止。
- **哪个引导加载程序？** 运行 `omarchy boot backend`。如果它显示 `limine`，你必须使用菜单而不是下面的步骤，因为它首先会将你的电脑切换到 systemd-boot，即 Secure Boot 所需的引导加载程序。这需要两次重启，且无法撤销。此切换会删除你的较旧快照，Windows 可能会从启动菜单中消失，因此在开始之前，请确保你的电脑自己的启动菜单可以启动 Windows。

### 开启 Secure Boot

1. 检查你的电脑是否已准备就绪。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它没有输出任何内容，你就已准备就绪。如果它报告了问题，请修复它（参见[故障排除](#troubleshooting)），然后再次运行检查。

2. 如果你已经设置过 Omarchy Secure Boot 并保留了其密钥，或者你用 `sbctl` 管理你的密钥，请跳至步骤 3。如果你依赖其他自定义 Secure Boot 密钥，请到此为止，并咨询管理这些密钥的人。清除它们可能会阻止另一个操作系统启动。否则，用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，如下表所示清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy，注册 Secure Boot 密钥：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，用 `systemctl reboot --firmware-setup` 直接重启进入 UEFI 设置，并在启动 Omarchy 之前将 **Secure Boot** 设置为 **Enabled**。在紧接着 **Clear All Secure Boot Keys** 之后的第一次启动时，HP 固件可能会一次性抹除新注册的密钥（即使直接进入 UEFI）；如果 UEFI 仍显示 **Platform Key: Not Enrolled**，请不保存退出，再重新注册一次，然后在 UEFI 中启用 **Secure Boot**。在其他型号上，正常重启即可。

4. 大多数电脑在此之后会自动开启 Secure Boot。如果你的电脑没有，请在你的 UEFI 设置中开启它。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。

   在 MSI 主板上，如果你的 UEFI 设置有 **Secure Boot Preset** 选项，请确保它设置为 **Maximum Security**，即使 Secure Boot 已自动开启。如果你暂停了 BitLocker，请在恢复 BitLocker 之前完成此操作。**Hardware/OS Compatibility** 预设可能允许未通过签名检查的启动组件。

5. 检查它是否正在工作。每一行都应显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，请启动进入 Windows 并[将其重新开启](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择清除**所有**密钥的选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。菜单名称因型号而异，因此如果你找不到它，请查阅你的电脑手册。

| 品牌 | 在哪里找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。保持 Custom Mode 开启。在带有 InsydeH2O _Security_ 菜单的型号上（例如 XPS 13 DX13260），将 **Secure Boot** 设置为 **Enabled**，将 **Select Secure Mode** 设置为 **Audit Mode**，然后在 _Expert Key Management_ 下启用 **Custom Mode** 并将 **Delete all Keys** 设置为 **YES**；接受重启时显示的任何确认代码。参见[故障排除](#troubleshooting)。如果之后在带有显卡的台式机上启动时屏幕保持黑屏，请将显示器插到主板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 并不能清除全部密钥。 |
| **ASUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，关闭 **Provision Factory Default Keys**，然后 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Reset to Setup Mode_。如果它提议 **Reset without saving**，回答否。 |
| **ASRock** | _Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 开启。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动设置更改时，它可能会要求其恢复密钥。因此，如果你也使用带 BitLocker 的 Windows，请在设置 Secure Boot 期间暂停它。（在这里暂停就足够了。将 Omarchy 安装在 Windows 旁边则不同：为此，BitLocker 必须[完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，将你的 48 位恢复密钥保存在这台电脑之外的某个地方。然后，在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备重新开启 BitLocker 时，从你的电脑自己的启动菜单启动 Windows，并在管理员终端中运行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你使用带 BitLocker 的 Windows，请先[暂停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并将 **Secure Boot** 设置为 **Disabled**。
3. 回到 Omarchy，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，请启动进入 Windows 并[将其重新开启](#windows-and-bitlocker)。

### 故障排除

| 问题 | 解决方法 |
|---|---|
| 检查提到 DKMS 模块 | DKMS 模块是你的电脑自己构建的驱动程序，Secure Boot 无法加载它们。删除它点名的 `-dkms` 软件包及其在 `/var/lib/dkms` 中的残留文件夹，或将其替换为 Omarchy 的已签名版本，例如用 `linux-omarchy-nvidia-open` 替换 `nvidia-open-dkms`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。已签名的驱动程序需要 `linux-omarchy` 是你唯一的内核，且未被阻止更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 设置中开启 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 设置，选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重启。 |
| 注册期间出现 `immutable` 密钥错误 | 你的固件可能只清除了一个密钥。如果你正在用新密钥进行设置，请使用清除**所有** Secure Boot 密钥的选项。 |
| 设置不断要求你清除密钥，或 UEFI 仅提供 **Audit Mode** | 在受影响的 Dell 固件上，清除所有 Secure Boot 密钥并在 UEFI 中选择 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 固件上（_Security_ 选项卡），将 **Secure Boot** 设置为 **Enabled**，将 **Select Secure Mode** 设置为 **Audit Mode**，然后在 _Expert Key Management_ 下将 **Custom Mode** 设置为 **Enabled** 并将 **Delete all Keys** 设置为 **YES**，并接受重启时显示的确认代码。固件处于 Audit Mode 时，Secure Boot 强制执行保持关闭。启动 Omarchy 并打开 _Setup > Security > Secure Boot_。如果提供了 **Re-enroll Secure Boot keys**，请选择它，然后确认 **Enable Secure Boot now?** 并按照向导的重启指示操作。 |
| 重启后 `SecureBoot=0` | 在你的 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，例如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行上列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误点名内核，用 `sudo pacman -S linux-omarchy` 重新安装它。如果它点名加载程序，运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要对 Omarchy 的文件使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |
