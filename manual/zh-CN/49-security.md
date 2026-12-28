# 安全

Omarchy 对安全的重视程度极高。这个操作系统本来就应该让你能在 _现实世界_ 里做 _真正的工作_，丢了笔记本也不能演变成一场安全事故。开箱即用，无需你做任何设置：

- **当前的 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，这是 Linux 的标准磁盘加密。你的磁盘密码可以保护你的文件，以防电脑丢失或被盗。较旧的安装可能是在没有加密的情况下设置的。
- **防火墙已开启。** 所有传入流量都会被阻止，家庭网络所需的那一点点例外。参见 [防火墙](#the-firewall)。
- **安全修复推送很快。** Arch，也就是 Omarchy 所基于的发行版，是一个滚动发行版，所以任何漏洞的修复在打包完成后就会立刻可用。运行 `omarchy update` 就能拿到修复。
- **你的软件来自一小份来源名单。** 参见 [你的软件来自哪里](#where-your-software-comes-from)。

本章其余部分是你能改动的东西：你的密码、机器什么时候向你索要密码、如何把一台机器转手给别人，以及 Secure Boot。有关指纹和 FIDO2 登录，参见 [硬件认证](38-hardware-authentication.md)。

## 修改你的密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。初始设置会让它们保持一致，而 Omarchy 菜单（`Super + Space`）中的 _Update > Password_ 会同时修改两者，让它们继续保持一致。它会先要求输入当前的驱动器密码，然后是新密码，修改驱动器的密码，再把你的登录密码设置成一致的。

- 在没有驱动器加密的机器上，它只会修改你的登录密码。
- 如果修改被中断，再次运行 _Update > Password_。它会要求输入当前能解锁驱动器的密码，完成修改，并把你的登录密码设置为该密码。
- 要修改另一个加密驱动器的密码，在终端中运行 `omarchy drive password`。

## 免密码 sudo

有时你会希望 `sudo` 不再每次都问你，最常见的是当一个 AI agent 正在替你长时间做系统工作时。_Setup > Security > Passwordless Sudo_ 会开启这个功能，而且它会一直保持开启，重启后也一样，直到你关掉它。整个期间，顶部栏的其他指示器旁边都会有一个警告图标，在大多数主题中是红色的。点击它，或者再次运行该命令，就能关闭免密码 sudo。在终端中，命令是 `omarchy security passwordless sudo`。

如果命令报告授权或清理错误，在再次尝试之前先解决它：出现错误并不意味着免密码 sudo 已关闭。

对这一点要有清醒的认识：开启时，任何以你的用户身份运行的程序都能以 root 身份做任何事，无需请求许可。这正是它的全部意义，也是它的全部风险所在。

## 磁盘锁定

在装有 TPM 2.0 安全芯片的电脑上，_Setup > Security > Disk Lock_ 会把你的加密磁盘绑定到这台电脑。你启动时仍输入同一个磁盘密码，但它只能与芯片配合工作，所以有人把磁盘拆走，或者复制磁盘后，光靠密码也打不开。全新安装通常会在电脑支持时自动开启它，但对你自己准备的加密磁盘，它会保持关闭。

开启它会给你一个恢复密钥，除非磁盘已经有一个。把它保存到你的密码管理器里：如果芯片被重置或更换，它可以打开磁盘。再次选择 Disk Lock 就能关闭它，在把磁盘移到另一台电脑或更换主板之前，你应该这样做。在终端中，`omarchy security tpm` 做的是同样的事。

## 免密码登录

有些机器必须在没人能在现场输入磁盘密码时启动：一台远程机器、一台家庭服务器，或者一台你交给 agent 的机器。_Setup > Security > Passwordless Login_ 会把一把能解锁磁盘的密钥放进启动镜像里，这样机器就会直接启动到你的桌面。从睡眠中唤醒时也不会再向你索要密码。它会一直保持开启，顶部栏会有一个警告图标，直到你点击该图标或再次运行它将其关闭，关闭时会把密钥从磁盘中移除。

它开启时，加密就不再能保护机器免受拿到它的人的侵害：密钥会跟着机器一起走。只在你需要的时间内开启它。（关于这类机器的无人值守安装，参见 [无人值守安装](06-unattended-installs.md)。）

## SSH 密钥

每台装有 TPM（自 2016 年以来大多数笔记本内置的安全芯片）的电脑，都可以有一把属于自己的、绑定到该芯片的 SSH 密钥。你的电脑之间永远不需要复制任何秘密，丢一台笔记本意味着只需移除一把密钥。运行 `omarchy security ssh key` 查看这台电脑的公钥。第一次运行时，它会创建一把。

这把密钥工作时不需要密码短语，也不需要提示，而且它的文件在任何其他机器上都没用，所以无法把它复制出去在别处使用。在这台电脑上以你的身份运行的程序，在运行时仍可以使用它。TPM 密钥是 ECDSA，不是 Ed25519，GitHub 和 OpenSSH 都接受这种密钥。

没有 TPM 的电脑，比如 Apple Silicon Mac，不会从 Omarchy 获得密钥。自带一把，并设置密码短语。

要在你的电脑之间使用这把密钥，用 `gh auth login` 登录，这样 SSH 菜单中就会显示 Publish 和 Revoke。

1. 在每台电脑上选择 _Setup > Security > SSH > Publish Key to GitHub_，或者运行 `omarchy security ssh publish`。如果还没有密钥，它会创建一把，复制它，并打开 GitHub 的添加页面。用电脑的名字作为标题，这样你就能区分它们。这也是让你能通过 SSH 进行 `git push` 的原因。
2. 在你想登录的那台电脑上，选择 _Setup > Security > SSH > Allow Logins_，并选择从 GitHub 获取你的密钥。
3. 当你新增或退役一台电脑时，在你会登录的那些电脑上选择 _Setup > Security > SSH > Sync Keys from GitHub_（或者运行 `omarchy security ssh sync`）。它会添加自上次以来发布的密钥，并移除你已从 GitHub 删除的密钥。你手动添加的密钥不会动。每个账户都会固定绑定到它的 GitHub 账户 ID，所以如果别人接管了你的用户名，同步会拒绝，而不是让他们的密钥进来。重命名你自己的账户后，用新名字同步。

要退役一台电脑，或者切断一台你丢失的电脑的访问，选择 _Setup > Security > SSH > Revoke Key on GitHub_（或者运行 `omarchy security ssh revoke`）。它会打开 GitHub 上你的密钥页面，并显示这台电脑的指纹，这样你就能删掉正确的那一把，然后按第 3 步同步。如果你删掉 GitHub 账户上的最后一把密钥，同步会拒绝而不是把你锁在外面，所以请手动从 `~/.ssh/authorized_keys` 中移除它的 `github:` 那一行。

如果某个已同步账户上的每一把密钥都已经有本地 SSH 限制，同步会在 `~/.ssh/authorized_keys` 的一条 `# omarchy-ssh-sync` 注释中记录它的 GitHub 账户 ID。移除那条注释即可停止同步，同时保留你受限制的密钥。

GitHub 会移除一年内没有用它进行过连接的密钥。一台只登录你其他电脑的电脑会以这种方式掉线，下一次同步就会移除它的访问权限。

## SSH agent

在装有 TPM 的电脑上，Omarchy 开箱即用地运行一个 SSH agent：TPM agent，它持有这台电脑的密钥。你用 `ssh-add` 添加的其他密钥会进入它背后的 OpenSSH 自带 agent，所以一个 agent 就能服务两者，而且你每次登录只需输入一次密钥的密码短语。

如果你之前设置过较旧的 gcr agent，Omarchy 会让它保持原样。选择 _Setup > Security > SSH > Switch to TPM_ 切换过来，然后注销再重新登录。它会创建这台电脑的密钥，并且如果 `~/.ssh/config` 把 ssh 指向 gcr，它会把那一行改成指向 TPM agent，并把旧文件保留为 `~/.ssh/config.bak`。每次登录后，运行 `ssh-add path/to/private-key` 来解锁一把 gcr 曾经从你的钥匙串中解锁的密钥。

如果你用 1Password 做 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行会让 ssh 绕过这台电脑的密钥，而 `omarchy security ssh key` 会告诉你这一点。移除那一行即可使用 TPM 密钥，或者两者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 展示了如何让 TPM agent 也能访问 1Password 的密钥。

## 防火墙

防火墙默认开启，并阻止所有传入流量，只有几个例外：

| 允许传入 | 原因 |
| --- | --- |
| 端口 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| 多播 DNS（端口 5353） | 让网络上的打印机和其他设备能互相找到彼此。它还会在那里公布你电脑的名字。 |
| Ping、DHCP 和 UPnP 发现 | UFW 的标准放行项，包括从你的路由器获取地址 |
| 来自 Docker 容器的 DNS 查询 | 仅在 Docker 网桥地址（172.17.0.1）接受，即电脑自己的解析器，来源是 Docker 给其容器的私有地址段 |

还有两件事被锁定了，而你可能以为它们是开放的：

- **SSH 是关闭的**，直到你通过 _Setup > Security > SSH > Allow Logins_ 开启它，它会授权你的 SSH 密钥，关闭密码登录，然后才打开 22 端口（对暴力破解做了速率限制）。同一菜单中的 _Stop Logins_ 会再次关闭它。
- **Docker 不能不小心把端口向全世界开放。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 设置来避免你的容器被暴露。

## 你的软件来自哪里

默认情况下，Omarchy 只依赖来自 Arch 自己的 core/extra/multilib 仓库（在 ARM 机器上是 Arch Linux ARM 的）和它自己的 Omarchy Package Repository 的软件包。你可以从 AUR 安装软件，但基础安装不会这样做。只有少数可选安装，比如第三方浏览器，才从 AUR 拉取。

Omarchy 的分发基础设施（ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare 的 CDN 上，在其 DDoS 防护之后，这让它保持可用。所有东西都已签名，参见 [签名密钥](#signing-keys)。

## 把你已经用过的机器转手给别人

如果你要把机器交给别人，你不必重新安装它。在 Omarchy 菜单中运行 _Remove > Factory Reset_，输入 `reset` 确认，如果被要求就输入你的驱动器加密密码，然后重启。

这会擦除每一个用户账户和 `/home` 中的一切，丢弃你自安装以来所做的所有软件包和系统改动，并清除机器的身份信息：网络连接、主机密钥，全部清除。重启后出现的，是首次启动时的设置向导，它已准备好让新主人输入他们自己的名字和密码，如果驱动器已加密，这个密码也能解锁驱动器。

先要知道三件事：

- 它通过恢复安装程序拍摄的基线 [快照](48-system-snapshots.md) 来工作，所以只在从 Omarchy ISO 安装的机器上可用。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上它会删除你的文件，在加密的驱动器上它会修改密码但不会重新加密原有内容。如果数据敏感，在重新安装并把机器交出去之前，使用驱动器制造商的安全擦除程序。
- 如果你开启了 Secure Boot，在重置之前 [关闭它](#turn-off-secure-boot)。一台为了 Secure Boot 而被移到 systemd-boot 的机器会回到它原来的引导加载程序，所以它的下一任主人会从头设置 Secure Boot。

## 签名密钥

每个 Omarchy ISO 和软件包都已签名，所以你可以检查你下载的东西正是 Omarchy 发布的东西。所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含它，它也是任何未来的密钥变更到达你机器的途径。

你可以通过在其 URL 后加上 `.sig` 来找到任何 ISO 版本的签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 以 `omarchy-cn` 开头，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 让你的电脑在启动前检查引导加载程序（启动 Omarchy 的小小程序）和内核是否已签名，这样被篡改的东西就无法在启动时加载。你日常使用不需要它，但有些游戏需要，例如 [Fortnite](23-gaming.md#fortnite)。

它在大多数 Intel 和 AMD PC 上工作，也在装有 TPM 2.0、ARM SMMU 和已签名 ARM64 内核（`linux-omarchy-efi-signed`，比如受支持的 Snapdragon 笔记本）的 UEFI ARM64 机器上工作。它在 Mac、Raspberry Pi、Steam Deck，或没有 TPM 2.0 或 UEFI Secure Boot 密钥管理的 ARM 机器上不可用。

设置它最简单的方法是在 Omarchy 菜单（`Super + Space`）中打开 _Setup > Security > Secure Boot_，它会引导你完成设置，并在每次重启后重新打开。如果没有这个菜单项，说明这次安装上 Secure Boot 不可用。下面的步骤是用手动方式做同样的事。在 MSI 主板上，还要检查 [开启 Secure Boot](#turn-on-secure-boot) 第 4 步中的固件预设。

有几个步骤要在你的 UEFI 设置中完成，也就是以前被称为 BIOS 的固件设置界面。`systemctl reboot --firmware-setup` 会直接重启进入它。

### 开始之前

知道你会放弃什么：

- Secure Boot 开启时，休眠不能工作。
- 一些较旧的快照无法恢复。

然后检查以下每一项：

- **Windows 装有 BitLocker？** 在改动 UEFI 设置中的任何东西之前，[暂停 BitLocker](#windows-and-bitlocker)。
- **已是最新？** 运行 `omarchy update`，如果它要求你重启，那就重启。
- **TPM 2.0 和 IOMMU 已开启？** 在你的 UEFI 设置中，开启 **TPM 2.0**，即你电脑中的安全芯片（常被称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它会隔离设备能访问的内存范围（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须允许你这样做。有些笔记本，比如许多 Razer Blade，不允许，所以还不能使用 Secure Boot。
- **仍在 Limine 且磁盘是 MBR？** 在 Omarchy 能为 Secure Boot 切换到 systemd-boot 之前，保存你的 EFI 系统分区的磁盘必须使用 GPT。如果切换过程发现 MBR（`dos`），它会在做出任何改动之前停下来。
- **哪个引导加载程序？** 运行 `omarchy boot backend`。如果它说是 `limine`，你必须使用菜单而不是下面的步骤，因为它会先把你的电脑移到 systemd-boot，即 Secure Boot 所需的引导加载程序。这需要两次重启，而且不能撤销。这个移动会删除你较旧的快照，而且 Windows 可能会从启动菜单中消失，所以开始之前，确保你电脑自己的启动菜单能启动 Windows。

### 开启 Secure Boot

1. 检查你的电脑是否准备好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它没有输出任何东西，你就准备好了。如果它报告了一个问题，修复它（参见 [故障排除](#troubleshooting)），然后再次运行检查。

2. 如果你已经设置过 Omarchy Secure Boot 并保留了它的密钥，或者你用 `sbctl` 管理密钥，跳到第 3 步。如果你依赖其他自定义 Secure Boot 密钥，停在这里，向管理那些密钥的人确认。清除它们可能会让另一个操作系统无法启动。否则，用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，按下表所示清除所有 Secure Boot 密钥，然后保存并退出。

3. 回到 Omarchy，注册 Secure Boot 密钥：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，用 `systemctl reboot --firmware-setup` 直接重启进入 UEFI 设置，并在启动 Omarchy 之前把 **Secure Boot** 设置为 **Enabled**。在 **Clear All Secure Boot Keys** 之后紧接着的第一次启动时，HP 固件可能会清掉一次新注册的密钥（即使直接进入 UEFI 也如此）；如果 UEFI 仍显示 **Platform Key: Not Enrolled**，不要保存就退出，再注册一次，然后在 UEFI 中启用 **Secure Boot**。在其他型号上，正常重启。

4. 大多数电脑在这之后会自己开启 Secure Boot。如果你的没有，在你的 UEFI 设置中开启它。在 ASUS 主板上，还要把 **OS Type** 设置为 **Windows UEFI Mode**。

   在 MSI 主板上，如果你的 UEFI 设置中有 **Secure Boot Preset** 选项，确保它设置为 **Maximum Security**，即使 Secure Boot 是自动开启的。如果你暂停了 BitLocker，在恢复 BitLocker 之前做这件事。**Hardware/OS Compatibility** 预设可能会允许未通过签名检查的启动组件。

5. 检查它是否正在工作。每一行都应该显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，启动进入 Windows 并 [重新开启它](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

选择清除 **所有** 密钥的选项。不要选择 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。菜单名称因型号而异，所以如果你找不到它，查看你电脑的手册。

| 品牌 | 在哪里找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。让 Custom Mode 保持开启。在带有 InsydeH2O _Security_ 菜单的型号上（比如 XPS 13 DX13260），把 **Secure Boot** 设置为 **Enabled**，**Select Secure Mode** 设置为 **Audit Mode**，然后在 _Expert Key Management_ 下启用 **Custom Mode**，并把 **Delete all Keys** 设置为 **YES**；接受重启时显示的任何确认码。参见 [故障排除](#troubleshooting)。如果之后一台装有显卡的台式机启动时屏幕一直黑屏，把显示器插到主板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在一些型号上，**Reset to Setup Mode** 并不能清除全部。 |
| **ASUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：把 **Secure Boot Mode** 设置为 **Custom**，关闭 **Provision Factory Default Keys**，然后 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，回答否。 |
| **ASRock** | _Security > Secure Boot_：把 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。让 **Enforce Secure Boot** 保持开启。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动设置发生变化时，它可能会要求恢复密钥。所以如果你同时使用带 BitLocker 的 Windows，在设置 Secure Boot 时暂停它。（这里暂停就够了。把 Omarchy 安装在 Windows 旁边则不同：为此，BitLocker 必须 [完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，把你的 48 位恢复密钥保存到这台电脑之外的某个地方。然后，在改动任何 UEFI 设置之前，在 Windows 中以管理员身份打开终端，并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备重新开启 BitLocker 时，从你电脑自己的启动菜单启动 Windows，并在管理员终端中运行这个：

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你使用带 BitLocker 的 Windows，先 [暂停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并把 **Secure Boot** 设置为 **Disabled**。
3. 回到 Omarchy，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，启动进入 Windows 并 [重新开启它](#windows-and-bitlocker)。

### 故障排除

| 问题 | 修复方法 |
|---|---|
| 检查提到了 DKMS 模块 | DKMS 模块是你的电脑自己构建的驱动，Secure Boot 无法加载它们。移除它点名的 `-dkms` 软件包及其在 `/var/lib/dkms` 中的残留文件夹，或者把它换成 Omarchy 的已签名版本，例如用 `linux-omarchy-nvidia-open` 替换 `nvidia-open-dkms`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。已签名驱动需要 `linux-omarchy` 作为你唯一的内核，并且不能被阻止更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 设置中开启 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 设置，选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重启。 |
| 注册时出现 `immutable` 密钥错误 | 你的固件可能只清除了一个密钥。如果你正在用新密钥设置，使用清除 **所有** Secure Boot 密钥的选项。 |
| 设置一直要求你清除密钥，或者 UEFI 只提供 **Audit Mode** | 在受影响的 Dell 固件上，清除所有 Secure Boot 密钥并在 UEFI 中选择 **Audit Mode**。在 XPS 13 DX13260 的 InsydeH2O 固件（_Security_ 选项卡）上，把 **Secure Boot** 设置为 **Enabled**，**Select Secure Mode** 设置为 **Audit Mode**，然后在 _Expert Key Management_ 下把 **Custom Mode** 设置为 **Enabled**，**Delete all Keys** 设置为 **YES**，并接受重启时显示的确认码。固件处于 Audit Mode 时，Secure Boot 的强制执行保持关闭。启动 Omarchy 并打开 _Setup > Security > Secure Boot_。如果提供了 **Re-enroll Secure Boot keys**，选择它，然后确认 **Enable Secure Boot now?**，并按照向导的重启说明操作。 |
| 重启后出现 `SecureBoot=0` | 在你的 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要把 **OS Type** 设置为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，比如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行中列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误点名的是内核，用 `sudo pacman -S linux-omarchy` 重新安装它。如果点名的是引导加载程序，运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要对 Omarchy 的文件使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先 [关闭 Secure Boot](#turn-off-secure-boot)。 |
