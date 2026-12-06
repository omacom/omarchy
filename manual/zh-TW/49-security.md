# 安全性

Omarchy 對安全性極為重視。這是一套要讓你能在_真實世界_中做_真正的工作_的作業系統，在這種環境裡，弄丟一台筆電不能演變成安全緊急事件。開箱即用，你什麼都不用設定：

- **目前的 Omarchy ISO 會加密你的系統與檔案。** 它使用 LUKS，也就是 Linux 標準的磁碟加密。你的磁碟密碼會在電腦遺失或遭竊時保護你的檔案。較舊的安裝可能是在沒有加密的情況下設定的。
- **防火牆已開啟。** 所有連入流量都會被封鎖，只保留家用網路需要的那一點點。請參閱[防火牆](#the-firewall)。
- **安全性修正來得很快。** Arch 是 Omarchy 所基於的發行版，屬於滾動式發行版，所以任何漏洞的修正一打包好就能取得。執行 `omarchy update` 就能拿到。
- **你的軟體只來自一份很短的來源清單。** 請參閱[你的軟體來自何處](#where-your-software-comes-from)。

本章其餘內容是你能變更的部分：你的密碼、機器何時向你要求密碼、如何將機器交給別人，以及 Secure Boot。關於指紋與 FIDO2 登入，請參閱[硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

加密安裝有兩個密碼：一個在開機時解鎖磁碟機，另一個用於登入與 `sudo`。初始設定會讓兩者相同，而 Omarchy 選單（`Super + Space`）中的 _Update > Password_ 會同時變更兩者，讓它們保持相同。它會先要求目前的磁碟機密碼，再要求新密碼，先變更磁碟機的密碼，然後將你的登入密碼設定為一致。

- 在沒有磁碟機加密的機器上，它只會變更你的登入密碼。
- 如果變更被中斷，請再次執行 _Update > Password_。它會要求目前能解鎖磁碟機的密碼，完成變更，並將你的登入密碼設定為該密碼。
- 若要變更另一台加密磁碟機的密碼，請在終端機執行 `omarchy drive password`。

## 免密碼 sudo

有時候你會希望 `sudo` 不要再一直詢問，最常見的情況是 AI agent 正在為你長時間處理系統工作。_Setup > Security > Passwordless Sudo_ 會詢問要允許存取多久：**15 分鐘**、**1 小時**、**1 天**，或**永久**。存取啟用期間，頂部列其他指示圖示旁會出現一個紅色警告圖示。按一下它，或再次執行該命令，即可關閉存取。你也可以用 `omarchy security passwordless sudo 30` 傳入自訂的分鐘數（從 1 到 1440），或使用 `omarchy security passwordless sudo permanent`。

限時存取會自動到期，包括在暫停期間跨過期限、恢復後也會立即到期。重新啟動電腦會提前結束它。永久存取在重新開機後仍會保留，會持續啟用直到你將它停用。

Omarchy 更新可能會提前結束限時存取。如果該命令回報授權或清理錯誤，請先解決問題再重試：出現錯誤不代表免密碼存取已經關閉。

這一點要看得很清楚：只要它開啟，以你的使用者身分執行的任何東西，都能在不被詢問的情況下以 root 身分做任何事。這正是它的目的所在，也是全部風險所在。

## 免密碼登入

有些機器啟動時必須在無人能在場輸入磁碟密碼的情況下啟動：遠端機器、家用伺服器，或你已經交給 agent 的機器。_Setup > Security > Passwordless Login_ 會將一把能解鎖磁碟的金鑰放入開機映像中，讓機器直接開機進入你的桌面，適用於**下一次開機**、**接下來 3 次開機**，或**永遠**。從睡眠喚醒時也不再要求你的密碼。再次執行它即可將它關閉，這會從磁碟中移除該金鑰。

當它開啟時，加密就不再能保護機器免於被拿走它的人存取：金鑰是跟著機器一起走的。只在你需要的那段時間開啟它。（關於這類機器的免動手安裝，請參閱[無人值守安裝](06-unattended-installs.md)。）

## SSH agent

如果你的 SSH 金鑰設有密碼詞組，每次你執行 `ssh` 或 `git push` 時都會被要求輸入。SSH agent 會為你保管已解鎖的金鑰，讓你只需要輸入一次密碼詞組。Omarchy 開箱並不會執行一個，但開啟只要一步：

1. 在 Omarchy 選單中選擇 _Setup > Security > SSH Agent_。
2. 登出再重新登入，讓每個應用程式都能知道它。

第一次使用帶有密碼詞組的金鑰時，會跳出一個對話方塊要求你輸入，並提供選項讓你將它記在金鑰圈中，之後就不再詢問。

若要關閉它，請選擇 _Remove > Services > SSH Agent_，然後登出再重新登入。

如果你用 1Password 管理你的 SSH 金鑰，就不需要這個。1Password 有它自己的 agent。

## 防火牆

防火牆預設開啟，並封鎖所有連入流量，只有少數例外：

| 允許連入 | 原因 |
| --- | --- |
| 連接埠 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| 多播 DNS（連接埠 5353） | 讓印表機與你網路上的其他裝置能互相找到彼此。它也會在那裡廣播你電腦的名稱。 |
| Ping、DHCP 與 UPnP 探索 | UFW 的標準允許項目，包括從你的路由器取得一個位址 |
| 來自 Docker 容器的 DNS 查詢 | 僅在 Docker bridge 位址（172.17.0.1）接受，也就是電腦自身的解析器，且來源限於 Docker 分配給其容器的私人位址範圍 |

另外有兩件你可能以為會開放的東西，也被鎖住了：

- **SSH 已關閉**，直到你透過 _Setup > Security > SSHD_ 將它開啟；它會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟連接埠 22（並以速率限制防範暴力破解）。
- **Docker 不會不小心把連接埠開給全世界。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，防止你的容器曝露在外。

## 你的軟體來自何處

預設情況下，Omarchy 只仰賴來自 Arch 自己的 core/extra/multilib 套件庫的套件（在 ARM 機器上則是 Arch Linux ARM 的），以及它自己的 Omarchy Package Repository。你可以從 AUR 安裝軟體，但基礎安裝不會這樣做。只有少數可選安裝，例如第三方瀏覽器，才會從 AUR 拉取。

Omarchy 的散布基礎設施（ISO、Omarchy 套件、Arch 鏡像站）託管在 Cloudflare 的 CDN 上，在其 DDoS 防護之後，藉此保持可用。所有東西都有簽署，請參閱[簽署金鑰](#signing-keys)。

## 將你已經用過的機器交給別人

如果你要把機器交給別人，不需要重新安裝。請在 Omarchy 選單中執行 _Remove > Factory Reset_，輸入 `reset` 確認，若有要求就輸入你的磁碟機加密密碼，然後重新開機。

這會清除每個使用者帳號與 `/home` 裡的一切，丟掉你從安裝以來所做的所有套件與系統變更，並清除機器的身分識別：網路連線、主機金鑰，全部都清掉。重新啟動後出現的，是第一次開機時的設定精靈，讓新擁有者輸入自己的姓名與密碼；如果磁碟機有加密，該密碼也會用來解鎖它。

先要知道三件事：

- 它的運作方式是還原安裝程式所拍下的基線[快照](48-system-snapshots.md)，所以只有從 Omarchy ISO 安裝的機器才能用。
- 原廠重置不是安全抹除。在未加密的磁碟機上，它會刪除你的檔案；在加密的磁碟機上，它會變更密碼，但不會重新加密原本在那裡的內容。如果資料敏感，請在重新安裝並交出機器之前，使用磁碟機製造商的安全抹除程序。
- 如果你開啟了 Secure Boot，請在重置之前[將它關閉](#turn-off-secure-boot)。為了 Secure Boot 而被移至 systemd-boot 的機器，會回到它原本的開機載入程式，因此它的下一位擁有者會從頭設定 Secure Boot。

## 簽署金鑰

每個 Omarchy ISO 與套件都有簽署，因此你能確認你下載到的就是 Omarchy 發布的東西。所有 ISO 簽署與 Omarchy 套件庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，日後任何金鑰變更都會透過它送達你的機器。

在任何 ISO 版本的 URL 後面加上 `.sig`，就可找到它的簽署，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`，或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 改以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 會讓你的電腦在啟動開機載入程式（啟動 Omarchy 的那個小程式）與核心之前，先檢查它們是否已簽署，因此任何被竄改過的東西都不能在開機時載入。日常使用你不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它能在大多數 Intel 與 AMD PC 上運作，也能在具有 TPM 2.0、ARM SMMU 與已簽署 ARM64 核心（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆電）的 UEFI ARM64 機器上運作。它無法用於 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或不具備 TPM 2.0 或 UEFI Secure Boot 金鑰管理的 ARM 機器。ZBook 需要一個與 Secure Boot 相衝突的睡眠因應措施。

最簡單的設定方式，是使用 Omarchy 選單（`Super + Space`）中的 _Setup > Security > Secure Boot_，它會帶你走完下面的一切，並在每次重新開機後重新開啟。如果那個選單項目不在那裡，表示這次安裝無法使用 Secure Boot。下面的步驟就是手動完成同樣的事。

有幾個步驟要在你的 UEFI 設定中進行，也就是過去稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新啟動進入那個畫面。

### 開始之前

先知道你會放棄什麼：

- Secure Boot 開啟時，休眠無法運作。
- 某些較舊的快照無法還原。

然後逐一檢查以下每一項：

- **有使用 Windows 與 BitLocker 嗎？** 在變更 UEFI 設定中的任何東西之前，先[暫停 BitLocker](#windows-and-bitlocker)。
- **已更新到最新嗎？** 執行 `omarchy update`，若有要求你重新開機，就重新開機。
- **TPM 2.0 與 IOMMU 開啟了嗎？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，也就是你電腦裡的安全晶片（常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會隔離裝置能觸及的記憶體範圍（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須允許你這麼做。有些筆電，例如許多 Razer Blade，就不行，目前還無法使用 Secure Boot。
- **用的是哪個開機載入程式？** 執行 `omarchy boot backend`。如果它顯示 `limine`，你必須使用選單而不是下面的步驟，因為它會先把你的電腦移到 systemd-boot，也就是 Secure Boot 需要的開機載入程式。這需要重新開機兩次，而且無法還原。這個移轉會刪除你的較舊快照，而且 Windows 可能會從開機選單中消失，所以在開始之前，請確定你電腦自己的開機選單能啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否就緒。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什麼都沒印出，你就準備好了。如果它回報問題，請修復它（請參閱[疑難排解](#troubleshooting)），然後再執行一次檢查。

2. 如果你已經設定過 Omarchy Secure Boot 並保留了它的金鑰，或用 `sbctl` 管理你的金鑰，請跳到步驟 3。如果你仰賴其他自訂的 Secure Boot 金鑰，請在此停下，並向管理那些金鑰的人確認。清除它們可能會讓另一個作業系統無法開機。否則，請用 `systemctl reboot --firmware-setup` 重新啟動進入你的 UEFI 設定，如下表所示清除所有 Secure Boot 金鑰，然後儲存並離開。

3. 回到 Omarchy，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，先用 `systemctl reboot --firmware-setup` 直接重新啟動進入 UEFI 設定，並在啟動 Omarchy 之前，將 **Secure Boot** 設為 **Enabled**。在 **Clear All Secure Boot Keys** 之後緊接著的第一次開機，HP 韌體可能會把新註冊的金鑰清除一次（即使直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不儲存地離開，再註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他型號上，正常重新開機即可。

4. 大多數電腦在這之後會自行開啟 Secure Boot。如果你的沒有，請在你的 UEFI 設定中將它開啟。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。

5. 檢查它是否正在運作。每一行應該都顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

選擇會清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。選單名稱因型號而異，如果找不到，請查閱你電腦的手冊。

| 品牌 | 在哪裡找 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。讓 Custom Mode 保持開啟。之後若有圖形卡的桌機在啟動時螢幕保持黑畫面，請改將螢幕接到主機板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型號上，**Reset to Setup Mode** 並不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請選擇否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。讓 **Enforce Secure Boot** 保持開啟。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定變更時，它可能會要求你輸入修復金鑰。因此，如果你也使用 Windows 與 BitLocker，請在設定 Secure Boot 期間將它暫停。（在這裡，暫停就夠了。在 Windows 旁邊安裝 Omarchy 不一樣：那種情況下，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

先將你的 48 位數修復金鑰存放在這台電腦以外的地方。然後，在變更任何 UEFI 設定之前，在 Windows 中以系統管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備將 BitLocker 重新開啟時，請從你電腦自己的開機選單啟動 Windows，並在系統管理員終端機中執行這個：

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你使用 Windows 與 BitLocker，請先[暫停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新啟動進入你的 UEFI 設定，並將 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修復方法 |
|---|---|
| 檢查提到了 DKMS 模組 | DKMS 模組是你的電腦自行建置的驅動程式，Secure Boot 無法載入它們。移除它指名的 `-dkms` 套件及其在 `/var/lib/dkms` 中殘留的資料夾，或用 Omarchy 已簽署的版本取代它，例如以 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽署的驅動程式需要 `linux-omarchy` 是你唯一的核心，而且未被阻擋更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了一個金鑰。如果你要用新金鑰設定，請使用會清除**所有** Secure Boot 金鑰的選項。 |
| 重新開機後出現 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。請執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 那一行列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤指名的是核心，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它指名的是載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 原廠重置或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |
