# 安全性

Omarchy 非常認真看待安全性。這是一個設計來讓你能在_真實世界_中做_真正的工作_的作業系統，在這裡遺失一台筆記型電腦不能演變成安全緊急事件。開箱即用，你無需設定任何東西：

- **目前的 Omarchy ISO 會加密你的系統和檔案。** 它使用 LUKS，也就是 Linux 的標準磁碟加密。你的磁碟密碼會在電腦遺失或被盜時保護你的檔案。較舊的安裝可能是在沒有加密的情況下設定的。
- **防火牆已開啟。** 除家庭網路所需的一小部分外，所有傳入流量都會被封鎖。請參閱[防火牆](#the-firewall)。
- **安全性修復會快速送達。** Arch 是 Omarchy 所基於的發行版，是一個滾動式發行版，因此任何漏洞的修復一經打包就立即可用。執行 `omarchy update` 你就能取得它。
- **你的軟體來自一份簡短的來源清單。** 請參閱[你的軟體來自哪裡](#where-your-software-comes-from)。

本章其餘部分是你可變更的內容：你的密碼、機器何時要求輸入密碼、如何交接一台機器，以及 Secure Boot。有關指紋和 FIDO2 登入，請參閱[硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

加密安裝有兩個密碼：一個在開機時解鎖磁碟機，另一個用於登入和 `sudo`。設定時會讓兩者相同，而 Omarchy 選單 (`Super + Space`) 中的_更新 > 密碼_會同時變更兩者，讓它們保持相同。它會要求目前的磁碟密碼，然後要求新密碼，變更磁碟的密碼，然後將你的登入密碼設定為一致。

- 在沒有磁碟機加密的機器上，它只會變更你的登入密碼。
- 如果變更中斷，請再次執行_更新 > 密碼_。它會要求目前用來解鎖磁碟的密碼，完成變更，並將你的登入密碼設定為它。
- 要變更另一個加密磁碟機的密碼，請在終端機執行 `omarchy drive password`。

## 免密碼 sudo

有時你會希望 `sudo` 不再詢問，最常見的是當 AI agent 正在為你進行長時間的系統工作時。_設定 > 安全性 > 免密碼 Sudo_會詢問允許存取的時間長度：**15 分鐘**、**1 小時**、**1 天**，或**永久**。存取啟用期間，頂部欄的其他指示器旁會出現一個紅色警告圖示。點擊它或再次執行該命令即可關閉存取。你也可以用 `omarchy sudo passwordless 30` 傳入你自己的分鐘數 (從 1 到 1440)，或使用 `omarchy sudo passwordless permanent`。

定時存取會自動到期，包括在跨過截止時間的暫停恢復後立即到期。重新啟動電腦會提早結束它。永久存取會在重新開機後保留，並保持啟用直到你停用它。

Omarchy 更新可能會提早結束定時存取。而且如果該命令報告授權或清除錯誤，請在重試之前先解決它：錯誤並不表示免密碼存取已關閉。

對這一點要清醒：當它開啟時，任何以你的使用者身分執行的程式都可以不經詢問就以 root 身分做任何事。這正是它的目的，也是它的全部風險。

## 免密碼登入

有些機器必須在無人輸入磁碟密碼的情況下啟動：遠端機器、家用伺服器，或你已交給 agent 的機器。_設定 > 安全性 > 免密碼登入_會將一把解鎖磁碟的金鑰放入開機映像檔，讓機器直接開機到你的桌面，適用於**下一次開機**、**接下來 3 次開機**，或**永遠**。從睡眠喚醒也不會再要求你的密碼。再次執行它即可關閉，這會將金鑰從磁碟中移除。

當它開啟時，加密不再保護機器免受取得它的人的侵害：金鑰隨機器一起移動。僅在你需要時開啟，且只開啟所需時間。(有關此類機器的免人工安裝，請參閱[無人值守安裝](06-unattended-installs.md)。)

## SSH agent

如果你的 SSH 金鑰有密碼片語，每次你 `ssh` 或 `git push` 時都會被要求輸入。SSH agent 為你保存已解鎖的金鑰，所以你只需輸入一次密碼片語。Omarchy 開箱並不執行一個，但開啟只需要一步：

1. 在 Omarchy 選單中選擇_設定 > 安全性 > SSH Agent_。
2. 登出並重新登入，讓每個應用程式都知道它。

第一次你使用帶有密碼片語的金鑰時，一個對話方塊會要求你輸入，並提供將它記在金鑰環中的選項，讓你不再被詢問。

要關閉它，請選擇_移除 > 服務 > SSH Agent_，然後登出並重新登入。

如果你使用 1Password 管理你的 SSH 金鑰，你不需要這個。1Password 有自己的 agent。

## 防火牆

防火牆預設開啟並封鎖所有傳入流量，除了少數例外：

| 允許進入 | 原因 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| Multicast DNS (port 5353) | 讓印表機和你網路上的其他裝置能互相找到。它也會在那裡廣播你的電腦名稱。 |
| Ping、DHCP 和 UPnP discovery | UFW 的標準允許項目，包括從你的路由器取得一個位址 |
| 來自 Docker containers 的 DNS 查詢 | 僅在 Docker bridge 位址 (172.17.0.1) 接受，也就是電腦自己的解析器，來源限於 Docker 給其 containers 的私人位址範圍 |

還有兩件事已鎖定，是你可能預期會開啟的：

- **SSH 已關閉**，直到你透過_設定 > 安全性 > SSHD_開啟它為止，它會授權你的 SSH 金鑰，關閉密碼登入，然後才開啟 port 22 (對暴力破解進行速率限制)。
- **Docker 不能意外地向全世界開啟 ports。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定來防止你的 containers 被暴露。

## 你的軟體來自哪裡

預設情況下，Omarchy 僅依賴來自 Arch 自身 core/extra/multilib 儲存庫 (在 ARM 機器上是 Arch Linux ARM 的) 及其自身的 Omarchy Package Repository 的套件。你可以從 AUR 安裝軟體，但基本安裝不會。僅有少數可選安裝，例如第三方瀏覽器，會從 AUR 拉取。

Omarchy 的發行基礎設施 (ISO 檔案、Omarchy 套件、Arch 鏡像) 託管在 Cloudflare 的 CDN 上，受到其 DDoS 保護，讓它保持可用。所有東西都經過簽署，請參閱[簽署金鑰](#signing-keys)。

## 交接一台你已使用過的機器

如果你正要將你的機器交給別人，你不必重新安裝它。在 Omarchy 選單中執行_移除 > 原廠重置_，輸入 `reset` 確認，如果被要求，輸入你的磁碟機加密密碼，然後重新開機。

那會抹除每個使用者帳戶和 `/home` 中的所有內容，丟棄自安裝以來你所做的所有套件和系統變更，並清除機器的身分：網路連線、主機金鑰等等。重新啟動後會出現第一次開機時的設定精靈，準備讓其新擁有者輸入自己的姓名和密碼，如果磁碟已加密，這也會解鎖磁碟。

先知道三件事：

- 它透過還原安裝程式所拍的基準線[快照](48-system-snapshots.md)來運作，因此僅適用於從 Omarchy ISO 安裝的機器。
- 原廠重置不是安全抹除。在未加密的磁碟機上它會刪除你的檔案，在加密的磁碟機上它會更改密碼而不重新加密先前存在的內容。如果資料敏感，請在重新安裝並交接機器之前，使用磁碟機製造商的安全抹除程序。
- 如果你已開啟 Secure Boot，請在重置之前[將其關閉](#turn-off-secure-boot)。一台為了 Secure Boot 而移至 systemd-boot 的機器會回復到其原始 bootloader，因此其下一位擁有者會從頭設定 Secure Boot。

## 簽署金鑰

每個 Omarchy ISO 和套件都經過簽署，因此你可以檢查你下載的內容是否為 Omarchy 所發布的。所有 ISO 簽署和 Omarchy 儲存庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))。`omarchy/omarchy-keyring` 套件也包含它，並且是任何未來的金鑰變更送達你機器的方式。

你可以透過在任何 ISO 發行版的 URL 後加上 `.sig` 找到其簽署，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`，或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 改以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 讓你的電腦在啟動 bootloader (啟動 Omarchy 的小程式) 和 kernel 之前，檢查它們是否經過簽署，因此任何被竄改的東西都無法在開機時載入。你日常使用並不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它在大多數 Intel 和 AMD PC 上可用。它在 ARM 機器 (RTX Spark 筆記型電腦、DGX Spark、Snapdragon 筆記型電腦、Raspberry Pi)、Mac、Steam Deck 或 HP ZBook Ultra G3a 16 上不可用。ZBook 需要一個與 Secure Boot 衝突的睡眠因應措施。

最簡單的設定方式是 Omarchy 選單 (`Super + Space`) 中的_設定 > 安全性 > Secure Boot_，它會帶你走完下面的一切，並在每次重新開機後重新開啟。如果該選單項目不在那裡，表示此安裝無法使用 Secure Boot。下面的步驟是手動完成相同事情的方法。

有幾個步驟發生在你的 UEFI 設定中，也就是以前稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新啟動進入它。

### 開始之前

知道你將放棄什麼：

- 休眠在 Secure Boot 開啟時無法運作。
- 一些較舊的快照無法還原。

然後檢查每一項：

- **Windows 搭配 BitLocker？** 在變更 UEFI 設定中的任何內容之前，先[暫停 BitLocker](#windows-and-bitlocker)。
- **是否最新？** 執行 `omarchy update` 並如果它要求你，就重新開機。
- **TPM 2.0 和 IOMMU 是否開啟？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，也就是你電腦中的安全晶片 (常稱為 Intel PTT 或 AMD fTPM)，以及 **IOMMU**，它會劃定裝置在記憶體中可以存取的範圍 (Intel VT-d 或 AMD-Vi)。
- **你能清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須允許你這樣做。有些筆記型電腦，例如許多 Razer Blades，不允許，因此還不能使用 Secure Boot。
- **哪個 bootloader？** 執行 `omarchy boot backend`。如果它顯示 `limine`，你必須使用選單而不是下面的步驟，因為它會先將你的電腦移至 systemd-boot，也就是 Secure Boot 所需的 bootloader。這需要兩次重新開機，且無法復原。此移動會刪除你較舊的快照，而且 Windows 可能會從開機選單中消失，所以在開始之前，請確定你的電腦自身的開機選單能啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否就緒。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什麼也不印出，代表你已就緒。如果它報告問題，請加以修正 (參閱[疑難排解](#troubleshooting))，然後再次執行檢查。

2. 如果你已設定 Omarchy Secure Boot 並保留其金鑰，或你用 `sbctl` 管理你的金鑰，請跳至步驟 3。如果你依賴其他自訂 Secure Boot 金鑰，請在此停下並與管理這些金鑰的人確認。清除它們可能會阻止另一個作業系統開機。否則，用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，如下表所示清除所有 Secure Boot 金鑰，然後儲存並退出。

3. 回到 Omarchy，開啟 Secure Boot 並重新開機：

   ```bash
   sudo omarchy boot secure enable
   ```

4. 大多數電腦在這之後會自動開啟 Secure Boot。如果你的沒有，請在你的 UEFI 設定中開啟它。在 ASUS 主機板上，也請將 **OS Type** 設定為 **Windows UEFI Mode**。

5. 檢查它是否運作。每行都應顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

選擇清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。選單名稱因型號而異，因此如果你找不到它，請查看你的電腦手冊。

| 品牌 | 在哪裡找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。保持 Custom Mode 開啟。之後如果附有顯示卡的桌上型電腦在啟動時畫面保持黑屏，請改將螢幕接到主機板。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在部分型號上，**Reset to Setup Mode** 並不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 開啟。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定變更時，它可能會要求其修復金鑰。因此，如果你也將 Windows 搭配 BitLocker 使用，請在設定 Secure Boot 時暫停它。(這裡暫停就夠了。將 Omarchy 安裝在 Windows 旁邊則不同：為此，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。)

首先，將你的 48 位數修復金鑰儲存在這台電腦以外的地方。然後，在變更任何 UEFI 設定之前，在 Windows 中以系統管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備重新開啟 BitLocker 時，從你電腦自身的開機選單啟動 Windows，並在系統管理員終端機中執行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你將 Windows 搭配 BitLocker 使用，請先[暫停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並將 **Secure Boot** 設定為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修正方式 |
|---|---|
| 檢查提及 DKMS 模組 | DKMS 模組是你電腦自行建置的驅動程式，Secure Boot 無法載入它們。移除它命名的 `-dkms` 套件及其在 `/var/lib/dkms` 中遺留的資料夾，或將它換成 Omarchy 的已簽署版本，例如以 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，執行 `omarchy install gaming xbox-controllers`。已簽署的驅動程式需要 `linux-omarchy` 是你唯一的 kernel，且未被擋下不更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0** (Intel PTT 或 AMD fTPM)。如果有 PCR bank 設定，選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 你的韌體可能僅清除了一個金鑰。如果你正在用新金鑰設定，請使用清除**所有** Secure Boot 金鑰的選項。 |
| 重新開機後出現 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請將 **OS Type** 設定為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並為 `sbctl tracking` 行上列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤提及 kernel，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它提及 loader，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 原廠重置或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |
