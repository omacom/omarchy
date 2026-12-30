# 安全性

Omarchy 對安全性極為重視。這是一個設計來讓你在_真實世界_中做_真正的工作_的作業系統，在這種環境裡，弄丟一台筆電不能演變成安全緊急事件。開箱即用，你什麼都不用設定：

- **目前的 Omarchy ISO 會加密你的系統與檔案。** 它使用 LUKS，這是標準的 Linux 磁碟加密。萬一電腦遺失或被偷，你的磁碟密碼會保護你的檔案。較舊的安裝可能是在沒有加密的情況下設定的。
- **防火牆已開啟。** 所有連入流量都會被封鎖，只保留家庭網路需要的那一點點。請參閱[防火牆](#the-firewall)。
- **安全性修正來得很快。** Arch，也就是 Omarchy 所建基的發行版，是滾動式發行版，因此任何漏洞的修正在打包完成後就能立即取得。執行 `omarchy update` 就有了。
- **你的軟體來自一份簡短的來源清單。** 請參閱[你的軟體來自哪裡](#where-your-software-comes-from)。

本章其餘部分是你能變更的內容：你的密碼、機器何時會要求輸入密碼、如何把機器交給別人，以及 Secure Boot。關於指紋與 FIDO2 登入，請參閱[硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

加密安裝有兩個密碼：一個在開機時解鎖磁碟機，另一個用於登入和 `sudo`。設定時會讓兩者相同，而 Omarchy 選單（`Super + Space`）中的 _Update > Password_ 會同時變更兩者，讓它們保持一致。它會要求目前的磁碟機密碼，接著是新密碼，先變更磁碟機的密碼，然後把你的登入密碼設成相同。

- 在沒有磁碟機加密的機器上，它只會變更你的登入密碼。
- 如果變更中途被打斷，請再次執行 _Update > Password_。它會要求目前能解鎖磁碟機的密碼，完成變更，並把你的登入密碼設成該密碼。
- 若要變更另一個加密磁碟機的密碼，請在終端機執行 `omarchy drive password`。

## 免密碼 sudo

有時候你會希望 `sudo` 不要再問了，最常見的情況是 AI agent 正在替你進行一段長時間的系統作業。_Setup > Security > Passwordless Sudo_ 會開啟這項功能，而且它會持續開啟，重新開機後也一樣，直到你把它關掉。頂欄其他指示器旁邊會一直出現一個警告圖示，在大多數主題中是紅色的。點一下它，或再次執行該指令，就能關閉免密碼 sudo。在終端機中，指令是 `omarchy security passwordless sudo`。

如果該指令回報授權或清除錯誤，請先解決再重試：出現錯誤並不表示免密碼 sudo 已關閉。

你要對這件事有清醒的認識：當它開啟時，任何以你的使用者身分執行的程式，都能在不被詢問的情況下以 root 身分做任何事。這正是它的用意所在，也是它全部的風險所在。

## 磁碟鎖定

在配備 TPM 2.0 安全晶片的電腦上，_Setup > Security > Disk Lock_ 會將你的加密磁碟與這台電腦綁定。你在啟動時仍輸入相同的磁碟密碼，但它只能與晶片一起運作，因此有人把磁碟拆走或複製一份，也無法只靠密碼打開它。新安裝在電腦支援時通常會自行開啟這項功能，但對於你自己準備的加密磁碟，則會保持關閉。

開啟它會給你一把復原金鑰，除非磁碟已經有一把。請把它保存在你的密碼管理員中：如果晶片日後被重設或更換，它能打開磁碟。再次選擇 Disk Lock 就能關閉它，在把磁碟移到另一台電腦或更換主機板之前，你應該這麼做。在終端機中，`omarchy security tpm` 也有相同作用。

## 免密碼登入

有些機器必須在沒有人在現場輸入磁碟密碼的情況下啟動：遠端機器、家用伺服器，或你已交給 agent 的機器。_Setup > Security > Passwordless Login_ 會把一把能解鎖磁碟的金鑰放入開機映像檔中，讓機器直接開機進入你的桌面。從睡眠喚醒時也不再要求你的密碼。它會持續開啟，頂欄會出現警告圖示，直到你點一下該圖示或再次執行它來關閉為止，關閉時會從磁碟移除該金鑰。

當它開啟時，加密不再能保護機器不被拿走的人存取：金鑰會跟著機器一起走。只在你需要的那段時間開啟它。（關於這類機器的無人值守安裝，請參閱[無人值守安裝](06-unattended-installs.md)。）

## SSH 金鑰

每台配備 TPM 的電腦，都能擁有一把屬於自己的 SSH 金鑰，並與該晶片綁定；TPM 是自 2016 年以來大多數筆電內建的安全晶片。任何祕密都不會在你的電腦之間複製，弄丟一台筆電也只需移除一把金鑰。執行 `omarchy security ssh key` 就能查看這台電腦的公開金鑰。第一次執行時，它會建立一把。

這把金鑰無需密碼短語或提示就能運作，而且它的檔案在任何其他機器上都毫無用處，因此無法被複製走並在別處使用。在這台電腦上以你的身分執行的程式，在它執行期間仍能使用這把金鑰。TPM 金鑰是 ECDSA，不是 Ed25519，GitHub 和 OpenSSH 都接受。

沒有 TPM 的電腦，例如 Apple Silicon Mac，不會從 Omarchy 取得金鑰。請自備一把，並加上密碼短語。

若要在你的電腦之間使用這把金鑰，請用 `gh auth login` 登入，以在 SSH 選單中顯示 Publish 和 Revoke。

1. 在每台電腦上選擇 _Setup > Security > SSH > Publish Key to GitHub_，或執行 `omarchy security ssh publish`。如果還沒有金鑰，它會建立一把、複製它，並開啟 GitHub 新增金鑰的頁面。請以電腦名稱為它命名，這樣你才能分辨它們。這也是讓你能透過 SSH 執行 `git push` 的方式。
2. 在你想登入的電腦上，選擇 _Setup > Security > SSH > Allow Logins_，並選擇從 GitHub 抓取你的金鑰。
3. 當你新增或淘汰一台電腦時，在你要登入的那些電腦上選擇 _Setup > Security > SSH > Sync Keys from GitHub_（或執行 `omarchy security ssh sync`）。它會加入自上次以來已發布的金鑰，並移除你已從 GitHub 刪除的金鑰。你手動加入的金鑰不會受到影響。每個帳號都會綁定其 GitHub 帳號 ID，因此如果日後有人接管了你的使用者名稱，sync 會拒絕執行，而不是讓他們的金鑰進來。在你重新命名自己的帳號後，請用新名稱同步。

若要淘汰一台電腦，或切斷一台你已遺失的電腦，請選擇 _Setup > Security > SSH > Revoke Key on GitHub_（或執行 `omarchy security ssh revoke`）。它會開啟 GitHub 上你的金鑰頁面，並顯示這台電腦的指紋，讓你能刪除正確的那一把，然後依步驟 3 同步。如果你刪除了 GitHub 帳號上的最後一把金鑰，sync 會拒絕執行，以免把你鎖在外面，因此請手動從 `~/.ssh/authorized_keys` 中移除它的 `github:` 那一行。

如果已同步帳號上的每把金鑰都已有本地 SSH 限制，sync 會在 `~/.ssh/authorized_keys` 的 `# omarchy-ssh-sync` 註解中記錄其 GitHub 帳號 ID。移除該註解即可停止同步，同時保留你受限制的金鑰。

GitHub 會移除一年未曾用於它的金鑰。一台只曾登入你其他電腦的電腦會以這種方式掉出清單，下一次同步就會移除它的存取權。

## SSH agent

在配備 TPM 的電腦上，Omarchy 開箱即用就會執行一個 SSH agent：TPM agent，它持有這台電腦的金鑰。你用 `ssh-add` 加入的其他金鑰會轉到它背後的 OpenSSH 自己的 agent，因此一個 agent 就能同時服務兩者，而且你每次登入只需輸入一次金鑰的密碼短語。

如果你之前設定過較舊的 gcr agent，Omarchy 會保持它不動。選擇 _Setup > Security > SSH > Switch to TPM_ 來切換過去，然後登出再重新登入。它會建立這台電腦的金鑰，而且如果 `~/.ssh/config` 將 ssh 送往 gcr，它會把那一行指向 TPM agent，並將舊檔案保留為 `~/.ssh/config.bak`。每次登入後執行 `ssh-add path/to/private-key`，來解鎖一把 gcr 以前會從你的金鑰圈解鎖的金鑰。

如果你使用 1Password 來處理 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行會讓 ssh 繞過這台電腦的金鑰，而 `omarchy security ssh key` 會告訴你這一點。移除該行就能使用 TPM 金鑰，或者兩者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 會示範如何讓 TPM agent 也能存取 1Password 的金鑰。

## 防火牆

防火牆預設開啟，並封鎖所有連入流量，但有幾個例外：

| 允許連入 | 原因 |
| --- | --- |
| 連接埠 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| 多播 DNS（連接埠 5353） | 讓印表機和你網路上的其他裝置能找到彼此。它也會在那裡公告你的電腦名稱。 |
| Ping、DHCP 和 UPnP 探索 | UFW 的標準允許項目，包括從你的路由器取得一個位址 |
| 來自 Docker containers 的 DNS 查詢 | 只在 Docker 橋接位址 (172.17.0.1) 接受，這是電腦自己的解析器，且僅來自 Docker 分配給其 containers 的私有位址範圍 |

還有兩件事被鎖住了，而你可能會以為它們是開放的：

- **SSH 已關閉**，直到你透過 _Setup > Security > SSH > Allow Logins_ 開啟它為止，該操作會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟連接埠 22（並以速率限制防範暴力破解）。同一選單中的 _Stop Logins_ 會再次關閉它。
- **Docker 無法不小心把連接埠開向全世界。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，防止你的 containers 暴露在外。

## 你的軟體來自哪裡

預設情況下，Omarchy 只仰賴來自 Arch 自己的 core/extra/multilib 套件庫（在 ARM 機器上則是 Arch Linux ARM 的套件庫）和它自己的 Omarchy Package Repository 的套件。你可以從 AUR 安裝軟體，但基礎安裝不會。僅有少數選用安裝，例如第三方瀏覽器，會從 AUR 拉取。

Omarchy 的發行基礎設施（ISO、Omarchy 套件、Arch 鏡像站）託管在 Cloudflare 的 CDN 上，受到其 DDoS 防護保護，從而保持可用。一切都經過簽章，請參閱[簽章金鑰](#signing-keys)。

## 轉交一台你已經用過的機器

如果你要把機器交給別人，你不必重新安裝它。在 Omarchy 選單中執行 _Remove > Factory Reset_，輸入 `reset` 確認，如果被要求就輸入你的磁碟機加密密碼，然後重新開機。

這會清除每個使用者帳號和 `/home` 中的一切，丟棄你自安裝以來所做的所有套件和系統變更，並清除機器的身分：網路連線、主機金鑰等等。重新啟動後出現的是第一次開機時的設定精靈，準備讓新擁有者輸入自己的姓名和密碼，如果磁碟已加密，該密碼也會解鎖磁碟機。

有三件事你得先知道：

- 它是透過還原安裝程式所拍的基準[快照](48-system-snapshots.md)來運作的，因此只有從 Omarchy ISO 安裝的機器才能使用。
- Factory Reset 不是安全抹除。在未加密的磁碟機上，它會刪除你的檔案；在已加密的磁碟機上，它會變更密碼，但不會重新加密原有的內容。如果資料敏感，請在重新安裝並交出機器之前，使用磁碟機製造商的安全抹除程序。
- 如果你開啟了 Secure Boot，請在重設前[將它關閉](#turn-off-secure-boot)。一台為了 Secure Boot 而移至 systemd-boot 的機器會回到它原本的開機載入程式，因此它的下一位擁有者會從頭設定 Secure Boot。

## 簽章金鑰

每個 Omarchy ISO 和套件都經過簽章，因此你可以檢查你下載的內容是否就是 Omarchy 發布的內容。所有 ISO 簽章和 Omarchy 套件庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，並且是未來任何金鑰變更送達你機器的方式。

你可以透過在任何 ISO 發布版本的 URL 後面加上 `.sig` 來找到它的簽章，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`，或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 則以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 會讓你的電腦在啟動開機載入程式（啟動 Omarchy 的小程式）和核心之前，檢查它們是否經過簽章，因此任何被篡改的東西都無法在開機時載入。日常使用你不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它能在大多數 Intel 和 AMD PC 上運作，也能在配備 TPM 2.0、ARM SMMU 和已簽章 ARM64 核心（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆電）的 UEFI ARM64 機器上運作。它無法在 Mac、Raspberry Pi、Steam Deck，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理的 ARM 機器上使用。

最簡單的設定方式是 Omarchy 選單（`Super + Space`）中的 _Setup > Security > Secure Boot_，它會引導你完成設定，並在每次重新開機後重新開啟。如果該選單項目不在，代表這次安裝無法使用 Secure Boot。以下步驟是手動完成相同事情的方法。在 MSI 主機板上，也請檢查[開啟 Secure Boot](#turn-on-secure-boot) 步驟 4 中的韌體預設。

有幾個步驟會在你的 UEFI 設定中進行，那就是以前稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新開機進入它。

### 開始之前

知道你得放棄什麼：

- Secure Boot 開啟時，休眠無法運作。
- 某些較舊的快照無法還原。

然後逐一檢查以下每一項：

- **使用 Windows 並開啟 BitLocker？** 在變更你的 UEFI 設定中的任何東西之前，請[暫停 BitLocker](#windows-and-bitlocker)。
- **已更新至最新？** 執行 `omarchy update`，如果它要求你重新開機，就重新開機。
- **TPM 2.0 和 IOMMU 已開啟？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，也就是你電腦中的安全晶片（通常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會圍欄裝置在記憶體中可存取的範圍（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須允許你這麼做。有些筆電，例如許多 Razer Blade，不行，因此還無法使用 Secure Boot。
- **仍在使用 Limine 並搭配 MBR 磁碟？** 在 Omarchy 能切換到 systemd-boot 以使用 Secure Boot 之前，存放你的 EFI 系統分割區的磁碟必須使用 GPT。如果發現 MBR（`dos`），切換會在做出變更前停止。
- **你使用哪個開機載入程式？** 執行 `omarchy boot backend`。如果它顯示 `limine`，你必須使用選單而不是以下步驟，因為它會先把你的電腦移到 systemd-boot，也就是 Secure Boot 需要的開機載入程式。這需要重新開機兩次，而且無法復原。這個移動會刪除你較舊的快照，而且 Windows 可能會從開機選單中掉出，因此在開始前請確保你電腦自己的開機選單能啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否準備好了。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒印出任何東西，你就準備好了。如果它回報問題，修好它（請參閱[疑難排解](#troubleshooting)），然後再次執行檢查。

2. 如果你已設定 Omarchy Secure Boot 並保留了它的金鑰，或你使用 `sbctl` 管理你的金鑰，請跳至步驟 3。如果你仰賴其他自訂 Secure Boot 金鑰，請在此停下，並向管理那些金鑰的人確認。變更它們可能會讓另一個作業系統無法開機。否則，請用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並依照下方你的韌體的步驟進入 Setup Mode。保存你的最終變更並啟動 Omarchy。

3. 回到 Omarchy，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，請用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在啟動 Omarchy 之前將 **Secure Boot** 設為 **Enabled**。在 **Clear All Secure Boot Keys** 之後第一次開機時，HP 韌體可能會清除一次新註冊的金鑰（即使直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不保存而離開，再重新註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他型號上，請正常重新開機。

4. 大多數電腦在此之後會自行開啟 Secure Boot。如果你的沒有，請在你的 UEFI 設定中開啟它。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。

   在 MSI 主機板上，如果你的 UEFI 設定有 **Secure Boot Preset** 選項，請確保它設為 **Maximum Security**，即使 Secure Boot 已自動開啟也一樣。如果你在之前暫停了 BitLocker，請在恢復 BitLocker 之前完成這一步。**Hardware/OS Compatibility** 預設可能會允許未通過簽章檢查的開機元件。

5. 檢查它是否運作。每行都應該顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

請使用你的韌體的步驟進入 Setup Mode。在其他品牌上，請選擇會清除**所有** Secure Boot 金鑰的選項。只在那些步驟要求時才選擇 **Restore Factory Keys**。避免 **Reset All Keys** 和 **Reset BIOS Defaults**。不同型號的選單名稱各異，因此找不到選項時請查看你的電腦手冊。

| 品牌 | 在哪裡找到它 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。讓 Custom Mode 保持開啟。在配備 InsydeH2O _Security_ 選單的型號（例如 XPS 13 DX13260）上，將 **Secure Boot** 設為 **Enabled**、**Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下啟用 **Custom Mode**，並將 **Delete all Keys** 設為 **YES**；接受重新開機時顯示的任何確認碼。請參閱[疑難排解](#troubleshooting)。如果之後配備顯示卡的桌上型電腦在啟動時螢幕一直黑畫面，請改將螢幕接到主機板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型號上，**Reset to Setup Mode** 不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提議 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > PK Options_：只刪除 **Platform Key (PK)**。刪除 PK 時，讓 **Enforce Secure Boot** 保持原樣。避免 **Erase all Secure Boot Settings**，它可能會在受影響的韌體上讓 Linux 看不到 Secure Boot 狀態。如果你已經抹除了金鑰，請關閉 **Enforce Secure Boot**，選擇 **Restore Secure Boot to Factory Settings**，然後保存並啟動 Omarchy 一次。回到韌體刪除 PK，並讓 **Enforce Secure Boot** 保持關閉，直到 Omarchy 註冊其金鑰為止。註冊並重新開機後，如果 Secure Boot 仍保持關閉，請在 UEFI 中重新開啟 **Enforce Secure Boot**。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定變更時，它可能會要求輸入復原金鑰。因此，如果你也使用 Windows 並開啟 BitLocker，請在設定 Secure Boot 期間暫停它。（在這裡暫停就夠了。把 Omarchy 安裝在 Windows 旁邊不一樣：那種情況下，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

先將你的 48 位數復原金鑰保存在這台電腦以外的地方。然後，在變更任何 UEFI 設定之前，在 Windows 中以系統管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備重新開啟 BitLocker 時，從你電腦自己的開機選單啟動 Windows，並在系統管理員終端機中執行此指令。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你使用 Windows 並開啟 BitLocker，請先[暫停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並將 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修正方式 |
|---|---|
| 檢查提到了 DKMS 模組 | DKMS 模組是你電腦自己建立的驅動程式，Secure Boot 無法載入它們。移除它命名的 `-dkms` 套件以及它留在 `/var/lib/dkms` 中的資料夾，或用 Omarchy 已簽章的版本取代它，例如以 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽章的驅動程式需要 `linux-omarchy` 是你唯一的核心，而且不被擋住更新。 |
| TPM 2.0 缺失 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 現有的韌體金鑰可能擋住了註冊。如果你是用新金鑰設定，請依照[你的韌體的說明](#clearing-secure-boot-keys)進入 Setup Mode。 |
| 設定一直要求你清除金鑰，或 UEFI 只提供 **Audit Mode** | 在受影響的 Dell 韌體上，清除所有 Secure Boot 金鑰，並在 UEFI 中選擇 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 韌體（_Security_ 分頁）上，將 **Secure Boot** 設為 **Enabled**、**Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下將 **Custom Mode** 設為 **Enabled**，並將 **Delete all Keys** 設為 **YES**，並接受重新開機時顯示的確認碼。當韌體處於 Audit Mode 時，Secure Boot 強制執行會保持關閉。啟動 Omarchy 並開啟 _Setup > Security > Secure Boot_。如果有提供，請選擇 **Re-enroll Secure Boot keys**，然後確認 **Enable Secure Boot now?**，並依照精靈的重新開機說明進行。 |
| 重新開機後出現 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽章了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 行列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤點名核心，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它點名載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要在 Omarchy 的檔案上使用 `sbctl sign`。 |
| Factory Reset 或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |
