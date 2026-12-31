# 安全性

Omarchy 对安全性极为重视。这是一个让你能在_真实世界_里做_真实工作_的操作系统，即使丢了笔记本电脑也不会酿成安全紧急事件。开箱即用，你无需做任何设置：

- **当前 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，这是 Linux 的标准磁盘加密。你的磁盘密码会在电脑丢失或被盗时保护你的文件。较早的安装可能是在没有加密的情况下设置的。
- **防火墙已开启。** 除家庭网络所需的那一点流量外，所有传入流量都会被阻止。参见[防火墙](#the-firewall)。
- **安全修复来得很快。** Arch，也就是 Omarchy 所基于的发行版，是一个滚动发行版，因此任何漏洞的修复一经打包就能用。运行 `omarchy update` 你就能获得修复。
- **你的软件来自一小份来源清单。** 参见[你的软件从何而来](#where-your-software-comes-from)。

本章其余部分讲的是你可以更改的内容：你的密码、机器何时向你索要密码、如何把机器转交他人，以及 Secure Boot。关于指纹和 FIDO2 登录，参见[硬件身份验证](38-hardware-authentication.md)。

## 更改你的密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。设置时会让它们保持一致，Omarchy 菜单（`Super + Space`）中的 _Update > Password_ 会同时更改两者，所以它们会保持一致。它会要求你输入当前的驱动器密码，然后输入新密码，更改驱动器的密码，然后将你的登录密码设置为与之匹配。

- 在没有驱动器加密的机器上，它只更改你的登录密码。
- 如果更改被中断，再次运行 _Update > Password_。它会要求你输入现在能解锁驱动器的密码，完成更改，并将你的登录密码设置为该密码。
- 要更改另一个加密驱动器的密码，在终端中运行 `omarchy drive password`。

## 共享一台电脑

_Setup > Users > Add_ 会给其他人在你的电脑上开一个账户。每个人都选一个属于自己的密码，而这个密码就是表明你是谁所需的全部：在电脑启动时输入你的密码，它就会打开你的桌面，输入他们的密码，它就会打开他们的桌面。登录屏幕的工作方式也一样。

要切换使用者，锁定屏幕，让他们输入自己的密码。你的桌面会在他们的桌面背后保持打开状态，当你锁定他们的桌面并输入你的密码时，它会以你离开时的样子回来。顶栏右端的人物图标会显示谁已登录，以及每个人的文件占用了多少空间；在那里选择某个人会为你锁定屏幕。关机或重启时，如果还有其他人处于登录状态，系统会向你发出警告。

- **Administrators** 可以更改系统并添加或删除人员。**Standard** 用户不能。
- 每个密码必须与所有其他人的密码不同。管理员可以在 _Setup > Users_ 下为任何人设置新密码。Standard 用户在 _Update > Password_ 下更改自己的密码，除非电脑已加密，在这种情况下由管理员来更改。
- 在加密的电脑上，每个人的密码都能打开磁盘，所以磁盘的安全程度只取决于其中最弱的那个密码。账户在日常使用中能让人们无法访问彼此的文件，但能打开磁盘并且懂行的人可以读取磁盘上的所有内容，所以只能与你信任的人共享电脑。
- Disk Lock（见下文）只适用于一个人。添加第二个人会将它关闭，其恢复密钥也会一并关闭。
- 当你删除某个人时，他们的密码将不再能打开磁盘。你可以保留他们的文件，那些文件随后会归你所有。

## 免密码 sudo

有时你会希望 `sudo` 不再询问，最常见的情况是 AI agent 正在为你做一段长时间的系统工作。_Setup > Security > Passwordless Sudo_ 会开启这一功能，而且它会一直保持开启，重启后也是如此，直到你将它关闭。在整个期间，顶栏的其他指示器旁边会有一个警告图标，在大多数主题中是红色的。点击它，或再次运行该命令，即可关闭免密码 sudo。在终端中，该命令是 `omarchy security passwordless sudo`。

如果该命令报告授权或清理错误，请先解决它再重试：出现错误并不意味着免密码 sudo 已关闭。

对这一点要有清醒的认识：它开启时，任何以你的用户身份运行的东西都可以以 root 身份做任何事，无需询问。这正是它的全部意义所在，也是它的全部风险所在。

## 磁盘锁定

在带有 TPM 2.0 安全芯片的电脑上，_Setup > Security > Disk Lock_ 会将你的加密磁盘与这台电脑绑定。你在启动时仍然输入相同的磁盘密码，但它只能与芯片配合使用，所以有人把磁盘拆出来，或者复制它，都无法仅凭密码打开它。新安装通常会在电脑支持时自动开启这一功能，但对于你自己准备的加密磁盘，它会保持关闭。

开启它会给你一个恢复密钥，除非磁盘已经有了一个。把它保存在你的密码管理器中：如果芯片被重置或更换，它能打开磁盘。再次选择 Disk Lock 即可将它关闭，在将磁盘移到另一台电脑或更换主板之前，你应该这样做。在终端中，`omarchy security tpm` 效果相同。

## 免密码登录

某些机器启动时旁边没人输入磁盘密码：远程机器、家庭服务器，或者你交给某个 agent 的机器。_Setup > Security > Passwordless Login_ 会把一把能解锁磁盘的密钥放进启动镜像中，这样机器就会直接启动到你的桌面。从睡眠或闲置屏幕唤醒时也不再要求你输入密码，所以只有当你自己锁定屏幕时才会要求你输入。它会一直保持开启，顶栏中会有一个警告图标，直到你点击该图标或再次运行它将其关闭，这会从磁盘中移除该密钥。

它开启时，加密无法再保护机器免受拿走它的人侵害：密钥会随机器一起走。只在你需要的那段时间里开启它。（关于这类机器的无人值守安装，参见[无人值守安装](06-unattended-installs.md)。）

## SSH 密钥

每台带有 TPM 的电脑，也就是 2016 年以来大多数笔记本电脑内置的安全芯片，都可以拥有一把属于自己的 SSH 密钥，并与那块芯片绑定。任何秘密都不会在你的电脑之间复制，而丢了一台笔记本电脑就意味着移除一把密钥。运行 `omarchy security ssh key` 可查看这台电脑的公钥。第一次运行时，它会创建一把。

这把密钥无需密码短语或提示即可工作，而且它的文件在任何其他机器上都毫无用处，所以它无法被复制出去并在别处使用。在这台电脑上以你的身份运行的程序在运行时仍然可以使用它。TPM 密钥是 ECDSA，而不是 Ed25519，GitHub 和 OpenSSH 都接受 ECDSA。

没有 TPM 的电脑，例如 Apple Silicon Mac，无法从 Omarchy 获得密钥。请自带一把，并设置密码短语。

要在你的电脑之间使用这把密钥，请用 `gh auth login` 登录，以在 SSH 菜单中显示 Publish 和 Revoke。

1. 在每台电脑上选择 _Setup > Security > SSH > Publish Key to GitHub_，或运行 `omarchy security ssh publish`。如果还没有密钥，它会创建一把，复制它，并打开 GitHub 的添加页面。用电脑的名称为它命名，这样你就能把它们区分开。这也是让你能通过 SSH 执行 `git push` 的原因。
2. 在你想登录的电脑上，选择 _Setup > Security > SSH > Allow Logins_，并选择从 GitHub 获取你的密钥。
3. 当你添加或淘汰一台电脑时，在你登录的那些电脑上选择 _Setup > Security > SSH > Sync Keys from GitHub_（或运行 `omarchy security ssh sync`）。它会添加自那以来发布的密钥，并移除你已从 GitHub 删除的密钥。你手动添加的密钥不会被动。每个账户都会固定到其 GitHub 账户 ID，因此如果将来有人接管了你的用户名，同步会拒绝执行，而不是让他们的密钥进来。重命名你自己的账户后，同步新名称。

要淘汰一台电脑，或切断一台你丢失的电脑的访问，请选择 _Setup > Security > SSH > Revoke Key on GitHub_（或运行 `omarchy security ssh revoke`）。它会打开 GitHub 上你的密钥页面，并显示这台电脑的指纹，这样你就能删除正确的那一把，然后按第 3 步同步。如果你删除了 GitHub 账户上的最后一把密钥，同步会拒绝执行，而不是把你锁在外面，所以请手动从 `~/.ssh/authorized_keys` 中移除它的 `github:` 行。

如果已同步账户上的每把密钥都已经有本地 SSH 限制，同步会把其 GitHub 账户 ID 记录在 `~/.ssh/authorized_keys` 中的 `# omarchy-ssh-sync` 注释里。移除该注释即可停止同步，同时保留你受限制的密钥。

GitHub 会移除一年内没有与它一起使用过的密钥。一台只登录你的其他电脑的电脑会以这种方式掉线，下一次同步就会移除它的访问权限。

## SSH agent

在带有 TPM 的电脑上，Omarchy 开箱即用地运行一个 SSH agent：TPM agent，它持有这台电脑的密钥。你用 `ssh-add` 添加的其他密钥会继续进入它后面的 OpenSSH 自己的 agent，所以一个 agent 就能服务两者，而且每次登录你只需输入一次密钥的密码短语。

如果你以前设置过较旧的 gcr agent，Omarchy 会让它保持原样。选择 _Setup > Security > SSH > Switch to TPM_ 切换过去，然后注销并重新登录。它会创建这台电脑的密钥，如果 `~/.ssh/config` 将 ssh 发送到 gcr，它会把那一行指向 TPM agent，并将旧文件保留为 `~/.ssh/config.bak`。每次登录后运行 `ssh-add path/to/private-key`，以解锁一把以前由 gcr 从你的密钥环中解锁的密钥。

如果你将 1Password 用于 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行会让 ssh 绕过这台电脑的密钥，`omarchy security ssh key` 会说明这一点。移除那一行即可使用 TPM 密钥，或两者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 展示了如何让 TPM agent 也能访问 1Password 的密钥。

## 防火墙

防火墙默认开启，并阻止所有传入流量，但有几个例外：

| 允许传入 | 原因 |
| --- | --- |
| 端口 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| 组播 DNS（端口 5353） | 让打印机和网络上的其他设备能相互找到。它还会在那里公布你的电脑名称。 |
| Ping、DHCP 和 UPnP 发现 | UFW 的标准允许项，包括从路由器获取地址 |
| 来自 Docker 容器的 DNS 查询 | 仅在 Docker 网桥地址 (172.17.0.1)，即电脑自己的解析器处接受，来源为 Docker 分给其容器的私有地址范围 |

还有两件事被锁定了，而你可能会以为它们是开放的：

- **SSH 处于关闭状态**，直到你通过 _Setup > Security > SSH > Allow Logins_ 将它开启，该操作会授权你的 SSH 密钥、关闭密码登录，然后才打开 22 端口（已做速率限制以防暴力破解）。同一菜单中的 _Stop Logins_ 会再次将它关闭。
- **Docker 不能意外地向全世界开放端口。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 设置来防止你的容器暴露出去。

## 你的软件从何而来

默认情况下，Omarchy 只依赖来自 Arch 自己的 core/extra/multilib 仓库（ARM 机器上是 Arch Linux ARM 的仓库）以及它自己的 Omarchy Package Repository 的软件包。内置的浏览器和编辑器安装程序也使用这些仓库。你仍然可以使用 _Install > AUR_ 从 AUR 安装软件。

Omarchy 的分发基础设施（ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare 的 CDN 上，位于其 DDoS 防护之后，这使它保持可用。一切都已签名，参见[签名密钥](#signing-keys)。

## 把你已经用过的机器转交他人

如果你要把你的机器交给其他人，你不必重新安装它。在 Omarchy 菜单中运行 _Remove > Factory Reset_，输入 `reset` 确认，如果被要求就输入你的驱动器加密密码，然后重启。

这会擦除每个用户账户和 `/home` 中的一切，丢弃你自安装以来所做的所有软件包和系统更改，并清除机器的身份：网络连接、主机密钥，全部清除。重新启动后出现的是首次启动时的设置向导，它已准备好让新主人输入自己的名称和密码，如果驱动器已加密，该密码也能解锁驱动器。

先要知道三件事：

- 它通过恢复安装程序拍摄的基线[快照](48-system-snapshots.md)来工作，所以它只适用于从 Omarchy ISO 安装的机器。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上，它会删除你的文件；在加密的驱动器上，它会更改密码，而不会重新加密已有的内容。如果数据敏感，请在重新安装并交出机器之前，使用驱动器制造商的安全擦除程序。
- 如果你开启了 Secure Boot，请在重置前[关闭它](#turn-off-secure-boot)。为了 Secure Boot 而被切换到 systemd-boot 的机器会回到其原来的引导加载程序，所以它的下一位主人会从头开始设置 Secure Boot。

## 签名密钥

每个 Omarchy ISO 和软件包都已签名，所以你可以检查你下载的内容是否就是 Omarchy 发布的内容。所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含它，未来任何密钥更改都会通过它到达你的机器。

你可以通过在其 URL 后添加 `.sig` 来找到任何 ISO 发行版的签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 则以 `omarchy-cn` 开头，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 会让你的电脑在启动引导加载程序（启动 Omarchy 的那个小程序）和内核之前，检查它们是否已签名，这样被篡改过的内容就无法在启动时加载。日常使用并不需要它，但有些游戏需要，例如 [Fortnite](23-gaming.md#fortnite)。

它适用于大多数 Intel 和 AMD PC，以及带有 TPM 2.0、ARM SMMU 和已签名的 ARM64 内核（`linux-omarchy-efi-signed`，例如受支持的 Snapdragon 笔记本电脑）的 UEFI ARM64 机器。它不适用于 Mac、Raspberry Pi、Steam Deck，或没有 TPM 2.0 或 UEFI Secure Boot 密钥管理的 ARM 机器。

设置它最简单的方法是 Omarchy 菜单（`Super + Space`）中的 _Setup > Security > Secure Boot_，它会引导你完成设置，并在每次重启后重新打开。如果没有那个菜单项，说明这次安装无法使用 Secure Boot。以下步骤是手动做同一件事。在 MSI 主板上，还要检查[开启 Secure Boot](#turn-on-secure-boot) 第 4 步中的固件预设。

有几个步骤会在你的 UEFI 设置中进行，也就是过去被称为 BIOS 的固件设置屏幕。`systemctl reboot --firmware-setup` 会直接重启进入它。

### 开始之前

知道你得放弃什么：

- Secure Boot 开启时，休眠无法工作。
- 某些较旧的快照无法恢复。

然后检查以下每一项：

- **带有 BitLocker 的 Windows？** 在更改 UEFI 设置中的任何内容之前，先[暂停 BitLocker](#windows-and-bitlocker)。
- **是最新的吗？** 运行 `omarchy update`，如果它要求你重启，就重启。
- **TPM 2.0 和 IOMMU 开启了吗？** 在你的 UEFI 设置中，开启 **TPM 2.0**，也就是你电脑中的安全芯片（常被称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它会隔离设备在内存中能访问的范围（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须允许你这样做。有些笔记本电脑，例如许多 Razer Blades，不允许，所以还不能使用 Secure Boot。
- **仍在带有 MBR 磁盘的 Limine 上？** 在 Omarchy 能为 Secure Boot 切换到 systemd-boot 之前，存放你的 EFI 系统分区的磁盘必须使用 GPT。如果切换过程发现 MBR（`dos`），它会在做出任何更改之前停下来。
- **用的是哪个引导加载程序？** 运行 `omarchy boot backend`。如果它显示 `limine`，你必须使用菜单而不是下面的步骤，因为它会先将你的电脑切换到 systemd-boot，也就是 Secure Boot 需要的引导加载程序。这需要两次重启，而且无法撤销。这次切换会删除你较旧的快照，而且 Windows 可能会从启动菜单中消失，所以在开始之前，确保你电脑自带的启动菜单能启动 Windows。

### 开启 Secure Boot

1. 检查你的电脑是否已准备就绪。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什么也不打印，你就准备好了。如果它报告了问题，修复它（参见[故障排除](#troubleshooting)），然后再次运行检查。

2. 如果你已经设置了 Omarchy Secure Boot 并保留了它的密钥，或者你用 `sbctl` 管理你的密钥，跳到第 3 步。如果你依赖其他自定义 Secure Boot 密钥，请到此为止，并咨询管理那些密钥的人。更改它们可能会让另一个操作系统无法启动。否则，用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并按照下面针对你的固件的步骤进入 Setup Mode。保存你的最终更改并启动 Omarchy。

3. 回到 Omarchy 后，注册 Secure Boot 密钥：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，用 `systemctl reboot --firmware-setup` 直接重启进入 UEFI 设置，并在启动 Omarchy 之前将 **Secure Boot** 设置为 **Enabled**。在 **Clear All Secure Boot Keys** 之后立即进行的首次启动中，HP 固件可能会擦除一次新注册的密钥（即使直接进入 UEFI 也如此）；如果 UEFI 仍然显示 **Platform Key: Not Enrolled**，不要保存就退出，再注册一次，然后在 UEFI 中启用 **Secure Boot**。在其他型号上，正常重启即可。

4. 大多数电脑在此之后会自动开启 Secure Boot。如果你的没有，在你的 UEFI 设置中开启它。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。

   在 MSI 主板上，如果你的 UEFI 设置中有 **Secure Boot Preset** 选项，确保它被设置为 **Maximum Security**，即使 Secure Boot 已自动开启也是如此。如果你暂停了 BitLocker，请在恢复它之前做这一步。**Hardware/OS Compatibility** 预设可能会允许未通过签名检查的启动组件。

5. 检查它是否在工作。每一行都应显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停了 BitLocker，启动进入 Windows 并[把它重新开启](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

按照针对你的固件的步骤进入 Setup Mode。在其他品牌上，选择清除**所有** Secure Boot 密钥的选项。只在那些步骤要求时才选择 **Restore Factory Keys**。避免使用 **Reset All Keys** 和 **Reset BIOS Defaults**。不同型号的菜单名称各不相同，所以如果你找不到该选项，请查看你电脑的说明书。

| 品牌 | 在哪里找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。让 Custom Mode 保持开启。在带有 InsydeH2O _Security_ 菜单的型号（例如 XPS 13 DX13260）上，将 **Secure Boot** 设置为 **Enabled**，将 **Select Secure Mode** 设置为 **Audit Mode**，然后在 _Expert Key Management_ 下启用 **Custom Mode** 并将 **Delete all Keys** 设置为 **YES**；接受重启时显示的任何确认代码。参见[故障排除](#troubleshooting)。如果之后在带有显卡的台式机上启动时屏幕一直黑屏，把显示器插到主板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 并不能清除全部密钥。 |
| **ASUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后选择 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，关闭 **Provision Factory Default Keys**，然后选择 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后选择 _Key Management > Reset to Setup Mode_。如果它提议 **Reset without saving**，回答否。 |
| **ASRock** | _Security > Secure Boot_：将 **Secure Boot Mode** 设置为 **Custom**，然后选择 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（OmniBook 上是 _Boot Options_）：**Clear All Secure Boot Keys**，然后在重启时确认。 |
| **Framework** | _Security > Secure Boot > PK Options_：只删除 **Platform Key (PK)**。删除 PK 时让 **Enforce Secure Boot** 保持原样。避免使用 **Erase all Secure Boot Settings**，它在受影响的固件上可能会向 Linux 隐藏 Secure Boot 状态。如果你已经擦除了密钥，关闭 **Enforce Secure Boot**，选择 **Restore Secure Boot to Factory Settings**，然后保存并启动一次 Omarchy。回到固件删除 PK，并让 **Enforce Secure Boot** 保持关闭，直到 Omarchy 注册了它的密钥。注册并重启后，如果 Secure Boot 仍保持关闭，在 UEFI 中把 **Enforce Secure Boot** 重新开启。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动设置更改时，它可能会要求提供它的恢复密钥。所以如果你也在使用带有 BitLocker 的 Windows，在设置 Secure Boot 时暂停它。（在这里暂停就够了。将 Omarchy 安装在 Windows 旁边则不同：为此，BitLocker 必须[完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，把你的 48 位恢复密钥保存在这台电脑之外的地方。然后，在更改任何 UEFI 设置之前，在 Windows 中以管理员身份打开终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备重新开启 BitLocker 时，从你电脑自带的启动菜单启动 Windows，并在管理员终端中运行这个：

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你使用带有 BitLocker 的 Windows，先[暂停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并将 **Secure Boot** 设置为 **Disabled**。
3. 回到 Omarchy 后，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停了 BitLocker，启动进入 Windows 并[把它重新开启](#windows-and-bitlocker)。

### 故障排除

| 问题 | 解决方法 |
|---|---|
| 检查提到了 DKMS 模块 | DKMS 模块是你电脑自己构建的驱动程序，Secure Boot 无法加载它们。删除它点名的 `-dkms` 软件包及其在 `/var/lib/dkms` 中遗留的文件夹，或将其替换为 Omarchy 的已签名版本，例如用 `linux-omarchy-nvidia-open` 替换 `nvidia-open-dkms`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。已签名的驱动程序需要 `linux-omarchy` 是你唯一的内核，而且不能被阻止更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 设置中开启 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 设置，选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中开启 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重启。 |
| 注册过程中出现 `immutable` 密钥错误 | 已有的固件密钥可能在阻止注册。如果你要用新密钥进行设置，按照[针对你的固件的说明](#clearing-secure-boot-keys)进入 Setup Mode。 |
| 设置反复要求你清除密钥，或者 UEFI 只提供 **Audit Mode** | 在受影响的 Dell 固件上，清除所有 Secure Boot 密钥，并在 UEFI 中选择 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 固件（_Security_ 选项卡）上，将 **Secure Boot** 设置为 **Enabled**，将 **Select Secure Mode** 设置为 **Audit Mode**，然后在 _Expert Key Management_ 下将 **Custom Mode** 设置为 **Enabled** 并将 **Delete all Keys** 设置为 **YES**，并接受重启时显示的确认代码。固件处于 Audit Mode 时，Secure Boot 强制执行保持关闭。启动 Omarchy 并打开 _Setup > Security > Secure Boot_。如果提供了 **Re-enroll Secure Boot keys**，就选择它，然后确认 **Enable Secure Boot now?** 并按照向导的重启说明操作。 |
| 重启后出现 `SecureBoot=0` | 在你的 UEFI 设置中开启 **Secure Boot**。在 ASUS 主板上，还要将 **OS Type** 设置为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，例如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行上列出的每个路径使用 `sudo sbctl remove-file <path>`。如果错误点名的是内核，用 `sudo pacman -S linux-omarchy` 重新安装它。如果它点名的是加载程序，运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要对 Omarchy 的文件使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |
