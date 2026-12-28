# 安全

Omarchy 非常嚴肅看待安全性。這是一個旨在讓你在 _真實世界_ 中做 _真正的工作_ 的作業系統，在其中遺失一台筆記型電腦也不能導致安全緊急事件。開箱即用，無需你做任何設定：

- **目前的 Omarchy ISO 會加密你的系統和檔案。** 它使用 LUKS，這是標準的 Linux 磁碟加密。你的磁碟密碼會在電腦遺失或遭竊時保護你的檔案。較舊的安裝可能是在未加密的情況下設定的。
- **防火牆已開啟。** 所有連入流量都會被封鎖，僅例外放行家庭網路所需的一小部分。請參閱 [防火牆](#the-firewall)。
- **安全性修正會迅速送達。** Arch，也就是 Omarchy 所建基於的發行版，是一個滾動式發行版，所以任何漏洞的修正一經打包就立即可用。執行 `omarchy update` 你就能取得它。
- **你的軟體來自一份簡短的來源清單。** 請參閱 [你的軟體來自何處](#where-your-software-comes-from)。

本章其餘部分是你能變更的內容：你的密碼、機器何時要求輸入密碼、如何把機器交給他人，以及 Secure Boot。有關指紋和 FIDO2 登入，請參閱 [硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

加密安裝有兩個密碼：一個在開機時解鎖磁碟機，另一個用於登入和 `sudo`。設定程式會讓它們相同，而 Omarchy 選單（`Super + Space`）中的 _Update > Password_ 會同時變更兩者，所以它們會保持相同。它會要求輸入目前的磁碟密碼，再輸入新密碼，先變更磁碟機的密碼，然後將你的登入密碼設定為一致。

- 在沒有磁碟機加密的機器上，它只會變更你的登入密碼。
- 如果變更被中斷，請再次執行 _Update > Password_。它會要求輸入目前能解鎖磁碟機的密碼，完成變更，並將你的登入密碼設定為該密碼。
- 若要變更另一台加密磁碟機的密碼，請在終端機中執行 `omarchy drive password`。

## 免密碼 sudo

有時你會希望 `sudo` 不再詢問密碼，最常見的情況是 AI agent 正在為你長時間執行系統工作。_Setup > Security > Passwordless Sudo_ 會開啟這項功能，而且它會持續開啟，重新開機後也一樣，直到你將它關閉。一個警告圖示，在大多數主題中是紅色的，整個期間都會出現在頂部列的其他指示器旁邊。按一下它，或再次執行該命令，即可關閉免密碼 sudo。在終端機中，命令是 `omarchy security passwordless sudo`。

如果該命令回報授權或清理錯誤，請在重試前先解決它：出現錯誤不表示免密碼 sudo 已關閉。

對於這一點要看清楚：當它開啟時，任何以你的使用者身分執行的程式，都能在不被詢問的情況下以 root 身分做任何事。這正是它的全部目的，也是它的全部風險。

## 磁碟鎖定

在配備 TPM 2.0 安全晶片的電腦上，_Setup > Security > Disk Lock_ 會將你的加密磁碟與這台電腦綁定。你在啟動時仍輸入相同的磁碟密碼，但它必須與晶片一起才能作用，所以有人把磁碟拆出或複製磁碟，也無法只憑密碼就開啟它。新安裝通常會在電腦支援時自動開啟這項功能，但對於你自行準備的加密磁碟，則會保持關閉。

開啟它會給你一把復原金鑰，除非磁碟已經有一把。把它存到你的密碼管理器中：如果晶片被重設或更換，它可以開啟磁碟。再次選取 Disk Lock 即可將它關閉，在把磁碟移到另一台電腦或更換主機板之前，你應該這麼做。在終端機中，`omarchy security tpm` 也有相同作用。

## 免密碼登入

有些機器必須在沒有人在場輸入磁碟密碼的情況下啟動：遠端機器、家用伺服器，或你已交給 agent 的機器。_Setup > Security > Passwordless Login_ 會把一把能解鎖磁碟的金鑰放入開機映像檔中，讓機器直接開機進入你的桌面。從睡眠中喚醒時也不再要求輸入你的密碼。它會持續開啟，並在頂部列顯示警告圖示，直到你按一下該圖示或再次執行它將它關閉，這會從磁碟中移除該金鑰。

當它開啟時，加密不再能保護機器免於被拿走它的人存取：金鑰會隨機器一起移動。只在你需要的期間開啟它。（有關這類機器的免動手安裝，請參閱 [無人看管的安裝](06-unattended-installs.md)。）

## SSH 金鑰

每台配備 TPM 的電腦，都能擁有自己專屬、與該晶片綁定的 SSH 金鑰，TPM 是自 2016 年以來大多數筆記型電腦內建的安全晶片。任何祕密都不會在你的電腦之間複製，遺失一台筆記型電腦就表示移除一把金鑰。執行 `omarchy security ssh key` 可查看這台電腦的公鑰。第一次執行時，它會建立一把。

這把金鑰無需密碼片語或提示即可運作，而且它的檔案在任何其他機器上都毫無用處，所以無法被複製出去並在別處使用。在這台電腦上以你的身分執行的程式，在執行期間仍可以使用它。TPM 金鑰是 ECDSA，而不是 Ed25519，GitHub 和 OpenSSH 都接受這種格式。

沒有 TPM 的電腦，例如 Apple Silicon Mac，無法從 Omarchy 取得金鑰。請自備金鑰，並設定密碼片語。

若要在你的電腦之間使用這把金鑰，請以 `gh auth login` 登入，以在 SSH 選單中顯示 Publish 和 Revoke。

1. 在每台電腦上選取 _Setup > Security > SSH > Publish Key to GitHub_，或執行 `omarchy security ssh publish`。如果還沒有金鑰，它會建立一把、複製它，並開啟 GitHub 新增金鑰的頁面。以電腦的名稱為它命名，這樣你就能分辨它們。這也讓你能透過 SSH 執行 `git push`。
2. 在你想要登入的電腦上，選取 _Setup > Security > SSH > Allow Logins_，並選擇從 GitHub 取得你的金鑰。
3. 當你新增或淘汰一台電腦時，請在你會登入的那些電腦上選取 _Setup > Security > SSH > Sync Keys from GitHub_（或執行 `omarchy security ssh sync`）。它會新增自那時以來已發佈的金鑰，並移除你已從 GitHub 刪除的金鑰。你手動新增的金鑰不會被動到。每個帳號都會釘選到它的 GitHub account ID，所以如果日後有其他人接管了你的使用者名稱，sync 會拒絕執行，而不是讓他們的金鑰進來。在重新命名你自己的帳號後，請同步新名稱。

若要淘汰一台電腦，或切斷一台已遺失電腦的存取，請選取 _Setup > Security > SSH > Revoke Key on GitHub_（或執行 `omarchy security ssh revoke`）。它會開啟 GitHub 上你的金鑰頁面，並顯示這台電腦的指紋，讓你能刪除正確的那一把，然後依步驟 3 同步。如果你刪除了 GitHub 帳號上的最後一把金鑰，sync 會拒絕執行，而不是把你鎖在外面，所以請手動從 `~/.ssh/authorized_keys` 中移除它的 `github:` 行。

如果已同步帳號上的每把金鑰都已有本機 SSH 限制，sync 會在 `~/.ssh/authorized_keys` 中的 `# omarchy-ssh-sync` 註解裡記錄它的 GitHub account ID。移除該註解即可停止同步，同時保留你受限制的金鑰。

GitHub 會移除一年未曾用它連線的金鑰。一台只用來登入你其他電腦的機器，會以這種方式被移除，而下一次同步會移除它的存取權。

## SSH agent

在配備 TPM 的電腦上，Omarchy 開箱即會執行一個 SSH agent：TPM agent，它持有這台電腦的金鑰。你以 `ssh-add` 新增的其他金鑰會接著傳到它後面的 OpenSSH 自己的 agent，所以一個 agent 就能同時服務兩者，而且你每次登入只需輸入一次金鑰的密碼片語。

如果你之前設定過較舊的 gcr agent，Omarchy 會保持它不變。選取 _Setup > Security > SSH > Switch to TPM_ 以切換過去，然後登出再重新登入。它會建立這台電腦的金鑰，而且如果 `~/.ssh/config` 把 ssh 導向 gcr，它會把該行指向 TPM agent，並將舊檔案保留為 `~/.ssh/config.bak`。每次登入後，請執行 `ssh-add path/to/private-key` 來解鎖以前由 gcr 從你的鑰匙圈解鎖的金鑰。

如果你將 1Password 用於 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行會讓 ssh 繞過這台電腦的金鑰，而 `omarchy security ssh key` 會指出這一點。移除該行即可使用 TPM 金鑰，或兩者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 顯示了如何讓 TPM agent 也能存取 1Password 的金鑰。

## 防火牆

防火牆預設開啟，並封鎖所有連入流量，但有幾個例外：

| 允許連入 | 原因 |
| --- | --- |
| 連接埠 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| Multicast DNS（連接埠 5353） | 讓印表機和網路上的其他裝置能彼此找到對方。它也會在那裡廣播你的電腦名稱。 |
| Ping、DHCP 和 UPnP 探索 | UFW 的標準放行項目，包括從路由器取得位址 |
| 來自 Docker 容器的 DNS 查詢 | 僅在 Docker 橋接位址（172.17.0.1），即電腦自己的解析器，接受來自 Docker 提供給其容器的私人位址範圍的查詢 |

還有兩樣你可能預期會開放的東西，也被鎖住了：

- **SSH 已關閉**，直到你透過 _Setup > Security > SSH > Allow Logins_ 將它開啟，該操作會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟連接埠 22（並以速率限制防範暴力破解）。同一選單中的 _Stop Logins_ 會再次將它關閉。
- **Docker 無法意外地向全世界開啟連接埠。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，讓你的容器不會暴露在外。

## 你的軟體來自何處

預設情況下，Omarchy 只依賴來自 Arch 自己的 core/extra/multilib 套件庫（在 ARM 機器上則是 Arch Linux ARM 的套件庫）和它自己的 Omarchy Package Repository 的套件。你可以從 AUR 安裝軟體，但基礎安裝不會這麼做。只有少數可選安裝，例如第三方瀏覽器，才會從 AUR 拉取。

Omarchy 的散佈基礎設施（ISO、Omarchy 套件、Arch 鏡像站）託管在 Cloudflare 的 CDN 上，受其 DDoS 防護保護，從而保持可用。一切都經過簽章，請參閱 [簽章金鑰](#signing-keys)。

## 把你已經用過的機器交給他人

如果你要把你的機器交給別人，你不必重新安裝它。執行 Omarchy 選單中的 _Remove > Factory Reset_，輸入 `reset` 以確認，如有要求就輸入你的磁碟機加密密碼，然後重新開機。

這會清除每個使用者帳號和 `/home` 中的一切，丟棄你自安裝以來所做的所有套件和系統變更，並清除機器的身分識別：網路連線、主機金鑰等等一切。重新啟動後出現的是第一次開機時的設定精靈，準備讓新擁有者輸入他們自己的名稱和密碼，如果磁碟機已加密，該密碼也能解鎖磁碟機。

有三件事要先知道：

- 它是透過還原安裝程式所拍攝的基準 [快照](48-system-snapshots.md) 來運作，所以只有從 Omarchy ISO 安裝的機器才能使用。
- 原廠重設不是安全抹除。在未加密的磁碟機上，它會刪除你的檔案；在加密的磁碟機上，它會變更密碼，但不會重新加密原本在那裡的內容。如果資料敏感，請在重新安裝並交出機器之前，使用磁碟機製造商的安全抹除程序。
- 如果你開啟了 Secure Boot，請在重設之前 [將它關閉](#turn-off-secure-boot)。為了 Secure Boot 而轉移到 systemd-boot 的機器，會回到它原本的開機載入程式，所以它的下一位擁有者會從頭設定 Secure Boot。

## 簽章金鑰

每個 Omarchy ISO 和套件都經過簽章，所以你能檢查你下載的內容是否就是 Omarchy 所發佈的。所有 ISO 簽章和 Omarchy 套件庫套件的公鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 上驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，並且是未來任何金鑰變更送達你機器的方式。

你可以透過在任何 ISO 版本的 URL 後面加上 `.sig` 來找到它的簽章，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`，或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 則以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 會讓你的電腦在啟動開機載入程式（啟動 Omarchy 的小程式）和核心之前，檢查它們是否經過簽章，所以任何被竄改的東西都無法在開機時載入。日常使用不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它能在大多數 Intel 和 AMD PC 上運作，也能在配備 TPM 2.0、ARM SMMU 和已簽章 ARM64 核心（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆記型電腦）的 UEFI ARM64 機器上運作。它無法在 Mac、Raspberry Pi、Steam Deck，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理的 ARM 機器上使用。

最簡單的設定方式是 Omarchy 選單（`Super + Space`）中的 _Setup > Security > Secure Boot_，它會引導你完成設定，並在每次重新開機後重新開啟。如果該選單項目不存在，表示這次安裝無法使用 Secure Boot。以下步驟是以手動方式完成同一件事。在 MSI 主機板上，也請檢查 [開啟 Secure Boot](#turn-on-secure-boot) 步驟 4 中的韌體預設值。

有幾個步驟會在你的 UEFI 設定中進行，那就是以前稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新開機進入該畫面。

### 開始之前

了解你會放棄什麼：

- Secure Boot 開啟時，休眠無法運作。
- 有些較舊的快照無法還原。

接著逐一檢查以下事項：

- **Windows 搭配 BitLocker？** 在變更 UEFI 設定中的任何東西之前，請先 [暫停 BitLocker](#windows-and-bitlocker)。
- **是否已更新至最新狀態？** 執行 `omarchy update`，如果它要求你重新開機，就重新開機。
- **TPM 2.0 和 IOMMU 是否已開啟？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，即你電腦中的安全晶片（通常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會隔離裝置在記憶體中可存取的範圍（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須允許你這麼做。有些筆記型電腦，例如許多 Razer Blade，不允許，因此還無法使用 Secure Boot。
- **仍在 MBR 磁碟上使用 Limine？** 在 Omarchy 能為 Secure Boot 切換到 systemd-boot 之前，存放你的 EFI 系統分割區的磁碟必須使用 GPT。如果切換程序發現 MBR（`dos`），它會在進行任何變更之前停止。
- **使用哪個開機載入程式？** 執行 `omarchy boot backend`。如果它顯示 `limine`，你必須使用選單而不是以下步驟，因為它會先將你的電腦轉移到 systemd-boot，這是 Secure Boot 所需的開機載入程式。這需要重新開機兩次，而且無法復原。這次轉移會刪除你較舊的快照，而且 Windows 可能會從開機選單中消失，所以在開始之前，請確保你電腦自己的開機選單能啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否已準備好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒有印出任何東西，表示你已準備好。如果它回報問題，請修正它（請參閱 [疑難排解](#troubleshooting)），然後再次執行檢查。

2. 如果你已經設定過 Omarchy Secure Boot 並保留了它的金鑰，或你使用 `sbctl` 管理你的金鑰，請跳到步驟 3。如果你依賴其他自訂 Secure Boot 金鑰，請在此停下，並向管理那些金鑰的人確認。清除它們可能會讓另一個作業系統無法開機。否則，請使用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，如下表所示清除所有 Secure Boot 金鑰，然後儲存並離開。

3. 回到 Omarchy，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，請使用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在開機進入 Omarchy 之前將 **Secure Boot** 設定為 **Enabled**。在緊接著 **Clear All Secure Boot Keys** 之後的第一次開機時，HP 韌體可能會清除一次新註冊的金鑰（即使直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不儲存而離開，再重新註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他型號上，請正常重新開機。

4. 大多數電腦在此之後會自行開啟 Secure Boot。如果你的電腦沒有，請在你的 UEFI 設定中開啟它。在 ASUS 主機板上，也請將 **OS Type** 設定為 **Windows UEFI Mode**。

   在 MSI 主機板上，如果你的 UEFI 設定有 **Secure Boot Preset** 選項，請確保它設定為 **Maximum Security**，即使 Secure Boot 已自動開啟也一樣。如果你在之前暫停了 BitLocker，請在恢復 BitLocker 之前完成此事。**Hardware/OS Compatibility** 預設值可能會允許未通過簽章檢查的開機元件。

5. 檢查它是否正常運作。每一行都應顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows 並 [將它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

選擇清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。選單名稱因型號而異，所以如果你找不到，請查閱你電腦的手冊。

| 品牌 | 在哪裡找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。保持 Custom Mode 開啟。在配備 InsydeH2O _Security_ 選單的型號（例如 XPS 13 DX13260）上，將 **Secure Boot** 設定為 **Enabled**，**Select Secure Mode** 設定為 **Audit Mode**，然後在 _Expert Key Management_ 下啟用 **Custom Mode**，並將 **Delete all Keys** 設定為 **YES**；接受重新開機時顯示的任何確認碼。請參閱 [疑難排解](#troubleshooting)。如果之後在配備顯示卡的桌上型電腦上啟動時畫面保持黑屏，請改將螢幕接到主機板。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型號上，**Reset to Setup Mode** 不會清除所有金鑰。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 開啟。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定變更時，它可能會要求輸入其復原金鑰。所以如果你也將 Windows 與 BitLocker 一起使用，請在設定 Secure Boot 期間暫停它。（在這裡，暫停就足夠了。將 Omarchy 安裝在 Windows 旁邊則不同：為此，BitLocker 必須 [完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，將你的 48 位數復原金鑰存到這台電腦以外的地方。然後，在變更任何 UEFI 設定之前，請在 Windows 中以系統管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備好重新開啟 BitLocker 時，請從你電腦自己的開機選單啟動 Windows，並在系統管理員終端機中執行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你將 Windows 與 BitLocker 一起使用，請先 [暫停它](#windows-and-bitlocker)。
2. 使用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並將 **Secure Boot** 設定為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows 並 [將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修正方式 |
|---|---|
| 檢查提到 DKMS 模組 | DKMS 模組是你的電腦自行建置的驅動程式，Secure Boot 無法載入它們。移除它所指名的 `-dkms` 套件及其在 `/var/lib/dkms` 中殘留的資料夾，或將它換成 Omarchy 已簽章的版本，例如以 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽章的驅動程式需要 `linux-omarchy` 是你唯一的核心，而且不能被擋住而無法更新。 |
| 找不到 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了一把金鑰。如果你正使用新金鑰進行設定，請使用清除**所有** Secure Boot 金鑰的選項。 |
| 設定程式不斷要求你清除金鑰，或 UEFI 只提供 **Audit Mode** | 在受影響的 Dell 韌體上，清除所有 Secure Boot 金鑰並在 UEFI 中選取 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 韌體（_Security_ 分頁）上，將 **Secure Boot** 設定為 **Enabled**，**Select Secure Mode** 設定為 **Audit Mode**，然後在 _Expert Key Management_ 下將 **Custom Mode** 設定為 **Enabled**，並將 **Delete all Keys** 設定為 **YES**，然後接受重新開機時顯示的確認碼。韌體處於 Audit Mode 時，Secure Boot 強制執行會保持關閉。開機進入 Omarchy 並開啟 _Setup > Security > Secure Boot_。如果有提供，請選擇 **Re-enroll Secure Boot keys**，然後確認 **Enable Secure Boot now?** 並依照精靈的重新開機指示操作。 |
| 重新開機後出現 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請將 **OS Type** 設定為 **Windows UEFI Mode**。 |
| `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽章了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 行所列的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤指名核心，請以 `sudo pacman -S linux-omarchy` 重新安裝它。如果它指名載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 原廠重設或快照還原拒絕執行 | 請先 [關閉 Secure Boot](#turn-off-secure-boot)。 |
