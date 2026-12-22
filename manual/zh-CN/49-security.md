# 安全

Omarchy 对安全极其重视。这本该是一个你可以在_现实世界_中用来做_真正工作_的操作系统，在那里，丢失一台笔记本电脑也不能引发安全紧急事件。开箱即用，无需你做任何设置：

- **当前的 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，即标准的 Linux 磁盘加密方案。如果电脑丢失或被盗，你的磁盘密码会保护你的文件。较旧的安装可能是在没有加密的情况下设置的。
- **防火墙已开启。** 除家庭网络所需的一小部分之外，所有传入流量都被阻止。参见[防火墙](#the-firewall)。
- **安全修复推送得很快。** Arch，也就是 Omarchy 所基于的发行版，是一个滚动发行版，因此任何漏洞的修复在打包完成后即可获得。运行 `omarchy update`，你就拥有它了。
- **你的软件来自一份很短的来源列表。** 参见[你的软件来自哪里](#where-your-software-comes-from)。

本章其余部分讲述你可以更改的事项：你的密码、机器何时要求输入密码、如何转交一台机器，以及 Secure Boot。关于指纹和 FIDO2 登录，参见[硬件认证](38-hardware-authentication.md)。

## 更改你的密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。设置时会让它们相同，而 Omarchy 菜单（`Super + Space`）中的 _Update > Password_ 会同时更改两者，所以它们保持相同。它会要求你输入当前的驱动器密码，然后输入新密码，先更改驱动器的密码，然后将你的登录密码设置为与之匹配。

- 在没有驱动器加密的机器上，它只更改你的登录密码。
- 如果更改被中断，再次运行 _Update > Password_。它会要求你输入当前能解锁驱动器的密码，完成更改，并将你的登录密码设置为该密码。
- 要更改另一个加密驱动器的密码，在终端中运行 `omarchy drive password`。

## 免密码 sudo

有时你会希望 `sudo` 不再反复询问，最常见的情况是 AI agent 正在为你长时间做系统工作。_Setup > Security > Passwordless Sudo_ 会询问允许访问多长时间：**15 分钟**、**1 小时**、**1 天**或**永久**。访问激活期间，顶栏的其他指示器旁会出现一个红色警告图标。点击它或再次运行该命令即可关闭访问。你也可以用 `omarchy security passwordless sudo 30` 传入你自己的分钟数（从 1 到 1440），或使用 `omarchy security passwordless sudo permanent`。

定时访问会自动过期，包括从一次跨过截止时间的挂起中恢复后立即过期。重启电脑会提前结束它。永久访问在重启后仍然有效，并会保持启用，直到你将其禁用。

Omarchy 更新可能会提前结束定时访问。如果该命令报告授权或清理错误，请在重试之前先解决它：出现错误并不意味着免密码访问已关闭。

对这一点要清醒：开启期间，任何以你的用户身份运行的程序都可以不经询问地以 root 身份做任何事。这正是它的全部意义，也是它的全部风险。

## 免密码登录

有些机器必须在无人输入磁盘密码的情况下启动：一台远程机器、一台家庭服务器，或者一台你已交给 agent 的机器。_Setup > Security > Passwordless Login_ 会把一把能解锁磁盘的密钥放入启动镜像中，这样机器就能直接启动到你的桌面，适用于**下一次启动**、**接下来的 3 次启动**或**始终**。从睡眠中唤醒时也不再要求你输入密码。再次运行它即可将其关闭，这会从磁盘中移除该密钥。

开启期间，加密不再保护机器免受拿到它的人的侵害：密钥随机器一起走。只在你需要的时间内开启它。（关于这类机器的无人值守安装，参见[无人值守安装](06-unattended-installs.md)。）

## SSH 密钥

每台带有 TPM 的电脑，也就是自 2016 年以来大多数笔记本电脑内置的安全芯片，都可以拥有自己的一把 SSH 密钥，并与那块芯片绑定。任何秘密都不会在你的电脑之间复制，丢失一台笔记本电脑意味着只需移除一把密钥。运行 `omarchy security ssh key` 即可查看这台电脑的公钥。第一次运行时，它会创建一把。

这把密钥无需密码短语或提示即可工作，而且它的文件在任何其他机器上都毫无用处，所以它无法被复制出去并在别处使用。在这台电脑上以你的身份运行的程序在运行时仍然可以使用它。TPM 密钥是 ECDSA，而不是 Ed25519，GitHub 和 OpenSSH 都接受它。

没有 TPM 的电脑，例如 Apple Silicon Mac，不会从 Omarchy 获得密钥。请自带一把，并为其设置密码短语。

要在你的电脑之间使用这把密钥，请用 `gh auth login` 登录，以在 SSH 菜单中显示 Publish 和 Revoke。

1. 在每台电脑上选择 _Setup > Security > SSH > Publish SSH Key to GitHub_，或运行 `omarchy security ssh publish`。如果尚不存在密钥，它会创建一把，复制它，并打开 GitHub 的添加页面。用电脑的名称为它命名，这样你就能区分它们。这也是让你能通过 SSH 执行 `git push` 的原因。
2. 在一台你想登录的电脑上，选择 _Setup > Security > SSH > Allow SSH Logins_，并选择从 GitHub 获取你的密钥。
3. 当你添加或退役一台电脑时，在你登录的那些电脑上选择 _Setup > Security > SSH > Sync SSH Keys from GitHub_（或运行 `omarchy security ssh sync`）。它会添加自上次以来发布的密钥，并移除你已从 GitHub 删除的密钥。你手动添加的密钥不会被动。每个账户都会固定到其 GitHub 账户 ID，所以如果其他人接管了你的用户名，同步会拒绝，而不是让他们的密钥进入。在你重命名自己的账户后，同步新名称。

要退役一台电脑，或切断一台你已丢失的电脑，选择 _Setup > Security > SSH > Revoke SSH Key on GitHub_（或运行 `omarchy security ssh revoke`）。它会打开 GitHub 上你的密钥页面，并显示这台电脑的指纹，这样你就能删除正确的那一把，然后按步骤 3 进行同步。如果你删除了 GitHub 账户上的最后一把密钥，同步会拒绝而不是把你锁在外面，所以请手动从 `~/.ssh/authorized_keys` 中移除它的 `github:` 行。

如果同步账户上的每把密钥都已经有本地 SSH 限制，同步会将其 GitHub 账户 ID 记录在 `~/.ssh/authorized_keys` 的一条 `# omarchy-ssh-sync` 注释中。移除该注释即可停止同步，同时保留你受限制的密钥。

GitHub 会移除一年内没有与它一起使用过的密钥。一台只登录你的其他电脑的电脑会以这种方式掉线，而下一次同步会移除它的访问权限。

## SSH agent

在带有 TPM 的电脑上，Omarchy 开箱即用地运行一个 SSH agent：TPM agent，它持有这台电脑的密钥。你用 `ssh-add` 添加的其他密钥会进入它后面的 OpenSSH 自有 agent，所以一个 agent 同时服务两者，而且你每次登录只需输入一次密钥的密码短语。

如果你之前设置了较旧的 gcr agent，Omarchy 不会动它。选择 _Setup > Security > SSH > Switch SSH to TPM_ 进行迁移，然后注销并重新登录。它会创建这台电脑的密钥，而且如果 `~/.ssh/config` 把 ssh 发送给 gcr，它会将该行指向 TPM agent，并将旧文件保留为 `~/.ssh/config.bak`。每次登录后运行 `ssh-add path/to/private-key`，以解锁一把 gcr 过去从你的密钥环解锁的密钥。

如果你将 1Password 用于 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行会让 ssh 绕过这台电脑的密钥，`omarchy security ssh key` 会这样告诉你。移除该行即可使用 TPM 密钥，或两者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 演示了如何让 TPM agent 也能访问 1Password 的密钥。

## 防火墙

防火墙默认开启并阻止所有传入流量，但有几项例外：

| 允许传入 | 原因 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| Multicast DNS (port 5353) | 让打印机和网络上的其他设备互相找到彼此。它还会在那里公布你电脑的名称。 |
| Ping, DHCP, and UPnP discovery | UFW 的标准允许项，包括从你的路由器获取地址 |
| DNS queries from Docker containers | 仅在 Docker 网桥地址 (172.17.0.1) 接受，即电脑自己的解析器，来自 Docker 给其容器的专用地址范围 |

还有两项你可能以为会开放的东西也被锁定了：

- **SSH 处于关闭状态**，直到你通过 _Setup > Security > SSH > Allow SSH Logins_ 将其开启，该操作会授权你的 SSH 密钥，关闭密码登录，然后才打开 port 22（对暴力破解进行速率限制）。同一菜单中的 _Stop SSH Logins_ 会再次将其关闭。
- **Docker 不能意外地向外界开放端口。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 配置来防止你的容器被暴露。

## 你的软件来自哪里

默认情况下，Omarchy 仅依赖来自 Arch 自有 core/extra/multilib 仓库（在 ARM 机器上是 Arch Linux ARM 的仓库）以及它自有的 Omarchy Package Repository 的软件包。你可以从 AUR 安装软件，但基础安装不会这样做。只有少数可选安装，比如第三方浏览器，会从 AUR 拉取。

Omarchy 的分发基础设施（ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare's CDN 上，在其 DDoS 保护之后，这让它保持可用。一切都经过签名，参见[签名密钥](#signing-keys)。

## 转交一台你已经使用过的机器

如果你要把机器交给其他人，你不必重新安装它。在 Omarchy 菜单中运行 _Remove > Factory Reset_，输入 `reset` 进行确认，如果被要求则输入你的驱动器加密密码，然后重启。

这会抹除每个用户账户和 `/home` 中的一切，丢弃你自安装以来所做的所有软件包和系统更改，并清除机器的身份：网络连接、主机密钥，等等。重新启动后出现的是首次启动时的设置向导，准备好让新所有者输入他们自己的名称和密码，如果驱动器已加密，该密码也会解锁驱动器。

先要知道三件事：

- 它通过恢复安装程序拍摄的基准[快照](48-system-snapshots.md)来工作，所以它仅适用于从 Omarchy ISO 安装的机器。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上，它会删除你的文件；在加密的驱动器上，它会更改密码而不重新加密曾经存在的内容。如果数据敏感，在重新安装并转交机器之前，请使用驱动器制造商的安全擦除程序。
- 如果你开启了 Secure Boot，请在重置之前[关闭它](#turn-off-secure-boot)。一台为了 Secure Boot 而迁移到 systemd-boot 的机器会回到其最初的引导加载程序，所以它的下一位所有者会从头设置 Secure Boot。

## 签名密钥

每个 Omarchy ISO 和软件包都经过签名，所以你能确认你下载的是 Omarchy 发布的内容。所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含它，并且是任何将来的密钥更改到达你机器的方式。

你可以通过给任何 ISO 发布版的 URL 添加 `.sig` 来找到它的签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 以 `omarchy-cn` 开头，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 让你的电脑在启动引导加载程序（启动 Omarchy 的小小程序）和内核之前，检查它们是否经过签名，这样任何被篡改的东西都无法在启动时加载。日常使用你不需要它，但有些游戏需要，例如 [Fortnite](23-gaming.md#fortnite)。

它在大多数 Intel 和 AMD PC 上工作，也在带有 TPM 2.0、ARM SMMU 和已签名 ARM64 内核（`linux-omarchy-efi-signed`，例如受支持的 Snapdragon 笔记本电脑）的 UEFI ARM64 机器上工作。它在 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或没有 TPM 2.0 或 UEFI Secure Boot 密钥管理的 ARM 机器上不可用。ZBook 需要一个与 Secure Boot 冲突的睡眠变通办法。

设置它的最简单方法是 Omarchy 菜单（`Super + Space`）中的 _Setup > Security > Secure Boot_，它会引导你完成设置，并在每次重启后重新打开。如果该菜单项不存在，说明 Secure Boot 在此安装上不可用。下面的步骤是手动做同一件事。在 MSI 主板上，还要检查[开启 Secure Boot](#turn-on-secure-boot) 步骤 4 中的固件预设。

有几个步骤在你的 UEFI 设置中进行，也就是过去称为 BIOS 的固件设置屏幕。`systemctl reboot --firmware-setup` 会直接重启进入它。

### 开始之前

要知道你会放弃什么：

- Secure Boot 开启时，休眠不起作用。
- 一些较旧的快照无法恢复。

然后检查以下每一项：

- **Windows 带有 BitLocker？** 在更改 UEFI 设置中的任何东西之前，[暂停 BitLocker](#windows-and-bitlocker)。
- **是否最新？** 运行 `omarchy update`，如果它要求你重启则重启。
- **TPM 2.0 和 IOMMU 已开启？** 在你的 UEFI 设置中，开启 **TPM 2.0**，即你电脑中的安全芯片（常称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它会隔离设备在内存中能访问的范围（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须允许你这样做。有些笔记本电脑，例如许多 Razer Blades，不允许，所以尚不能使用 Secure Boot。
- **仍在使用带有 MBR 磁盘的 Limine？** 在 Omarchy 能为 Secure Boot 切换到 systemd-boot 之前，持有你的 EFI 系统分区的磁盘必须使用 GPT。如果发现 MBR（`dos`），切换会在做出更改之前停止。
- **哪个引导加载程序？** 运行 `omarchy boot backend`。如果它说是 `limine`，你必须使用菜单而不是下面的步骤，因为它首先会将你的电脑迁移到 systemd-boot，即 Secure Boot 需要的引导加载程序。这需要两次重启，且无法撤销。该迁移会删除你较旧的快照，而且 Windows 可能会从启动菜单中消失，所以在开始之前，确保你电脑自带的启动菜单能启动 Windows。

### 开启 Secure Boot

1. 检查你的电脑是否已准备好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它没有输出任何东西，你已准备好。如果它报告了一个问题，请修复它（参见[故障排除](#troubleshooting)）并再次运行检查。

2. 如果你已经设置了 Omarchy Secure Boot 并保留了其密钥，或者你用 `sbctl` 管理你的密钥，跳到步骤 3。如果你依赖其他自定义 Secure Boot 密钥，在此停下，并向管理这些密钥的人确认。清除它们可能会让另一个操作系统无法启动。否则，用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，如下表所示清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy，注册 Secure Boot 密钥：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，用 `systemctl reboot --firmware-setup` 直接重启进入 UEFI 设置，并在启动 Omarchy 之前将 **Secure Boot** 设置为 **Enabled**。在 **Clear All Secure Boot Keys** 之后立即进行的首次启动中，HP 固件可能会抹掉一次新注册的密钥（即使直接进入 UEFI 也如此）；如果 UEFI 仍显示 **Platform Key: Not Enrolled**，不要保存就退出，再重新注册一次，然后在 UEFI 中启用 **Secure Boot**。在其他型号上，正常重启。

4. 大多数电脑在此之后会自行开启 Secure Boot。如果你的没有，在你的 UEFI 设置中开启它。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。

   在 MSI 主板上，如果你的 UEFI 设置有 **Secure Boot Preset** 选项，确保它被设置为 **Maximum Security**，即使 Secure Boot 已自动开启。在你恢复 BitLocker（如果你暂停了它）之前做这件事。**Hardware/OS Compatibility** 预设可能会允许未通过签名检查的启动组件。

5. 检查它是否正在工作。每一行都应说 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，启动进入 Windows 并[重新开启它](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择清除**所有**密钥的选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。菜单名称因型号而异，所以如果你找不到它，请查看你电脑的手册。

| 品牌 | 在哪里找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。保持 Custom Mode 开启。在带有 InsydeH2O _Security_ 菜单的型号上（例如 XPS 13 DX13260），将 **Secure Boot** 设置为 **Enabled**，**Select Secure Mode** 设置为 **Audit Mode**，然后在 _Expert Key Management_ 下启用 **Custom Mode** 并将 **Delete all Keys** 设置为 **YES**；接受重启时显示的任何确认码。参见[故障排除](#troubleshooting)。如果之后在带显卡的台式机上启动时屏幕保持黑屏，将显示器插到主板上代替。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 不会清除它们全部。 |
| **ASUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，关闭 **Provision Factory Default Keys**，然后 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，回答否。 |
| **ASRock** | _Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 开启。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动配置发生变化时，它可能会要求其恢复密钥。所以如果你也在使用带有 BitLocker 的 Windows，在你设置 Secure Boot 时暂停它。（在这里暂停就足够了。在 Windows 旁边安装 Omarchy 则不同：为此，BitLocker 必须[完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，将你的 48 位恢复密钥保存在这台电脑以外的地方。然后，在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备好重新开启 BitLocker 时，从你电脑自带的启动菜单启动 Windows，并在管理员终端中运行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你使用带有 BitLocker 的 Windows，先[暂停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并将 **Secure Boot** 设置为 **Disabled**。
3. 回到 Omarchy，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，启动进入 Windows 并[重新开启它](#windows-and-bitlocker)。

### 故障排除

| 问题 | 解决方法 |
|---|---|
| 检查提到 DKMS modules | DKMS modules 是你的电脑自己构建的驱动，Secure Boot 无法加载它们。移除它所指名的 `-dkms` 软件包及其在 `/var/lib/dkms` 中的残留文件夹，或将其替换为 Omarchy 的已签名版本，例如用 `linux-omarchy-nvidia-open` 替换 `nvidia-open-dkms`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。已签名驱动需要 `linux-omarchy` 是你唯一的内核，并且没有被阻止更新。 |
| TPM 2.0 缺失 | 在你的 UEFI 设置中开启 **TPM 2.0** (Intel PTT or AMD fTPM)。如果有 PCR bank 设置，选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重启。 |
| 注册期间出现 `immutable` 密钥错误 | 你的固件可能只清除了一个密钥。如果你是用新密钥设置，使用清除**所有** Secure Boot 密钥的选项。 |
| 设置不断要求你清除密钥，或者 UEFI 仅提供 **Audit Mode** | 在受影响的 Dell 固件上，在 UEFI 中清除所有 Secure Boot 密钥并选择 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 固件（_Security_ 选项卡）上，将 **Secure Boot** 设置为 **Enabled**，**Select Secure Mode** 设置为 **Audit Mode**，然后在 _Expert Key Management_ 下将 **Custom Mode** 设置为 **Enabled** 并将 **Delete all Keys** 设置为 **YES**，并接受重启时显示的确认码。固件处于 Audit Mode 时，Secure Boot 强制执行保持关闭。启动 Omarchy 并打开 _Setup > Security > Secure Boot_。如果提供，选择 **Re-enroll Secure Boot keys**，然后确认 **Enable Secure Boot now?** 并按照向导的重启指示操作。 |
| 重启后 `SecureBoot=0` | 在你的 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。 |
| `extra signature` 错误 | 另一个工具，例如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status` 并对 `sbctl tracking` 行列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误点名内核，用 `sudo pacman -S linux-omarchy` 重新安装它。如果它点名加载程序，运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要对 Omarchy 的文件使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |
