# 安全性

Omarchy 對安全性極為重視。這是要讓你能在_真實世界_做_真正的工作_的作業系統，而遺失一台筆記型電腦不能演變成安全性緊急事件。開箱即用，你什麼都不用設定：

- **目前的 Omarchy ISO 會加密你的系統和檔案。**它使用 LUKS，也就是標準的 Linux 磁碟加密。你的磁碟密碼會在你的電腦遺失或遭竊時保護你的檔案。較舊的安裝可能是在沒有加密的情況下設定的。
- **防火牆已開啟。**所有傳入流量都會被封鎖，只保留家庭網路需要的少量流量。請參閱[防火牆](#the-firewall)。
- **安全性修正推出得很快。**Arch，也就是 Omarchy 所基於的發行版，是滾動式發行版，所以任何漏洞的修正只要完成包裝就能取得。執行 `omarchy update` 就能取得它。
- **你的軟體來自一份簡短的來源清單。**請參閱[你的軟體從何而來](#where-your-software-comes-from)。

本章其餘部分是你能變更的內容：你的密碼、機器何時要求輸入密碼、如何把機器交給他人，以及 Secure Boot。關於指紋和 FIDO2 登入，請參閱[硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

已加密的安裝有兩個密碼：一個在開機時解鎖磁碟機，另一個用於登入和 `sudo`。設定時會讓兩者相同，而 Omarchy 選單（`Super + Space`）中的 _更新 > 密碼_ 會同時變更兩者，所以它們會保持相同。它會要求目前的磁碟機密碼，接著要求新密碼，先變更磁碟機的密碼，然後把你的登入密碼設定為相同密碼。

- 在沒有磁碟機加密的機器上，它只會變更你的登入密碼。
- 如果變更中途被中斷，請再次執行 _更新 > 密碼_。它會要求目前用來解鎖磁碟機的密碼，完成變更，並把你的登入密碼設定為該密碼。
- 若要變更另一個加密磁碟機的密碼，請在終端機執行 `omarchy drive password`。

## 免密碼 sudo

有時你會希望 `sudo` 不再詢問密碼，最常見的情況是 AI 代理正在為你長時間執行系統工作。_設定 > 安全性 > 免密碼 sudo_ 會詢問允許存取多久：**15 分鐘**、**1 小時**、**1 天**或**永久**。存取啟用期間，頂部列的其他指示器旁會顯示紅色警告圖示。按一下該圖示或再次執行該命令即可關閉存取。你也可以使用 `omarchy security passwordless sudo 30` 傳入你自己的分鐘數（從 1 到 1440），或使用 `omarchy security passwordless sudo permanent`。

有時間限制的存取會自動到期，包括從跨過期限的暫停狀態恢復後立即到期。重新啟動電腦會提早結束它。永久存取在重新開機後仍會保留，且會維持啟用，直到你將它停用。

Omarchy 更新可能會提早結束有時間限制的存取。而且，如果該命令回報授權或清理錯誤，請在重試前先解決它：出現錯誤並不表示免密碼存取已關閉。

對這一點要看清楚：當它開啟時，任何以你的使用者身分執行的程式，都可以在不被詢問的情況下以 root 身分執行任何操作。這正是它的目的，也正是它的風險所在。

## 免密碼登入

有些機器必須在沒有人在場輸入磁碟密碼的情況下啟動：遠端機器、家用伺服器，或你已交給代理的機器。_設定 > 安全性 > 免密碼登入_ 會把一把可解鎖磁碟的金鑰放入開機映像，讓機器可以直接開機進入你的桌面，適用於**下一次開機**、**接下來 3 次開機**或**永遠**。從睡眠狀態喚醒後也不再要求你的密碼。再次執行它即可將它關閉，這會從磁碟移除金鑰。

當它開啟時，加密不再能保護機器免受取得它的人侵害：金鑰會隨機器一起移動。只在你需要的那段時間開啟它。（關於這類機器的免動手安裝，請參閱[無人值守安裝](06-unattended-installs.md)。）

## SSH 金鑰

每台配備 TPM 的電腦，也就是大多數自 2016 年以來筆記型電腦內建的安全晶片，都可以擁有一把自己的 SSH 金鑰，並與該晶片綁定。秘密資訊從不在你的電腦之間複製，遺失一台筆記型電腦就表示移除一把金鑰。執行 `omarchy security ssh key` 可查看這台電腦的公開金鑰。第一次執行時，它會建立一把。

這把金鑰不需要密碼詞組或提示即可運作，而且它的檔案在任何其他機器上都毫無用處，所以無法被複製出去在別處使用。在這台電腦上以你的身分執行的程式，仍可在執行期間使用它。TPM 金鑰是 ECDSA，不是 Ed25519，而 GitHub 和 OpenSSH 都接受 ECDSA。

沒有 TPM 的電腦，例如 Apple Silicon Mac，不會從 Omarchy 取得金鑰。請自備一把，並加上密碼詞組。

若要在你的電腦之間使用這把金鑰，請用 `gh auth login` 登入，讓 SSH 選單顯示 Publish 和 Revoke。

1. 在每台電腦上選取 _設定 > 安全性 > SSH > 將 SSH 金鑰發佈至 GitHub_，或執行 `omarchy security ssh publish`。如果還沒有金鑰，它會建立一把，複製它，並開啟 GitHub 新增金鑰的頁面。以電腦名稱作為標題，方便你區分它們。這也是讓你可以透過 SSH 執行 `git push` 的方式。
2. 在你想登入的電腦上，選取 _設定 > 安全性 > SSH > 允許 SSH 登入_，並選擇從 GitHub 取得你的金鑰。
3. 當你新增或淘汰一台電腦時，請在你會登入的那些電腦上選取 _設定 > 安全性 > SSH > 從 GitHub 同步 SSH 金鑰_（或執行 `omarchy security ssh sync`）。它會新增自上次以來發佈的金鑰，並移除你已從 GitHub 刪除的金鑰。你手動新增的金鑰不會被動到。每個帳戶都與其 GitHub 帳戶 ID 綁定，所以如果日後有人接管你的使用者名稱，同步會拒絕執行，而不是讓他們的金鑰進入。在你重新命名自己的帳戶後，請用新名稱同步。

若要淘汰一台電腦，或切斷你遺失的一台電腦的存取，請選取 _設定 > 安全性 > SSH > 在 GitHub 上撤銷 SSH 金鑰_（或執行 `omarchy security ssh revoke`）。它會開啟 GitHub 上你的金鑰頁面，並顯示這台電腦的指紋，方便你刪除正確的那一把，然後依步驟 3 同步。如果你刪除 GitHub 帳戶上的最後一把金鑰，同步會拒絕執行，而不是把你鎖在外面，所以請手動從 `~/.ssh/authorized_keys` 移除它的 `github:` 行。

如果同步帳戶上的每一把金鑰都已經有本機 SSH 限制，同步會把其 GitHub 帳戶 ID 記錄在 `~/.ssh/authorized_keys` 中的 `# omarchy-ssh-sync` 註解裡。移除該註解即可停止同步，同時保留你受限制的金鑰。

GitHub 會移除一年未曾用於 GitHub 的金鑰。只登入你其他電腦的電腦會以這種方式被移除，下一次同步就會移除它的存取權。

## SSH 代理

在配備 TPM 的電腦上，Omarchy 開箱即會執行一個 SSH 代理：TPM 代理，它持有這台電腦的金鑰。你用 `ssh-add` 新增的其他金鑰會交給它後面的 OpenSSH 自有代理，所以一個代理就能同時服務兩者，而且你每次登入只需輸入一次金鑰的密碼詞組。

如果你以前設定過較舊的 gcr 代理，Omarchy 不會動它。選取 _設定 > 安全性 > SSH > 將 SSH 切換至 TPM_ 以切換過去，然後登出再重新登入。它會建立這台電腦的金鑰，而且如果 `~/.ssh/config` 將 ssh 指向 gcr，它會把該行改為指向 TPM 代理，並將舊檔案保留為 `~/.ssh/config.bak`。每次登入後，請執行 `ssh-add path/to/private-key` 來解鎖一把 gcr 以前會從你的金鑰圈解鎖的金鑰。

如果你將 1Password 用於 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行會讓 ssh 繞過這台電腦的金鑰，而 `omarchy security ssh key` 會告訴你這一點。移除該行即可使用 TPM 金鑰，或將兩者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 顯示如何讓 TPM 代理也能存取 1Password 的金鑰。

## 防火牆

防火牆預設開啟，並封鎖所有傳入流量，但有幾個例外：

| 允許進入 | 原因 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| Multicast DNS (port 5353) | 讓印表機和你網路上的其他裝置能彼此找到。它也會在那裡公告你的電腦名稱。 |
| Ping, DHCP, and UPnP discovery | UFW 的標準允許項目，包括從你的路由器取得位址 |
| DNS queries from Docker containers | 僅在 Docker 橋接位址 (172.17.0.1)，也就是電腦自己的解析器，且來源為 Docker 提供給其容器的私人位址範圍時才接受 |

還有兩件事被鎖住，而你可能以為它們是開放的：

- **SSH 已關閉**，直到你透過 _設定 > 安全性 > SSH > 允許 SSH 登入_ 將它開啟，該操作會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟連接埠 22（並以速率限制防止暴力破解）。同一選單中的 _停止 SSH 登入_ 會再次將它關閉。
- **Docker 無法不小心將連接埠開放給全世界。**Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，防止你的容器被暴露。

## 你的軟體從何而來

預設情況下，Omarchy 只依賴來自 Arch 自有 core/extra/multilib 儲存庫（在 ARM 機器上則是 Arch Linux ARM 的儲存庫）和其自有 Omarchy Package Repository 的套件。你可以從 AUR 安裝軟體，但基本安裝不會這樣做。只有少數選用安裝，例如第三方瀏覽器，會從 AUR 取得。

Omarchy 的發佈基礎設施（ISO、Omarchy 套件、Arch 鏡像）託管在 Cloudflare 的 CDN 上，受到其 DDoS 防護保護，從而保持可用。所有內容都已簽署，請參閱[簽署金鑰](#signing-keys)。

## 把你已經用過的機器交給他人

如果你要把機器交給別人，不必重新安裝它。執行 Omarchy 選單中的 _移除 > 原廠重置_，輸入 `reset` 確認，如果系統要求，輸入你的磁碟機加密密碼，然後重新開機。

這會清除每個使用者帳戶和 `/home` 中的所有內容，捨棄你自安裝以來所做的所有套件和系統變更，並清除機器的身分：網路連線、主機金鑰等全部。重新啟動後出現的是第一次開機時的設定精靈，讓新擁有者輸入自己的名稱和密碼，這也會在磁碟加密時解鎖磁碟機。

先要知道三件事：

- 它透過還原安裝程式所拍攝的基準[快照](48-system-snapshots.md)來運作，所以只適用於從 Omarchy ISO 安裝的機器。
- 原廠重置不是安全抹除。在未加密的磁碟機上，它會刪除你的檔案；在加密的磁碟機上，它會變更密碼，但不會重新加密原有內容。如果資料敏感，請在重新安裝並交出機器前，使用磁碟機製造商的安全抹除程序。
- 如果你開啟了 Secure Boot，請在重置前[將它關閉](#turn-off-secure-boot)。為了 Secure Boot 而移至 systemd-boot 的機器會回到原始開機載入程式，所以下一位擁有者會從頭設定 Secure Boot。

## 簽署金鑰

每個 Omarchy ISO 和套件都已簽署，所以你可以檢查你下載的內容是否為 Omarchy 所發佈的內容。所有 ISO 簽章和 Omarchy 儲存庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，而且未來任何金鑰變更都會透過它送到你的機器。

你可以在任何 ISO 發行版本的 URL 後加上 `.sig` 找到它的簽章，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 則改以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 讓你的電腦在啟動開機載入程式（啟動 Omarchy 的小程式）和核心之前，檢查它們是否已簽署，所以任何被竄改的內容都無法在開機時載入。日常使用不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它可在大多數 Intel 和 AMD PC 上運作，也可在配備 TPM 2.0、ARM SMMU 和已簽署 ARM64 核心（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆記型電腦）的 UEFI ARM64 機器上運作。它不適用於 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理的 ARM 機器。ZBook 需要一個與 Secure Boot 衝突的睡眠因應措施。

最簡單的設定方式是 Omarchy 選單（`Super + Space`）中的 _設定 > 安全性 > Secure Boot_，它會帶你完成下列所有步驟，並在每次重新開機後重新開啟。如果該選單項目不存在，表示此安裝無法使用 Secure Boot。以下步驟就是以手動方式完成同一件事。

有幾個步驟會在你的 UEFI 設定中進行，也就是以前稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新啟動進入該畫面。

### 開始之前

先知道你會放棄什麼：

- Secure Boot 開啟時，休眠無法運作。
- 某些較舊的快照無法還原。

然後逐一檢查：

- **使用 Windows 並搭配 BitLocker？**在變更任何 UEFI 設定之前，請先[暫停 BitLocker](#windows-and-bitlocker)。
- **是否已更新至最新？**執行 `omarchy update`，如果它要求，請重新開機。
- **TPM 2.0 和 IOMMU 是否已開啟？**在 UEFI 設定中，開啟 **TPM 2.0**，也就是電腦中的安全晶片（通常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會限制裝置在記憶體中可存取的範圍（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 金鑰嗎？**你的 UEFI 設定必須允許你這麼做。有些筆記型電腦，例如許多 Razer Blades，不允許，所以還無法使用 Secure Boot。
- **還在使用 Limine 且磁碟為 MBR？**在 Omarchy 能為 Secure Boot 切換至 systemd-boot 之前，存放你的 EFI 系統分割區的磁碟必須使用 GPT。如果切換程序發現 MBR（`dos`），它會在做出任何變更之前停止。
- **使用哪個開機載入程式？**執行 `omarchy boot backend`。如果它顯示 `limine`，你必須使用選單而非下列步驟，因為它會先把你的電腦移至 systemd-boot，也就是 Secure Boot 需要的開機載入程式。這需要重新開機兩次，而且無法復原。此移動會刪除你較舊的快照，而且 Windows 可能會從開機選單消失，所以在開始之前，請確定你的電腦自有開機選單可以啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否準備好了。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒有印出任何內容，你就準備好了。如果它回報問題，請修復它（請參閱[疑難排解](#troubleshooting)），然後再次執行檢查。

2. 如果你已經設定過 Omarchy Secure Boot 並保留它的金鑰，或你用 `sbctl` 管理你的金鑰，請跳至步驟 3。如果你依賴其他自訂 Secure Boot 金鑰，請在此停下，並向管理那些金鑰的人確認。清除它們可能會讓另一個作業系統無法開機。否則，請用 `systemctl reboot --firmware-setup` 重新開機進入 UEFI 設定，依下表所示清除所有 Secure Boot 金鑰，然後儲存並離開。

3. 回到 Omarchy 後，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，請用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在開機進入 Omarchy 之前，將 **Secure Boot** 設為 **Enabled**。在 **Clear All Secure Boot Keys** 之後立即第一次開機時，HP 韌體可能會清除一次新註冊的金鑰（即使直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不儲存離開，再重新註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他型號上，請正常重新開機。

4. 大多數電腦在此之後會自行開啟 Secure Boot。如果你的沒有，請在 UEFI 設定中將它開啟。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。

5. 檢查它是否運作。每行都應顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows，並[將它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

選擇清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。選單名稱因型號而異，所以如果你找不到，請查閱你的電腦手冊。

| 品牌 | 在哪裡找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後選 **Delete All Keys**。保持 Custom Mode 開啟。在配備 InsydeH2O _Security_ 選單的型號上（例如 XPS 13 DX13260），將 **Secure Boot** 設為 **Enabled**，將 **Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下啟用 **Custom Mode**，並將 **Delete all Keys** 設為 **YES**；接受重新開機時顯示的任何確認碼。請參閱[疑難排解](#troubleshooting)。如果之後在配備顯示卡的桌上型電腦上啟動時螢幕保持黑畫面，請將螢幕接到主機板。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型號上，**Reset to Setup Mode** 並不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後選 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 開啟。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定變更時，它可能會要求其復原金鑰。所以，如果你也將 Windows 與 BitLocker 一起使用，請在設定 Secure Boot 時暫停它。（在這裡暫停就足夠了。將 Omarchy 安裝在 Windows 旁邊則不同：為此，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，將你的 48 位數復原金鑰儲存在這台電腦以外的地方。然後，在變更任何 UEFI 設定之前，在 Windows 中以系統管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備好重新開啟 BitLocker 時，請從你的電腦自有開機選單啟動 Windows，並在系統管理員終端機中執行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你將 Windows 與 BitLocker 一起使用，請先[暫停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入 UEFI 設定，並將 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy 後，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows，並[將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修復方式 |
|---|---|
| 檢查提到 DKMS 模組 | DKMS 模組是你電腦自行建置的驅動程式，而 Secure Boot 無法載入它們。移除它指名的 `-dkms` 套件和它在 `/var/lib/dkms` 中的殘留資料夾，或將它換成 Omarchy 的已簽署版本，例如以 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽署的驅動程式需要 `linux-omarchy` 作為你唯一的的核心，而且不能被擋住不更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了一把金鑰。如果你正用新金鑰進行設定，請使用清除**所有** Secure Boot 金鑰的選項。 |
| 設定程式一直要求你清除金鑰，或 UEFI 只提供 **Audit Mode** | 在受影響的 Dell 韌體上，請清除所有 Secure Boot 金鑰，並在 UEFI 中選取 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 韌體上（_Security_ 分頁），將 **Secure Boot** 設為 **Enabled**，將 **Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下，將 **Custom Mode** 設為 **Enabled**，將 **Delete all Keys** 設為 **YES**，並接受重新開機時顯示的確認碼。韌體處於 Audit Mode 時，Secure Boot 強制執行仍會保持關閉。開機進入 Omarchy，並開啟 _設定 > 安全性 > Secure Boot_。如果有提供，請選擇 **Re-enroll Secure Boot keys**，然後確認 **Enable Secure Boot now?**，並依照精靈的重新開機指示操作。 |
| 重新開機後出現 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 行上列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤指名核心，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它指名載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 原廠重置或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |
