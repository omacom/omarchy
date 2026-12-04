# 安全性

Omarchy 極度重視安全性。這是一套要讓你能在 _真實世界_ 裡做 _真正工作_ 的作業系統。就算遺失了筆電，也不能因此釀成安全性緊急事件。我們的做法如下：

1. *全碟加密永遠開啟*：這是保護你的資料實體安全最重要的一步。如果你的電腦遺失或被偷，資料會使用標準 LUKS (Linux Unified Key Setup) 完整加密。
2. *防火牆預設啟用*：所有傳入流量預設封鎖，只有少數例外：供 [LocalSend](https://localsend.org/) 使用的連接埠 53317；傳送至電腦自身解析器、位於 Docker bridge 位址 (172.17.0.1) 的 DNS 查詢，且僅接受來自 Docker 提供給其容器的私人位址範圍的查詢；以及多點傳送 DNS (連接埠 5353)，它讓印表機和你網路上的其他裝置能互相找到彼此，也會在那裡宣告你的電腦名稱。除此之外，防火牆還保留 UFW 標準允許的項目：ping、從你的路由器取得位址 (DHCP)，以及 UPnP 探索。連 ssh 都會保持關閉，直到你透過 _Setup > Security > SSHD_ 將它開啟為止；該操作會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟連接埠 22 (並針對暴力破解進行速率限制)。我們甚至使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定來鎖定 Docker 存取，防止你的容器意外暴露給全世界。
3. *Arch 永遠提供最新更新*：Arch 是 Omarchy 所基於的底層發行版，它是一個滾動式發行版。這表示任何套件一旦發現安全性漏洞並完成修補，很快就能使用 `omarchy-update` 安裝。用這種方式，你永遠都在執行所有東西的最新、最安全版本。
4. *Omarchy 維護自己的套件與鏡像站*：Omarchy 預設只依賴來自 Arch 自己的 core/extra/multilib 套件庫 (在 ARM 機器上則是 Arch Linux ARM 的套件庫) 以及它自己的 Omarchy Package Repository 的套件。你可以直接從 AUR 安裝軟體，但基本安裝不會這麼做——只有少數選擇性安裝，例如第三方瀏覽器，才會從 AUR 拉取。
5. *Cloudflare 保護我們免於 DDoS*：Omarchy 的散布基礎設施——ISO、Omarchy 套件、Arch 鏡像站——都受到 Cloudflare 強大 DDoS 防護盾的保護，並託管在他們的 CDN 上。這提供了卓越的可用性。

## 變更你的密碼

在加密安裝的情況下，你有兩個密碼：一個用於在開機時解鎖磁碟，另一個用於登入和執行 `sudo`。Setup 會將它們設定為相同。Omarchy 選單中的 _Update > Password_ 會同時變更這兩個密碼，讓它們保持相同：它會先詢問目前的磁碟密碼，然後詢問新密碼，變更磁碟的密碼後，再將你的登入密碼設定為與之相符。如果沒有磁碟加密，它就只變更你的登入密碼。如果變更過程被中斷，請再次執行 _Update > Password_：它會詢問目前能解鎖該磁碟的密碼，完成變更，並將你的登入密碼設定為該密碼。若要變更另一個加密磁碟的密碼，請在終端機中執行 `omarchy-drive-password`。

## 將你用過的機器交給別人

如果你要把機器交給別人，不必重新安裝。執行 Omarchy 選單中的 _Remove > Factory Reset_，輸入 `reset` 確認，若系統要求，輸入你的磁碟加密密碼，然後重新開機。這會清除所有使用者帳戶和 `/home` 裡的一切，捨棄你自安裝以來加入的所有套件和系統變更，並清除機器的身分識別資訊——網路連線、主機金鑰，全部清除。重新啟動後出現的，是第一次開機時的設定精靈，已經準備好讓新擁有者輸入自己的姓名和密碼；若磁碟有加密，該密碼也會用來解鎖磁碟。

它的運作方式是還原安裝程式所拍下的基準快照，因此只有從 Omarchy ISO 安裝的機器才能使用。而且在未加密安裝的磁碟上，就像較舊的安裝程式所允許的那樣，重設是刪除而不是安全抹除，所以如果資料具敏感性，請改為全新安裝。

## 免密碼 sudo

有時你會希望 `sudo` 不再詢問密碼，最常見的情況是 AI agent 正在為你長時間進行系統工作時。_Setup > Security > Passwordless Sudo_ 會詢問要允許存取多久：**15 分鐘**、**1 小時**、**1 天**，或**永久**。存取啟用期間，選單列的其他指示器旁邊會出現一個紅色警告圖示。按一下它，或再次執行該命令，即可關閉存取。你也可以使用 `omarchy-sudo-passwordless 30` 傳入你自己指定的分鐘數 (1 到 1440 之間)，或使用 `omarchy-sudo-passwordless permanent`。

有時限的存取會自動到期，包括在跨越期限的暫停狀態喚醒後立即到期。重新啟動電腦會提早結束它。永久存取會在重新開機後保留，並持續啟用，直到你將它停用。

更新或移除 Omarchy 的設定套件，會在其到期支援變更之前結束任何暫時授權。如果該命令回報授權或清理錯誤，請先解決它，再嘗試啟用另一項授權；發生錯誤並不表示免密碼存取處於未啟用狀態。

對這一點要看得很清楚：啟用期間，任何以你的使用者身分執行的東西，都能在不被詢問的情況下以 root 身分做任何事。這正是它的用意所在，也正是它的全部風險所在。

## 免密碼登入

有些機器在啟動時，現場沒有人可以輸入磁碟密碼：遠端機器、家用伺服器，或你已交給 agent 的機器。_Setup > Security > Passwordless Login_ 會將一把能解鎖磁碟的金鑰放入開機映像中，讓機器直接開機進入你的桌面，適用於**下一次開機**、**接下來 3 次開機**，或**永遠**。從睡眠中喚醒時，也不再詢問你的密碼。再次執行它即可將其關閉，這會從磁碟中移除該金鑰。

啟用期間，加密不再能保護機器免於被拿走它的人存取：金鑰就跟著機器一起移動。只在你需要的那段時間內開啟它。

## Secure Boot

Secure Boot 會讓你的電腦在啟動開機載入程式和核心之前，檢查它們是否已簽署。有些遊戲需要它，例如 [Fortnite](26-gaming.md#fortnite)。它能在大多數 Intel 和 AMD PC 上運作。Mac、Steam Deck 和 HP ZBook Ultra G3a 16 則被排除在外。ZBook 需要一個與 Secure Boot 衝突的睡眠因應措施。

### 開始之前

- 如果你也同時使用 Windows 搭配 BitLocker，在變更 UEFI 設定中的任何內容之前，請先[暫停 BitLocker](#windows-and-bitlocker)。
- 執行 `omarchy update`，如果它要求你重新開機，就照做。
- 在你的 UEFI 設定中，開啟 **TPM 2.0** (通常稱為 Intel PTT 或 AMD fTPM) 和 **IOMMU** (Intel VT-d 或 AMD-Vi)。
- 執行 `omarchy-boot-backend`。如果它顯示 `limine`，請先透過 Omarchy 選單中的 _Update > Secure Bootloader_ (`Super + Space`) 切換到 systemd-boot，並在被要求時重新開機兩次。切換會刪除你較舊的快照，而且 Windows 可能會從開機選單中消失 (你仍然可以從電腦自己的開機選單啟動它)。如果該選單項目不存在，表示此安裝無法使用 Secure Boot。
- 你的 UEFI 設定必須允許你清除 Secure Boot 金鑰。有些筆電，例如許多 Razer Blade，並不允許，因此尚無法使用 Secure Boot。
- Secure Boot 開啟期間，休眠無法運作，而且某些較舊的快照無法還原。

### 開啟 Secure Boot

1. 檢查你的電腦是否已準備就緒。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒有輸出任何內容，表示你已準備就緒。如果它回報問題，請修正它 (請參閱[疑難排解](#troubleshooting))，然後再次執行檢查。

2. 如果你已經設定過 Omarchy Secure Boot 並保留了其金鑰，或者你使用 `sbctl` 管理你的金鑰，請跳到步驟 3。如果你仰賴其他自訂 Secure Boot 金鑰，請就此停下，並向管理這些金鑰的人確認。清除它們可能會讓另一個作業系統無法開機。否則，請使用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，如下表所示清除所有 Secure Boot 金鑰，然後儲存並離開。

3. 回到 Omarchy，開啟 Secure Boot 並重新開機：

   ```bash
   sudo omarchy boot secure enable
   ```

4. 大多數電腦在完成此步驟後會自行開啟 Secure Boot。如果你的電腦沒有，請在你的 UEFI 設定中開啟它。在 ASUS 主機板上，還要將 **OS Type** 設定為 **Windows UEFI Mode**。

5. 檢查它是否正常運作。每一行都應顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

選擇能清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。不同機型的選單名稱各不相同，因此如果你找不到，請查閱你電腦的手冊。

| 品牌 | 在哪裡找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後選擇 **Delete All Keys**。讓 Custom Mode 保持開啟。如果之後在配備顯示卡的桌上型電腦上，啟動時畫面持續黑屏，請將螢幕改接主機板。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些機型上，**Reset to Setup Mode** 不會清除全部金鑰。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，然後進入 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，關閉 **Provision Factory Default Keys**，然後進入 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，然後進入 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，然後進入 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。讓 **Enforce Secure Boot** 保持開啟。 |

### Windows 與 BitLocker

如果你也同時使用 Windows 搭配 BitLocker，請將你的 48 位數復原金鑰儲存在這台電腦以外的地方。在變更任何 UEFI 設定之前，請在 Windows 中以系統管理員身分開啟終端機，並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備好重新開啟 BitLocker 時，請從電腦自己的開機選單啟動 Windows，並在系統管理員終端機中執行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你使用 Windows 搭配 BitLocker，請先[暫停它](#windows-and-bitlocker)。
2. 使用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並將 **Secure Boot** 設定為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修正方式 |
|---|---|
| 檢查提及 DKMS 模組 | Secure Boot 無法載入你的電腦自行建置的驅動程式。移除它所指名的 `-dkms` 套件以及其在 `/var/lib/dkms` 中的殘留資料夾，或將其換成 Omarchy 的已簽署版本，例如以 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽署驅動程式要求 `linux-omarchy` 是你唯一的核心，且未被擋下而無法更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0** (Intel PTT 或 AMD fTPM)。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy-boot-rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了一把金鑰。如果你要以新金鑰進行設定，請使用能清除**所有** Secure Boot 金鑰的選項。 |
| 重新開機後出現 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，還要將 **OS Type** 設定為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 行所列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤指名核心，請使用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它指名載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy-boot-rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 原廠重設或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |

## 簽署金鑰

所有 ISO 簽章和 Omarchy 套件庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([在 openpgp.org 上驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))。`omarchy/omarchy-keyring` 套件也包含這把金鑰，並將用於無縫推出任何可能的更新。

你可以將 `.sig` 加到任何 ISO 發行版的 URL 後面來取得其簽章，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`。
