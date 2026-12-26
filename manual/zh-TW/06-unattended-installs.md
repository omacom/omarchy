# 無人值守安裝

本章是寫給那些要在許多台機器或虛擬機器（VM）上安裝 Omarchy，又不想每次都回答安裝程式問題的人。如果你是為自己的電腦安裝，可以跳過本章。

Omarchy ISO 可以在鍵盤前沒有任何人的情況下自行完成安裝。你只要把答案以幾個檔案的形式放在一個小型的第二磁碟機上。如果安裝程式找到一個標籤為 `cidata` 且帶有那些檔案的第二磁碟機，它就會把檔案複製過來，完全跳過安裝精靈，並自行重新開機進入已完成的系統。不需要特殊的 ISO 建置，也不需要額外的開機選單項目：沒有接上這樣的磁碟機時，一切都不會改變，你看到的還是一般的精靈。

這讓 Omarchy 非常適合作為拋棄式開發環境的基礎映像：在 Proxmox 或用 Packer 建立一個 VM，開機，重新啟動時輸入一次磁碟密碼，然後用 SSH 連進去。`cidata` 這個標籤不是 Omarchy 發明的。它是 cloud-init（用於設定雲端機器的標準工具）為其 `NoCloud` 磁碟機所使用的標籤，所以所有常見的虛擬化工具都已經知道如何接上這樣的磁碟機。

## 設定檔案

這些檔案正是安裝程式自己的精靈所寫出的檔案，所以取得一組起始檔案最簡單的方法，就是跑一次互動式安裝（例如在 VM 裡），然後把寫入 `/root` 的內容複製出來：

| 檔案 | 必填 | 用途 |
|------|----------|---------|
| `user_configuration.json` | 是 | 磁碟、主機名稱、時區、鍵盤 |
| `user_credentials.json` | 是 | 使用者名稱與密碼雜湊，以及磁碟加密密碼 |
| `authorized_keys` | 否 | SSH 公鑰，一行一個 |
| `tailscale_authkey` | 否 | Tailscale 驗證金鑰，用於在首次開機時加入你的 tailnet（你的私人 Tailscale 網路） |

幾個填寫細節：

- 用 `openssl passwd -6 "yourpassword"` 為 `user_credentials.json` 產生密碼雜湊。
- 磁碟加密密碼要放在 `user_credentials.json` 的最上層，欄位是 `encryption_password`。安裝程式是從這裡讀取的，不會從 `user_configuration.json` 裡的 `disk_encryption` 區塊讀取。沒有它的話，除非延後佈建，否則安裝會在碰觸磁碟之前就停下來。
- git 提交用的姓名與電子郵件不屬於安裝的一部分。等機器啟動完成後再設定，例如透過 SSH，用 `omarchy setup git --name "Jane Doe" --email jane@example.com`。

既然裡面有磁碟密碼，就請把 cidata 磁碟機當作機密來保管，它本來就是機密。

### 在尚無擁有者的情況下安裝

你也可以放一個名為 `defer-provisioning` 的空檔案，來取代 `user_credentials.json`。這會執行與你可以互動觸發的同一個[為另一位擁有者做準備的安裝](02-getting-started.md)：機器會在沒有任何個人資料的情況下完成安裝，第一位開機的人再選擇自己的鍵盤並建立自己的使用者。這是映像製作裝置用的模式，那種磁碟機根本不應該攜帶任何人的憑證。

## SSH 存取

當 `authorized_keys` 存在時，安裝會把這些金鑰設定為使用者的 `~/.ssh/authorized_keys`，啟用 `sshd`（接受 SSH 登入的服務），並在防火牆開放它。原廠的 Omarchy 安裝預設會停用該服務、關閉連接埠，所以無人值守的機器不這樣做的話就連不進去。安裝只會加入你的金鑰，不會放寬 SSH 守護程式的任何其他驗證設定。

當 `tailscale_authkey` 存在時，機器改為在首次開機時加入你的 tailnet：Tailscale 會從 ISO 內附的套件安裝，防火牆會允許 tailnet 介面，而背景工作會在機器確實連上網路後立刻執行加入，並不斷重試直到成功。請使用可重複使用、已預先授權的金鑰，這樣一個磁碟映像就能服務許多台機器。

## 建立 cidata 磁碟機

任何標籤正確的檔案系統都可以。做一個小 ISO 是最簡單的方法：

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

然後把它連同 Omarchy ISO 一起接到 VM 上。以下是一個完整的 Proxmox 範例：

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

開機順序刻意先列磁碟：第一次開機時，空磁碟會略過並改從 ISO 開機，此後已安裝的系統便一律從磁碟開機。

## 開機時的磁碟密碼

每次安裝都是加密的，所以無人值守安裝並非完全無人值守：每次開機仍然需要有人輸入磁碟密碼。

- 必須在無人現場的情況下開機的機器，可以在首次開機後開啟[免密碼登入](49-security.md#passwordless-login)。
- 使用 `defer-provisioning` 時，首次開機會自行解鎖以便進行設定，在那裡選擇的密碼從此以後就能解鎖該磁碟機。
