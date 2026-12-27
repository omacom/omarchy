# 安全性

Omarchy 非常認真看待安全性。這是要讓你能在 _真實世界_ 中做 _真正的工作_ 的作業系統，在這種環境裡，遺失一台筆記型電腦不能演變成安全緊急事件。開箱即用，你不需要做任何設定：

- **目前的 Omarchy ISO 會加密你的系統和檔案。** 它使用 LUKS，這是標準的 Linux 磁碟加密。你的磁碟密碼會在電腦遺失或遭竊時保護你的檔案。較舊的安裝可能是在沒有加密的情況下設定的。
- **防火牆已開啟。** 所有連入流量都會被封鎖，只保留家用網路需要的那一點點。請參閱[防火牆](#the-firewall)。
- **安全性修正很快就會送達。** Arch，也就是 Omarchy 所建基的發行版，是滾動式發行版，所以任何弱點的修正只要一完成打包就能取得。執行 `omarchy update`，你就有了。
- **你的軟體來自一份簡短的來源清單。** 請參閱[你的軟體來自何處](#where-your-software-comes-from)。

這一章其餘部分談的是你可以變更的項目：你的密碼、機器何時會要求輸入密碼、如何將機器交給他人，以及 Secure Boot。有關指紋和 FIDO2 登入，請參閱[硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

加密安裝有兩個密碼：一個在開機時解鎖磁碟機，另一個用於登入和 `sudo`。安裝設定會讓它們相同，而 Omarchy 選單（`Super + Space`）中的 _Update > Password_ 會同時變更兩者，所以它們會保持相同。它會要求目前的磁碟機密碼，然後要求新密碼，先變更磁碟機的密碼，再將你的登入密碼設為相同。

- 在沒有磁碟機加密的機器上，它只會變更你的登入密碼。
- 如果變更被中斷，請再次執行 _Update > Password_。它會要求現在能解鎖磁碟機的密碼，完成變更，並將你的登入密碼設為該密碼。
- 若要變更另一個加密磁碟機的密碼，請在終端機執行 `omarchy drive password`。

## 免密碼 sudo

有時候你會希望 `sudo` 不要再詢問，最常見的是當 AI agent 正在為你長時間進行系統工作時。_Setup > Security > Passwordless Sudo_ 會開啟這項功能，而且它會持續開啟，重新開機後也一樣，直到你將它關閉為止。紅色警告圖示會一直出現在頂部列的其他指示器旁邊。點按它，或再次執行該指令，即可關閉免密碼 sudo。在終端機中，指令是 `omarchy security passwordless sudo`。

如果該指令回報授權或清理錯誤，請在再次嘗試之前先解決它：出現錯誤並不表示免密碼 sudo 已關閉。

對這一點要看清楚：當它開啟時，任何以你的使用者身分執行的程式，都可以在不被詢問的情況下以 root 身分做任何事。這正是它的用意，也正是它的全部風險。

## 磁碟鎖定

在配備 TPM 2.0 安全晶片的電腦上，_Setup > Security > Disk Lock_ 會將你的加密磁碟綁定到這台電腦。你在啟動時仍然輸入相同的磁碟密碼，但它只能與晶片一起作用，所以有人把磁碟取出或複製它，也無法只用密碼開啟它。新的安裝通常會在電腦支援時自行開啟這項功能，但對於你自己準備的加密磁碟，它會保持關閉。

開啟它會給你一把復原金鑰，除非該磁碟已經有一把。請將它保存在你的密碼管理器中：如果晶片曾被重置或更換，它可以開啟磁碟。再次選擇 Disk Lock 即可將它關閉，在將磁碟移到另一台電腦或更換主機板之前，你應該這樣做。在終端機中，`omarchy security tpm` 做的是同一件事。

## 免密碼登入

有些機器必須在沒有人在場輸入磁碟密碼的情況下啟動：遠端機器、家用伺服器，或你已交給 agent 的機器。_Setup > Security > Passwordless Login_ 會將一把可解鎖磁碟的金鑰放入開機映像中，所以機器會直接開機進入你的桌面。從睡眠喚醒時也不會再要求你的密碼。它會持續開啟，頂部列會顯示紅色警告圖示，直到你點按該圖示或再次執行它來將它關閉，這會將金鑰從磁碟中移除。

當它開啟時，加密不再能保護機器不被拿走它的人存取：金鑰會跟著機器一起走。只在你需要的那段時間內開啟它。（有關這類機器的免動手安裝，請參閱[無人值守安裝](06-unattended-installs.md)。）

## SSH 金鑰

每台配備 TPM 的電腦，也就是自 2016 年以來大多數筆記型電腦內建的安全晶片，都可以擁有一把屬於自己的 SSH 金鑰，並綁定到該晶片。任何秘密都不會在你的電腦之間複製，遺失一台筆記型電腦只代表移除一把金鑰。執行 `omarchy security ssh key` 即可查看這台電腦的公開金鑰。第一次執行時，它會建立一把。

這把金鑰無需密碼詞組或提示即可使用，而且它的檔案在任何其他機器上都毫無用處，所以它無法被複製出去並在別處使用。以你身分在這台電腦上執行的程式，在它執行期間仍然可以使用它。TPM 金鑰是 ECDSA，不是 Ed25519，GitHub 和 OpenSSH 都接受它。

沒有 TPM 的電腦，例如 Apple Silicon Mac，不會從 Omarchy 取得金鑰。請自備一把，並加上密碼詞組。

若要在你的電腦之間使用這把金鑰，請以 `gh auth login` 登入，以便在 SSH 選單中顯示 Publish 和 Revoke。

1. 在每台電腦上選擇 _Setup > Security > SSH > Publish Key to GitHub_，或執行 `omarchy security ssh publish`。如果還沒有金鑰，它會建立一把，將它複製，並開啟 GitHub 新增金鑰的頁面。以電腦的名稱為它命名，這樣你就能分辨它們。這也會讓你可以透過 SSH 執行 `git push`。
2. 在你想要登入的電腦上，選擇 _Setup > Security > SSH > Allow Logins_，並選擇從 GitHub 抓取你的金鑰。
3. 當你新增或淘汰一台電腦時，請在你要登入的那些電腦上選擇 _Setup > Security > SSH > Sync Keys from GitHub_（或執行 `omarchy security ssh sync`）。它會新增自上次以來發佈的金鑰，並移除你已從 GitHub 刪除的金鑰。你手動新增的金鑰不會受到影響。每個帳號都會固定對應到它的 GitHub 帳號 ID，所以如果日後有其他人接管了你的使用者名稱，同步會拒絕執行，而不是讓他們的金鑰進入。在重新命名你自己的帳號後，請同步新名稱。

若要淘汰一台電腦，或切斷你已遺失的一台電腦，請選擇 _Setup > Security > SSH > Revoke Key on GitHub_（或執行 `omarchy security ssh revoke`）。它會開啟 GitHub 上你的金鑰頁面，並顯示這台電腦的指紋，這樣你就能刪除正確的那一把，然後依照步驟 3 同步。如果你刪除了 GitHub 帳號上的最後一把金鑰，同步會拒絕執行，而不是把你鎖在外面，所以請手動從 `~/.ssh/authorized_keys` 移除它那行 `github:`。

如果已同步帳號上的每把金鑰都已經有本機 SSH 限制，同步會將它的 GitHub 帳號 ID 記錄在 `~/.ssh/authorized_keys` 中的一則 `# omarchy-ssh-sync` 註解裡。移除該註解即可停止同步，同時保留你受限制的金鑰。

GitHub 會移除一年未曾用於它的金鑰。一台只曾登入你其他電腦的電腦會以這種方式掉出清單，而下一次同步會移除它的存取權。

## SSH agent

在配備 TPM 的電腦上，Omarchy 開箱即會執行一個 SSH agent：TPM agent，它持有這台電腦的金鑰。你以 `ssh-add` 新增的其他金鑰會接著傳到它後方的 OpenSSH 自己的 agent，所以單一 agent 就能同時服務兩者，而且你每次登入只需輸入一次金鑰的密碼詞組。

如果你之前設定了較舊的 gcr agent，Omarchy 不會動它。選擇 _Setup > Security > SSH > Switch to TPM_ 即可切換過去，然後登出再重新登入。它會建立這台電腦的金鑰，而且如果 `~/.ssh/config` 將 ssh 指向 gcr，它會將該行指向 TPM agent，並將舊檔案保留為 `~/.ssh/config.bak`。每次登入後，請執行 `ssh-add path/to/private-key` 來解鎖以前由 gcr 從你的金鑰圈解鎖的金鑰。

如果你使用 1Password 作為 SSH，它的 `~/.ssh/config` 中的 `IdentityAgent` 行會讓 ssh 略過這台電腦的金鑰，而 `omarchy security ssh key` 會指出這一點。移除該行即可使用 TPM 金鑰，或兩者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 顯示如何讓 TPM agent 也能存取 1Password 的金鑰。

## 防火牆

防火牆預設開啟，並封鎖所有連入流量，但有幾個例外：

| 允許進入 | 原因 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| Multicast DNS (port 5353) | 讓印表機和你網路上的其他裝置能彼此找到。它也會在那裡公告你的電腦名稱。 |
| Ping, DHCP, and UPnP discovery | UFW 的標準允許項目，包括從你的路由器取得一個位址 |
| 來自 Docker containers 的 DNS 查詢 | 僅在 Docker bridge 位址（172.17.0.1），也就是電腦自己的解析器，接受來自 Docker 給予其 containers 的私人位址範圍的查詢 |

另外還有兩件事被鎖住，而你可能會以為它們是開放的：

- **SSH 已關閉**，直到你透過 _Setup > Security > SSH > Allow Logins_ 將它開啟為止，這會授權你的 SSH 金鑰，關閉密碼登入，然後才開啟 port 22（對暴力破解進行速率限制）。同一選單中的 _Stop Logins_ 會再次將它關閉。
- **Docker 無法意外地將連接埠開放給全世界。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，讓你的 containers 不會被暴露。

## 你的軟體來自何處

預設情況下，Omarchy 只依賴來自 Arch 自己的 core/extra/multilib 套件庫（在 ARM 機器上是 Arch Linux ARM 的套件庫）和它自己的 Omarchy Package Repository 的套件。你可以從 AUR 安裝軟體，但基本安裝不會這樣做。只有少數可選安裝，例如第三方瀏覽器，才會從 AUR 拉取。

Omarchy 的發佈基礎設施（ISO、Omarchy 套件、Arch 鏡像）託管在 Cloudflare 的 CDN 上，受到其 DDoS 防護保護，這讓它保持可用。一切都經過簽署，請參閱[簽署金鑰](#signing-keys)。

## 將你用過的機器交給他人

如果你要將機器交給別人，你不必重新安裝它。請在 Omarchy 選單中執行 _Remove > Factory Reset_，輸入 `reset` 確認，如果被要求，請輸入你的磁碟機加密密碼，然後重新開機。

這會清除每個使用者帳號和 `/home` 中的一切，丟棄你自安裝以來所做的所有套件和系統變更，並清除機器的身分：網路連線、主機金鑰等等一切。重新出現的會是第一次開機時的設定精靈，準備讓它的新擁有者輸入他們自己的名稱和密碼，如果磁碟有加密，這也會解鎖磁碟。

先知道三件事：

- 它的運作方式是還原安裝程式所拍下的基準[快照](48-system-snapshots.md)，所以它只適用於從 Omarchy ISO 安裝的機器。
- Factory reset 不是安全抹除。在未加密的磁碟機上，它會刪除你的檔案；在加密的磁碟機上，它會變更密碼，但不會重新加密曾經存在的內容。如果資料敏感，請在重新安裝並將機器交出之前，使用磁碟機製造商的安全抹除程序。
- 如果你開啟了 Secure Boot，請在重置之前[將它關閉](#turn-off-secure-boot)。已為了 Secure Boot 移到 systemd-boot 的機器會回到它原本的開機載入程式，所以它的下一位擁有者會從頭設定 Secure Boot。

## 簽署金鑰

每個 Omarchy ISO 和套件都經過簽署，所以你可以檢查你下載的內容是否就是 Omarchy 所發佈的。所有 ISO 簽署和 Omarchy 套件庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，而且未來任何金鑰變更都是透過它送達你的機器。

你可以為任何 ISO 發行版找到簽署，方法是在它的 URL 後加上 `.sig`，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 改以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 讓你的電腦在啟動開機載入程式（啟動 Omarchy 的小型程式）和核心之前，檢查它們是否經過簽署，所以任何被篡改的東西都無法在開機時載入。你在日常使用中不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它適用於大多數 Intel 和 AMD PC，以及配備 TPM 2.0、ARM SMMU 和已簽署 ARM64 核心（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆記型電腦）的 UEFI ARM64 機器。它不適用於 Mac、Raspberry Pi、Steam Deck，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理功能的 ARM 機器。

最簡單的設定方式是在 Omarchy 選單（`Super + Space`）中使用 _Setup > Security > Secure Boot_，它會引導你完成設定，並在每次重新開機後重新開啟。如果該選單項目不在，代表這次安裝無法使用 Secure Boot。下面的步驟是用手做的同一件事。在 MSI 主機板上，也請檢查[開啟 Secure Boot](#turn-on-secure-boot)步驟 4 中的韌體預設集。

有幾個步驟會在你的 UEFI 設定中進行，那是以前稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新開機進入它。

### 開始之前

知道你會放棄什麼：

- Secure Boot 開啟時，休眠無法運作。
- 有些較舊的快照無法還原。

然後檢查以下每一項：

- **Windows 有 BitLocker 嗎？** 在變更 UEFI 設定中的任何內容之前，請先[暫停 BitLocker](#windows-and-bitlocker)。
- **已是最新狀態嗎？** 執行 `omarchy update`，如果它要求，請重新開機。
- **TPM 2.0 和 IOMMU 已開啟嗎？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，也就是你電腦中的安全晶片（通常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會隔離裝置在記憶體中可以存取的範圍（Intel VT-d 或 AMD-Vi）。
- **你可以清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須讓你能這樣做。有些筆記型電腦，例如許多 Razer Blades，不能這麼做，因此還無法使用 Secure Boot。
- **仍在使用 Limine 且磁碟是 MBR 嗎？** 在 Omarchy 能為 Secure Boot 切換到 systemd-boot 之前，存放你的 EFI 系統分割區的磁碟必須使用 GPT。如果它發現 MBR（`dos`），切換會在做出變更之前停止。
- **是哪個開機載入程式？** 執行 `omarchy boot backend`。如果它說是 `limine`，你必須使用選單而不是下面的步驟，因為它會先將你的電腦移到 systemd-boot，也就是 Secure Boot 需要的開機載入程式。這需要重新開機兩次，而且無法復原。這個移動會刪除你較舊的快照，而且 Windows 可能會從開機選單中消失，所以在開始之前，請確保你的電腦自己的開機選單能夠啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否已準備好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒有印出任何內容，你就準備好了。如果它回報問題，請修復它（請參閱[疑難排解](#troubleshooting)），然後再次執行檢查。

2. 如果你已經設定了 Omarchy Secure Boot 並保留它的金鑰，或你使用 `sbctl` 管理你的金鑰，請跳到步驟 3。如果你依賴其他自訂 Secure Boot 金鑰，請到此停止，並向管理那些金鑰的人確認。清除它們可能會阻止另一個作業系統開機。否則，請用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，如下表所示清除所有 Secure Boot 金鑰，然後儲存並離開。

3. 回到 Omarchy，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，請用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在開機進入 Omarchy 之前將 **Secure Boot** 設為 **Enabled**。在 **Clear All Secure Boot Keys** 之後立即進行的第一次開機時，HP 韌體可能會抹除一次新註冊的金鑰（即使直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不儲存地離開，再重新註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他機型上，請正常重新開機。

4. 大多數電腦在此之後會自行開啟 Secure Boot。如果你的沒有，請在你的 UEFI 設定中將它開啟。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。

   在 MSI 主機板上，如果你的 UEFI 設定有 **Secure Boot Preset** 選項，請確保它設為 **Maximum Security**，即使 Secure Boot 已自動開啟也一樣。如果你暫停了 BitLocker，請在恢復它之前先做這件事。**Hardware/OS Compatibility** 預設集可能會允許未通過簽署檢查的開機元件。

5. 檢查它是否運作。每一行都應該顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows 並[重新開啟它](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

選擇清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。選單名稱因機型而異，所以如果你找不到，請查看你的電腦手冊。

| 品牌 | 在哪裡找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。保持 Custom Mode 開啟。在配備 InsydeH2O _Security_ 選單的機型（例如 XPS 13 DX13260）上，將 **Secure Boot** 設為 **Enabled**，將 **Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 底下啟用 **Custom Mode**，並將 **Delete all Keys** 設為 **YES**；接受重新開機時顯示的任何確認碼。請參閱[疑難排解](#troubleshooting)。如果之後在配備顯示卡的桌上型電腦上，啟動時畫面一直是黑的，請將螢幕改接主機板。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些機型上，**Reset to Setup Mode** 不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（在 OmniBook 上是 _Boot Options_）：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 開啟。 |

### Windows 和 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定變更時，它可能會要求它的復原金鑰。所以如果你同時使用 Windows 和 BitLocker，請在設定 Secure Boot 時暫停它。（在這裡暫停就足夠了。將 Omarchy 安裝在 Windows 旁邊是不同的：為此，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，請將你的 48 位數復原金鑰保存在這台電腦以外的某處。然後，在變更任何 UEFI 設定之前，請在 Windows 中以管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備重新開啟 BitLocker 時，請從你的電腦自己的開機選單啟動 Windows，並在管理員終端機中執行這個指令。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你使用 Windows 和 BitLocker，請先[暫停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並將 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows 並[重新開啟它](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 解決方法 |
|---|---|
| 檢查提到了 DKMS 模組 | DKMS 模組是你的電腦自己編譯的驅動程式，而 Secure Boot 無法載入那些。請移除它所指名的 `-dkms` 套件以及它在 `/var/lib/dkms` 中的殘留資料夾，或將它換成 Omarchy 的已簽署版本，例如以 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽署驅動程式需要 `linux-omarchy` 成為你唯一的的核心，而且不能被擋住不讓它更新。 |
| 找不到 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了一把金鑰。如果你在用新金鑰設定，請使用清除**所有** Secure Boot 金鑰的選項。 |
| 設定一直要求你清除金鑰，或 UEFI 只提供 **Audit Mode** | 在受影響的 Dell 韌體上，請清除所有 Secure Boot 金鑰並在 UEFI 中選擇 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 韌體（_Security_ 分頁）上，將 **Secure Boot** 設為 **Enabled**，將 **Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 底下將 **Custom Mode** 設為 **Enabled**，並將 **Delete all Keys** 設為 **YES**，並接受重新開機時顯示的確認碼。當韌體處於 Audit Mode 時，Secure Boot 強制執行會保持關閉。開機進入 Omarchy 並開啟 _Setup > Security > Secure Boot_。如果有提供，請選擇 **Re-enroll Secure Boot keys**，然後確認 **Enable Secure Boot now?** 並遵循精靈的重新開機指示。 |
| 重新開機後出現 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。請執行 `sudo omarchy boot secure status`，並為 `sbctl tracking` 行上列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤指向核心，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它指向載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要在 Omarchy 的檔案上使用 `sbctl sign`。 |
| Factory reset 或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |
