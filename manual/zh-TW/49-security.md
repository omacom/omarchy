# 安全性

Omarchy 對安全性極為重視。這是一個設計來讓你在_真實世界_中做_真正的工作_的作業系統，遺失一台筆記型電腦不應該演變成安全性緊急事件。開箱即用，你不需要自行設定任何東西：

- **目前的 Omarchy ISO 會加密你的系統與檔案。** 它使用 LUKS，也就是 Linux 標準的磁碟加密方式。如果你的電腦遺失或遭竊，磁碟密碼會保護你的檔案。較舊的安裝可能是在未啟用加密的情況下設定的。
- **防火牆已開啟。** 所有傳入流量都會被封鎖，只保留家庭網路所需的一小部分。請參閱[防火牆](#the-firewall)。
- **安全性修正會快速送達。** Arch，也就是 Omarchy 所基於的發行版，是一個滾動式發行版，因此任何漏洞的修正在打包完成後就能立即取得。執行 `omarchy update`，你就能取得修正。
- **你的軟體來自一份簡短的來源清單。** 請參閱[你的軟體來自何處](#where-your-software-comes-from)。

本章其餘部分說明你可以變更的內容：你的密碼、機器在何時要求輸入密碼、如何將機器交給他人，以及 Secure Boot。關於指紋與 FIDO2 登入，請參閱[硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

加密安裝有兩個密碼：一個在開機時解鎖磁碟機，另一個用於登入與 `sudo`。安裝設定會讓這兩個密碼相同，而 Omarchy 選單（`Super + Space`）中的 _Update > Password_ 會同時變更兩者，使它們保持一致。它會先要求你輸入目前的磁碟密碼，再輸入新密碼，先變更磁碟的密碼，然後將你的登入密碼設為相同。

- 在沒有磁碟機加密的機器上，它只會變更你的登入密碼。
- 如果變更過程被中斷，請再次執行 _Update > Password_。它會要求你輸入目前能解鎖磁碟機的密碼，完成變更，並將你的登入密碼設為該密碼。
- 若要變更另一個加密磁碟機的密碼，請在終端機執行 `omarchy drive password`。

## 免密碼 sudo

有時候你會希望 `sudo` 不再詢問密碼，最常見的情況是 AI agent 正在為你長時間執行系統工作。_Setup > Security > Passwordless Sudo_ 會將它開啟，而且它會持續開啟，包括重新開機之後，直到你將它關閉為止。整個期間，頂欄其他指示器旁邊會一直顯示一個紅色警告圖示。點選該圖示，或再次執行該指令，即可關閉免密碼 sudo。在終端機中，指令是 `omarchy security passwordless sudo`。

如果該指令回報授權或清除錯誤，請先解決問題再重試：出現錯誤並不表示免密碼 sudo 已關閉。

你必須清楚認識這一點：當它開啟時，任何以你的使用者身分執行的程式，都能在未經詢問的情況下以 root 身分執行任何事。這正是它的目的，也正是它的全部風險。

## 磁碟鎖定

在配備 TPM 2.0 安全晶片的電腦上，_Setup > Security > Disk Lock_ 會將你的加密磁碟綁定到這台電腦。你在啟動時仍然輸入相同的磁碟密碼，但該密碼只有與晶片搭配時才有效，因此有人即使將磁碟取出或複製磁碟，也無法只用密碼開啟它。新的安裝通常會在電腦支援時自行開啟這項功能，但對於你自行準備的加密磁碟，它會保持關閉。

開啟它時，系統會給你一把復原金鑰，除非該磁碟已經有一把。請將它保存在你的密碼管理工具中：如果晶片日後遭到重設或更換，它可以開啟磁碟。再次選取 Disk Lock 即可將它關閉，而在將磁碟移至另一台電腦或更換主機板之前，你應該先這麼做。在終端機中，`omarchy security tpm` 具有相同作用。

## 免密碼登入

有些機器必須在無人在場輸入磁碟密碼的情況下啟動：遠端機器、家庭伺服器，或你已交給 agent 的機器。_Setup > Security > Passwordless Login_ 會將一把可解鎖磁碟的金鑰放入開機映像中，讓機器直接開機進入你的桌面。從睡眠狀態喚醒時也不再要求你輸入密碼。它會持續開啟，頂欄會顯示紅色警告圖示，直到你點選該圖示或再次執行它將其關閉為止；關閉時會從磁碟移除該金鑰。

當它開啟時，加密不再能保護機器免於取得它的人：金鑰會隨機器一同移動。只在你需要的期間開啟它。（關於這類機器的無人操作安裝，請參閱[無人值守安裝](06-unattended-installs.md)。）

## SSH 金鑰

每台配備 TPM 的電腦，也就是自 2016 年以來大多數筆記型電腦內建的安全晶片，都可以擁有一把專屬的 SSH 金鑰，並綁定到該晶片。任何秘密都不會在你的電腦之間複製，遺失一台筆記型電腦就只需要移除一把金鑰。執行 `omarchy security ssh key` 即可查看這台電腦的公開金鑰。第一次執行時，它會建立一把金鑰。

這把金鑰不需要密碼片語或提示即可運作，而且它的檔案在任何其他機器上都無用，因此無法被複製出去在別處使用。在這台電腦上以你的身分執行的程式，在執行期間仍然可以使用它。TPM 金鑰是 ECDSA，而不是 Ed25519，GitHub 與 OpenSSH 都接受 ECDSA。

沒有 TPM 的電腦，例如 Apple Silicon Mac，不會從 Omarchy 取得金鑰。請自備一把，並加上密碼片語。

若要在你的電腦之間使用這把金鑰，請以 `gh auth login` 登入，讓 SSH 選單顯示 Publish 與 Revoke。

1. 在每台電腦上選取 _Setup > Security > SSH > Publish Key to GitHub_，或執行 `omarchy security ssh publish`。如果尚無金鑰，它會建立一把、複製它，並開啟 GitHub 新增金鑰的頁面。請用電腦名稱作為標題，以便你區分它們。這也是讓你能透過 SSH 執行 `git push` 的方式。
2. 在你想要登入的電腦上，選取 _Setup > Security > SSH > Allow Logins_，並選擇從 GitHub 取得你的金鑰。
3. 當你新增或淘汰一台電腦時，請在你會登入的那些電腦上選取 _Setup > Security > SSH > Sync Keys from GitHub_（或執行 `omarchy security ssh sync`）。它會加入此後已發布的金鑰，並移除你已從 GitHub 刪除的金鑰。你手動加入的金鑰不會受到影響。每個帳戶都固定綁定到其 GitHub 帳戶 ID，因此如果日後有人接管你的使用者名稱，同步會拒絕執行，而不是讓對方的金鑰進入。將你自己的帳戶改名後，請同步新名稱。

若要淘汰一台電腦，或切斷一台已遺失電腦的存取，請選取 _Setup > Security > SSH > Revoke Key on GitHub_（或執行 `omarchy security ssh revoke`）。它會開啟 GitHub 上你的金鑰頁面，並顯示這台電腦的指紋，讓你能刪除正確的那一把，然後依步驟 3 同步。如果你刪除了 GitHub 帳戶上的最後一把金鑰，同步會拒絕執行，而不是把你鎖在外面，因此請手動從 `~/.ssh/authorized_keys` 移除它的 `github:` 行。

如果同步帳戶上的每把金鑰在本地都已有 SSH 限制，同步會將其 GitHub 帳戶 ID 記錄在 `~/.ssh/authorized_keys` 的 `# omarchy-ssh-sync` 註解中。移除該註解即可停止同步，同時保留你受限制的金鑰。

GitHub 會移除一年未曾用於 GitHub 的金鑰。一台只登入你其他電腦、從不登入 GitHub 的電腦，會以這種方式被移除，而下一次同步就會移除它的存取權。

## SSH agent

在配備 TPM 的電腦上，Omarchy 開箱即會執行一個 SSH agent：TPM agent，它持有這台電腦的金鑰。你用 `ssh-add` 加入的其他金鑰會接著进入 OpenSSH 自己的 agent，因此一個 agent 就能同時提供兩者，而且你每次登入只需為一把金鑰輸入一次密碼片語。

如果你以前設定的是較舊的 gcr agent，Omarchy 不會動它。選取 _Setup > Security > SSH > Switch to TPM_ 即可切換，然後登出再重新登入。它會建立這台電腦的金鑰，而且如果 `~/.ssh/config` 將 ssh 指向 gcr，它會將該行指向 TPM agent，並將舊檔案保留為 `~/.ssh/config.bak`。每次登入後，請執行 `ssh-add path/to/private-key`，以解鎖 gcr 過去會從你的金鑰圈解鎖的金鑰。

如果你使用 1Password 處理 SSH，它的 `~/.ssh/config` 中的 `IdentityAgent` 行會讓 ssh 繞過這台電腦的金鑰，而 `omarchy security ssh key` 會指出這一點。移除該行即可使用 TPM 金鑰，或兩者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 說明了如何讓 TPM agent 也能存取 1Password 的金鑰。

## 防火牆

防火牆預設開啟，並封鎖所有傳入流量，只有少數例外：

| 允許傳入 | 原因 |
| --- | --- |
| 連接埠 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| 多播 DNS（連接埠 5353） | 讓印表機和你網路上的其他裝置能互相找到彼此。它也會在該處公布你的電腦名稱。 |
| Ping、DHCP 和 UPnP 探索 | UFW 的標準允許項目，包括從你的路由器取得位址 |
| 來自 Docker 容器的 DNS 查詢 | 僅在 Docker 橋接位址（172.17.0.1）、電腦自己的解析器處接受，且僅來自 Docker 分配給其容器的私人位址範圍 |

還有兩件事被鎖住，而你可能會以為它們是開放的：

- **SSH 預設關閉**，直到你透過 _Setup > Security > SSH > Allow Logins_ 將它開啟；該操作會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟連接埠 22（並針對暴力破解進行速率限制）。同一個選單中的 _Stop Logins_ 會再次將它關閉。
- **Docker 無法意外將連接埠開放給全世界。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，防止你的容器暴露在外。

## 你的軟體來自何處

預設情況下，Omarchy 只依賴 Arch 自己的 core/extra/multilib 儲存庫（在 ARM 機器上則是 Arch Linux ARM 的儲存庫）以及它自己的 Omarchy Package Repository 提供的套件。你可以從 AUR 安裝軟體，但基本安裝不會這樣做。只有少數可選安裝，例如第三方瀏覽器，會從 AUR 拉取。

Omarchy 的發行基礎設施（ISO、Omarchy 套件、Arch 鏡像站）託管在 Cloudflare 的 CDN 上，並受其 DDoS 防護保護，因此能持續提供服務。所有內容都經過簽章，請參閱[簽章金鑰](#signing-keys)。

## 將你已使用過的機器交給他人

如果你要將機器交給別人，你不需要重新安裝。執行 Omarchy 選單中的 _Remove > Factory Reset_，輸入 `reset` 確認，如果系統要求，輸入你的磁碟加密密碼，然後重新開機。

這會清除每個使用者帳戶以及 `/home` 中的所有內容，捨棄你自安裝以來所做的所有套件與系統變更，並清除機器的身分識別：網路連線、主機金鑰等全部清除。重新啟動後出現的會是首次開機時的設定精靈，準備讓新擁有者輸入自己的名稱和密碼；如果磁碟已加密，該密碼也會解鎖磁碟。

有三件事要先知道：

- 它是透過還原安裝程式所拍攝的基準[快照](48-system-snapshots.md)來運作，因此只適用於從 Omarchy ISO 安裝的機器。
- 原廠重設並不是安全抹除。在未加密的磁碟機上，它會刪除你的檔案；在已加密的磁碟機上，它會變更密碼，但不會重新加密原有內容。如果資料敏感，請在重新安裝並交出機器之前，使用磁碟機製造商的安全抹除程序。
- 如果你已開啟 Secure Boot，請在重設前[將它關閉](#turn-off-secure-boot)。已為了 Secure Boot 移至 systemd-boot 的機器會回到其原始開機載入程式，因此下一位擁有者要從頭設定 Secure Boot。

## 簽章金鑰

每個 Omarchy ISO 與套件都經過簽章，因此你可以檢查你下載的內容是否確實是 Omarchy 所發布的。所有 ISO 簽章與 Omarchy 儲存庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含這把金鑰，而且未來任何金鑰變更都會透過它送達你的機器。

你可以為任何 ISO 發行版找到簽章，只要在其 URL 後加上 `.sig` 即可，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 則以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 會讓你的電腦在啟動開機載入程式（啟動 Omarchy 的小程式）和核心之前，檢查它們是否已簽章，因此任何遭竄改的內容都無法在開機時載入。你日常使用並不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它可在大多數 Intel 與 AMD PC 上運作，也可在配備 TPM 2.0、ARM SMMU 和已簽章 ARM64 核心（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆記型電腦）的 UEFI ARM64 機器上運作。它無法在 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理功能的 ARM 機器上使用。ZBook 需要一個與 Secure Boot 衝突的睡眠因應措施。

最簡單的設定方式是 Omarchy 選單（`Super + Space`）中的 _Setup > Security > Secure Boot_，它會引導你完成設定，並在每次重新開機後重新開啟。如果該選單項目不存在，表示這次安裝無法使用 Secure Boot。以下步驟是以手動方式完成相同的事情。在 MSI 主機板上，也請檢查[開啟 Secure Boot](#turn-on-secure-boot)步驟 4 中的韌體預設值。

有幾個步驟要在你的 UEFI 設定中進行，也就是過去稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新開機進入該畫面。

### 開始之前

請先了解你會失去什麼：

- Secure Boot 開啟時，休眠無法運作。
- 某些較舊的快照無法還原。

然後逐一檢查以下事項：

- **Windows 是否使用 BitLocker？** 在變更 UEFI 設定中的任何內容之前，請先[暫停 BitLocker](#windows-and-bitlocker)。
- **是否已保持最新？** 執行 `omarchy update`，並在它要求時重新開機。
- **TPM 2.0 和 IOMMU 是否已開啟？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，也就是你電腦中的安全晶片（通常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會限制裝置在記憶體中可存取的範圍（Intel VT-d 或 AMD-Vi）。
- **你能否清除 Secure Boot 金鑰？** 你的 UEFI 設定必須允許你這麼做。有些筆記型電腦，例如許多 Razer Blade，並不允許，因此目前還無法使用 Secure Boot。
- **仍在使用 Limine 且磁碟為 MBR 嗎？** 在 Omarchy 能為 Secure Boot 切換至 systemd-boot 之前，持有你的 EFI 系統分割區的磁碟必須使用 GPT。如果切換發現 MBR（`dos`），它會在做出任何變更前停止。
- **使用哪個開機載入程式？** 執行 `omarchy boot backend`。如果它顯示 `limine`，你必須使用選單，而不是以下步驟，因為它會先將你的電腦移至 systemd-boot，也就是 Secure Boot 需要的開機載入程式。這需要重新開機兩次，而且無法復原。此移動會刪除你較舊的快照，而且 Windows 可能會從開機選單消失，因此在開始之前，請確保你的電腦本身的開機選單能夠啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否已準備就緒。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒有輸出任何內容，你就準備好了。如果它回報問題，請修復它（請參閱[疑難排解](#troubleshooting)），然後再次執行檢查。

2. 如果你已經設定過 Omarchy Secure Boot 並保留了它的金鑰，或你使用 `sbctl` 管理你的金鑰，請跳至步驟 3。如果你依賴其他自訂 Secure Boot 金鑰，請在此停止，並向管理那些金鑰的人確認。清除它們可能會導致另一個作業系統無法開機。否則，請用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，依下表所示清除所有 Secure Boot 金鑰，然後儲存並退出。

3. 回到 Omarchy，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，請用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在開機進入 Omarchy 之前將 **Secure Boot** 設為 **Enabled**。在 **Clear All Secure Boot Keys** 之後立即進行的第一次開機時，HP 韌體可能會清除一次新註冊的金鑰（即使直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不儲存直接退出，再註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他機型上，正常重新開機即可。

4. 大多數電腦在此之後會自行開啟 Secure Boot。如果你的電腦沒有，請在 UEFI 設定中將它開啟。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。

   在 MSI 主機板上，如果你的 UEFI 設定有 **Secure Boot Preset** 選項，請確保它設為 **Maximum Security**，即使 Secure Boot 已自動開啟也一樣。如果你曾暫停 BitLocker，請在恢復 BitLocker 之前完成此事。**Hardware/OS Compatibility** 預設值可能會允許未通過簽章檢查的開機元件。

5. 檢查它是否正常運作。每一行都應該顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你曾暫停 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

請選擇能清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。選單名稱因機型而異，如果你找不到，請查看你的電腦手冊。

| 品牌 | 在何處找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後選 **Delete All Keys**。保持 Custom Mode 開啟。在具有 InsydeH2O _Security_ 選單的機型上（例如 XPS 13 DX13260），將 **Secure Boot** 設為 **Enabled**，將 **Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下啟用 **Custom Mode**，並將 **Delete all Keys** 設為 **YES**；接受重新開機時顯示的任何確認碼。請參閱[疑難排解](#troubleshooting)。如果之後在配備顯示卡的桌上型電腦上啟動時畫面保持黑屏，請將螢幕改接主機板。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些機型上，**Reset to Setup Mode** 並不會清除全部金鑰。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後選 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選 _Key Management > Reset to Setup Mode_。如果它詢問是否 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（在 OmniBook 上為 _Boot Options_）：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 開啟。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密功能，當開機設定變更時，它可能會要求你輸入復原金鑰。因此，如果你也使用 Windows 並啟用了 BitLocker，請在設定 Secure Boot 期間將它暫停。（在這裡暫停就足夠了。將 Omarchy 安裝在 Windows 旁邊則不同：那種情況下，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，將你的 48 位數復原金鑰保存在這台電腦以外的地方。然後，在變更任何 UEFI 設定之前，在 Windows 中以管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備重新開啟 BitLocker 時，請從你的電腦本身的開機選單啟動 Windows，並在管理員終端機中執行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你使用 Windows 並啟用了 BitLocker，請先[將它暫停](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並將 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你曾暫停 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 解決方法 |
|---|---|
| 檢查提到了 DKMS 模組 | DKMS 模組是你電腦自行建置的驅動程式，Secure Boot 無法載入它們。移除它所指名的 `-dkms` 套件及其在 `/var/lib/dkms` 中的殘留資料夾，或將它換成 Omarchy 的已簽章版本，例如以 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽章的驅動程式需要 `linux-omarchy` 是你唯一的核心，而且不能被擋住不讓它更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊時出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了其中一把金鑰。如果你在用新金鑰設定，請使用能清除**所有** Secure Boot 金鑰的選項。 |
| 設定持續要求你清除金鑰，或 UEFI 只提供 **Audit Mode** | 在受影響的 Dell 韌體上，請清除所有 Secure Boot 金鑰並在 UEFI 中選擇 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 韌體上（_Security_ 分頁），將 **Secure Boot** 設為 **Enabled**，將 **Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下將 **Custom Mode** 設為 **Enabled**，並將 **Delete all Keys** 設為 **YES**，接受重新開機時顯示的確認碼。只要韌體處於 Audit Mode，Secure Boot 強制執行就會保持關閉。開機進入 Omarchy 並開啟 _Setup > Security > Secure Boot_。如果有提供，請選擇 **Re-enroll Secure Boot keys**，然後確認 **Enable Secure Boot now?**，並依照精靈的重新開機指示操作。 |
| 重新開機後顯示 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽章了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 行所列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤點名核心，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它點名載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 原廠重設或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |
