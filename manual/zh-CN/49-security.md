# 安全

Omarchy 对安全极其认真。这应该是一个你能在_现实世界_里用来做_真正工作_的操作系统，在那里，丢掉一台笔记本电脑不能演变成一场安全紧急事件。开箱即用，你什么都不用设置：

- **当前的 Omarchy ISO 会加密你的系统和文件。** 它使用 LUKS，也就是 Linux 的标准磁盘加密。如果你的电脑丢失或被盗，磁盘密码会保护你的文件。较早的安装可能是在没有加密的情况下设置的。
- **防火墙已开启。** 除家庭网络需要的那一点之外，所有入站流量都会被阻止。参见[防火墙](#the-firewall)。
- **安全修复来得很快。** Arch，也就是 Omarchy 所基于的发行版，是一个滚动发行版，所以任何漏洞的修复在打包完成后就能立刻获得。运行 `omarchy update`，你就有了。
- **你的软件来自一份很短的来源列表。** 参见[你的软件来自哪里](#where-your-software-comes-from)。

本章其余部分讲的是你可以更改的东西：你的密码、机器什么时候向你索要密码、如何把一台机器转交出去，以及 Secure Boot。关于指纹和 FIDO2 登录，参见[硬件身份验证](38-hardware-authentication.md)。

## 更改你的密码

加密安装有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。设置时会让它们相同，而 Omarchy 菜单（`Super + Space`）里的 _Update > Password_ 会同时更改两者，所以它们保持相同。它会先索要当前的驱动器密码，然后索要新密码，更改驱动器的密码，然后将你的登录密码设置成一致。

- 在没有驱动器加密的机器上，它只更改你的登录密码。
- 如果更改被中断，再运行一次 _Update > Password_。它会索要现在能解锁驱动器的那个密码，完成更改，并把你的登录密码设置成它。
- 要更改另一块加密驱动器的密码，在终端里运行 `omarchy drive password`。

## 无密码 sudo

有时你会希望 `sudo` 不再反复索要密码，最常见的是当一个 AI 智能体正在替你做一长段系统工作时。_Setup > Security > Passwordless Sudo_ 会开启它，而且它会一直保持开启，包括重启之后，直到你关闭它。一整个期间，顶栏里其他指示器旁边会有一个警告图标，在大多数主题里是红色的。点击它，或者再次运行那个命令，就能关闭无密码 sudo。从终端运行的话，命令是 `omarchy security passwordless sudo`。

如果该命令报告授权或清理错误，在再次尝试之前先解决它：出现错误并不意味着无密码 sudo 已经关闭。

对这一点要心里有数：当它开启时，任何以你的用户身份运行的东西，都可以在不被询问的情况下以 root 身份做任何事。这正是它的全部意义所在，也是它的全部风险所在。

## 磁盘锁定

在一台带有 TPM 2.0 安全芯片的电脑上，_Setup > Security > Disk Lock_ 会把你的加密磁盘与这台电脑绑定。你在启动时仍然输入相同的磁盘密码，但它只能与这块芯片一起起作用，所以有人就算把磁盘拆出来，或者把它复制走，也不能只靠密码打开它。新安装通常会在电脑支持时自动开启它，但对于你自己准备的加密磁盘，它会保持关闭。

开启它会给你一个恢复密钥，除非磁盘已经有了一个。把它保存在你的密码管理器里：如果芯片将来被重置或更换，它能打开磁盘。再次选择 Disk Lock 就能关闭它，在把磁盘移到另一台电脑或更换主板之前，你应该这样做。在终端里，`omarchy security tpm` 做的也是同样的事。

## 无密码登录

有些机器启动时旁边不能有人来输入磁盘密码：一台远程机器、一台家庭服务器，或者一台你已经交给某个智能体的机器。_Setup > Security > Passwordless Login_ 会把一把能解锁磁盘的密钥放进启动镜像里，这样机器就会直接启动到你的桌面。从睡眠中唤醒时也不再索要你的密码。它会一直保持开启，顶栏里带有一个警告图标，直到你点击那个图标或再次运行它来关闭它，关闭时就会从磁盘上移除那把密钥。

当它开启时，加密就不再能保护机器免受拿到它的人的侵害：密钥是跟着机器一起走的。只在你需要的那段时间里开启它。（关于这类机器的无人值守安装，参见[无人值守安装](06-unattended-installs.md)。）

## SSH 密钥

每一台带有 TPM 的电脑，也就是 2016 年以来大多数笔记本电脑内置的那块安全芯片，都可以有一把属于它自己的 SSH 密钥，并与那块芯片绑定。任何秘密都不会在你的电脑之间复制，丢掉一台笔记本电脑就意味着移除一把密钥。运行 `omarchy security ssh key` 来查看这台电脑的公钥。第一次运行时，它会创建一把。

这把密钥工作时不需要密码短语，也不会弹出提示，而且它的文件在任何其他机器上都没用，所以它不能被复制出去并在别处使用。在这台电脑上以你的身份运行的程序，在它运行期间仍然可以使用它。TPM 密钥是 ECDSA，而不是 Ed25519，GitHub 和 OpenSSH 都接受它。

没有 TPM 的电脑，比如 Apple Silicon Mac，不会从 Omarchy 获得密钥。自己带一把吧，并给它加上密码短语。

要在你的电脑之间使用这把密钥，用 `gh auth login` 登录，这样 SSH 菜单里就会显示 Publish 和 Revoke。

1. 在每台电脑上选择 _Setup > Security > SSH > Publish Key to GitHub_，或者运行 `omarchy security ssh publish`。如果还没有密钥，它会创建一把，复制它，并打开 GitHub 添加它的页面。用电脑的名字给它起标题，这样你就能把它们区分开。这也是让你能通过 SSH 进行 `git push` 的东西。
2. 在一台你想登录进去的电脑上，选择 _Setup > Security > SSH > Allow Logins_，并选择从 GitHub 获取你的密钥。
3. 当你添加或淘汰一台电脑时，在那些你会登录进去的电脑上选择 _Setup > Security > SSH > Sync Keys from GitHub_（或者运行 `omarchy security ssh sync`）。它会添加这之后发布的密钥，并移除那些你已经从 GitHub 删除的密钥。你手动添加的密钥不会被动。每个账户都会固定到它的 GitHub 账户 ID 上，所以如果将来有其他人接管了你的用户名，同步会拒绝，而不是让他们的密钥进来。在你给自己的账户改名之后，同步新名字。

要淘汰一台电脑，或者切断一台你已经丢失的电脑，选择 _Setup > Security > SSH > Revoke Key on GitHub_（或者运行 `omarchy security ssh revoke`）。它会打开 GitHub 上你的密钥页面，并显示这台电脑的指纹，这样你就能删对那一把，然后按步骤 3 同步。如果你删除了 GitHub 账户上的最后一把密钥，同步会拒绝，而不是把你锁在外面，所以请手动从 `~/.ssh/authorized_keys` 里移除它的 `github:` 行。

如果一个已同步账户上的每一把密钥都已经有了本地 SSH 限制，同步会把它的 GitHub 账户 ID 记录在 `~/.ssh/authorized_keys` 里的一条 `# omarchy-ssh-sync` 注释中。移除那条注释，就能在保留你受限制密钥的同时停止同步。

GitHub 会移除一年内没有被它使用过的密钥。一台只会登录到你的其他电脑的电脑，就会这样掉下去，下一次同步就会移除它的访问权限。

## SSH 代理

在一台带有 TPM 的电脑上，Omarchy 开箱即用地运行一个 SSH 代理：TPM 代理，它持有这台电脑的密钥。你用 `ssh-add` 添加的其他密钥会继续进入它后面的 OpenSSH 自己的代理，所以一个代理就能同时服务两者，而且你每次登录只需要输入一次密钥的密码短语。

如果你之前设置过较旧的 gcr 代理，Omarchy 没有动它。选择 _Setup > Security > SSH > Switch to TPM_ 切换过去，然后注销并重新登录。它会创建这台电脑的密钥，而且如果 `~/.ssh/config` 把 ssh 指向 gcr，它会把那一行指向 TPM 代理，并把旧文件保留为 `~/.ssh/config.bak`。在每次登录之后运行 `ssh-add path/to/private-key`，来解锁一把以前由 gcr 从你的密钥环里解锁的密钥。

如果你把 1Password 用于 SSH，它在 `~/.ssh/config` 里的 `IdentityAgent` 行会让 ssh 绕过这台电脑的密钥，`omarchy security ssh key` 也会这样告诉你。移除那一行就可以使用 TPM 密钥，或者两者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 演示了如何让 TPM 代理也能访问 1Password 的密钥。

## 防火墙

防火墙默认开启，并阻止所有入站流量，只有少数例外：

| 允许入站 | 原因 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 文件共享 |
| Multicast DNS (port 5353) | 让打印机和你网络上的其他设备互相找到对方。它也会在那里公布你电脑的名字。 |
| Ping, DHCP, and UPnP discovery | UFW 的标准放行项，包括从你的路由器获取地址 |
| DNS queries from Docker containers | 仅在 Docker 网桥地址 (172.17.0.1) 上接受，也就是电脑自己的解析器，来源是 Docker 给其容器的私有地址范围 |

还有两样东西被锁住了，而你可能以为它们是开着的：

- **SSH 是关闭的**，直到你通过 _Setup > Security > SSH > Allow Logins_ 打开它，它会授权你的 SSH 密钥，关闭密码登录，然后才打开 22 端口（对暴力破解进行速率限制）。同一菜单里的 _Stop Logins_ 会再次关闭它。
- **Docker 不能不小心把端口开到全世界。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 的设置，来防止你的容器被暴露出去。

## 你的软件来自哪里

默认情况下，Omarchy 只依赖来自 Arch 自己的 core/extra/multilib 仓库（在 ARM 机器上是 Arch Linux ARM 的仓库）和它自己的 Omarchy Package Repository 的软件包。你可以从 AUR 安装软件，但基础安装不会这样做。只有少数几个可选安装，比如第三方浏览器，会从 AUR 拉取。

Omarchy 的分发基础设施（这些 ISO、Omarchy 软件包、Arch 镜像）托管在 Cloudflare 的 CDN 上，位于它的 DDoS 防护之后，这让它保持可用。所有东西都经过签名，参见[签名密钥](#signing-keys)。

## 把你已经用过的机器转交出去

如果你要把你的机器交给其他人，你不必重新安装它。在 Omarchy 菜单里运行 _Remove > Factory Reset_，输入 `reset` 确认，如果被问到就输入你的驱动器加密密码，然后重启。

这会擦除每一个用户账户和 `/home` 里的所有东西，丢弃你自安装以来所做的所有软件包和系统更改，并清除机器的身份信息：网络连接、主机密钥，全部。它重新启动起来后，会是首次启动时的设置向导，准备好让它的新主人输入他们自己的名字和密码，如果驱动器是加密的，那个密码也会解锁它。

先要知道三件事：

- 它是通过恢复安装程序所拍摄的基础[快照](48-system-snapshots.md)来工作的，所以它只在从 Omarchy ISO 安装的机器上可用。
- 恢复出厂设置不是安全擦除。在未加密的驱动器上它会删除你的文件，在加密的驱动器上它会更改密码，而不会重新加密原来就在那里的内容。如果数据是敏感的，在重新安装并把机器交出去之前，使用驱动器制造商的安全擦除程序。
- 如果你开启过 Secure Boot，在重置之前[关闭它](#turn-off-secure-boot)。一台为了 Secure Boot 而被切换到 systemd-boot 的机器会回到它原来的引导加载程序，所以它的下一任主人会从头开始设置 Secure Boot。

## 签名密钥

每一个 Omarchy ISO 和软件包都经过签名，所以你可以检查你下载的东西是不是 Omarchy 发布的东西。所有 ISO 签名和 Omarchy 仓库软件包的公钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包里也包含它，而且将来任何密钥更改也是通过它到达你的机器的。

通过给任何 ISO 发布版的 URL 加上 `.sig`，你就能找到它的签名，比如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`，或者 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版的 ISO 以 `omarchy-cn` 开头，而不是那样，比如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 让你的电脑在启动引导加载程序（那个启动 Omarchy 的小小程序）和内核之前，检查它们是否经过签名，所以任何被篡改过的东西都不能在启动时加载。日常使用你不需要它，但有些游戏需要，比如 [Fortnite](23-gaming.md#fortnite)。

它能在大多数 Intel 和 AMD PC 上工作，也能在带有 TPM 2.0、ARM SMMU 和已签名的 ARM64 内核（`linux-omarchy-efi-signed`，比如受支持的 Snapdragon 笔记本电脑）的 UEFI ARM64 机器上工作。它在 Mac、Raspberry Pi、Steam Deck 上不可用，在没有 TPM 2.0 或 UEFI Secure Boot 密钥管理的 ARM 机器上也不可用。

设置它最简单的方法是 Omarchy 菜单（`Super + Space`）里的 _Setup > Security > Secure Boot_，它会引导你完成设置，并在每次重启后重新打开。如果那个菜单项不在那里，说明这次安装上 Secure Boot 不可用。下面的步骤是用手做同样的事情。在 MSI 主板上，还要检查[开启 Secure Boot](#turn-on-secure-boot)步骤 4 中的固件预设。

有几个步骤发生在你的 UEFI 设置中，也就是以前叫 BIOS 的固件设置界面。`systemctl reboot --firmware-setup` 会直接重启进入它。

### 开始之前

要知道你会放弃什么：

- Secure Boot 开启时，休眠不能工作。
- 一些较旧的快照无法恢复。

然后逐项检查这些：

- **Windows 带有 BitLocker？** 在更改你的 UEFI 设置里的任何东西之前，[暂停 BitLocker](#windows-and-bitlocker)。
- **已是最新？** 运行 `omarchy update`，如果它要求你重启，就重启。
- **TPM 2.0 和 IOMMU 已开启？** 在你的 UEFI 设置中，打开 **TPM 2.0**，也就是你电脑里的安全芯片（常被称为 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它会隔离设备能访问内存的范围（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 密钥吗？** 你的 UEFI 设置必须允许你这样做。有些笔记本电脑，比如许多 Razer Blades，不允许，所以还不能使用 Secure Boot。
- **还在带有 MBR 磁盘的 Limine 上？** 在 Omarchy 能为了 Secure Boot 切换到 systemd-boot 之前，存放你的 EFI 系统分区的磁盘必须使用 GPT。如果它发现 MBR（`dos`），切换会在做出任何更改之前停下来。
- **哪个引导加载程序？** 运行 `omarchy boot backend`。如果它显示 `limine`，你就必须使用菜单，而不是下面的步骤，因为它会先把你的电脑移到 systemd-boot，也就是 Secure Boot 需要的引导加载程序。这需要两次重启，而且不能撤销。这次迁移会删除你较旧的快照，而且 Windows 可能会从启动菜单上消失，所以在你开始之前，确保你电脑自己的启动菜单能启动 Windows。

### 开启 Secure Boot

1. 检查你的电脑是否准备好了。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什么都不打印，说明你准备好了。如果它报告了一个问题，修复它（参见[疑难解答](#troubleshooting)），然后再次运行检查。

2. 如果你已经设置过 Omarchy Secure Boot 并保留了它的密钥，或者你用 `sbctl` 管理你的密钥，跳到步骤 3。如果你依赖其他自定义 Secure Boot 密钥，就在这里停下，并向管理那些密钥的人确认。更改它们可能会让另一个操作系统无法启动。否则，用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并按照下面针对你的固件的步骤进入 Setup Mode。保存你最后的更改，并启动 Omarchy。

3. 回到 Omarchy 后，注册 Secure Boot 密钥：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，用 `systemctl reboot --firmware-setup` 直接重启进入 UEFI 设置，并在启动 Omarchy 之前把 **Secure Boot** 设置为 **Enabled**。在紧接着 **Clear All Secure Boot Keys** 之后的第一次启动时，HP 固件可能会把新注册的密钥擦掉一次（即使直接进入 UEFI 也如此）；如果 UEFI 仍然显示 **Platform Key: Not Enrolled**，不要保存直接退出，再注册一次，然后在 UEFI 中启用 **Secure Boot**。在其他型号上，正常重启即可。

4. 大多数电脑在这之后会自己打开 Secure Boot。如果你的没有，就在你的 UEFI 设置中打开它。在 ASUS 主板上，还要把 **OS Type** 设置为 **Windows UEFI Mode**。

   在 MSI 主板上，如果你的 UEFI 设置有一个 **Secure Boot Preset** 选项，确保它被设置为 **Maximum Security**，即使 Secure Boot 已经自动打开了。在你恢复 BitLocker（如果你暂停过它）之前完成这一步。**Hardware/OS Compatibility** 预设可能会允许未通过签名检查的启动组件。

5. 检查它是否正在工作。每一行都应该显示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暂停过 BitLocker，启动进入 Windows 并[把它重新打开](#windows-and-bitlocker)。

### 清除 Secure Boot 密钥

使用针对你的固件的步骤进入 Setup Mode。在其他品牌上，选择能清除**所有** Secure Boot 密钥的选项。只在那些步骤要求时才选择 **Restore Factory Keys**。避免 **Reset All Keys** 和 **Reset BIOS Defaults**。不同型号的菜单名称各不相同，所以如果你找不到那个选项，查一下你电脑的手册。

| 品牌 | 在哪里找 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：启用 **Custom Mode**，然后 **Delete All Keys**。让 Custom Mode 保持开启。在带有 InsydeH2O _Security_ 菜单的型号上（比如 XPS 13 DX13260），把 **Secure Boot** 设置为 **Enabled**，把 **Select Secure Mode** 设置为 **Audit Mode**，然后在 _Expert Key Management_ 下启用 **Custom Mode**，并把 **Delete all Keys** 设置为 **YES**；接受重启时显示的任何确认码。参见[疑难解答](#troubleshooting)。如果之后在带显卡的台式机上启动时屏幕一直黑着，把显示器插到主板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型号上，**Reset to Setup Mode** 不会把它们全清掉。 |
| **ASUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：把 **Secure Boot Mode** 设置为 **Custom**，关闭 **Provision Factory Default Keys**，然后 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，回答否。 |
| **ASRock** | _Security > Secure Boot_：把 **Secure Boot Mode** 设置为 **Custom**，然后 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（在 OmniBook 上是 _Boot Options_）：**Clear All Secure Boot Keys**，然后在你重启时确认。 |
| **Framework** | _Security > Secure Boot > PK Options_：只删除 **Platform Key (PK)**。删除 PK 时让 **Enforce Secure Boot** 保持原样。避免 **Erase all Secure Boot Settings**，它可能会在受影响的固件上把 Secure Boot 状态对 Linux 隐藏。如果你已经擦除了密钥，关闭 **Enforce Secure Boot**，选择 **Restore Secure Boot to Factory Settings**，然后保存并启动一次 Omarchy。回到固件删除 PK，并让 **Enforce Secure Boot** 保持关闭，直到 Omarchy 注册它的密钥。在注册并重启之后，如果 Secure Boot 仍保持关闭，在 UEFI 中把 **Enforce Secure Boot** 重新打开。 |

### Windows 与 BitLocker

BitLocker 是 Windows 的磁盘加密，当启动设置更改时，它可能会要求它的恢复密钥。所以如果你同时使用带 BitLocker 的 Windows，在你设置 Secure Boot 期间暂停它。（在这里暂停就足够了。把 Omarchy 安装在 Windows 旁边是另一回事：那样做，BitLocker 必须被[完全关闭](04-dual-boot-install.md#bitlocker)。）

首先，把你的 48 位恢复密钥保存到这台电脑以外的地方。然后，在更改任何 UEFI 设置之前，在 Windows 里以管理员身份打开一个终端并运行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

当你准备好重新打开 BitLocker 时，从你电脑自己的启动菜单启动 Windows，并在管理员终端中运行这个。

```powershell
manage-bde -protectors -enable C:
```

### 关闭 Secure Boot

1. 如果你使用带 BitLocker 的 Windows，先[暂停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重启进入你的 UEFI 设置，并把 **Secure Boot** 设置为 **Disabled**。
3. 回到 Omarchy，运行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暂停过 BitLocker，启动进入 Windows 并[把它重新打开](#windows-and-bitlocker)。

### 疑难解答

| 问题 | 解决方法 |
|---|---|
| 检查提到 DKMS 模块 | DKMS 模块是你电脑自己构建的驱动程序，而 Secure Boot 无法加载那些。移除它点名的那个 `-dkms` 软件包及它在 `/var/lib/dkms` 中留下的文件夹，或者用 Omarchy 的签名版本替换它，比如用 `linux-omarchy-nvidia-open` 替换 `nvidia-open-dkms`。对于 Xbox 控制器，运行 `omarchy install gaming xbox-controllers`。签名驱动需要 `linux-omarchy` 是你唯一的内核，而且不能被阻止更新。 |
| TPM 2.0 缺失 | 在你的 UEFI 设置中打开 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有一个 PCR bank 设置，选择 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 设置中打开 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 运行 `sudo omarchy boot rebuild` 并重启。 |
| 注册期间出现 `immutable` 密钥错误 | 一个现有的固件密钥可能在阻止注册。如果你是用新密钥来设置，按照[针对你的固件的说明](#clearing-secure-boot-keys)进入 Setup Mode。 |
| 设置不断要求你清除密钥，或者 UEFI 只提供 **Audit Mode** | 在受影响的 Dell 固件上，清除所有 Secure Boot 密钥并在 UEFI 中选择 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 固件（_Security_ 选项卡）上，把 **Secure Boot** 设置为 **Enabled**，把 **Select Secure Mode** 设置为 **Audit Mode**，然后在 _Expert Key Management_ 下把 **Custom Mode** 设置为 **Enabled**，把 **Delete all Keys** 设置为 **YES**，并接受重启时显示的确认码。当固件处于 Audit Mode 时，Secure Boot 强制执行保持关闭。启动 Omarchy 并打开 _Setup > Security > Secure Boot_。如果提供了 **Re-enroll Secure Boot keys**，选择它，然后确认 **Enable Secure Boot now?** 并按照向导的重启指示操作。 |
| 重启后出现 `SecureBoot=0` | 在你的 UEFI 设置中打开 **Secure Boot**。在 ASUS 主板上，还要把 **OS Type** 设置为 **Windows UEFI Mode**。 |
| 出现 `extra signature` 错误 | 另一个工具，比如 `sbctl sign`，重新签名了 Omarchy 的启动文件。运行 `sudo omarchy boot secure status`，并对 `sbctl tracking` 行上列出的每一个路径使用 `sudo sbctl remove-file <path>`。如果错误点名的是内核，用 `sudo pacman -S linux-omarchy` 重新安装它。如果它点名的是加载程序，运行 `sudo pacman -S systemd-boot-omarchy-signed`。然后运行 `sudo omarchy boot rebuild`。不要对 Omarchy 的文件使用 `sbctl sign`。 |
| 恢复出厂设置或快照恢复拒绝运行 | 先[关闭 Secure Boot](#turn-off-secure-boot)。 |
