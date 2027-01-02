# 无人值守安装

本章写给那些要在许多机器或虚拟机（VM）上安装 Omarchy、且不想每次都回答安装程序问题的人。如果你装的是自己的电脑，可以跳过本章。

Omarchy ISO 可以在无人坐在键盘前时自行完成安装。你只需把答案以几个文件的形式放在一个小小的第二块驱动器上。如果安装程序发现一块标有 `cidata` 且带有这些文件的第二块驱动器，它就会把文件复制出来，完全跳过设置向导，并自行重启进入安装完成的系统。无需特殊的 ISO 构建，也没有额外的启动菜单项：没有连接这样的驱动器时，一切照旧，你会看到正常的向导。

这让 Omarchy 非常适合作为一次性开发环境的基础镜像：在 Proxmox 或用 Packer 创建一台 VM，启动它，重启后输入一次磁盘密码，然后通过 SSH 登录进去。`cidata` 这个标签不是 Omarchy 发明的。它是 cloud-init——配置云机器的标准工具——为其 `NoCloud` 驱动器使用的标签，所以所有常见的虚拟化工具都已经知道如何连接这样的驱动器。

## 配置文件

这些文件正是安装程序自己的向导所写入的文件，所以获取一套起始文件的最简单办法，就是运行一次交互式安装（比如在 VM 中），然后把写入 `/root` 的内容复制出来：

| 文件 | 必需 | 用途 |
|------|----------|---------|
| `user_configuration.json` | 是 | 磁盘、主机名、时区、键盘 |
| `user_credentials.json` | 是 | 用户名和密码哈希，以及磁盘加密密码 |
| `authorized_keys` | 否 | SSH 公钥，每行一个 |
| `tailscale_authkey` | 否 | Tailscale 身份验证密钥，用于在首次启动时加入你的 tailnet（你的私有 Tailscale 网络） |

填写时需注意以下几点：

- 用 `openssl passwd -6 "yourpassword"` 为 `user_credentials.json` 生成密码哈希。
- 磁盘加密密码放在 `user_credentials.json` 的顶层，字段为 `encryption_password`。安装程序从这里读取它，而不是从 `user_configuration.json` 中的 `disk_encryption` 块读取。没有它，除非延迟预配，否则安装会在接触磁盘之前停止。
- 用于 git 提交的姓名和电子邮件不属于安装的一部分。等机器启动后，再通过 SSH 等方式，用 `omarchy setup git --name "Jane Doe" --email jane@example.com` 设置它们。

因为 cidata 驱动器中存有磁盘密码，请把它当作秘密来对待，它就是秘密。

### 在尚无所有者的情况下安装

你也可以放入一个名为 `defer-provisioning` 的空文件，来代替 `user_credentials.json`。这会运行与你可通过交互方式触发的相同的[为另一位所有者做准备的安装](02-getting-started.md)：机器在安装时不带任何个人信息，谁第一个启动它，谁就选择键盘并创建自己的用户。这就是供镜像制作设备使用的模式，在这种情况下，驱动器根本不应该携带任何人的凭据。

## SSH 访问

当 `authorized_keys` 存在时，安装程序会将这些密钥设置为该用户的 `~/.ssh/authorized_keys`，启用 `sshd`（接受 SSH 登录的服务），并在防火墙中为其放行。标准 Omarchy 安装默认禁用该服务且关闭该端口，所以无人值守的机器否则将无法访问。安装程序只会添加你的密钥。它不会放宽 SSH 守护程序的任何其他身份验证设置。

当 `tailscale_authkey` 存在时，机器则会在首次启动时加入你的 tailnet：Tailscale 会从 ISO 附带的软件包中安装，防火墙会放行 tailnet 接口，并且一旦机器真正连上网络，后台任务就会立即运行加入操作，并不断重试直到成功。请使用可重复使用、预先授权的密钥，这样一个驱动器镜像就能供许多机器使用。

## 构建 cidata 驱动器

任何带有正确标签的文件系统都可以。一个小巧的 ISO 是简单的做法：

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

然后把它与 Omarchy ISO 一起连接到 VM 上。下面是一个完整的 Proxmox 示例：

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

启动顺序故意把磁盘列在第一位：空磁盘在首次启动时会穿透到 ISO，从此以后，安装好的系统则永远从磁盘启动。

## 启动时的磁盘密码

每次安装都经过加密，所以无人值守安装并非完全无人值守：每次启动时仍然需要有人输入磁盘密码。

- 必须在无人值守的情况下启动的机器，可以在首次启动后开启[免密码登录](49-security.md#passwordless-login)。
- 使用 `defer-provisioning` 时，首次启动会自行解锁以进行设置，此后在那里选择的密码将用于解锁驱动器。
