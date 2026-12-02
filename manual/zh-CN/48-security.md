# 安全

Omarchy 对安全极其重视。它是 meant to be 一款你可以在_现实世界_中用来做_真正工作_的操作系统。丢失一台笔记本电脑不能演变成一场安全紧急事件。所以我们是这样做的：

1. *全磁盘加密始终开启*：这是保护你的数据物理安全最重要的一步。如果你的电脑丢失或被盗，数据会使用标准的 LUKS (Linux Unified Key Setup) 完全加密。
2. *防火墙默认启用*：所有传入流量默认都会被阻止，只有少数例外：供 [LocalSend](https://localsend.org/) 使用的端口 53317；发往计算机自身解析器（位于 Docker 网桥地址 (172.17.0.1)）的 DNS 查询，这些查询从 Docker 分配给其容器的私有地址范围内被接受；以及多播 DNS（端口 5353），它让打印机和你网络上的其他设备能够相互发现，也会在那里公布你的计算机名称。在这些之外，防火墙还保留了 UFW 的标准放行：ping、从路由器获取地址 (DHCP)，以及 UPnP 发现。甚至 ssh 也处于关闭状态，直到你通过 _Setup > Security > SSHD_ 将其开启；该操作会授权你的 SSH 密钥、关闭密码登录，然后才开放 22 端口（并加以速率限制以抵御暴力破解）。我们甚至使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 配置锁定 Docker 访问，防止你的容器意外暴露给全世界。
3. *Arch 始终拥有最新更新*：Arch 是 Omarchy 所基于的底层发行版，它是一个滚动发行版。这意味着，任何软件包中发现并修复的安全漏洞，都能很快通过 `omarchy-update` 安装。这样你始终运行的是所有内容的最新、最安全版本。
4. *Omarchy 维护自己的软件包和镜像*：Omarchy 默认仅依赖 Arch 自己的 core/extra/multilib 仓库（在 ARM 机器上是 Arch Linux ARM 的仓库）以及其自身的 Omarchy Package Repository。你可以直接从 AUR 安装软件，但基础安装不会这样做——只有少数可选安装，例如第三方浏览器，会从 AUR 拉取。
5. *Cloudflare 保护我们免受 DDoS*：Omarchy 的分发基础设施——ISO、Omarchy 软件包、Arch 镜像——都受到 Cloudflare 强大的 DDoS 防护盾保护，并托管在其 CDN 上。这提供了出色的可用性。

## 更改你的密码

在加密安装中你有两个密码：一个在启动时解锁驱动器，另一个用于登录和 `sudo`。Setup 会让它们保持相同。Omarchy 菜单中的 _Update > Password_ 会同时更改两个密码，所以它们保持相同：它会询问当前的驱动器密码，然后询问新密码，更改驱动器的密码，然后将你的登录密码设置为与之匹配。没有驱动器加密时，它只更改你的登录密码。如果更改被中断，再次运行 _Update > Password_：它会询问当前解锁驱动器的密码，完成更改，并将你的登录密码设置为它。要更改另一个加密驱动器的密码，在终端中运行 `omarchy-drive-password`。

## 转交一台你已使用过的机器

如果你要把机器交给其他人，你不必重新安装它。在 Omarchy 菜单中运行 _Remove > Factory Reset_，输入 `reset` 确认，在询问时输入你的驱动器加密密码，然后重启。这会擦除每个用户帐户以及 `/home` 中的一切，丢弃你自安装以来所做的所有软件包和系统更改，并清除机器的身份信息——网络连接、主机密钥，全都清除。重新启动后出现的是首次启动时的设置向导，它已准备好让新所有者输入他们自己的姓名和密码；如果驱动器已加密，这个密码也会解锁驱动器。

它的工作方式是恢复安装程序拍摄的基线快照，所以它仅在从 Omarchy ISO 安装的机器上可用。而在未加密安装的驱动器上（较旧的安装程序允许这样做），重置只是删除而不是安全擦除，所以如果数据敏感，应改为全新安装。

## 免密码 sudo

有时你希望 `sudo` 不再询问密码，最常见的是当一个 AI agent 正在为你做一长段系统工作时。_Setup > Security > Passwordless Sudo_ 会询问允许访问多长时间：**15 分钟**、**1 Hour**、**1 Day**，或**永久**。访问处于活跃状态时，菜单栏其他指示器旁会出现一个红色警告图标。点击它或再次运行该命令来关闭访问。你也可以用 `omarchy-sudo-passwordless 30` 传入你自己的分钟数（从 1 到 1440），或使用 `omarchy-sudo-passwordless permanent`。

定时访问会自动到期，包括在跨过期期限的挂起恢复之后立即到期。重启电脑会提前结束它。永久访问会在重启后保留并保持启用，直到你禁用它。

更新或删除 Omarchy 的 settings 软件包，会在其到期支持发生变化之前终止任何临时授权。如果该命令报告授权或清理错误，请在尝试启用另一个授权之前解决它；出现错误并不意味着免密码访问未激活。

要清醒地看待这一点：当它开启时，任何以你的用户身份运行的东西都可以无需询问就以 root 身份做任何事。这正是它的全部意义所在，也正是它的全部风险所在。

## 免密码登录

有些机器启动时旁边不能有人输入磁盘密码：一台远程机器、一台家庭服务器，或者一台你交给 agent 的机器。_Setup > Security > Passwordless Login_ 会把一把能解锁磁盘的密钥放进启动镜像，这样机器就能直接启动到你的桌面，适用于**下次启动**、**接下来的 3 次启动**，或**始终**。从睡眠唤醒时也不再要求你的密码。再次运行它来关闭它，这会从磁盘上移除该密钥。

当它开启时，加密就不再能保护机器免受拿走它的人的攻击：密钥会随机器一起旅行。只在你需要的那段时间开启它。

## Secure Boot

Omarchy 提供可选择的 UEFI Secure Boot，适用于 x86_64，使用由 Omarchy 签名的引导加载程序和内核。你不需要在你的机器上生成、存储或轮换内核签名密钥：Omarchy 集中签名引导加载程序和内核，`omarchy-boot-secure` 会将 Omarchy 的公共 Root CA 与 Microsoft 的密钥一起注册。

在启用 Secure Boot 之前，确认你的机器符合以下要求：

- **x86_64 UEFI 固件**，并在 UEFI 设置中启用 **TPM 2.0** 和**硬件 IOMMU** (Intel VT-d 或 AMD-Vi)。目前不支持 BIOS/传统启动、Intel 和 T2 Mac、Steam Deck、HP ZBook Ultra G3a 16 以及 ARM (`aarch64`)。
- **`systemd-boot` 处于活跃状态：** 用 `omarchy-boot-backend` 检查。如果你的机器使用 Limine，先用 _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`) 切换，该操作需要两次成功启动才能完成，并用 `omarchy-boot-switch status` 确认 `Switch: active`。切换会移除 Limine 快照，并可能从启动菜单中去掉其他 OS 条目。
- **无活跃的 DKMS 模块：** 在内核锁定 (kernel lockdown) 下，本地构建的未签名 DKMS 模块无法加载。移除任何 `*-dkms` 软件包和 `/var/lib/dkms` 下的残余目录树，或者切换到预构建的 Omarchy 驱动包 (`linux-omarchy-nvidia-open`、`linux-omarchy-nvidia-580xx`、`linux-omarchy-ipu7`、`linux-omarchy-v4l2loopback`、`linux-omarchy-openrazer`)。
- **UEFI Setup Mode（或已有的 `sbctl` 密钥）：** 你的固件必须让你将 Secure Boot 密钥清除进 Setup Mode，这样 `omarchy-boot-secure` 才能注册 Omarchy 的 Root CA。固件隐藏 Secure Boot 密钥管理的笔记本电脑（如许多 Razer Blade 型号）在 Omarchy 发布 Microsoft 签名的 shim 之前，无法注册自定义 CA。
- **休眠权衡：** 内核锁定会阻止恢复未验证的休眠镜像，所以在启用 Secure Boot 时休眠不可用。

### 启用 Secure Boot

1. 运行 `omarchy update`，如果安装了新内核则重启。

2. 安装设置工具，并在触碰 UEFI 设置之前检查你的机器：

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. 如果你与 Windows 双启动并使用 **BitLocker**，在更改任何 Secure Boot 密钥或设置（包括 User Mode 密钥更新）**之前**，在以管理员权限运行的 Windows PowerShell 中挂起 BitLocker，并随手备好你的 48 位 BitLocker 恢复密钥：

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **进入 UEFI Setup Mode（一次性的 BIOS 步骤）。** 如果你已经在 User Mode 下用 `sbctl` 管理密钥，或者 Omarchy 的 Root CA 已经注册，请跳过此步骤。备份任何你想保留的自定义密钥，用 `systemctl reboot --firmware-setup` 重启进入 UEFI 设置，并清除**所有** Secure Boot 密钥（不要选择 _Restore Factory Keys_、Dell 的 _Reset All Keys_ 或 _Reset BIOS Defaults_）：

   | Firmware / Vendor | Where to enter Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_（保持 _Enforce Secure Boot_ 启用）。 |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_。保持 _Custom Mode_ 启用并避免 _Reset All Keys_。在配有独立 GPU 的 Dell XPS 台式机上（如 XPS 8950/8960），如果删除密钥后 POST 黑屏，将显示器切换到集成显示输出。 |
   | **ThinkPad / Lenovo** | 使用 _Security > Secure Boot_ 下特定型号的选项，清除**所有** Secure Boot 密钥。仅清除 `PK` 可能使 `KEK` 和 `db` 不可变。 |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ 或 _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_（或 _Delete all Secure Boot variables_）。 |

5. 启动回到 Omarchy 并启用 Secure Boot：

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. 重启。许多主板在注册后会自动开启 Secure Boot；如果你的主板没有开启，打开 UEFI 设置并将 **Secure Boot** 设为 **Enabled**。启动回到 Omarchy 后，验证全部 14 项检查都通过：

   ```bash
   sudo omarchy-boot-secure status
   ```

7. 如果你与 Windows 双启动，通过你的固件启动菜单启动 Windows，确认它能干净地启动。如果在第 3 步中挂起了 BitLocker，在以管理员权限运行的 PowerShell 中验证 `Confirm-SecureBootUEFI` 返回 `True`，并恢复 BitLocker，使其重新针对更新的 Secure Boot 数据库进行封存：

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

永远不要对 Omarchy 的内核或 `systemd-boot` 运行 `sbctl sign`——两者都是由 Omarchy 预先签名的，`omarchy-boot-secure` 会拒绝本地重新签名的副本。

### 禁用 Secure Boot

1. 如果你与 Windows 双启动并使用 BitLocker，在更改 UEFI Secure Boot 设置或恢复出厂密钥之前，挂起 BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`)。
2. 重启进入 UEFI 固件设置，并将 **Secure Boot** 设为 **Disabled**。
3. 启动回到 Omarchy 并运行：

   ```bash
   sudo omarchy-boot-secure disable
   ```

当固件仍然报告 Secure Boot 已启用时，`omarchy-boot-secure disable` 会拒绝执行，这样你就不会意外让你的机器无法启动。禁用后，你可以选择在 BIOS 中恢复出厂密钥，然后启动 Windows 以恢复 BitLocker。

### 故障排除

- **`Active DKMS modules (...) cannot load under lockdown=integrity`：** 移除所列的 `*-dkms` 软件包和 `/var/lib/dkms` 下的残余目录，或者切换到预构建的签名包，如 `linux-omarchy-nvidia-open` 或 `linux-omarchy-nvidia-580xx`，然后重新运行 `sudo omarchy-boot-secure --check`。
- **`File is immutable: .../KEK-...` 或 `db-...`：** 只清除了 `PK`。使用能清除**所有** Secure Boot 密钥的固件选项，重启，并重试 `sudo omarchy-boot-secure enable`。
- **`Stored kernel image has an extra signature` 或 `Signed systemd-boot loader has an extra signature`：** 用 `sudo sbctl remove-file <path>` 取消跟踪所报告的路径，重新安装 `linux-omarchy` 或 `systemd-boot-omarchy-signed`，运行 `sudo omarchy-boot-rebuild`，然后重试。
- **在恢复出厂设置或恢复旧快照期间出现 `Omarchy Secure Boot is enabled`：** 先在固件里关闭 Secure Boot，并运行 `sudo omarchy-boot-secure disable`。

## Signing Keys

所有 ISO 签名和 Omarchy 仓库软件包的公共密钥是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上验证](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 软件包也包含它，并将被用来无缝推出任何潜在更新。

你可以通过在其 URL 上添加 `.sig` 找到任何 ISO 版本的签名，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`。
