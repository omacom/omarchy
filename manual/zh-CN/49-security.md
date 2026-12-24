# 安全

Omarchy 对安全极为重视。这是一套让你在_现实世界_里做_正经工作_的操作系统，即使笔记本电脑丢了，也不能变成一场安全事故。开箱即用，无需你做任何设置：

- **当前的 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，这是 Linux 的标准磁盘加密方案。如果电脑丢失或被盗，磁盘密码会保护你的文件。较早的安装可能是在没有加密的情况下设置的。
- **防火墙已开启。** 除了家庭网络需要的一小部分流量外，所有入站流量都会被阻止。见[防火墙](#the-firewall)。
- **安全修复来得很快。** Arch 是 Omarchy 所基于的发行版，它是一个滚动发行版，所以任何漏洞的修复一旦打包完成就能立即获得。运行 `omarchy update` 即可得到它。
- **你的软件来自一小份来源名单。** 见[你的软件从哪里来](#where-your-software-comes-from)。

本章其余部分讲的是你能更改的内容：你的密码、机器何时要求输入密码、如何把机器转交他人，以及 Secure Boot。关于指纹和 FIDO2 登录，见[硬件身份验证](38-hardware-authentication.md)。

## 更改你的密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。安装程序会把它们设为相同，而 Omarchy 菜单（`Super + Space`）中的_更新 > 密码_会同时更改两者，所以它们保持一致。它会要求输入当前的驱动器密码，然后输入新密码，先更改驱动器的密码，然后把你的登录密码设为与之匹配。

- 在没有驱动器加密的机器上，它只更改你的登录密码。
- 如果更改被中断，再次运行_更新 > 密码_。它会要求输入现在能解锁驱动器的密码，完成更改，并把你的登录密码设为该密码。
- 要更改另一个加密驱动器的密码，在终端中运行 `omarchy drive password`。

## 免密 sudo

有时你会希望 `sudo` 不再询问密码，最常见的情况是 AI agent 正在替你做一段长时间的系统工作。_设置 > 安全 > 免密 Sudo_会开启这一功能，而且它会一直保持开启，即使重启后也是如此，直到你将其关闭。在整个期间，顶栏的其他指示器旁边会有一个红色警告图标。点击它，或再次运行该命令，即可关闭免密 sudo。在终端中，该命令是 `omarchy security passwordless sudo`。

如果该命令报告授权或清理错误，请在再次尝试之前解决它：出现错误并不意味着免密 sudo 已关闭。

对这一点要心里有数：开启期间，任何以你的用户身份运行的程序都可以不经询问就以 root 身份做任何事。这正是它的全部意义所在，也是它的全部风险所在。

## 免密登录

有些机器启动时没有人在旁边输入磁盘密码：远程机器、家庭服务器，或者你交给某个 agent 的机器。_设置 > 安全 > 免密登录_会把一把解锁磁盘的密钥放入启动镜像，这样机器就能直接启动到你的桌面。从睡眠中唤醒时也不再要求输入密码。它会保持开启状态，顶栏中有一个红色警告图标，直到你点击该图标或再次运行它将其关闭，关闭时会从磁盘上移除该密钥。

开启期间，加密不再能保护机器免受拿到它的人的侵害：密钥会随机器一起。只在你需要的时间内开启它。（关于这类机器的无人值守安装，见[无人值守安装](06-unattended-installs.md)。）

## SSH 密钥

每台带有 TPM 的电脑都有自己的 SSH 密钥，TPM 是自 2016 年以来大多数笔记本电脑内置的安全芯片。任何秘密信息都不会在你的电脑之间复制，丢了一台笔记本电脑就意味着移除一把密钥。运行 `omarchy security ssh key` 查看这台电脑的公钥。第一次运行时，它会创建一把。

这把密钥无需密码短语或提示即可工作，而且它的文件在任何其他机器上都毫无用处，所以无法被拷走并在别处使用。在这台电脑上以你的身份运行的程序在运行时仍可使用它。TPM 密钥是 ECDSA，不是 Ed25519，GitHub 和 OpenSSH 都接受它。

没有 TPM 的电脑，例如 Apple Silicon Mac，不会从 Omarchy 获得密钥。请自备一把，并带上密码短语。

要在你的电脑之间使用该密钥，用 `gh auth login` 登录，以在 SSH 菜单中显示发布和撤销选项。

1. 在每台电脑上选择_设置 > 安全 > SSH > 将 SSH 密钥发布到 GitHub_，或运行 `omarchy security ssh publish`。如果还没有密钥，它会创建一把，复制它，并打开 GitHub 的添加页面。用电脑的名称为它命名，这样你就能区分它们。这也是让你能通过 SSH 执行 `git push` 的方式。
2. 在你想要登录的电脑上，选择_设置 > 安全 > SSH > 允许 SSH 登录_，并选择从 GitHub 获取你的密钥。
3. 当你添加或淘汰一台电脑时，在你登录的那些电脑上选择_设置 > 安全 > SSH > 从 GitHub 同步 SSH 密钥_（或运行 `omarchy security ssh sync`）。它会添加自上次以来发布的密钥，并移除你已从 GitHub 删除的密钥。你手动添加的密钥不会被动。每个账户都会被固定到其 GitHub 账户 ID，所以如果日后有人接管了你的用户名，同步会拒绝，而不是让他们的密钥进入。重命名你自己的账户后，用新名称同步。

要淘汰一台电脑，或切断一台你已丢失的电脑的访问，选择_设置 > 安全 > SSH > 在 GitHub 上撤销 SSH 密钥_（或运行 `omarchy security ssh revoke`）。它会打开 GitHub 上你的密钥页面，并显示这台电脑的指纹，这样你就能删除正确的那一把，然后按步骤 3 同步。如果你删除了 GitHub 账户上的最后一把密钥，同步会拒绝而不是把你锁在外面，所以请手动从 `~/.ssh/authorized_keys` 中移除它的 `github:` 行。

如果某个已同步账户上的每一把密钥都已经有本地 SSH 限制，同步会在 `~/.ssh/authorized_keys` 的一条 `# omarchy-ssh-sync` 注释中记录其 GitHub 账户 ID。移除该注释即可停止同步，同时保留你受限制的密钥。

GitHub 会移除一年内没有用它进行过连接的密钥。一台只登录你其他电脑的电脑会以这种方式掉线，下一次同步会移除它的访问权限。

## SSH 代理

在有 TPM 的电脑上，Omarchy 开箱即用地运行一个 SSH 代理：TPM 代理，它持有这台电脑的密钥。你用 `ssh-add` 添加的其他密钥会进入它背后的 OpenSSH 自带代理，所以一个代理就能服务两者，而且你每次登录只需输入一次密钥的密码短语。

如果你以前设置过较旧的 gcr 代理，Omarchy 没有动它。选择_设置 > 安全 > SSH > 将 SSH 切换到 TPM_进行迁移，然后注销并重新登录。它会创建这台电脑的密钥，如果 `~/.ssh/config` 把 ssh 指向 gcr，它会把那一行指向 TPM 代理，并把旧文件保留为 `~/.ssh/config.bak`。每次登录后运行 `ssh-add path/to/private-key`，以解锁 gcr 过去从你的密钥环中解锁的密钥。

如果你将 1Password 用于 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行会让 ssh 绕过这台电脑的密钥，`omarchy security ssh key` 会如此提示。移除该行以使用 TPM 密钥，或者两者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 展示了如何让 TPM 代理也能访问 1Password 的密钥。

## 防火墙

防火墙默认开启并阻止所有入站流量，只有少数例外：

| 允许入站 | 原因 |
| --- | --- |
| 端口 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| 多播 DNS（端口 5353） | 让打印机和网络上的其他设备互相找到彼此。它还会在那里公布你电脑的名称。 |
| Ping、DHCP 和 UPnP 发现 | UFW 的标准放行，包括从路由器获取地址 |
| 来自 Docker 容器的 DNS 查询 | 仅在 Docker 网桥地址（172.17.0.1），即电脑自己的解析器处接受，且来自 Docker 给其容器的私有地址范围 |

还有两样你可能以为会开放的东西被锁住了：

- **SSH 是关闭的**，直到你通过_设置 > 安全 > SSH > 允许 SSH 登录_开启它，它会授权你的 SSH 密钥，关闭密码登录，然后才开放 22 端口（对暴力破解进行速率限制）。同一菜单中的_停止 SSH 登录_会再次关闭它。
- **Docker 无法意外地向外界开放端口。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 设置来防止你的容器被暴露。

## 你的软件从哪里来

默认情况下，Omarchy 只依赖来自 Arch 自有 core/extra/multilib 仓库（在 ARM 机器上是 Arch Linux ARM 的仓库）和它自己的 Omarchy Package Repository 的软件包。你可以从 AUR 安装软件，但基础安装不会这样做。只有少数可选安装，例如第三方浏览器，会从 AUR 拉取。

Omarchy 的分发基础设施（ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare 的 CDN 上，在其 DDoS 防护之后，这使它保持可用。一切都经过签名，见[签名密钥](#signing-keys)。

## 把你已经用过的机器转交他人

如果你要把机器交给别人，不必重新安装它。在 Omarchy 菜单中运行_移除 > 恢复出厂设置_，输入 `reset` 确认，如果被要求则输入你的驱动器加密密码，然后重启。

这会抹除每一个用户账户和 `/home` 中的一切，丢弃你自安装以来所做的所有软件包和系统更改，并清除机器的身份信息：网络连接、主机密钥等等。重新启动后出现的是首次启动时的设置向导，它的新主人可以输入自己的姓名和密码，如果驱动器是加密的，该密码也会解锁驱动器。

事先要知道三件事：

- 它通过恢复安装程序拍摄的基线[快照](48-system-snapshots.md)来工作，所以它只适用于从 Omarchy ISO 安装的机器。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上它会删除你的文件，在加密的驱动器上它会更改密码而不重新加密已有的内容。如果数据敏感，在重新安装并交出机器之前，使用驱动器制造商的安全擦除程序。
- 如果你开启了 Secure Boot，在重置之前[关闭它](#turn-off-secure-boot)。一台为 Secure Boot 而被迁移到 systemd-boot 的机器会回到其原始引导加载程序，所以它的下一任主人会从头设置 Secure Boot。

## 签名密钥

每个 Omarchy ISO 和软件包都经过签名，所以你可以检查你下载的内容是否就是 Omarchy 发布的内容。所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包中也包含它，它是将来的任何密钥更改到达你机器的方式。

你可以通过给任何 ISO 发布版的 URL 加上 `.sig` 来找到它的签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 以 `omarchy-cn` 开头，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 让你的电脑在启动之前检查引导加载程序（启动 Omarchy 的小小程序）和内核是否经过签名，这样任何被篡改的东西都无法在启动时加载。日常使用并不需要它，但有些游戏需要，例如 [Fortnite](23-gaming.md#fortnite)。

它适用于大多数 Intel 和 AMD PC，以及带有 TPM 2.0、ARM SMMU 和签名的 ARM64 内核（`linux-omarchy-efi-signed`，例如受支持的 Snapdragon 笔记本电脑）的 UEFI ARM64 机器。它在 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16 上不可用，在没有 TPM 2.0 或 UEFI Secure Boot 密钥管理的 ARM 机器上也不可用。ZBook 需要一个与 Secure Boot 冲突的睡眠变通办法。

最简单的设置方式是 Omarchy 菜单（`Super + Space`）中的_设置 > 安全 > Secure Boot_，它会引导你完成设置，并在每次重启后重新打开。如果该菜单项不在，则此安装上 Secure Boot 不可用。下面的步骤是手动完成同样的事情。在 MSI 主板上，还要检查[开启 Secure Boot](#turn-on-secure-boot) 步骤 4 中的固件预设。

几个步骤发生在你的 UEFI 设置中，即过去被称为 BIOS 的固件设置界面。`systemctl reboot --firmware-setup` 会直接重启进入它。

### 开始之前

要知道你会放弃什么：

- Secure Boot 开启时休眠不起作用。
- 一些较旧的快照无法恢复。

然后检查以下每一项：

- **Windows 带有 BitLocker？** 在更改 UEFI 设置中的任何内容之前，[暂停 BitLocker](#windows-and-bitlocker)。
- **已更新到最新？** 运行 `omarchy update`，如果它要求你重启则重启。
- **TPM 2.0 和 IOMMU 已开启？** 在你的 UEFI 设置中，开启 **TPM 2.0**，即你电脑中的安全芯片（通常称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它隔离设备在内存中可触及的范围（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须允许你这样做。有些笔记本电脑，例如许多 Razer Blade，不能，因此还不能使用 Secure Boot。
- **仍在使用带有 MBR 磁盘的 Limine？** 在 Omarchy 能为 Secure Boot 切换到 systemd-boot 之前，存放你的 EFI 系统分区的磁盘必须使用 GPT。如果发现 MBR（`dos`），切换会在做出任何更改之前停下来。
- **哪个引导加载程序？** 运行 `omarchy boot backend`。如果它显示 `limine`，你必须使用菜单而不是下面的步骤，因为它会先把你的电脑移到 systemd-boot，即 Secure Boot 所需的引导加载程序。这需要两次重启，且无法撤销。该移动会删除你较旧的快照，Windows 可能会从启动菜单中消失，所以在开始之前，确保你电脑自己的启动菜单能启动 Windows。

### 开启 Secure Boot

1. 检查你的电脑是否准备就绪。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什么都不打印，你就准备好了。如果它报告了问题，修复它（见[故障排除](#troubleshooting)）并再次运行检查。

2. 如果你已经设置过 Omarchy Secure Boot 并保留了其密钥，或者你用 `sbctl` 管理密钥，跳到步骤 3。如果你依赖其他自定义 Secure Boot 密钥，停在这里并与管理这些密钥的人确认。清除它们可能会让另一个操作系统无法启动。否则，用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，按下表所示清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy，注册 Secure Boot 密钥：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，用 `systemctl reboot --firmware-setup` 直接重启进入 UEFI 设置，并在启动 Omarchy 之前将 **Secure Boot** 设为 **Enabled**。在紧接着 **Clear All Secure Boot Keys** 后的第一次启动时，HP 固件可能会抹掉一次新注册的密钥（即使直接进入 UEFI 也是如此）；如果 UEFI 仍显示 **Platform Key: Not Enrolled**，不保存退出，再注册一次，然后在 UEFI 中启用 **Secure Boot**。在其他型号上，正常重启。

4. 大多数电脑在此之后会自动开启 Secure Boot。如果你的没有，在你的 UEFI 设置中开启它。在 ASUS 主板上，还要将 **OS Type** 设为 **Windows UEFI Mode**。

   在 MSI 主板上，如果你的 UEFI 设置有 **Secure Boot Preset** 选项，确保它设为 **Maximum Security**，即使 Secure Boot 已自动开启也是如此。如果你在前面暂停了 BitLocker，在恢复 BitLocker 之前做这件事。**Hardware/OS Compatibility** 预设可能会允许未通过签名检查的启动组件。

5. 检查它是否在工作。每一行都应显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，启动进入 Windows 并[把它重新开启](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择清除**所有**密钥的选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。不同型号的菜单名称各不相同，所以如果你找不到它，查阅你电脑的手册。

| 品牌 | 在哪里找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。保持 Custom Mode 开启。在带有 InsydeH2O _Security_ 菜单的型号上（例如 XPS 13 DX13260），将 **Secure Boot** 设为 **Enabled**，将 **Select Secure Mode** 设为 **Audit Mode**，然后在 _Expert Key Management_ 下启用 **Custom Mode** 并将 **Delete all Keys** 设为 **YES**；接受重启时显示的任何确认码。见[故障排除](#troubleshooting)。如果之后一台带有显卡的台式机在启动时屏幕保持黑屏，将显示器插到主板上代替。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 并不会清除全部密钥。 |
| **ASUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：将 **Secure Boot Mode** 设为 **Custom**，关闭 **Provision Factory Default Keys**，然后 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Reset to Setup Mode_。如果它提议 **Reset without saving**，回答否。 |
| **ASRock** | _Security > Secure Boot_：将 **Secure Boot Mode** 设为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 开启。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动设置更改时，它可能会要求其恢复密钥。所以如果你也在使用带有 BitLocker 的 Windows，在设置 Secure Boot 期间暂停它。（在这里暂停就足够了。在 Windows 旁边安装 Omarchy 是另外一回事：为此，BitLocker 必须[完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，把你的 48 位恢复密钥保存到这台电脑以外的地方。然后，在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备重新开启 BitLocker 时，从你电脑自己的启动菜单启动 Windows，并在管理员终端中运行以下命令。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你使用带有 BitLocker 的 Windows，先[暂停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并将 **Secure Boot** 设为 **Disabled**。
3. 回到 Omarchy，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，启动进入 Windows 并[把它重新开启](#windows-and-bitlocker)。

### 故障排除

| 问题 | 修复方法 |
|---|---|
| 检查提到 DKMS 模块 | DKMS 模块是你电脑自己构建的驱动程序，Secure Boot 无法加载它们。移除它点名的 `-dkms` 软件包及其在 `/var/lib/dkms` 中的残留文件夹，或者将其替换为 Omarchy 的签名版本，例如用 `linux-omarchy-nvidia-open` 替换 `nvidia-open-dkms`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。签名的驱动程序需要 `linux-omarchy` 是你唯一的内核，且不被阻止更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 设置中开启 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 设置，选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重启。 |
| 注册期间出现 `immutable` 密钥错误 | 你的固件可能只清除了一把密钥。如果你正在用新密钥进行设置，使用清除**所有** Secure Boot 密钥的选项。 |
| 设置不断要求你清除密钥，或 UEFI 只提供 **Audit Mode** | 在受影响的 Dell 固件上，清除所有 Secure Boot 密钥并在 UEFI 中选择 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 固件上（_Security_ 选项卡），将 **Secure Boot** 设为 **Enabled**，将 **Select Secure Mode** 设为 **Audit Mode**，然后在 _Expert Key Management_ 下将 **Custom Mode** 设为 **Enabled**，将 **Delete all Keys** 设为 **YES**，并接受重启时显示的确认码。当固件处于 Audit Mode 时，Secure Boot 强制执行保持关闭。启动 Omarchy 并打开_设置 > 安全 > Secure Boot_。如果提供了 **Re-enroll Secure Boot keys**，选择它，然后确认 **Enable Secure Boot now?** 并按照向导的重启说明操作。 |
| 重启后 `SecureBoot=0` | 在你的 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要将 **OS Type** 设为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，例如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误点名的是内核，用 `sudo pacman -S linux-omarchy` 重新安装它。如果它点名的是加载程序，运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要在 Omarchy 的文件上使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |
