# 安全性

Omarchy 非常認真看待安全性。這是設計來讓你能在 _現實世界_ 中進行 _真正的工作_ 的作業系統，弄丟筆電也不該演變成安全緊急事件。開箱即用，你不需做任何設定：

- **目前的 Omarchy ISO 會加密你的系統與檔案。** 它使用 LUKS，這是標準的 Linux 磁碟加密。你的磁碟密碼會在電腦遺失或遭竊時保護你的檔案。較舊的安裝可能是在沒有加密的情況下設定的。
- **防火牆已開啟。** 除了家用網路所需的一小部分，所有連入流量都會被阻擋。參見[防火牆](#the-firewall)。
- **安全修復能快速送達。** Arch 是 Omarchy 所基於的發行版，屬於滾動式發行版，因此任何弱點的修復只要一打包完成就能取得。執行 `omarchy update` 就能取得。
- **你的軟體來自一份簡短的來源清單。** 參見[你的軟體從何而來](#where-your-software-comes-from)。

本章其餘部分說明你可以變更的內容：你的密碼、機器何時要求輸入密碼、如何交接機器，以及 Secure Boot。有關指紋與 FIDO2 登入，請參見 [硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

加密安裝有兩個密碼：一個在開機時解鎖磁碟機，另一個用於登入與 `sudo`。安裝設定會讓它們相同，而 Omarchy 選單 (`Super + Space`) 中的 _Update > Password_ 會同時變更兩者，讓它們保持一致。它會要求目前的磁碟密碼，然後要求新密碼，先變更磁碟的密碼，再將你的登入密碼設成相同。

- 在沒有磁碟加密的機器上，它只會變更你的登入密碼。
- 如果變更中途被中斷，請再次執行 _Update > Password_。它會要求目前能解鎖磁碟的密碼，完成變更，並將你的登入密碼設成該密碼。
- 若要變更其他加密磁碟機的密碼，請在終端機中執行 `omarchy drive password`。

## 免密碼 sudo

有時你會希望 `sudo` 不再詢問密碼，最常見的情況是 AI agent 正在為你長時間進行系統工作。_Setup > Security > Passwordless Sudo_ 會詢問要允許存取多久：**15 分鐘**、**1 小時**、**1 天**，或**永久**。存取啟用期間，頂部列的其他指示器旁會出現一個紅色警告圖示。點選它或再次執行該指令即可關閉存取。你也可以使用 `omarchy sudo passwordless 30` 傳入你自己的分鐘數（1 到 1440），或使用 `omarchy sudo passwordless permanent`。

有時限的存取會自動到期，包括在暫停期間跨過期限、恢復後也會立即到期。重新啟動電腦會提早結束它。永久存取在重新開機後仍會保留，並持續啟用直到你停用為止。

Omarchy 更新可能提早結束有時限的存取。如果指令回報授權或清理錯誤，請在重試之前先解決它：出現錯誤並不表示免密碼存取已關閉。

請清醒看待這一點：啟用期間，任何以你的使用者身分執行的程式都能以 root 身分做任何事，無需被詢問。這正是它的目的，也正是它的風險所在。

## 免密碼登入

有些機器必須在無人輸入磁碟密碼的情況下啟動：遠端機器、家用伺服器，或你已交給 agent 的機器。_Setup > Security > Passwordless Login_ 會將解鎖磁碟的金鑰放入開機映像檔中，讓機器直接開機進入你的桌面，可選**下次開機**、**接下來 3 次開機**，或**永遠**。從睡眠喚醒時也不再要求你的密碼。再次執行它即可關閉，這會將金鑰從磁碟移除。

啟用期間，加密不再能防範拿走機器的人：金鑰跟著機器一起走。只在你需要時開啟，不要超過所需時間。（有關這類機器的無人值守安裝，請參見 [無人值守安裝](06-unattended-installs.md)。）

## SSH agent

如果你的 SSH 金鑰有密碼短語，每次你執行 `ssh` 或 `git push` 時都會被要求輸入。SSH agent 會為你保存已解鎖的金鑰，因此你只需輸入一次密碼短語。Omarchy 開箱即用並未執行一個，但只需一步即可開啟：

1. 在 Omarchy 選單中選取 _Setup > Security > SSH Agent_。
2. 登出再重新登入，讓每個應用程式都知道它。

第一次使用有密碼短語的金鑰時，會出現對話框要求輸入，並提供將其記住在你的 keyring 中的選項，讓你之後不再被詢問。

若要關閉，請選取 _Remove > Services > SSH Agent_，然後登出再重新登入。

如果你使用 1Password 管理你的 SSH 金鑰，你不需要這個。1Password 有自己的 agent。

## 防火牆

防火牆預設開啟並阻擋所有連入流量，但有幾個例外：

| 允許連入 | 原因 |
| --- | --- |
| 連接埠 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| 多播 DNS（連接埠 5353） | 讓印表機和你網路上的其他裝置能互相找到彼此。它也會在那裡公告你的電腦名稱。 |
| Ping、DHCP 與 UPnP 探索 | UFW 的標準允許項目，包括從你的路由器取得位址 |
| 來自 Docker 容器的 DNS 查詢 | 僅在 Docker bridge 位址 (172.17.0.1) 接受，也就是電腦自身的解析器，且僅來自 Docker 給其容器的私人位址範圍 |

另外還有兩項你可能以為會開啟的東西也被鎖住了：

- **SSH 已關閉**，直到你透過 _Setup > Security > SSHD_ 將其開啟；該操作會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟連接埠 22（且有速率限制以防範暴力破解）。
- **Docker 無法不小心將連接埠開放給全世界。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定來防止你的容器暴露在外。

## 你的軟體從何而來

預設情況下，Omarchy 只仰賴來自 Arch 自己的 core/extra/multilib 套件庫（在 ARM 機器上則是 Arch Linux ARM 的套件庫）以及它自己的 Omarchy Package Repository 的套件。你可以從 AUR 安裝軟體，但基本安裝不會這麼做。只有少數選擇性安裝，例如第三方瀏覽器，才會從 AUR 取得。

Omarchy 的發行基礎設施（ISO、Omarchy 套件、Arch 鏡像站）託管在 Cloudflare 的 CDN 上，受到其 DDoS 防護保護，從而保持可用。所有內容都經過簽署，請參見[簽署金鑰](#signing-keys)。

## 交接你已經用過的機器

如果你要將機器交給別人，你不必重新安裝它。在 Omarchy 選單中執行 _Remove > Factory Reset_，輸入 `reset` 確認，如果被要求就輸入你的磁碟加密密碼，然後重新開機。

這樣會清除每個使用者帳號和 `/home` 中的一切，丟棄你自安裝以來所做的所有套件與系統變更，並清除機器的身分：網路連線、主機金鑰，全部清除。重新啟動後出現的是首次開機時的設定精靈，準備讓新擁有者輸入他們自己的名稱與密碼，如果磁碟已加密，該密碼也會解鎖磁碟。

先要知道三件事：

- 它是透過還原安裝程式所拍攝的基線[快照](48-system-snapshots.md)來運作的，因此僅適用於從 Omarchy ISO 安裝的機器。
- 原廠重置不是安全抹除。在未加密的磁碟機上，它會刪除你的檔案；在加密的磁碟機上，它會變更密碼而不重新加密原本存在的內容。如果資料敏感，請在重新安裝並交接機器之前，使用磁碟機製造商的安全抹除程序。
- 如果你開啟了 Secure Boot，請在重置之前[將其關閉](#turn-off-secure-boot)。曾為 Secure Boot 而移至 systemd-boot 的機器會回到原本的開機載入程式，因此它的下一位擁有者要從頭設定 Secure Boot。

## 簽署金鑰

每個 Omarchy ISO 與套件都經過簽署，因此你可以檢查你下載的內容是否為 Omarchy 所發布的。所有 ISO 簽署與 Omarchy 套件庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，並且是未來任何金鑰變更送達你機器的方式。

你可以透過在任何 ISO 發行版的 URL 後加上 `.sig` 來找到它的簽署，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 則以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 讓你的電腦在啟動開機載入程式（啟動 Omarchy 的小程式）和核心之前，檢查它們是否經過簽署，因此任何經篡改的內容都無法在開機時載入。日常使用你不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它適用於大多數 Intel 與 AMD PC，以及具有 TPM 2.0、ARM SMMU 與已簽署 ARM64 核心 (`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆電) 的 UEFI ARM64 機器。它不適用於 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理的 ARM 機器。ZBook 需要一個與 Secure Boot 衝突的睡眠因應措施。

最簡單的設定方式是 Omarchy 選單 (`Super + Space`) 中的 _Setup > Security > Secure Boot_，它會帶你完成下列所有步驟，並在每次重新開機後重新開啟。如果該選單項目不在，代表 Secure Boot 在此安裝上不可用。以下步驟是以手動方式完成相同的事情。

有幾個步驟在你的 UEFI 設定中進行，也就是過去稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新開機進入該畫面。

### 開始之前

知道你要放棄什麼：

- Secure Boot 開啟時，休眠無法運作。
- 某些較舊的快照無法還原。

然後核對每一項：

- **Windows 搭配 BitLocker？** 在變更 UEFI 設定中的任何內容之前，先[暫停 BitLocker](#windows-and-bitlocker)。
- **已是最新狀態？** 執行 `omarchy update`，如果它要求你重新開機，就重新開機。
- **TPM 2.0 與 IOMMU 已開啟？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，即你電腦中的安全晶片（通常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會限制裝置在記憶體中可存取的範圍 (Intel VT-d 或 AMD-Vi)。
- **你能清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須允許你這麼做。有些筆電，例如許多 Razer Blade，不允許，因此還不能使用 Secure Boot。
- **使用哪個開機載入程式？** 執行 `omarchy boot backend`。如果它顯示 `limine`，你必須使用選單而不是以下步驟，因為它會先將你的電腦移至 systemd-boot，也就是 Secure Boot 需要的開機載入程式。這需要重新開機兩次且無法復原。此轉移會刪除你的較舊快照，而且 Windows 可能從開機選單中消失，因此開始之前請確保你電腦自己的開機選單能夠啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否就緒。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒有輸出任何內容，你就就緒了。如果它回報問題，請修復它（參見[疑難排解](#troubleshooting)）並再次執行檢查。

2. 如果你已經設定過 Omarchy Secure Boot 並保留了其金鑰，或你使用 `sbctl` 管理你的金鑰，請跳至步驟 3。如果你仰賴其他自訂 Secure Boot 金鑰，請在此停下並向管理這些金鑰的人確認。清除它們可能會阻止另一個作業系統開機。否則，使用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，如下表所示清除所有 Secure Boot 金鑰，然後儲存並退出。

3. 回到 Omarchy，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，使用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在開機進入 Omarchy 之前將 **Secure Boot** 設為 **Enabled**。在 **Clear All Secure Boot Keys** 之後立即首次開機時，HP 韌體可能會將新註冊的金鑰清除一次（即使直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不儲存退出、再註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他型號上，正常重新開機即可。

4. 大多數電腦在此之後會自行開啟 Secure Boot。如果你的沒有，請在你的 UEFI 設定中開啟它。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。

5. 檢查它是否運作。每行都應該顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows 並[將其重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

選擇清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。選單名稱因型號而異，如果找不到，請查閱你電腦的手冊。

| 品牌 | 在哪裡找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。保持 Custom Mode 開啟。如果之後桌面電腦配有顯示卡時開機畫面一直黑屏，請將螢幕改接主機板。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型號上，**Reset to Setup Mode** 不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然後在你重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 開啟。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定變更時，它可能會要求其復原金鑰。因此如果你也使用搭配 BitLocker 的 Windows，請在設定 Secure Boot 時暫停它。（在此暫停就足夠了。將 Omarchy 安裝在 Windows 旁邊則不同：那種情況下，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，將你的 48 位數復原金鑰儲存在這台電腦以外的地方。然後，在變更任何 UEFI 設定之前，在 Windows 中以系統管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備重新開啟 BitLocker 時，從你電腦自己的開機選單啟動 Windows，並在系統管理員終端機中執行這個：

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你使用搭配 BitLocker 的 Windows，請先[暫停它](#windows-and-bitlocker)。
2. 使用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並將 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows 並[將其重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修復 |
|---|---|
| 檢查提到 DKMS 模組 | DKMS 模組是你電腦自行建置的驅動程式，Secure Boot 無法載入它們。移除它所指名的 `-dkms` 套件以及其在 `/var/lib/dkms` 中的殘留資料夾，或將其換成 Omarchy 的已簽署版本，例如以 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽署的驅動程式需要 `linux-omarchy` 是你唯一的核⼼，且未被擋下更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0** (Intel PTT 或 AMD fTPM)。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 不可用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了一個金鑰。如果你使用新金鑰進行設定，請使用清除**所有** Secure Boot 金鑰的選項。 |
| 重新開機後 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。 |
| `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 行上列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤指名核心，請使用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它指名載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要在 Omarchy 的檔案上使用 `sbctl sign`。 |
| 原廠重置或快照還原拒絕執行 | 先[關閉 Secure Boot](#turn-off-secure-boot)。 |
