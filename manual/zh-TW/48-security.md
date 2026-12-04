# 安全性

Omarchy 極度重視安全性。這是一個要讓你能在_真實世界_中做_真正的工作（Real Work）_的作業系統。遺失筆電也不能演變成安全緊急事件。所以我們的做法如下：

1. *全磁碟加密永遠開啟*：這是保護你資料實體安全最重要的一步。如果你的電腦遺失或被偷，資料會使用標準 LUKS（Linux Unified Key Setup）完整加密。
2. *防火牆預設啟用*：所有連入流量預設都會被封鎖，只有少數例外：供 [LocalSend](https://localsend.org/) 使用的連接埠 53317；傳送到電腦自身解析器、位於 Docker 橋接位址（172.17.0.1）的 DNS 查詢，且只接受 Docker 分配給其容器的私人位址範圍；以及多點傳送 DNS（連接埠 5353），它讓印表機和你網路上的其他裝置能互相找到彼此，也會在該網路上宣告你的電腦名稱。除此之外，防火牆還保留 UFW 的標準允許項目，包括 ping、從你的路由器取得位址（DHCP），以及 UPnP 探索。就連 ssh 也會保持關閉，直到你透過_設定 > 安全性 > SSHD_ 將它開啟；這個動作會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟連接埠 22（並以速率限制防範暴力破解）。我們甚至使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定來鎖定 Docker 存取，防止你的容器不小心暴露到全世界。
3. *Arch 永遠有最新更新*：Arch 是 Omarchy 所建基的底层發行版，它是一個滾動式發行版。這表示任何套件中被發現並修補的安全漏洞，都能很快透過 `omarchy-update` 安裝。這樣你永遠都在執行所有軟體的最新、最安全版本。
4. *Omarchy 維護自己的套件與鏡像站*：Omarchy 預設只依賴 Arch 自己的 core/extra/multilib 儲存庫（在 ARM 機器上則是 Arch Linux ARM 的儲存庫）以及它自己的 Omarchy Package Repository。你可以直接從 AUR 安裝軟體，但基礎安裝不會這麼做——只有少數選擇性安裝，例如第三方瀏覽器，才會從 AUR 拉取。
5. *Cloudflare 保護我們免受 DDoS 攻擊*：Omarchy 的散布基礎設施——ISO、Omarchy 套件、Arch 鏡像站——都受到 Cloudflare 強大的 DDoS 防護盾保護，並託管在他們的 CDN 上。這提供了卓越的可用性。

## 變更你的密碼

在加密安裝中你有兩個密碼：一個在開機時解鎖磁碟，另一個用來登入和執行 `sudo`。設定程序會讓它們相同。Omarchy 選單中的_更新 > 密碼_會同時變更兩者，讓它們保持相同：它會先詢問目前的磁碟密碼，再詢問新密碼，先變更磁碟的密碼，然後將你的登入密碼設為相同。如果沒有磁碟加密，它只會變更你的登入密碼。如果變更過程被中斷，請再次執行_更新 > 密碼_：它會詢問目前能解鎖磁碟的密碼，完成變更，並將你的登入密碼設為該密碼。若要變更另一個加密磁碟的密碼，請在終端機中執行 `omarchy-drive-password`。

## 將你用過的機器交給他人

如果你要把機器交給別人，你不必重新安裝。執行 Omarchy 選單中的_移除 > 原廠重置_，輸入 `reset` 確認，如果系統要求，輸入你的磁碟加密密碼，然後重新開機。這會清除每個使用者帳號和 `/home` 中的所有內容，捨棄你自安裝以來所做的所有套件和系統變更，並清除機器的身分——網路連線、主機金鑰，全部清除。重新啟動後出現的是第一次開機時的設定精靈，準備讓新擁有者輸入他們自己的名稱和密碼；如果磁碟有加密，該密碼也會解鎖磁碟。

它的運作方式是還原安裝程式所建立的基準快照，所以只有從 Omarchy ISO 安裝的機器才能使用。而在沒有加密的磁碟上，如舊版安裝程式所允許的情況，重設是刪除而不是安全抹除，所以如果資料很敏感，請改做全新安裝。

## 免密碼 sudo

有時候你會希望 `sudo` 不要再詢問密碼，最常見的情況是 AI agent 正在替你進行一段長時間的系統工作。_設定 > 安全性 > 免密碼 Sudo_ 會詢問要允許存取多久：**15 分鐘**、**1 小時**、**1 天**或**永久**。存取啟用期間，選單列的其他指示器旁邊會出現一個紅色警告圖示。點按該圖示或再次執行該命令即可關閉存取。你也可以用 `omarchy-sudo-passwordless 30` 傳入你自己的分鐘數（從 1 到 1440），或使用 `omarchy-sudo-passwordless permanent`。

有時限的存取會自動到期，包括在暫停期間跨過期限、恢復後立即到期。重新啟動電腦會提早結束它。永久存取會在重新開機後保留，並保持啟用直到你將它停用。

更新或移除 Omarchy 的設定套件，會在任何暫時授權的到期支援變更之前結束它。如果該命令回報授權或清理錯誤，請在嘗試啟用另一個授權之前先解決它；出現錯誤並不表示免密碼存取沒有啟用。

對這一點要看清楚：當它開啟時，任何以你的使用者身分執行的程式，都可以在不被詢問的情況下以 root 身分做任何事。這正是它的目的，也正是它的全部風險。

## 免密碼登入

有些機器啟動時必須沒有人在旁邊輸入磁碟密碼：遠端機器、家用伺服器，或你已交給 agent 的機器。_設定 > 安全性 > 免密碼登入_ 會將一把能解鎖磁碟的金鑰放入開機映像檔，讓機器直接開機進入你的桌面，可選擇供**下次開機**、**接下來 3 次開機**或**永遠**使用。從睡眠喚醒時也不會再詢問你的密碼。再次執行它即可將它關閉，這會從磁碟中移除該金鑰。

當它開啟時，加密不再保護機器免受取得它的人侵害：金鑰會跟著機器一起走。只在你需要它的期間開啟它。

## 安全開機（Secure Boot）

安全開機（Secure Boot）會讓你的電腦在啟動開機載入程式和核心之前，檢查它們是否已簽署。有些遊戲需要它，例如 [Fortnite](26-gaming.md#fortnite)。它可在大多數 Intel 和 AMD PC 上運作。Mac、Steam Deck 和 HP ZBook Ultra G3a 16 被排除在外。ZBook 需要一個與安全開機衝突的睡眠因應措施。

### 開始之前

- 如果你也將 Windows 與 BitLocker 一起使用，在變更 UEFI 設定中的任何內容之前，請先[暫停 BitLocker](#windows-and-bitlocker)。
- 執行 `omarchy update`，如果它要求你重新開機，請照做。
- 在你的 UEFI 設定中，開啟 **TPM 2.0**（常稱為 Intel PTT 或 AMD fTPM）和 **IOMMU**（Intel VT-d 或 AMD-Vi）。
- 你的 UEFI 設定必須讓你能清除安全開機金鑰。有些筆電，例如許多 Razer Blade，不行，因此還不能使用安全開機。
- 執行 `omarchy-boot-backend`。如果它顯示 `limine`，請改用 Omarchy 選單（`Super + Space`）中的_設定 > 安全性 > 安全開機_，而不是下面的步驟。它會先將你的電腦移至 systemd-boot，這是安全開機需要的開機載入程式，此過程需要重新開機兩次且無法復原，然後引導你開啟安全開機。這個移動會刪除你的舊快照，而且 Windows 可能會從開機選單中消失，所以在開始之前，請確保你的電腦自身的開機選單可以啟動 Windows。如果該選單項目不存在，此安裝無法使用安全開機。
- 安全開機開啟時休眠無法運作，而且有些較舊的快照無法還原。

### 開啟安全開機

1. 檢查你的電腦是否已準備好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒有印出任何內容，你就準備好了。如果它回報問題，請修復它（請參閱[疑難排解](#troubleshooting)），然後再次執行檢查。

2. 如果你已經設定好 Omarchy 安全開機並保留了它的金鑰，或你用 `sbctl` 管理你的金鑰，請跳到步驟 3。如果你依賴其他自訂安全開機金鑰，請停在這裡，並向管理那些金鑰的人確認。清除它們可能會阻止另一個作業系統開機。否則，請用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，如下表所示清除所有安全開機金鑰，然後儲存並離開。

3. 回到 Omarchy，開啟安全開機並重新開機：

   ```bash
   sudo omarchy boot secure enable
   ```

4. 大多數電腦在這之後會自行開啟安全開機。如果你的電腦不會，請在你的 UEFI 設定中開啟它。在 ASUS 主機板上，還要將 **OS Type** 設為 **Windows UEFI Mode**。

5. 檢查它是否正常運作。每一行都應該顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 清除安全開機金鑰

選擇能清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。不同型號的選單名稱會有所不同，所以如果你找不到它，請查閱你的電腦手冊。

| 品牌 | 在哪裡找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後選擇 **Delete All Keys**。讓 Custom Mode 保持開啟。如果之後在有顯示卡的桌機上啟動時螢幕一直黑畫面，請改將螢幕接到主機板。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型號上，**Reset to Setup Mode** 並不會清除全部金鑰。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選擇 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後選擇 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選擇 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選擇 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。讓 **Enforce Secure Boot** 保持開啟。 |

### Windows 與 BitLocker

如果你也將 Windows 與 BitLocker 一起使用，請將你的 48 位數復原金鑰儲存在這台電腦以外的地方。在變更任何 UEFI 設定之前，在 Windows 中以系統管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備好重新開啟 BitLocker 時，從你的電腦自身的開機選單啟動 Windows，並在系統管理員終端機中執行這個命令。

```powershell
manage-bde -protectors -enable C:
```

### 關閉安全開機

1. 如果你將 Windows 與 BitLocker 一起使用，請先[暫停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並將 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 解決方法 |
|---|---|
| 檢查提到 DKMS 模組 | 安全開機無法載入你的電腦自行建置的驅動程式。移除它所指名的 `-dkms` 套件及其在 `/var/lib/dkms` 中殘留的資料夾，或將它換成 Omarchy 的已簽署版本，例如用 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽署的驅動程式需要 `linux-omarchy` 是你唯一的核心，且沒有被擋住不讓它更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy-boot-rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了一把金鑰。如果你要用新金鑰設定，請使用能清除**所有**安全開機金鑰的選項。 |
| 重新開機後出現 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，還要將 **OS Type** 設為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 行上列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤指名的是核心，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它指名的是載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy-boot-rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 原廠重置或快照還原拒絕執行 | 請先[關閉安全開機](#turn-off-secure-boot)。 |

## 簽署金鑰

所有 ISO 簽章和 Omarchy 儲存庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含這把金鑰，並將用來無縫地推出任何可能的更新。

你可以透過在其 URL 後加上 `.sig` 找到任何 ISO 發行版的簽章，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`。
