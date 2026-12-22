# 安全性

Omarchy 極度重視安全性。這是一套要讓你能在 _真實世界_ 中做 _真正的工作_ 的作業系統，就算弄丟筆記型電腦，也不該因此釀成安全性緊急事件。開箱即用，你什麼都不用設定：

- **目前的 Omarchy ISO 會加密你的系統與檔案。** 它使用 LUKS，也就是 Linux 標準的磁碟加密。電腦遺失或遭竊時，你的磁碟密碼能保護你的檔案。較舊的安裝可能是在沒有加密的情況下設定的。
- **防火牆已開啟。** 除了家用網路所需的那一點之外，所有傳入流量都會被封鎖。請參閱[防火牆](#the-firewall)。
- **安全性修正會快速送達。** Arch 是 Omarchy 所基於的發行版，它是滾動式發行版，因此任何弱點的修正只要一完成打包就能取得。執行 `omarchy update` 就能取得。
- **你的軟體只來自一份簡短的來源清單。** 請參閱[你的軟體來源](#where-your-software-comes-from)。

本章其餘內容是你能變更的部分：你的密碼、機器在何時要求輸入密碼、如何將機器轉交他人，以及 Secure Boot。有關指紋與 FIDO2 登入，請參閱[硬體驗證](38-hardware-authentication.md)。

## 更改你的密碼

加密安裝有兩組密碼：一組在開機時解鎖磁碟機，另一組用於登入與 `sudo`。設定程序會將兩者設為相同，而 Omarchy 選單（`Super + Space`）中的 _Update > Password_ 會同時更改兩者，讓它們保持相同。它會先要求目前的磁碟機密碼，再要求新密碼，接著更改磁碟機密碼，然後將你的登入密碼設為相同。

- 在沒有磁碟機加密的機器上，它只會更改你的登入密碼。
- 如果更改過程被中斷，請再次執行 _Update > Password_。它會要求目前能解鎖磁碟機的密碼，完成更改，並將你的登入密碼設為該密碼。
- 若要更改另一台加密磁碟機的密碼，請在終端機執行 `omarchy drive password`。

## 免密碼 sudo

有時候你會希望 `sudo` 不要再詢問密碼，最常見的情況是 AI 代理程式正在替你進行長時間的系統作業。_Setup > Security > Passwordless Sudo_ 會詢問要允許存取多久：**15 minutes**、**1 Hour**、**1 Day** 或 **Permanently**。存取啟用期間，頂部列的其他指示器旁會出現一個紅色警告圖示。按一下它，或再次執行該命令，即可關閉存取。你也可以用 `omarchy security passwordless sudo 30` 傳入你自己的分鐘數（從 1 到 1440），或使用 `omarchy security passwordless sudo permanent`。

有時限的存取會自動到期，包括在從跨過期限的 suspend 恢復後立即到期。重新啟動電腦會提早結束它。永久存取在重新開機後仍會保留，並保持啟用，直到你將它停用。

Omarchy 更新可能會提早結束有時限的存取。而且，如果該命令回報授權或清理錯誤，請先解決它再重試：出現錯誤並不代表免密碼存取已關閉。

對這一點要看清楚：它開啟時，任何以你的使用者身分執行的程式，都能在不被詢問的情況下以 root 身分做任何事。這正是它的用意所在，也是它全部的風險所在。

## 免密碼登入

有些機器啟動時旁邊沒人能輸入磁碟密碼：遠端機器、家用伺服器，或你已交給代理程式的機器。_Setup > Security > Passwordless Login_ 會將一把能解鎖磁碟的金鑰放入開機映像中，讓機器直接開機進入你的桌面，適用於 **Next boot**、**Next 3 boots** 或 **Always**。從睡眠喚醒時也不會再要求你的密碼。再次執行它即可將它關閉，這會從磁碟移除該金鑰。

它開啟時，加密不再能保護機器不被拿走它的人存取：金鑰會跟著機器一起走。只在你需要的那段時間內開啟它。（有關這類機器的免動手安裝，請參閱[無人值守安裝](06-unattended-installs.md)。）

## SSH 金鑰

每台配備 TPM 的電腦，也就是自 2016 年以來大多數筆記型電腦內建的安全晶片，都能擁有一把屬於自己的 SSH 金鑰，並與該晶片綁定。任何機密都不會在你的電腦之間複製，弄丟一台筆記型電腦也只需要移除一把金鑰。執行 `omarchy security ssh key` 即可查看這台電腦的公開金鑰。第一次執行時，它會建立一把。

這把金鑰不需要 passphrase 或提示就能運作，而且它的檔案在任何其他機器上都毫無用處，因此無法被複製出去在別處使用。在這台電腦上以你的身分執行的程式，在它執行期間仍能使用它。TPM 金鑰是 ECDSA，不是 Ed25519，GitHub 與 OpenSSH 都接受它。

沒有 TPM 的電腦，例如 Apple Silicon Mac，不會從 Omarchy 取得金鑰。請自備一把，並加上 passphrase。

若要在你的電腦之間使用這把金鑰，請以 `gh auth login` 登入，讓 SSH 選單顯示 Publish 與 Revoke。

1. 在每台電腦上選取 _Setup > Security > SSH > Publish SSH Key to GitHub_，或執行 `omarchy security ssh publish`。如果還沒有金鑰，它會建立一把，將它複製，並開啟 GitHub 新增金鑰的頁面。用電腦的名稱為它命名，這樣你才能分辨它們。這也是讓你能透過 SSH 執行 `git push` 的關鍵。
2. 在你想登入的電腦上，選取 _Setup > Security > SSH > Allow SSH Logins_，並選擇從 GitHub 取得你的金鑰。
3. 當你新增或汰換一台電腦時，請在你會登入的那些電腦上選取 _Setup > Security > SSH > Sync SSH Keys from GitHub_（或執行 `omarchy security ssh sync`）。它會加入自上次以來已發布的金鑰，並移除你已從 GitHub 刪除的金鑰。你手動加入的金鑰不會被動到。每個帳號都會固定對應到它的 GitHub 帳號 ID，因此如果日後有人接管了你的使用者名稱，同步會拒絕執行，而不是讓他們的金鑰進來。在你重新命名自己的帳號後，請同步新名稱。

若要汰換一台電腦，或切斷一台你已遺失的電腦的存取，請選取 _Setup > Security > SSH > Revoke SSH Key on GitHub_（或執行 `omarchy security ssh revoke`）。它會開啟 GitHub 上你的金鑰頁面，並顯示這台電腦的指紋，讓你能刪除正確的那一把，然後依照步驟 3 同步。如果你刪除 GitHub 帳號上的最後一把金鑰，同步會拒絕執行，而不是把你鎖在外面，因此請手動從 `~/.ssh/authorized_keys` 移除它那行 `github:`。

如果同步帳號上的每一把金鑰都已具有本機 SSH 限制，同步會將它的 GitHub 帳號 ID 記錄在 `~/.ssh/authorized_keys` 中的 `# omarchy-ssh-sync` 註解裡。移除該註解即可停止同步，同時保留你受限制的金鑰。

GitHub 會移除一年未曾用來與它連線的金鑰。只會登入你其他電腦的電腦會以這種方式掉出清單，而下一次同步會移除它的存取權。

## SSH 代理程式

在配備 TPM 的電腦上，Omarchy 開箱即會執行一個 SSH 代理程式：TPM 代理程式，它持有這台電腦的金鑰。你用 `ssh-add` 加入的其他金鑰會轉到它後面的 OpenSSH 自己的代理程式，因此一個代理程式就能同時服務兩者，而且你每次登入只需輸入一次金鑰的 passphrase。

如果你先前已設定較舊的 gcr 代理程式，Omarchy 會讓它維持原樣。選取 _Setup > Security > SSH > Switch SSH to TPM_ 即可切換過去，然後登出再重新登入。它會建立這台電腦的金鑰，而且如果 `~/.ssh/config` 將 ssh 導向 gcr，它會將該行指向 TPM 代理程式，並將舊檔案保留為 `~/.ssh/config.bak`。每次登入後，請執行 `ssh-add path/to/private-key` 來解鎖一把以往由 gcr 從你的 keyring 解鎖的金鑰。

如果你將 1Password 用於 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行會讓 ssh 繞過這台電腦的金鑰，而 `omarchy security ssh key` 會告訴你這一點。移除該行即可使用 TPM 金鑰，或兩者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 展示了如何讓 TPM 代理程式也能存取 1Password 的金鑰。

## 防火牆

防火牆預設開啟，並封鎖所有傳入流量，但有幾個例外：

| 允許進入 | 原因 |
| --- | --- |
| 連接埠 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| 多點傳送 DNS（連接埠 5353） | 讓你網路上的印表機與其他裝置能彼此找到對方。它也會在該處公布你電腦的名稱。 |
| Ping、DHCP 與 UPnP 探索 | UFW 的標準允許項目，包括從你的路由器取得位址 |
| 來自 Docker 容器的 DNS 查詢 | 只接受在 Docker 橋接位址（172.17.0.1），也就是電腦自己的解析器，來自 Docker 給予其容器的私人位址範圍 |

還有兩件你可能以為會開放的事也同樣被鎖住：

- **SSH 已關閉**，直到你透過 _Setup > Security > SSH > Allow SSH Logins_ 將它開啟，該操作會授權你的 SSH 金鑰，關閉密碼登入，然後才開啟連接埠 22（以速率限制防範暴力破解）。同一選單中的 _Stop SSH Logins_ 會再次將它關閉。
- **Docker 無法不小心將連接埠對全世界開放。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，讓你的容器不會暴露在外。

## 你的軟體來源

預設情況下，Omarchy 只依賴來自 Arch 自己的 core/extra/multilib 儲存庫（在 ARM 機器上是 Arch Linux ARM 的儲存庫）以及它自己的 Omarchy Package Repository 的套件。你可以從 AUR 安裝軟體，但基本安裝不會這麼做。只有少數選擇性安裝，例如第三方瀏覽器，會從 AUR 拉取。

Omarchy 的發行基礎設施（ISO、Omarchy 套件、Arch 鏡像站）託管在 Cloudflare 的 CDN 上，受到它的 DDoS 防護，藉此保持可用。所有東西都有簽署，請參閱[簽署金鑰](#signing-keys)。

## 將你已用過的機器轉交他人

如果你要將機器交給別人，你不必重新安裝它。在 Omarchy 選單中執行 _Remove > Factory Reset_，輸入 `reset` 確認，如果被要求，請輸入你的磁碟機加密密碼，然後重新開機。

這會清除每一個使用者帳號與 `/home` 中的一切，丟棄你自安裝以來所做的所有套件與系統變更，並清除機器的身分識別：網路連線、host keys 等等全部清除。重新出現的會是首次開機時的設定精靈，讓新擁有者能輸入他們自己的名稱與密碼，如果磁碟已加密，這也會解鎖磁碟。

先知道這三件事：

- 它是透過還原安裝程式所拍下的基準[快照](48-system-snapshots.md)來運作的，因此它只能用在從 Omarchy ISO 安裝的機器上。
- 恢復原廠設定並不是安全抹除。在未加密的磁碟機上，它會刪除你的檔案；在已加密的磁碟機上，它會更改密碼而不重新加密原本存在的內容。如果資料敏感，請在重新安裝並交出機器之前，使用磁碟機製造商的安全抹除程序。
- 如果你已開啟 Secure Boot，請在重設之前先[將它關閉](#turn-off-secure-boot)。為 Secure Boot 而移至 systemd-boot 的機器會回到它原本的開機載入程式，因此它的下一位擁有者會從頭設定 Secure Boot。

## 簽署金鑰

每一個 Omarchy ISO 與套件都有簽署，因此你可以檢查你下載的內容是否就是 Omarchy 所發布的內容。所有 ISO 簽章與 Omarchy 儲存庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，而未來金鑰的任何變更都會這樣送達你的機器。

你可以在任何 ISO 發行版本的 URL 後面加上 `.sig` 來找到它的簽章，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 改以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 會讓你的電腦在啟動開機載入程式（啟動 Omarchy 的那個小程式）與核心之前，檢查它們是否已簽署，因此任何被竄改的東西都無法在開機時載入。日常使用並不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它能在大多數 Intel 與 AMD PC 上運作，也能在具有 TPM 2.0、ARM SMMU 與已簽署 ARM64 核心（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆記型電腦）的 UEFI ARM64 機器上運作。它無法用在 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理功能的 ARM 機器上。ZBook 需要一個與 Secure Boot 衝突的睡眠因應措施。

最簡單的設定方式是透過 Omarchy 選單（`Super + Space`）中的 _Setup > Security > Secure Boot_，它會引導你完成設定，並在每次重新開機後重新開啟。如果該選單項目不在那裡，表示這次安裝無法使用 Secure Boot。以下步驟是以手動方式做同一件事。在 MSI 主機板上，也請檢查[開啟 Secure Boot](#turn-on-secure-boot)步驟 4 中的韌體預設值。

有幾個步驟會在你的 UEFI 設定中進行，那是以前稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新啟動進入該畫面。

### 開始之前

先知道你會失去什么：

- Secure Boot 開啟時，休眠無法運作。
- 有些較舊的快照無法還原。

然後逐一檢查以下每一項：

- **有使用 BitLocker 的 Windows 嗎？** 在更改 UEFI 設定中的任何東西之前，先[暫停 BitLocker](#windows-and-bitlocker)。
- **已更新到最新嗎？** 執行 `omarchy update`，如果它要求，請重新開機。
- **TPM 2.0 與 IOMMU 已開啟嗎？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，也就是你電腦中的安全晶片（通常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會限制裝置在記憶體中能存取的範圍（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須允許你這麼做。有些筆記型電腦，例如許多 Razer Blade，不允許，因此還無法使用 Secure Boot。
- **還在使用 Limine 且磁碟是 MBR 嗎？** 在 Omarchy 能為 Secure Boot 切換至 systemd-boot 之前，持有你的 EFI 系統分割區的磁碟必須使用 GPT。如果切換程序發現 MBR（`dos`），它會在做出變更之前停下來。
- **使用哪一個開機載入程式？** 執行 `omarchy boot backend`。如果它顯示 `limine`，你必須使用選單而不是以下步驟，因為它會先將你的電腦移至 systemd-boot，也就是 Secure Boot 所需的開機載入程式。這需要重新開機兩次，而且無法復原。這個移轉會刪除你較舊的快照，而且 Windows 可能會從開機選單中消失，因此在開始之前，請確定你的電腦自己的開機選單能夠啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否已準備好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什麼都不印出，你就準備好了。如果它回報問題，請修復它（請參閱[疑難排解](#troubleshooting)），然後再次執行檢查。

2. 如果你已設定好 Omarchy Secure Boot 並保留了它的金鑰，或你用 `sbctl` 管理你的金鑰，請跳到步驟 3。如果你依賴其他自訂 Secure Boot 金鑰，請停在這裡，並向管理那些金鑰的人確認。清除它們可能會讓另一個作業系統無法開機。否則，請用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，如下表所示清除所有 Secure Boot 金鑰，然後儲存並離開。

3. 回到 Omarchy，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，請用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在開機進入 Omarchy 之前，將 **Secure Boot** 設為 **Enabled**。在 **Clear All Secure Boot Keys** 之後的第一次開機，HP 韌體可能會清除一次新註冊的金鑰（即使是直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不要儲存就離開，再重新註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他型號上，請正常重新開機。

4. 大多數電腦在此之後會自己開啟 Secure Boot。如果你的沒有，請在你的 UEFI 設定中將它開啟。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。

   在 MSI 主機板上，如果你的 UEFI 設定有 **Secure Boot Preset** 選項，請確定它設為 **Maximum Security**，即使 Secure Boot 已自動開啟也一樣。如果你已暫停 BitLocker，請在恢復它之前先做這件事。**Hardware/OS Compatibility** 預設值可能會允許未通過簽章檢查的開機元件。

5. 檢查它是否正在運作。每一行都應顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你已暫停 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

選擇能清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。不同型號的選單名稱各不相同，因此如果你找不到它，請查看你電腦的手冊。

| 品牌 | 在哪裡找 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後選 **Delete All Keys**。讓 Custom Mode 保持開啟。在具有 InsydeH2O _Security_ 選單的型號上（例如 XPS 13 DX13260），將 **Secure Boot** 設為 **Enabled**，將 **Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下啟用 **Custom Mode**，並將 **Delete all Keys** 設為 **YES**；接受重新開機時顯示的任何確認碼。請參閱[疑難排解](#troubleshooting)。如果之後在配備顯示卡的桌上型電腦上啟動時畫面一直是黑的，請改將螢幕插到主機板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型號上，**Reset to Setup Mode** 並不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後選 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後選 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或在 OmniBook 上是 _Boot Options_）：**Clear All Secure Boot Keys**，然後在你重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。讓 **Enforce Secure Boot** 保持開啟。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定變更時，它可能會要求它的復原金鑰。因此，如果你同時使用有 BitLocker 的 Windows，請在你設定 Secure Boot 期間將它暫停。（在此暫停就足夠了。將 Omarchy 安裝在 Windows 旁邊是另一回事：那種情況下，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，將你的 48 位數復原金鑰儲存在這台電腦以外的地方。然後，在更改任何 UEFI 設定之前，請在 Windows 中以管理員身分開啟終端機，並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備好重新開啟 BitLocker 時，請從你的電腦自己的開機選單啟動 Windows，並在管理員終端機中執行這個：

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你使用有 BitLocker 的 Windows，請先[將它暫停](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並將 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你已暫停 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修正方法 |
|---|---|
| 檢查提及 DKMS 模組 | DKMS 模組是你電腦自行建置的驅動程式，而 Secure Boot 無法載入它們。移除它所命名的 `-dkms` 套件及其在 `/var/lib/dkms` 中的殘留資料夾，或以 Omarchy 已簽署的版本取代它，例如以 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽署的驅動程式需要 `linux-omarchy` 成為你唯一的核心，而且不能被擋住不讓它更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了一把金鑰。如果你正在用新金鑰設定，請使用能清除**所有** Secure Boot 金鑰的選項。 |
| 設定一直要求你清除金鑰，或 UEFI 只提供 **Audit Mode** | 在受影響的 Dell 韌體上，請清除所有 Secure Boot 金鑰，並在 UEFI 中選取 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 韌體（_Security_ 分頁）上，將 **Secure Boot** 設為 **Enabled**，將 **Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下將 **Custom Mode** 設為 **Enabled**，並將 **Delete all Keys** 設為 **YES**，並接受重新開機時顯示的確認碼。韌體處於 Audit Mode 期間，Secure Boot 強制執行會保持關閉。開機進入 Omarchy，並開啟 _Setup > Security > Secure Boot_。如果有提供，請選擇 **Re-enroll Secure Boot keys**，然後確認 **Enable Secure Boot now?**，並依照精靈的重新開機指示操作。 |
| 重新開機後顯示 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 行所列的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤點名核心，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它點名載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 恢復原廠設定或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |
