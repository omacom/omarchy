# 无人值守安装

Omarchy ISO 可以在无人操作键盘的情况下自行安装。如果安装程序发现第二块标为 `cidata` 并带有其配置文件的驱动器，它就会把这些文件复制出来，完全跳过设置向导，并自行重启进入安装完成的系统。不需要特殊的 ISO 构建，也不需要额外的启动菜单项——没有连接这样的驱动器时，一切都不会改变，你得到的仍是常规向导。

这让 Omarchy 非常适合作为一次性开发环境的基础镜像：在 Proxmox 中或用 Packer 创建一台 VM，启动它，在它重启后输入一次磁盘密码，然后通过 SSH 登录。`cidata` 是 cloud-init 的 `NoCloud` 标签，因此所有常见的虚拟化工具都已经知道如何连接这样的驱动器。

## 配置文件

这些文件正是安装程序自己的向导所写入的文件，因此获得一套起始文件的最简单方法，就是运行一次交互式安装（比如在 VM 中），然后把其中写入 `/root` 的内容复制出来：

| 文件 | 必需 | 用途 |
|------|----------|---------|
| `user_configuration.json` | 是 | 磁盘、主机名、时区、键盘 |
| `user_credentials.json` | 是 | 用户名和密码哈希，以及 LUKS 密码短语 |
| `authorized_keys` | 否 | SSH 公钥，每行一个 |
| `tailscale_authkey` | 否 | 用于在首次启动时加入你的 tailnet 的 Tailscale 认证密钥 |

使用 `openssl passwd -6 "yourpassword"` 为 `user_credentials.json` 生成密码哈希。

用于 git 提交的姓名和邮箱不属于安装的一部分。等机器启动后设置，例如通过 SSH 使用 `omarchy setup git --name "Jane Doe" --email jane@example.com`。

你也可以用一个名为 `defer-provisioning` 的空文件代替 `user_credentials.json`。这会运行与你可通过交互方式触发的[为另一位所有者做准备的安装](02-getting-started.md)相同的流程：机器在不带任何个人信息的情况下完成安装，第一个启动它的人来选择自己的键盘并创建自己的用户。这就是供镜像制作设备使用的模式，在这种模式下，驱动器根本不应携带任何人的凭据。

## SSH 访问

当 `authorized_keys` 存在时，安装程序会将这些密钥设置为该用户的 `~/.ssh/authorized_keys`，启用 `sshd`，并在防火墙中为它打开端口。（标准 Omarchy 安装附带 openssh，但服务默认禁用、端口默认关闭，因此一台无人值守的机器否则将无法访问。）安装程序只添加你的密钥——它不会放宽 SSH 守护程序的任何其他身份验证设置。

当 `tailscale_authkey` 存在时，机器会在首次启动时加入你的 tailnet：Tailscale 从 ISO 捆绑的软件包中安装，防火墙允许 tailnet 接口，并且一旦机器真正连上网络，一个后台任务就会运行加入操作，并不断重试直至成功。使用可重复使用、预先授权的密钥，这样一份驱动器镜像就能服务多台机器。

## 构建 cidata 驱动器

任何带有正确标签的文件系统都可以。一份微型 ISO 是简单的做法：

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

然后将它与 Omarchy ISO 一起连接到 VM。下面是一个完整的 Proxmox 示例：

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

启动顺序故意把磁盘列在第一位：空磁盘会在首次启动时回退到 ISO，而安装完成的系统从此以后都从磁盘启动。

## 两个注意事项

每次安装都是加密的，所以无人值守安装并非完全无人值守——每次启动时仍需要有人输入 LUKS 密码短语。一台必须在无人现场的情况下启动的机器，可以在首次启动后开启[免密码登录](48-security.md#passwordless-login)。使用 `defer-provisioning` 时，首次启动会自动解锁以供设置，而在那里选择的密码从那以后负责解锁驱动器。

密码短语位于 `user_credentials.json` 的顶层，名为 `encryption_password`——archinstall 从那里读取它，而不是从 `user_configuration.json` 中的 `disk_encryption` 块读取——因此请把 cidata 驱动器当作它本身所是的秘密来对待。没有密码短语时，除非延期置备，否则安装程序会在触碰任何磁盘之前就停止。
