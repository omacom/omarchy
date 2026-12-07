# 安全性

Omarchy 極度重視安全性。這是一個設計來讓您能在_真實世界_裡從事_真正的工作_的作業系統，在其中遺失一台筆電不能演變成安全性緊急事件。開箱即用，您無需設定任何東西：

- **目前的 Omarchy ISO 會加密您的系統與檔案。** 它使用 LUKS，也就是 Linux 標準的磁碟加密。如果您的電腦遺失或遭竊，您的磁碟密碼就能保護您的檔案。較舊的安裝可能是在沒有加密的情況下設定的。
- **防火牆已開啟。** 所有傳入流量都會被封鎖，只例外開放家庭網路所需的一小部分。請參閱[防火牆](#the-firewall)。
- **安全性修正會迅速送達。** Arch 是 Omarchy 所基於的發行版，屬於滾動式發行版，因此任何弱點的修正只要一完成打包就能取得。執行 `omarchy update`，您就能取得它。
- **您的軟體來自一份簡短的來源清單。** 請參閱[您的軟體來自何處](#where-your-software-comes-from)。

本章其餘部分說明您可以變更的內容：您的密碼、機器何時向您要求密碼、如何將機器轉交他人，以及 Secure Boot。有關指紋與 FIDO2 登入，請參閱[硬體驗證](38-hardware-authentication.md)。

## 變更您的密碼

加密安裝有兩個密碼：一個在開機時解鎖磁碟機，另一個用於登入與 `sudo`。設定時會使兩者相同，而 Omarchy 選單（`Super + Space`）中的_更新 > 密碼_會同時變更兩者，使它們保持相同。它會先要求目前的磁碟機密碼，然後要求新密碼，先變更磁碟機的密碼，再將您的登入密碼設為與其相同。

- 在沒有磁碟機加密的機器上，它只會變更您的登入密碼。
- 如果變更被中斷，請再次執行_更新 > 密碼_。它會要求目前能解鎖磁碟機的密碼，完成變更，並將您的登入密碼設為該密碼。
- 若要變更另一台加密磁碟機的密碼，請在終端機中執行 `omarchy drive password`。

## 免密碼 sudo

有時您會想讓 `sudo` 不再詢問，最常見的情況是 AI agent 正在為您進行一段長時間的系統工作。_設定 > 安全性 > 免密碼 Sudo_ 會詢問允許存取的時間長度：**15 分鐘**、**1 小時**、**1 天**或**永久**。存取啟用期間，頂部列中其他指示器旁邊會出現一個紅色警告圖示。按一下該圖示或再次執行該指令即可關閉存取。您也可以使用 `omarchy security passwordless sudo 30` 傳入您自訂的分鐘數（從 1 到 1440），或使用 `omarchy security passwordless sudo permanent`。

定時存取會自動到期，包括在從跨越期限的暫停狀態恢復後立即到期。重新啟動電腦會讓它提前結束。永久存取在重新開機後仍會保留，並保持啟用，直到您將其停用。

Omarchy 更新可能會讓定時存取提前結束。如果該指令回報授權或清除錯誤，請在再次嘗試之前先解決它：出現錯誤並不表示免密碼存取已關閉。

請清醒地看待這一點：當它開啟時，任何以您的使用者身分執行的程式，都能以 root 身分做任何事，無需被詢問。這正是它的全部目的，也就是它的全部風險。

## 免密碼登入

有些機器啟動時必須無人在場輸入磁碟密碼：遠端機器、家庭伺服器，或您已交給 agent 的機器。_設定 > 安全性 > 免密碼登入_ 會將一把能解鎖磁碟的金鑰放入開機映像檔，讓機器直接開機進入您的桌面，可用於**下一次開機**、**接下來 3 次開機**或**永遠**。從睡眠喚醒時也不再向您要求密碼。再次執行它即可將其關閉，這會從磁碟移除該金鑰。

當它開啟時，加密不再保護機器免於取得它的人：金鑰會隨著機器一起移動。只在您需要的時候開啟它，而且需要多久就只開多久。（有關這類機器的免動手安裝，請參閱[無人值守安裝](06-unattended-installs.md)。）

## SSH agent

如果您的 SSH 金鑰有密語，每次您 `ssh` 或 `git push` 時都會被要求輸入它。SSH agent 會為您保存已解鎖的金鑰，因此您只需輸入密語一次。Omarchy 並未開箱即用地執行它，但開啟它只需一個步驟：

1. 在 Omarchy 選單中選取_設定 > 安全性 > SSH Agent_。
2. 登出後再登入，讓每個應用程式都知道它。

您第一次使用有密語的金鑰時，會出現一個對話框要求您輸入它，並提供將它記住在您的鑰匙圈中的選項，讓您不再被詢問。

若要關閉它，請選取_移除 > 服務 > SSH Agent_，然後登出後再登入。

如果您使用 1Password 來管理您的 SSH 金鑰，您就不需要這個。1Password 有它自己的 agent。

## 防火牆

防火牆預設開啟，並封鎖所有傳入流量，但有少數例外：

| 允許傳入 | 原因 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| Multicast DNS (port 5353) | 讓印表機和您網路上的其他裝置能互相找到。它也會在那裡公告您電腦的名稱。 |
| Ping, DHCP, and UPnP discovery | UFW 的標準允許項目，包括從您的路由器取得位址 |
| DNS queries from Docker containers | 僅在 Docker bridge 位址 (172.17.0.1) 接受，該位址是電腦自己的解析器，來源為 Docker 給其容器的私人位址範圍 |

還有另外兩件事是封鎖的，而您可能會以為它們是開放的：

- **SSH 已關閉**，直到您透過_設定 > 安全性 > SSHD_ 將其開啟為止，它會授權您的 SSH 金鑰、關閉密碼登入，然後才開啟 port 22（以速率限制防範暴力破解）。
- **Docker 不會不小心向全世界開啟連接埠。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，讓您的容器不至於被暴露。

## 您的軟體來自何處

依預設，Omarchy 只依賴來自 Arch 自己的 core/extra/multilib 儲存庫（在 ARM 機器上為 Arch Linux ARM 的儲存庫）及其自身的 Omarchy Package Repository 的套件。您可以從 AUR 安裝軟體，但基本安裝不會這麼做。只有少數可選安裝，例如第三方瀏覽器，才會從 AUR 取得。

Omarchy 的發行基礎設施（ISO、Omarchy 套件、Arch 鏡像站）託管於 Cloudflare 的 CDN 後方，受到其 DDoS 防護，從而保持可用性。所有內容都已簽署，請參閱[簽署金鑰](#signing-keys)。

## 轉交一台您已使用過的機器

如果您要把您的機器交給其他人，您不必重新安裝它。在 Omarchy 選單中執行_移除 > 恢復原廠設定_，輸入 `reset` 進行確認，如有要求則輸入您的磁碟機加密密碼，然後重新開機。

這會抹除每一個使用者帳戶和 `/home` 中的一切，丟棄您自安裝以來所做的所有套件和系統變更，並清除機器的身分：網路連線、主機金鑰等全都會清除。重新開機後出現的是第一次開機時的設定精靈，準備好讓它的新擁有者輸入他們自己的姓名和密碼，這也會在磁碟已加密時解鎖該磁碟。

事先要知道的三件事：

- 它是透過還原安裝程式所拍下的基準[快照](48-system-snapshots.md)來運作的，因此它只適用於從 Omarchy ISO 安裝的機器。
- 恢復原廠設定不是安全抹除。在未加密的磁碟機上，它會刪除您的檔案，而在已加密的磁碟機上，它會變更密碼，但不會重新加密原本存在的內容。如果資料具有敏感性，請在重新安裝並交出機器之前，使用磁碟機製造商的安全抹除程序。
- 如果您開啟了 Secure Boot，請在重置之前[將其關閉](#turn-off-secure-boot)。一台為了 Secure Boot 而被移到 systemd-boot 的機器會回到其原始的 bootloader，因此它的下一個擁有者會從頭開始設定 Secure Boot。

## 簽署金鑰

每一個 Omarchy ISO 和套件都已簽署，因此您可以檢查您下載的內容是否為 Omarchy 所發布者。所有 ISO 簽署和 Omarchy 儲存庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，未來任何金鑰變更也會透過它送達您的機器。

您可以透過在任何 ISO 發行版的 URL 後加上 `.sig` 找到其簽署，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 則以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 會讓您的電腦在啟動 bootloader（啟動 Omarchy 的小程式）和 kernel 之前，檢查它們是否已簽署，因此任何被竄改的內容都無法在開機時載入。您在日常使用中並不需要它，但有些遊戲需要它，例如 [Fortnite](23-gaming.md#fortnite)。

它適用於大多數 Intel 和 AMD PC，以及具有 TPM 2.0、ARM SMMU 和已簽署的 ARM64 kernel（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆記型電腦）的 UEFI ARM64 機器。它無法在 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理的 ARM 機器上使用。ZBook 需要一個與 Secure Boot 衝突的睡眠因應措施。

設定它最簡單的方法是 Omarchy 選單（`Super + Space`）中的_設定 > 安全性 > Secure Boot_，它會引導您完成下面的所有內容，並在每次重新開機後重新開啟。如果該選單項目不存在，表示這次安裝無法使用 Secure Boot。下面的步驟是用手動方式完成相同的事情。

有幾個步驟會在您的 UEFI 設定中進行，也就是韌體設定畫面，以前稱為 BIOS。`systemctl reboot --firmware-setup` 會直接重新開機進入該畫面。

### 開始之前

請知道您要放棄什麼：

- Secure Boot 開啟時，休眠無法運作。
- 某些較舊的快照無法還原。

然後檢查以下每一項：

- **搭配 BitLocker 的 Windows 嗎？** 在變更您的 UEFI 設定中的任何內容之前，請先[暫停 BitLocker](#windows-and-bitlocker)。
- **已是最新狀態嗎？** 執行 `omarchy update`，如果它要求您重新開機，則重新開機。
- **TPM 2.0 和 IOMMU 已開啟嗎？** 在您的 UEFI 設定中，開啟 **TPM 2.0**，即您電腦中的安全晶片（通常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會圍隔裝置在記憶體中能存取的內容（Intel VT-d 或 AMD-Vi）。
- **您可以清除 Secure Boot 金鑰嗎？** 您的 UEFI 設定必須允許您這麼做。有些筆記型電腦，例如許多 Razer Blade，不允許，因此尚無法使用 Secure Boot。
- **仍在 Limine 上且磁碟是 MBR 嗎？** 在 Omarchy 能為 Secure Boot 切換到 systemd-boot 之前，保存您的 EFI 系統分割區的磁碟必須使用 GPT。如果該切換發現 MBR（`dos`），它會在進行任何變更之前停止。
- **是哪一個 bootloader？** 執行 `omarchy boot backend`。如果它顯示 `limine`，您必須使用選單而不是下面的步驟，因為它會先將您的電腦移到 systemd-boot，也就是 Secure Boot 所需的 bootloader。這需要兩次重新開機，而且無法撤銷。這次移動會刪除您較舊的快照，而且 Windows 可能會從開機選單中消失，因此在開始之前，請確保您電腦自己的開機選單能啟動 Windows。

### 開啟 Secure Boot

1. 檢查您的電腦是否已準備就緒。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒有印出任何內容，表示您已準備就緒。如果它報告有問題，請修正它（請參閱[疑難排解](#troubleshooting)），然後再次執行該檢查。

2. 如果您已經設定了 Omarchy Secure Boot 並保留了其金鑰，或者您用 `sbctl` 管理您的金鑰，請跳至步驟 3。如果您依賴其他自訂的 Secure Boot 金鑰，請在此停下，並向管理這些金鑰的人確認。清除它們可能會使另一個作業系統無法開機。否則，請用 `systemctl reboot --firmware-setup` 重新開機進入您的 UEFI 設定，按照下表所示清除所有 Secure Boot 金鑰，然後儲存並離開。

3. 回到 Omarchy，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，請用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在將 Omarchy 開機之前，將 **Secure Boot** 設為 **Enabled**。在緊接著 **Clear All Secure Boot Keys** 之後的第一次開機時，HP 韌體可能會一次性地抹除新註冊的金鑰（即使直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不儲存就離開，再註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他型號上，請正常重新開機。

4. 大多數電腦在此之後都會自行開啟 Secure Boot。如果您的沒有，請在您的 UEFI 設定中將其開啟。在 ASUS 主機板上，還要將 **OS Type** 設為 **Windows UEFI Mode**。

5. 檢查它是否運作。每一行都應該顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果您暫停了 BitLocker，請開機進入 Windows 並[將其重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

請選擇能清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。選單名稱在不同型號之間會有所不同，因此如果您找不到它，請查看您電腦的手冊。

| 品牌 | 在哪裡可以找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。讓 Custom Mode 保持開啟。如果在有顯示卡的桌上型電腦上，之後啟動時畫面一直是黑的，則將螢幕改插到主機板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型號上，**Reset to Setup Mode** 並不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving** 的選項，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然後在您重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。讓 **Enforce Secure Boot** 保持開啟。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定變更時，它可能會要求其復原金鑰。因此，如果您也會使用搭配 BitLocker 的 Windows，請在您設定 Secure Boot 時將其暫停。（在這裡暫停就足夠了。將 Omarchy 安裝在 Windows 旁邊則不同：為此，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，將您的 48 位數復原金鑰儲存在這台電腦以外的地方。然後，在變更任何 UEFI 設定之前，在 Windows 中以系統管理員身分開啟終端機，並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當您準備好重新開啟 BitLocker 時，請從您電腦自己的開機選單啟動 Windows，並在系統管理員終端機中執行此指令。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果您使用搭配 BitLocker 的 Windows，請先[將其暫停](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入您的 UEFI 設定，並將 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果您暫停了 BitLocker，請開機進入 Windows 並[將其重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 解決方法 |
|---|---|
| 檢查中提到了 DKMS 模組 | DKMS 模組是您的電腦自己建置的驅動程式，Secure Boot 無法載入那些。移除它所指名的 `-dkms` 套件及其在 `/var/lib/dkms` 中的殘留資料夾，或將它換成 Omarchy 的已簽署版本，例如用 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽署的驅動程式需要 `linux-omarchy` 作為您唯一的 kernel，且更新沒有被擋住。 |
| 找不到 TPM 2.0 | 在您的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在您的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊過程中出現 `immutable` 金鑰錯誤 | 您的韌體可能只清除了其中一把金鑰。如果您正在用新金鑰設定，請使用能清除**所有** Secure Boot 金鑰的選項。 |
| 重新開機後出現 `SecureBoot=0` | 在您的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，還要將 **OS Type** 設為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 那一行列出的每一個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤指名 kernel，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它指名 loader，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 恢復原廠設定或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |
