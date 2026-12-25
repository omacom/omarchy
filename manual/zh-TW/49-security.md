# 安全

Omarchy 對安全極為重視。這是要讓你能在 _Real World_ 做 _Real Work_ 的作業系統，在現實世界中，遺失一台筆電不能演變成安全緊急事件。開箱即用，你不需做任何設定：

- **目前的 Omarchy ISO 會加密你的系統與檔案。** 它使用 LUKS，也就是標準的 Linux 磁碟加密。你的磁碟密碼能保護你的檔案，萬一你的電腦遺失或遭竊也是如此。較舊的安裝可能是在沒有加密的情況下設定的。
- **防火牆已開啟。** 所有連入流量都會被阻擋，只有家用網路所需的一小部分例外。請參閱 [防火牆](#the-firewall)。
- **安全修復會快速送達。** Arch 是 Omarchy 所建基的發行版，它是滾動式發行版，因此任何漏洞的修復一經打包就能取得。執行 `omarchy update` 你就能取得它。
- **你的軟體來自一份簡短的來源清單。** 請參閱 [你的軟體來自何處](#where-your-software-comes-from)。

本章其餘內容是你能變更的部分：你的密碼、機器何時要求輸入密碼、如何將一台機器交給別人，以及 Secure Boot。有關指紋與 FIDO2 登入，請參閱 [硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

已加密的安裝有兩個密碼：一個在開機時解鎖磁碟機，另一個用於登入與 `sudo`。設定時會將它們設為相同，而 Omarchy 選單（`Super + Space`）中的 _Update > Password_ 會同時變更兩者，因此它們會保持相同。它會詢問目前的磁碟機密碼，然後詢問新密碼，接著變更磁碟機的密碼，然後將你的登入密碼設為與之相符。

- 在沒有磁碟機加密的機器上，它只會變更你的登入密碼。
- 如果變更中途被打斷，請再次執行 _Update > Password_。它會詢問目前能解鎖磁碟機的密碼，完成變更，並將你的登入密碼設為該密碼。
- 若要變更另一個已加密磁碟機的密碼，請在終端機中執行 `omarchy drive password`。

## 免密碼 sudo

有時你會希望 `sudo` 不再詢問密碼，最常見的情況是 AI agent 正替你進行一段長時間的系統工作。_Setup > Security > Passwordless Sudo_ 會開啟這項功能，而且它會持續開啟，重新開機後也一樣，直到你將它關閉。紅色警告圖示會全程顯示在頂部列的其他指示器旁邊。點按它，或再次執行該命令，即可關閉免密碼 sudo。從終端機來看，就是 `omarchy security passwordless sudo`。

如果該命令回報授權或清理錯誤，請先解決它再重試：出現錯誤並不表示免密碼 sudo 已關閉。

對這一點要有清醒的認識：開啟期間，任何以你的使用者身分執行的程式，都能在不被詢問的情況下以 root 身分做任何事。這正是它的目的，也正是它全部的風險所在。

## 免密碼登入

有些機器啟動時必須沒有人在場輸入磁碟密碼：遠端機器、家用伺服器，或你已交給 agent 的機器。_Setup > Security > Passwordless Login_ 會將一把能解鎖磁碟的金鑰放入開機映像檔，因此機器會直接開機進入你的桌面。從睡眠喚醒時也不再要求你的密碼。它會持續開啟，頂部列會顯示紅色警告圖示，直到你點按該圖示或再次執行它將它關閉，關閉時會從磁碟移除該金鑰。

開啟期間，加密不再能保護機器免於被他人取走的情況：金鑰會隨機器一起移動。只有在你需要時才開啟它，而且只開啟所需的時間。（有關這類機器的無人值守安裝，請參閱 [無人值守安裝](06-unattended-installs.md)。）

## SSH 金鑰

每台配備 TPM 的電腦都能擁有一把自己的 SSH 金鑰，TPM 是自 2016 年以來大多數筆電內建的安全晶片。任何秘密都不會在你的電腦之間複製，遺失一台筆電只代表移除一把金鑰。執行 `omarchy security ssh key` 即可查看這台電腦的公開金鑰。第一次執行時，它會建立一把。

這把金鑰運作時無需密碼短語或提示，而且它的檔案在任何其他機器上都毫無用處，因此無法被複製出去在別處使用。在這台電腦上以你的身分執行的程式，在執行期間仍能使用它。TPM 金鑰是 ECDSA，不是 Ed25519，GitHub 與 OpenSSH 都接受這種金鑰。

沒有 TPM 的電腦，例如 Apple Silicon Mac，不會從 Omarchy 取得金鑰。請自行準備一把，並設定密碼短語。

若要在你的電腦之間使用這把金鑰，請以 `gh auth login` 登入，讓 Publish 與 Revoke 顯示在 SSH 選單中。

1. 在每台電腦上選擇 _Setup > Security > SSH > Publish SSH Key to GitHub_，或執行 `omarchy security ssh publish`。如果還沒有金鑰，它會建立一把，將它複製起來，並開啟 GitHub 新增金鑰的頁面。以電腦的名稱為它命名，這樣你就能分辨它們。這也會讓你能透過 SSH 執行 `git push`。
2. 在你想登入的電腦上，選擇 _Setup > Security > SSH > Allow SSH Logins_，並選擇從 GitHub 抓取你的金鑰。
3. 當你新增或汰換一台電腦時，在你會登入的那些電腦上，選擇 _Setup > Security > SSH > Sync SSH Keys from GitHub_（或執行 `omarchy security ssh sync`）。它會新增自那時以來已發布的金鑰，並移除你已從 GitHub 刪除的金鑰。你手動新增的金鑰不會被動到。每個帳號都會固定對應到它的 GitHub 帳號 ID，因此如果日後有人接管了你的使用者名稱，同步會拒絕執行，而不是讓他們的金鑰進入。在你將自己的帳號改名後，請同步新名稱。

若要汰換一台電腦，或切斷一台你已遺失的電腦，請選擇 _Setup > Security > SSH > Revoke SSH Key on GitHub_（或執行 `omarchy security ssh revoke`）。它會開啟 GitHub 上你的金鑰頁面，並顯示這台電腦的指紋，讓你能刪除正確的那一把，然後依步驟 3 同步。如果你刪除了 GitHub 帳號上的最後一把金鑰，同步會拒絕執行，以免將你鎖在外面，因此請手動從 `~/.ssh/authorized_keys` 移除它的 `github:` 那一行。

如果已同步帳號上的每一把金鑰都已有本機 SSH 限制，同步會將它的 GitHub 帳號 ID 記錄在 `~/.ssh/authorized_keys` 中的 `# omarchy-ssh-sync` 註解裡。移除該註解即可停止同步，同時保留你受限制的金鑰。

GitHub 會移除一年未曾用於 GitHub 的金鑰。一台只用來登入你其他電腦的電腦，會以這種方式被移除，而下一次同步會移除它的存取權。

## SSH agent

在配備 TPM 的電腦上，Omarchy 開箱即會執行一個 SSH agent：TPM agent，它持有這台電腦的金鑰。你以 `ssh-add` 新增的其他金鑰，會交給它背後的 OpenSSH 自己的 agent，因此由一個 agent 同時提供兩者，而且你每次登入只需輸入一次金鑰的密碼短語。

如果你先前已設定較舊的 gcr agent，Omarchy 會保留它不動。選擇 _Setup > Security > SSH > Switch SSH to TPM_ 即可移轉過去，然後登出再重新登入。它會建立這台電腦的金鑰，而且如果 `~/.ssh/config` 將 ssh 指向 gcr，它會將那一行改為指向 TPM agent，並將舊檔案保留為 `~/.ssh/config.bak`。每次登入後，請執行 `ssh-add path/to/private-key`，以解鎖 gcr 過去會從你的金鑰環解鎖的金鑰。

如果你將 1Password 用於 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 那一行會讓 ssh 繞過這台電腦的金鑰，而 `omarchy security ssh key` 也會如此告知。移除那一行即可使用 TPM 金鑰，或兩者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 示範如何讓 TPM agent 也能取用 1Password 的金鑰。

## 防火牆

防火牆預設開啟，並阻擋所有連入流量，只有少數例外：

| 允許連入 | 原因 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| Multicast DNS (port 5353) | 讓印表機與你網路上的其他裝置能彼此找到對方。它也會在那裡公布你電腦的名稱。 |
| Ping, DHCP, and UPnP discovery | UFW 的標準放行項目，包括從你的路由器取得位址 |
| DNS queries from Docker containers | 僅在 Docker bridge 位址 (172.17.0.1) 接受，那是電腦自己的解析器，來源是 Docker 給予其容器的私人位址範圍 |

還有兩件你可能預期會開放的事物也被鎖住了：

- **SSH 為關閉狀態**，直到你透過 _Setup > Security > SSH > Allow SSH Logins_ 將它開啟，該操作會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟 port 22（並針對暴力破解進行速率限制）。同一選單中的 _Stop SSH Logins_ 會再次將它關閉。
- **Docker 無法意外將連接埠開向全世界。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，確保你的容器不會對外暴露。

## 你的軟體來自何處

預設情況下，Omarchy 只依賴來自 Arch 自己的 core/extra/multilib 套件庫（在 ARM 機器上是 Arch Linux ARM 的套件庫）以及它自己的 Omarchy Package Repository 的套件。你可以從 AUR 安裝軟體，但基本安裝不會這麼做。只有少數可選安裝，例如第三方瀏覽器，會從 AUR 取得。

Omarchy 的發行基礎設施（ISO、Omarchy 套件、Arch 鏡像）託管在 Cloudflare 的 CDN 上，受到其 DDoS 防護保護，因此能保持可用。所有內容都經過簽章，請參閱 [簽章金鑰](#signing-keys)。

## 將你已使用過的機器交給別人

如果你要將你的機器交給別人，你不需重新安裝它。在 Omarchy 選單中執行 _Remove > Factory Reset_，輸入 `reset` 確認，如有詢問則輸入你的磁碟機加密密碼，然後重新開機。

這會清除每個使用者帳號以及 `/home` 中的一切，丟棄你自安裝以來所做的所有套件與系統變更，並清除機器的身分識別：網路連線、主機金鑰，全部清除。重新啟動後出現的是首次開機時的設定精靈，準備好讓新擁有者輸入他們自己的名稱與密碼，如果磁碟已加密，該密碼也會解鎖磁碟。

先知道三件事：

- 它透過還原安裝程式所拍攝的基準 [快照](48-system-snapshots.md) 來運作，因此只有從 Omarchy ISO 安裝的機器才能使用。
- 恢復原廠設定不是安全抹除。在未加密的磁碟機上，它會刪除你的檔案；在已加密的磁碟機上，它會變更密碼，但不會重新加密原本在那裡的資料。如果資料很敏感，請在重新安裝並將機器交出去之前，使用磁碟機製造商的安全抹除程序。
- 如果你曾開啟 Secure Boot，請在重設前 [將它關閉](#turn-off-secure-boot)。一台為了 Secure Boot 而移至 systemd-boot 的機器，會回復到它原本的開機載入程式，因此它的下一位擁有者會從頭開始設定 Secure Boot。

## Signing Keys

每一個 Omarchy ISO 與套件都經過簽章，因此你可以檢查你下載的內容是否就是 Omarchy 所發布的。所有 ISO 簽章與 Omarchy 套件庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，而且任何未來金鑰變更都是透過它送達你的機器。

你可以透過在任何 ISO 發行版的 URL 後面加上 `.sig` 來找到它的簽章，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。China edition 的 ISO 則以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 會讓你的電腦在啟動開機載入程式（啟動 Omarchy 的小程式）與核心之前，檢查它們是否經過簽章，因此任何被竄改的東西都無法在開機時載入。日常使用你不需要它，但某些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它可在大多數 Intel 與 AMD PC 上運作，也可在配備 TPM 2.0、ARM SMMU 與已簽章 ARM64 核心（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆記型電腦）的 UEFI ARM64 機器上運作。它無法在 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理功能的 ARM 機器上使用。ZBook 需要一項會與 Secure Boot 衝突的睡眠因應措施。

最簡單的設定方式是 Omarchy 選單（`Super + Space`）中的 _Setup > Security > Secure Boot_，它會引導你完成設定，並在每次重新開機後重新開啟。如果該選單項目不在那裡，表示這次安裝無法使用 Secure Boot。以下步驟是以手動方式完成同一件事。在 MSI 主機板上，也請查看 [開啟 Secure Boot](#turn-on-secure-boot) 步驟 4 中的韌體預設值。

有幾個步驟會在你的 UEFI 設定中進行，那是過去稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新開機進入該畫面。

### 開始之前

先了解你會放棄什麼：

- Secure Boot 開啟時，休眠無法運作。
- 某些較舊的快照無法還原。

接著檢查以下每一項：

- **Windows 有使用 BitLocker 嗎？** 在變更你的 UEFI 設定中的任何內容之前，先 [暫停 BitLocker](#windows-and-bitlocker)。
- **已是最新狀態嗎？** 執行 `omarchy update`，如果它要求你重新開機，就照做。
- **TPM 2.0 與 IOMMU 已開啟嗎？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，也就是你電腦中的安全晶片（常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會圈限裝置能在記憶體中存取的範圍（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須允許你這麼做。有些筆記型電腦，例如許多 Razer Blade，並不允許，因此還無法使用 Secure Boot。
- **還在使用 Limine 且磁碟是 MBR 嗎？** 在 Omarchy 能為 Secure Boot 切換至 systemd-boot 之前，存放你的 EFI 系統分割區的磁碟必須使用 GPT。如果切換程序發現 MBR（`dos`），它會在做出任何變更之前停止。
- **你使用哪一個開機載入程式？** 執行 `omarchy boot backend`。如果它顯示 `limine`，你必須使用選單而不是以下步驟，因為它會先將你的電腦移至 systemd-boot，也就是 Secure Boot 所需的開機載入程式。這需要重新開機兩次，且無法復原。這次移轉會刪除你較舊的快照，而且 Windows 可能會從開機選單消失，因此在開始之前，請確定你電腦自己的開機選單能啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否已準備好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒有輸出任何內容，表示你已準備好。如果它回報問題，請修復它（請參閱 [疑難排解](#troubleshooting)），然後再次執行檢查。

2. 如果你已設定 Omarchy Secure Boot 並保留了它的金鑰，或你使用 `sbctl` 管理你的金鑰，請跳到步驟 3。如果你依賴其他自訂 Secure Boot 金鑰，請在此停下，並向管理那些金鑰的人確認。清除它們可能會讓另一個作業系統無法開機。否則，請使用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，如下表所示清除所有 Secure Boot 金鑰，然後儲存並離開。

3. 回到 Omarchy 後，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，請使用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在開機進入 Omarchy 之前，將 **Secure Boot** 設為 **Enabled**。在緊接著 **Clear All Secure Boot Keys** 之後的第一次開機時，HP 韌體可能會清除一次新註冊的金鑰（即使直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請在不儲存的情況下離開，再重新註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他機型上，請正常重新開機。

4. 大多數電腦在這之後會自行開啟 Secure Boot。如果你的沒有，請在你的 UEFI 設定中將它開啟。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。

   在 MSI 主機板上，如果你的 UEFI 設定有 **Secure Boot Preset** 選項，請確定它設為 **Maximum Security**，即使 Secure Boot 已自動開啟也一樣。如果你曾暫停 BitLocker，請在恢復 BitLocker 之前先做這件事。**Hardware/OS Compatibility** 預設值可能會允許未通過簽章檢查的開機元件。

5. 檢查它是否運作正常。每一行都應顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你曾暫停 BitLocker，請開機進入 Windows 並 [將它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

選擇會清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。不同機型的選單名稱各異，因此如果你找不到，請查閱你電腦的手冊。

| 品牌 | 在哪裡找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後選擇 **Delete All Keys**。讓 Custom Mode 保持開啟。在配備 InsydeH2O _Security_ 選單的機型上（例如 XPS 13 DX13260），將 **Secure Boot** 設為 **Enabled**，將 **Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下啟用 **Custom Mode**，並將 **Delete all Keys** 設為 **YES**；接受重新開機時顯示的任何確認碼。請參閱 [疑難排解](#troubleshooting)。如果之後在配備顯示卡的桌上型電腦上，啟動時畫面保持全黑，請改將螢幕插到主機板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些機型上，**Reset to Setup Mode** 並不會清除全部金鑰。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選擇 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後選擇 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選擇 _Key Management > Reset to Setup Mode_。如果它詢問是否 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選擇 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。讓 **Enforce Secure Boot** 保持開啟。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定變更時，它可能會要求輸入復原金鑰。因此如果你也使用 Windows 與 BitLocker，請在你設定 Secure Boot 時將它暫停。（在此暫停就足夠了。將 Omarchy 安裝在 Windows 旁邊則不同：為此，BitLocker 必須 [完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，將你的 48 位數復原金鑰儲存到這台電腦以外的地方。然後，在變更任何 UEFI 設定之前，在 Windows 中以系統管理員身分開啟終端機，並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備好重新開啟 BitLocker 時，請從你電腦自己的開機選單啟動 Windows，並在系統管理員終端機中執行這個：

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你使用 Windows 與 BitLocker，請先 [將它暫停](#windows-and-bitlocker)。
2. 使用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並將 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy 後，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你曾暫停 BitLocker，請開機進入 Windows 並 [將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修復方式 |
|---|---|
| 檢查提及 DKMS 模組 | DKMS 模組是你電腦自行建置的驅動程式，而 Secure Boot 無法載入那些模組。移除它所指名的 `-dkms` 套件及其在 `/var/lib/dkms` 中殘留的資料夾，或將它換成 Omarchy 已簽章的版本，例如以 `linux-omarchy-nvidia-open` 換掉 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽章的驅動程式需要 `linux-omarchy` 是你唯一的的核心，且沒有被擋住而無法更新。 |
| TPM 2.0 缺失 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊時出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了一把金鑰。如果你正以新金鑰進行設定，請使用會清除**所有** Secure Boot 金鑰的選項。 |
| 設定不斷要求你清除金鑰，或 UEFI 只提供 **Audit Mode** | 在受影響的 Dell 韌體上，清除所有 Secure Boot 金鑰並在 UEFI 中選擇 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 韌體上（_Security_ 分頁），將 **Secure Boot** 設為 **Enabled**，將 **Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下將 **Custom Mode** 設為 **Enabled**，將 **Delete all Keys** 設為 **YES**，並接受重新開機時顯示的確認碼。只要韌體處於 Audit Mode，Secure Boot 強制執行就會保持關閉。開機進入 Omarchy 並開啟 _Setup > Security > Secure Boot_。如果有提供，請選擇 **Re-enroll Secure Boot keys**，然後確認 **Enable Secure Boot now?** 並依照精靈的重新開機指示操作。 |
| 重新開機後出現 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對列在 `sbctl tracking` 那一行上的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤指名的是核心，請以 `sudo pacman -S linux-omarchy` 重新安裝它。如果它指名的是載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 恢復原廠設定或快照還原拒絕執行 | 請先 [關閉 Secure Boot](#turn-off-secure-boot)。 |
