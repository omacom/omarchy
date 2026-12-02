# 無人值守安裝

Omarchy ISO 可以在鍵盤前無人的情況下自行完成安裝。如果安裝程式找到第二個標籤為 `cidata` 且帶有其設定檔的磁碟機，它會將這些檔案複製出來、完全跳過設定精靈，並自行重新開機進入已完成的系統。不需要特殊的 ISO 建置版本，也不需要額外的開機選單項目——若未連接這類磁碟機，一切都不會改變，你會看到平常的精靈。

這讓 Omarchy 非常適合作為用完即棄的開發環境基礎映像：在 Proxmox 中或用 Packer 建立 VM，啟動它，待它重新啟動後輸入一次磁碟密碼，再透過 SSH 連入。`cidata` 是 cloud-init 的 `NoCloud` 標籤，因此所有常見的虛擬化工具都已經知道如何連接這類磁碟機。

## 設定檔

這些檔案正是安裝程式自己的精靈所寫入的內容，因此取得一組起始檔案最簡單的方法，就是執行一次互動式安裝（例如在 VM 裡），然後複製它寫入 `/root` 的內容：

| 檔案 | 必填 | 用途 |
|------|----------|---------|
| `user_configuration.json` | 是 | 磁碟、主機名稱、時區、鍵盤 |
| `user_credentials.json` | 是 | 使用者名稱與密碼雜湊，以及 LUKS 通行碼 |
| `authorized_keys` | 否 | SSH 公開金鑰，每行一把 |
| `tailscale_authkey` | 否 | 首次開機時加入你的 tailnet 用的 Tailscale 驗證金鑰 |

使用 `openssl passwd -6 "yourpassword"` 產生 `user_credentials.json` 的密碼雜湊。

用於 git 提交的姓名與電子郵件不包含在安裝內容中。機器啟動後再設定，例如透過 SSH 使用 `omarchy setup git --name "Jane Doe" --email jane@example.com`。

你也可以放入一個名為 `defer-provisioning` 的空檔案，來取代 `user_credentials.json`。這會執行與你可透過互動方式觸發的相同的[為另一位擁有者做準備的安裝](02-getting-started.md)：機器會在沒有任何個人資料的情況下完成安裝，而第一位啟動它的人可以選擇自己的鍵盤並建立自己的使用者。這是給映像製作機台用的模式，該磁碟機上完全不應攜帶任何人的憑證。

## SSH 存取

當 `authorized_keys` 存在時，安裝會將這些金鑰設定為該使用者的 `~/.ssh/authorized_keys`、啟用 `sshd`，並在防火牆中開放它。（原廠 Omarchy 安裝隨附 openssh，但服務預設停用且連接埠關閉，因此無人值守的機器否則將無法連入。）安裝只會加入你的金鑰——不會放寬 SSH 守護程序的任何其他驗證設定。

當 `tailscale_authkey` 存在時，機器會改為在首次開機時加入你的 tailnet：Tailscale 會從 ISO 內附的套件安裝，防火牆會允許 tailnet 介面，而背景工作會在機器真正連上網路時立刻執行加入，並持續重試直到成功。請使用可重複使用且已預先授權的金鑰，這樣一份磁碟機映像就能供多台機器使用。

## 建立 cidata 磁碟機

任何具有正確標籤的檔案系統都可以使用。一個小小的 ISO 是最簡單的方法：

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

接著將它與 Omarchy ISO 一起連接到 VM。以下是一個完整的 Proxmox 範例：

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

這是故意把開機順序中的磁碟排在第一位：第一次開機時，空白磁碟會直接略過並改用 ISO 開機，之後安裝好的系統就會永遠從磁碟開機。

## 兩個注意事項

每一次安裝都會加密，所以無人值守安裝並非完全無人值守——還是需要有人在每次開機時輸入 LUKS 通行碼。若機器必須在無人現場時開機，可在首次開機後開啟[免密碼登入](48-security.md#passwordless-login)。使用 `defer-provisioning` 時，第一次開機會自行解鎖以進行設定，而在該處選擇的密碼從此以後就能解鎖磁碟機。

通行碼放在 `user_credentials.json` 的最上層，欄位為 `encryption_password`——archinstall 會從那裡讀取，而不是從 `user_configuration.json` 中的 `disk_encryption` 區塊讀取——因此請把 cidata 磁碟機當作真正的機密看待。若沒有通行碼，除非延後佈建，否則安裝會在碰觸任何磁碟之前就停止。
