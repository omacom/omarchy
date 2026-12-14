# 安全性

Omarchy 極度重視安全性。這是一套要讓你能在_真實世界_裡做_正經工作_的作業系統，在這裡，弄丟一台筆電絕不能演變成一場安全緊急事件。開箱即用，你什麼都不用設定：

- **目前的 Omarchy ISO 會加密你的系統和檔案。** 它使用 LUKS，也就是標準的 Linux 磁碟加密。萬一電腦遺失或被偷，你的磁碟密碼會保護你的檔案。較舊的安裝可能是在沒有加密的情況下完成的。
- **防火牆已開啟。** 所有連入流量都會被阻擋，只保留家用網路所需的一小部分。請參閱[防火牆](#the-firewall)。
- **安全性修正來得很快。** Arch 是 Omarchy 所建基的發行版，它是滾動式發行版，所以任何弱點的修正只要一打包好就能取得。執行 `omarchy update`，你就有了。
- **你的軟體來自一份簡短的來源清單。** 請參閱[你的軟體來源](#where-your-software-comes-from)。

本章其餘部分是你能變更的內容：你的密碼、機器何時會要求輸入密碼、如何把一台機器交給別人，以及 Secure Boot。有關指紋和 FIDO2 登入，請參閱[硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

加密安裝有兩個密碼：一個在開機時解鎖磁碟，另一個用於登入和 `sudo`。安裝設定會讓兩個密碼相同，而 Omarchy 選單（`Super + Space`）裡的 _Update > Password_ 會同時變更兩者，讓它們保持一致。它會詢問目前的磁碟密碼，再詢問新密碼，接著變更磁碟密碼，然後將你的登入密碼設為相同。

- 在沒有磁碟加密的機器上，它只會變更你的登入密碼。
- 如果變更中途被打斷，請再次執行 _Update > Password_。它會詢問現在能解鎖磁碟的密碼，完成變更，並把你的登入密碼設成該密碼。
- 若要變更另一台加密磁碟的密碼，請在終端機執行 `omarchy drive password`。

## 免密碼 sudo

有時候你會希望 `sudo` 不要再一直問，最常見的是當 AI 代理正在替你做一段長時間的系統工作時。_Setup > Security > Passwordless Sudo_ 會詢問要允許存取多久：**15 分鐘**、**1 小時**、**1 天**，或**永久**。存取啟用期間，頂部列其他指示圖示旁會出現一個紅色警告圖示。點擊它，或再次執行該指令，就能關閉存取。你也可以用 `omarchy security passwordless sudo 30` 傳入你自己指定的分鐘數（從 1 到 1440），或使用 `omarchy security passwordless sudo permanent`。

有時限的存取會自動到期，包括在暫停期間跨過期限、喚醒後立即到期。重新開機會提前結束它。永久存取會在重新開機後保留，一直啟用到你將它停用為止。

Omarchy 更新可能會提前結束有時限的存取。而如果指令回報授權或清理錯誤，請先解決它再重試：出現錯誤並不表示免密碼存取已經關閉。

對這一點要看得很清楚：開啟期間，任何以你的使用者身分執行的程式，都能在不被詢問的情況下以 root 身分做任何事。這正是它的用意所在，這也正是它的全部風險所在。

## 免密碼登入

有些機器必須在沒有人在現場輸入磁碟密碼的情況下啟動：遠端機器、家用伺服器，或你交給代理的一台。_Setup > Security > Passwordless Login_ 會把一把能解鎖磁碟的金鑰放進開機映像，讓機器直接開機進入你的桌面，可選**下一次開機**、**接下來 3 次開機**，或**永遠**。從睡眠喚醒時也不再要求你的密碼。再次執行它就能關閉，這會從磁碟移除該金鑰。

開啟期間，加密就不再能保護機器免於被拿走的人：金鑰就跟著機器一起走。只在你需要的那段時間開啟它。（有關這類機器的無人值守安裝，請參閱[unattended installs](06-unattended-installs.md)。）

## SSH 金鑰

每台具備 TPM 的電腦，也就是自 2016 年以來大多數筆電內建的安全晶片，都能有一把綁定在那顆晶片上的專屬 SSH 金鑰。你的電腦之間永遠不需要複製任何祕密，而弄丟一台筆電只代表移除一把金鑰。執行 `omarchy security ssh key` 查看這台電腦的公開金鑰。第一次執行時，它會建立一把。

這把金鑰使用時不需要密碼短語，也不會跳出提示，而且它的檔案在任何其他機器上都毫無用處，所以無法被複製出去在別處使用。在這台電腦上以你的身分執行的程式，在執行期間仍能使用它。TPM 金鑰是 ECDSA，不是 Ed25519，GitHub 和 OpenSSH 都接受。

沒有 TPM 的電腦，例如 Apple Silicon Mac，無法從 Omarchy 取得金鑰。請自備一把，並加上密碼短語。

要在你的電腦之間使用這把金鑰，請用 `gh auth login` 登入，讓 SSH 選單中顯示 Publish 和 Revoke。

1. 在每台電腦上選擇 _Setup > Security > SSH > Publish SSH Key to GitHub_，或執行 `omarchy security ssh publish`。如果還沒有金鑰，它會建立一把、複製它，並開啟 GitHub 新增金鑰的頁面。用這台電腦的名稱為它命名，這樣你才能分辨它們。這也是讓你能透過 SSH 執行 `git push` 的方式。
2. 在你想登入的電腦上，選擇 _Setup > Security > SSH > Allow SSH Logins_，並選擇從 GitHub 抓取你的金鑰。
3. 當你新增或汰換一台電腦時，在你會登入的那些電腦上選擇 _Setup > Security > SSH > Sync SSH Keys from GitHub_（或執行 `omarchy security ssh sync`）。它會加入自上次以來發布的金鑰，並移除你已從 GitHub 刪除的金鑰。你手動加入的金鑰不會受到影響。每個帳號都會固定綁定其 GitHub 帳號 ID，所以如果日後有人接管了你的使用者名稱，同步會拒絕執行，而不是讓他們的金鑰進來。在你重新命名自己的帳號後，請以新名稱同步。

若要汰換一台電腦，或切斷一台你弄丟的電腦，請選擇 _Setup > Security > SSH > Revoke SSH Key on GitHub_（或執行 `omarchy security ssh revoke`）。它會開啟 GitHub 上你的金鑰頁面，並顯示這台電腦的指紋，讓你能刪除正確的那把，然後照步驟 3 同步。如果你刪除了 GitHub 帳號上的最後一把金鑰，同步會拒絕執行，以免把你鎖在外面，所以請手動從 `~/.ssh/authorized_keys` 移除它的 `github:` 行。

如果某個已同步帳號上的每把金鑰都已經有本機 SSH 限制，同步會把它的 GitHub 帳號 ID 記錄在 `~/.ssh/authorized_keys` 的一則 `# omarchy-ssh-sync` 註解中。移除該註解，就能在保留受限金鑰的同時停止同步。

GitHub 會移除一年未曾向它使用過的金鑰。一台只用於登入你其他電腦的電腦會以這種方式被移除，下一次同步就會移除它的存取權。

## SSH 代理程式

在具備 TPM 的電腦上，Omarchy 開箱即會執行一個 SSH 代理程式：TPM 代理程式，它持有這台電腦的金鑰。你用 `ssh-add` 加入的其他金鑰會再轉到它背後的 OpenSSH 自有代理程式，所以一個代理程式就能同時服務兩者，而且你每次登入只需為一把金鑰輸入一次密碼短語。

如果你之前設定過較舊的 gcr 代理程式，Omarchy 不會動它。選擇 _Setup > Security > SSH > Switch SSH to TPM_ 切換過去，然後登出再重新登入。它會建立這台電腦的金鑰，而且如果 `~/.ssh/config` 把 ssh 指向 gcr，它會把那一行指向 TPM 代理程式，並把舊檔案保留為 `~/.ssh/config.bak`。每次登入後，請執行 `ssh-add path/to/private-key`，以解鎖以前由 gcr 從你的金鑰圈解鎖的金鑰。

如果你將 1Password 用於 SSH，它在 `~/.ssh/config` 的 `IdentityAgent` 行會讓 ssh 繞過這台電腦的金鑰，而且 `omarchy security ssh key` 會如此告知。移除該行就能使用 TPM 金鑰，或兩者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 會示範如何也讓 TPM 代理程式能存取 1Password 的金鑰。

## 防火牆

防火牆預設開啟，並阻擋所有連入流量，只有少數例外：

| 允許連入 | 原因 |
| --- | --- |
| 連接埠 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| Multicast DNS（連接埠 5353） | 讓印表機和你網路上的其他裝置能彼此找到。它也會在那裡宣告你電腦的名稱。 |
| Ping、DHCP 和 UPnP 探索 | UFW 的標準允許項目，包括從你的路由器取得位址 |
| 來自 Docker 容器的 DNS 查詢 | 僅在 Docker 橋接位址（172.17.0.1），也就是這台電腦自己的解析器處接受，且僅接受來自 Docker 給予其容器的私人位址範圍 |

還有兩件事被鎖住了，而你可能以為它們是開放的：

- **SSH 是關閉的**，直到你透過 _Setup > Security > SSH > Allow SSH Logins_ 開啟它，它會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟連接埠 22（並以速率限制防範暴力破解）。同一個選單中的 _Stop SSH Logins_ 會再次將它關閉。
- **Docker 不能不小心把連接埠開向全世界。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，讓你的容器不被暴露出去。

## 你的軟體來源

預設情況下，Omarchy 只仰賴 Arch 自己的 core/extra/multilib 套件庫（ARM 機器上是 Arch Linux ARM 的）以及它自己的 Omarchy Package Repository 提供的套件。你可以從 AUR 安裝軟體，但基礎安裝不會這麼做。只有少數可選安裝，例如第三方瀏覽器，會從 AUR 拉取。

Omarchy 的發佈基礎設施（各 ISO、Omarchy 套件、Arch 鏡像）託管在 Cloudflare 的 CDN 上，在其 DDoS 防護之後，這讓它保持可用。一切都有簽署，請參閱[簽署金鑰](#signing-keys)。

## 把一台你已經用過的機器交給別人

如果你要把機器交給別人，你不需要重新安裝。執行 Omarchy 選單中的 _Remove > Factory Reset_，輸入 `reset` 確認，如果被要求，請輸入你的磁碟加密密碼，然後重新開機。

這會抹除每一個使用者帳號和 `/home` 裡的一切，丟棄你自安裝以來所做的所有套件和系統變更，並清除機器的身分：網路連線、主機金鑰等等。重新開起來的將是第一次開機時的設定精靈，準備讓它的新主人輸入自己的姓名和密碼；如果磁碟已加密，該密碼也會解鎖磁碟。

先要知道三件事：

- 它的運作方式是還原安裝程式所拍下的基線[快照](48-system-snapshots.md)，所以它只能用在從 Omarchy ISO 安裝的機器上。
- 原廠重置不是安全抹除。在未加密的磁碟上它刪除你的檔案，在已加密的磁碟上它變更密碼，卻不會重新加密原本存在的內容。如果資料敏感，請在重新安裝並交出機器之前，使用磁碟製造商的安全抹除程序。
- 如果你開啟了 Secure Boot，請在重置之前[將它關閉](#turn-off-secure-boot)。為 Secure Boot 而移至 systemd-boot 的機器會回到它原本的開機載入程式，所以它的下一位主人會從頭設定 Secure Boot。

## 簽署金鑰

每一個 Omarchy ISO 和套件都有簽署，所以你可以檢查你下載到的是否就是 Omarchy 所發布的。所有 ISO 簽章和 Omarchy 套件庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也含有它，而且任何未來的金鑰變更都是透過它送到你的機器。

你可以在任何 ISO 發行版的 URL 後面加上 `.sig` 來找到它的簽章，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`，或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 則改以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 會讓你的電腦在啟動開機載入程式（啟動 Omarchy 的那個小程式）和核心之前，檢查它們是否已簽署，所以任何被竄改過的東西都不能在開機時載入。日常使用你並不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它能在大多數 Intel 和 AMD PC 上運作，也能在具有 TPM 2.0、ARM SMMU，以及已簽署 ARM64 核心（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆電）的 UEFI ARM64 機器上運作。它無法用在 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理的 ARM 機器上。ZBook 需要一個與 Secure Boot 衝突的睡眠因應措施。

最簡單的設定方式是 Omarchy 選單（`Super + Space`）中的 _Setup > Security > Secure Boot_，它會帶你走完下面的一切，並在每次重新開機後重新開啟。如果那個選單項目不在，代表這次安裝無法使用 Secure Boot。下面的步驟就是同樣的事情，只是手動進行。

有幾個步驟發生在你的 UEFI 設定中，也就是以前稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新開機進入它。

### 開始之前

要知道你會放棄什麼：

- Secure Boot 開啟期間，休眠無法運作。
- 某些較舊的快照無法還原。

然後檢查以下每一項：

- **有使用 BitLocker 的 Windows 嗎？** 在變更 UEFI 設定中的任何東西之前，請先[暫停 BitLocker](#windows-and-bitlocker)。
- **已是最新狀態嗎？** 執行 `omarchy update`，如果它要求，請重新開機。
- **TPM 2.0 和 IOMMU 已開啟嗎？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，也就是你電腦裡的安全晶片（通常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會限制裝置在記憶體中能接觸到的範圍（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須允許你這麼做。有些筆電，例如許多 Razer Blade，不行，因此尚無法使用 Secure Boot。
- **還在 MBR 磁碟上使用 Limine 嗎？** 在 Omarchy 能為 Secure Boot 切換到 systemd-boot 之前，持有你的 EFI 系統分割區的磁碟必須使用 GPT。如果發現 MBR（`dos`），切換會在做出任何變更前停下來。
- **哪個開機載入程式？** 執行 `omarchy boot backend`。如果它顯示 `limine`，你必須使用選單而不是下面的步驟，因為它會先把你的電腦移到 systemd-boot，也就是 Secure Boot 需要的開機載入程式。這需要重新開機兩次，而且無法還原。此次移轉會刪除你的較舊快照，而且 Windows 可能會從開機選單消失，所以在開始之前，請確保你的電腦自有開機選單能啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否已準備好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什麼都沒印，你就準備好了。如果它回報問題，請修正它（請參閱[疑難排解](#troubleshooting)）並再次執行檢查。

2. 如果你已經設定過 Omarchy Secure Boot 並保留了它的金鑰，或你用 `sbctl` 管理你的金鑰，請跳到步驟 3。如果你仰賴其他自訂 Secure Boot 金鑰，請在此停下來，並和管理那些金鑰的人確認。清除它們可能會讓另一個作業系統無法開機。否則，請用 `systemctl reboot --firmware-setup` 重新開機進入 UEFI 設定，如下表所示清除所有 Secure Boot 金鑰，然後儲存並離開。

3. 回到 Omarchy，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，請用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在啟動 Omarchy 之前把 **Secure Boot** 設為 **Enabled**。在 **Clear All Secure Boot Keys** 之後緊接著第一次開機時，HP 韌體可能會把新註冊的金鑰抹掉一次（即便直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不要儲存就離開，再重新註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他機型上，正常重新開機即可。

4. 大多數電腦在這之後會自行開啟 Secure Boot。如果你的沒有，請在 UEFI 設定中開啟它。在 ASUS 主機板上，也請把 **OS Type** 設為 **Windows UEFI Mode**。

5. 檢查它是否正在運作。每一行都應該顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows 並[把它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

選擇會清除**所有**金鑰的那個選項。不要選擇 **Restore Factory Keys**、**Reset All Keys**，或 **Reset BIOS Defaults**。選單名稱因機型而異，所以如果你找不到，請查閱你電腦的手冊。

| 品牌 | 在哪裡找 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。讓 Custom Mode 保持開啟。如果桌機接著在啟動時螢幕一直黑著，請把螢幕接到主機板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些機型上，**Reset to Setup Mode** 並不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：把 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：把 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。讓 **Enforce Secure Boot** 保持開啟。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，而且當開機設定變更時，它可能會要求輸入復原金鑰。所以如果你同時也使用有 BitLocker 的 Windows，請在設定 Secure Boot 時暫停它。（在這裡暫停就夠了。將 Omarchy 安裝在 Windows 旁邊則不同：那樣做的話，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，把你的 48 位數復原金鑰存到這台電腦以外的地方。然後，在變更任何 UEFI 設定之前，請在 Windows 中以系統管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備把 BitLocker 重新開啟時，請從你的電腦自有開機選單啟動 Windows，並在系統管理員終端機中執行這個。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你使用有 BitLocker 的 Windows，請先[暫停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入 UEFI 設定，並把 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows 並[把它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修正方式 |
|---|---|
| 檢查提及 DKMS 模組 | DKMS 模組是你的電腦自行建置的驅動程式，而 Secure Boot 無法載入那些。移除它所指名的 `-dkms` 套件及其在 `/var/lib/dkms` 中留下的資料夾，或用 Omarchy 已簽署的版本取代它，例如將 `nvidia-open-dkms` 換成 `linux-omarchy-nvidia-open`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽署的驅動程式需要 `linux-omarchy` 是你唯一的核心，而且沒有被擋住不得更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR 儲存庫設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了一把金鑰。如果你要使用新金鑰進行設定，請使用會清除**所有** Secure Boot 金鑰的選項。 |
| 重新開機後出現 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請把 **OS Type** 設為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並為 `sbctl tracking` 行上列出的每一個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤點名的是核心，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果點名的是載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 原廠重置或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |
