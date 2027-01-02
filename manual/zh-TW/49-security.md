# 安全性

Omarchy 非常認真看待安全性。這是一個讓你能在 _真實世界_ 中做 _真正的工作_ 的作業系統，在這裡遺失一台筆記型電腦不能演變成安全性緊急事件。開箱即用，你什麼都不用設定：

- **目前的 Omarchy ISO 會加密你的系統與檔案。** 它使用 LUKS，也就是標準的 Linux 磁碟加密。你的磁碟密碼會在你的電腦遺失或遭竊時保護你的檔案。較舊的安裝可能是在沒有加密的情況下設定的。
- **防火牆已開啟。** 所有傳入流量都會被阻擋，只有家用網路需要的那一點點例外。請參閱[防火牆](#the-firewall)。
- **安全性修正來得很快。** Arch，Omarchy 所建基的發行版，是一個滾動式發行版，因此任何漏洞的修正一經打包就立即可用。執行 `omarchy update` 你就有了。
- **你的軟體來自一份簡短的來源清單。** 請參閱[你的軟體來源](#where-your-software-comes-from)。

本章其餘部分是你能變動的內容：你的密碼、機器何時向你要求密碼、如何轉交一台機器，以及 Secure Boot。有關指紋與 FIDO2 登入，請參閱[硬體驗證](38-hardware-authentication.md)。

## 更換你的密碼

加密安裝有兩個密碼：一個在開機時解鎖磁碟機，另一個用於登入和 `sudo`。設定會讓它們相同，而 Omarchy 選單 (`Super + Space`) 中的 _更新 > 密碼_ 會同時更改兩者，因此它們保持相同。它會要求目前的磁碟機密碼，然後要求新密碼，更改磁碟機的密碼，然後將你的登入密碼設定為一致。

- 在沒有磁碟機加密的機器上，它只更改你的登入密碼。
- 如果更改被中斷，請再次執行 _更新 > 密碼_。它會要求目前用於解鎖磁碟機的密碼，完成更改，並將你的登入密碼設定為該密碼。
- 若要更改另一個加密磁碟機的密碼，請在終端機執行 `omarchy drive password`。

## 共用一台電腦

_設定 > 使用者 > 新增_ 讓其他人在你的電腦上擁有帳戶。每個人選擇自己的密碼，而該密碼就是表明你是誰所需的全部：在電腦啟動時輸入你的密碼，它會開啟你的桌面，輸入對方的密碼，它會開啟對方的桌面。登入畫面運作方式相同。

若要切換到其他人，請鎖定螢幕並讓他們輸入密碼。你的桌面會在他們的桌面背後保持開啟，當你鎖定他們的桌面並輸入你的密碼時，會恢復成你離開時的樣子。頂部欄右端的人物圖示顯示誰已登入，以及每個人的檔案佔用多少空間；在那裡選擇某人會為你鎖定螢幕。關機或重新啟動時，如果還有其他人登入，會警告你。

- **管理員**可以更改系統並新增或刪除人員。**標準**使用者無法。
- 每個密碼都必須與其他所有人的不同。管理員可以在 _設定 > 使用者_ 下為任何人設定新密碼。標準使用者在 _更新 > 密碼_ 下更改自己的密碼，除非電腦已加密，在該情況下由管理員處理。
- 在加密的電腦上，每個人的密碼都能開啟磁碟，因此磁碟的安全性只與最弱的那個密碼一樣。在日常使用中，帳戶讓人們彼此無法存取對方的檔案，但能夠開啟磁碟且知道方法的人可以讀取磁碟上的所有內容，因此請與你信任的人共用電腦。
- 下方的磁碟鎖定僅適用於一人。新增第二個人會將其關閉，連同其復原金鑰。
- 當你刪除某人時，他們的密碼將不再能開啟磁碟。你可以保留他們的檔案，而這些檔案之後就歸你所有。

## 免密碼 sudo

有時你會希望 `sudo` 不再詢問，最常見的是當一個 AI agent 為你長時間執行系統工作時。_設定 > 安全性 > 免密碼 Sudo_ 會開啟此功能，而且它會保持開啟，重新開機後也一樣，直到你將它關閉。警告圖示，在大多數主題中為紅色，在整個期間都位於頂部欄的其他指示器旁邊。點擊它，或再次執行命令，即可關閉免密碼 sudo。在終端機中，命令是 `omarchy security passwordless sudo`。

如果命令報告授權或清理錯誤，請在再次嘗試前先解決它：錯誤並不表示免密碼 sudo 已關閉。

請清醒地看待這件事：開啟時，任何以你的使用者身分執行的程式，都可以在不被詢問的情況下以 root 身分做任何事。這就是全部的目的，也是全部的風險。

## 磁碟鎖定

在配備 TPM 2.0 安全晶片的電腦上，_設定 > 安全性 > 磁碟鎖定_ 會將你的加密磁碟綁定到這台電腦。你仍然在啟動時輸入相同的磁碟密碼，但它只能與晶片一起作用，因此取出磁碟或複製磁碟的人無法僅憑密碼開啟它。新的安裝通常在電腦支援時自動開啟此功能，但對於你自己準備的加密磁碟會保持關閉。

開啟它會給你一把復原金鑰，除非磁碟已經有一把。請將它儲存在你的密碼管理器中：如果晶片被重設或更換，它可以開啟磁碟。再次選擇磁碟鎖定即可將它關閉，在將磁碟移至另一台電腦或更換主機板之前，你應該這樣做。在終端機中，`omarchy security tpm` 做同樣的事。

## 免密碼登入

有些機器必須在沒有人在場輸入磁碟密碼的情況下啟動：遠端機器、家用伺服器，或你已交給一個 agent 的機器。_設定 > 安全性 > 免密碼登入_ 會將解鎖磁碟的金鑰放入開機映像中，因此機器會直接開機進入你的桌面。從睡眠喚醒或從閒置螢幕喚醒時也不再向你要求密碼，因此只有在你親自鎖定螢幕時才會被詢問。它會保持開啟，並在頂部欄顯示警告圖示，直到你點擊該圖示或再次執行它以將它關閉，而關閉會從磁碟中移除金鑰。

開啟時，加密不再保護機器免受取得它的人的侵害：金鑰隨機器一起。僅在你需要它的期間開啟它。（對於這類機器的無人值守安裝，請參閱[無人值守安裝](06-unattended-installs.md)。）

## SSH 金鑰

每台配備 TPM（自 2016 年以來內建於大多數筆記型電腦的安全晶片）的電腦，都可以擁有自己的 SSH 金鑰，並綁定到該晶片。任何祕密都不會在你的電腦之間複製，而遺失一台筆記型電腦意味著移除一把金鑰。執行 `omarchy security ssh key` 以查看這台電腦的公開金鑰。第一次時，它會建立一把。

這把金鑰無需密碼片語或提示即可運作，其檔案在任何其他機器上都無用，因此無法被複製出去並在其他地方使用。以你的身分在這台電腦上執行的程式在執行期間仍可使用它。TPM 金鑰是 ECDSA，而非 Ed25519，GitHub 與 OpenSSH 都接受。

沒有 TPM 的電腦，例如 Apple Silicon Mac，不會從 Omarchy 取得金鑰。請自備，並附上密碼片語。

若要在你的電腦之間使用這把金鑰，請以 `gh auth login` 登入，以在 SSH 選單中顯示 Publish 和 Revoke。

1. 在每台電腦上選擇 _設定 > 安全性 > SSH > Publish Key to GitHub_，或執行 `omarchy security ssh publish`。若還沒有金鑰，它會建立一把，將它複製，並開啟 GitHub 的新增金鑰頁面。以電腦的名稱為它命名，以便你區分它們。這也能讓你透過 SSH 執行 `git push`。
2. 在你想要登入的電腦上，選擇 _設定 > 安全性 > SSH > Allow Logins_，並選擇從 GitHub 抓取你的金鑰。
3. 當你新增或汰換一台電腦時，在你登入的那些電腦上選擇 _設定 > 安全性 > SSH > Sync Keys from GitHub_（或執行 `omarchy security ssh sync`）。它會新增自上次以來發布的金鑰，並移除你已從 GitHub 刪除的金鑰。你手動新增的金鑰不會受到影響。每個帳戶都釘選至其 GitHub 帳戶 ID，因此如果其他人接管了你的使用者名稱，同步會拒絕讓他們的金鑰進入，而不是放行。在你重新命名自己的帳戶後，請同步新名稱。

若要汰換一台電腦，或切斷你遺失的一台，請選擇 _設定 > 安全性 > SSH > Revoke Key on GitHub_（或執行 `omarchy security ssh revoke`）。它會開啟 GitHub 上你的金鑰頁面，並顯示這台電腦的指紋，以便你刪除正確的那把，然後如步驟 3 進行同步。如果你刪除 GitHub 帳戶上的最後一把金鑰，同步會拒絕，以免將你鎖在外面，因此請手動從 `~/.ssh/authorized_keys` 移除其 `github:` 那一行。

如果同步帳戶上的每把金鑰都已經有本機 SSH 限制，同步會將其 GitHub 帳戶 ID 記錄在 `~/.ssh/authorized_keys` 中的 `# omarchy-ssh-sync` 註解裡。移除該註解即可停止同步，同時保留你受限制的金鑰。

GitHub 會移除一年未曾與其一同使用的金鑰。一台只登入你其他電腦的電腦會以此方式被移除，下一次同步就會移除其存取權。

## SSH agent

在配備 TPM 的電腦上，Omarchy 開箱即執行一個 SSH agent：TPM agent，它持有這台電腦的金鑰。你用 `ssh-add` 新增的其他金鑰會進入其後方 OpenSSH 自己的 agent，因此一個 agent 同時服務兩者，而你每次登入只需輸入一次金鑰的密碼片語。

如果你之前設定過較舊的 gcr agent，Omarchy 會保留它不動。選擇 _設定 > 安全性 > SSH > Switch to TPM_ 以移轉，然後登出再重新登入。它會建立這台電腦的金鑰，如果 `~/.ssh/config` 將 ssh 送往 gcr，它會將那一行指向 TPM agent，並將舊檔案保留為 `~/.ssh/config.bak`。每次登入後執行 `ssh-add path/to/private-key` 以解鎖 gcr 過去從你的鑰匙圈解鎖的金鑰。

如果你將 1Password 用於 SSH，其在 `~/.ssh/config` 中的 `IdentityAgent` 行會讓 ssh 繞過這台電腦的金鑰，而 `omarchy security ssh key` 會如此告知。移除該行以使用 TPM 金鑰，或兩者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 示範如何讓 TPM agent 也能存取 1Password 的金鑰。

## 防火牆

防火牆預設開啟，並阻擋所有傳入流量，有少數例外：

| 允許進入 | 原因 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| Multicast DNS (port 5353) | 讓印表機和你網路上的其他裝置相互找到。它也會在那裡公告你的電腦名稱。 |
| Ping, DHCP, and UPnP discovery | UFW 的標準允許，包括從你的路由器取得一個地址 |
| 來自 Docker containers 的 DNS 查詢 | 僅在 Docker bridge 地址 (172.17.0.1) 接受，這是電腦自己的 resolver，來自 Docker 給予其 containers 的私有地址範圍 |

還有兩件你可能預期開放的事物被鎖住：

- **SSH 已關閉**，直到你透過 _設定 > 安全性 > SSH > Allow Logins_ 開啟它為止，它會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟 port 22（針對暴力破解進行速率限制）。同一個選單中的 _Stop Logins_ 會再次將它關閉。
- **Docker 無法意外將連接埠對全世界開放。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，防止你的 containers 暴露。

## 你的軟體來源

預設情況下，Omarchy 僅依賴來自 Arch 自己的 core/extra/multilib 儲存庫（ARM 機器上是 Arch Linux ARM 的）以及它自己的 Omarchy Package Repository 的套件。內建的瀏覽器和編輯器安裝程式也使用這些儲存庫。你仍可使用 _安裝 > AUR_ 從 AUR 安裝軟體。

Omarchy 的發行基礎設施（ISO、Omarchy 套件、Arch mirror）託管於 Cloudflare 的 CDN，受其 DDoS 保護，因而保持可用。一切都已簽署，請參閱[簽署金鑰](#signing-keys)。

## 轉交一台你已經用過的機器

如果你將機器交給別人，你不必重新安裝它。在 Omarchy 選單中執行 _移除 > 恢復原廠設定_，輸入 `reset` 確認，若被要求則輸入你的磁碟機加密密碼，然後重新開機。

這會清除每個使用者帳戶以及 `/home` 中的所有內容，丟棄你自安裝以來所做的所有套件和系統變更，並清除機器的身分：網路連線、主機金鑰等等。重新啟動後出現的是首次開機的設定精靈，準備讓新擁有者輸入他們自己的名稱和密碼，若磁碟已加密，該密碼也會解鎖磁碟。

先了解三件事：

- 它透過還原安裝程式所拍的基準[快照](48-system-snapshots.md)運作，因此僅適用於從 Omarchy ISO 安裝的機器。
- 恢復原廠設定不是安全抹除。在未加密的磁碟機上它會刪除你的檔案，在加密的磁碟機上它會更改密碼而不重新加密既有內容。如果資料敏感，請在重新安裝並轉交機器之前，使用磁碟機製造商的安全抹除程序。
- 如果你開啟了 Secure Boot，請在重設前[將它關閉](#turn-off-secure-boot)。為 Secure Boot 而移至 systemd-boot 的機器會回到其原始 bootloader，因此其下一位擁有者從頭設定 Secure Boot。

## 簽署金鑰

每個 Omarchy ISO 和套件都已簽署，因此你可以檢查你下載的是 Omarchy 所發布的。所有 ISO 簽署和 Omarchy repo 套件的公開金鑰為 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，並且是未來任何金鑰變更送達你機器的方式。

你可以透過在任何 ISO 發布的 URL 後加上 `.sig` 找到其簽署，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 改以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 讓你的電腦在啟動 bootloader（啟動 Omarchy 的小程式）和 kernel 之前檢查它們是否已簽署，因此任何被竄改的東西都無法在開機時載入。你日常使用不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它適用於大多數 Intel 和 AMD PC，以及配備 TPM 2.0、ARM SMMU 和已簽署 ARM64 kernel（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆記型電腦）的 UEFI ARM64 機器。它不適用於 Mac、Raspberry Pi、Steam Deck，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理的 ARM 機器。

最簡單的設定方式是 Omarchy 選單 (`Super + Space`) 中的 _設定 > 安全性 > Secure Boot_，它會引導你完成設定，並在每次重新開機後重新開啟。如果該選單項目不存在，則此安裝無法使用 Secure Boot。以下步驟是手動執行相同操作。在 MSI 主機板上，也請檢查[開啟 Secure Boot](#turn-on-secure-boot) 步驟 4 中的韌體預設。

有幾個步驟在你的 UEFI 設定中進行，那是以前稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新開機進入該畫面。

### 開始之前

了解你會放棄什麼：

- Secure Boot 開啟時，休眠無法運作。
- 有些較舊的快照無法還原。

然後檢查以下每一項：

- **Windows 搭配 BitLocker？** 在更改 UEFI 設定中的任何內容之前，先[暫停 BitLocker](#windows-and-bitlocker)。
- **已更新至最新？** 執行 `omarchy update`，若它要求你則重新開機。
- **TPM 2.0 和 IOMMU 已開啟？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，即電腦中的安全晶片（常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會限制裝置在記憶體中可以存取的範圍 (Intel VT-d 或 AMD-Vi)。
- **你能清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須允許你這樣做。有些筆記型電腦，例如許多 Razer Blades，無法，因而尚無法使用 Secure Boot。
- **仍使用 Limine 且磁碟為 MBR？** 在 Omarchy 能為 Secure Boot 切換到 systemd-boot 之前，保存你 EFI 系統分割區的磁碟必須使用 GPT。如果發現 MBR (`dos`)，切換會在做出更改前停止。
- **哪個 bootloader？** 執行 `omarchy boot backend`。如果它說 `limine`，你必須使用選單，而非以下步驟，因為它會先將你的電腦移至 systemd-boot，即 Secure Boot 所需的 bootloader。這需要重新開機兩次且無法復原。此移動會刪除你較舊的快照，Windows 可能從開機選單中消失，因此在開始前請確保你電腦自己的開機選單可以啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否準備就緒。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒有印出任何內容，你已準備就緒。如果它報告問題，請修正它（請參閱[疑難排解](#troubleshooting)）並再次執行檢查。

2. 如果你已經設定 Omarchy Secure Boot 並保留其金鑰，或你使用 `sbctl` 管理你的金鑰，請跳至步驟 3。如果你依賴其他自訂 Secure Boot 金鑰，請在此停下，並與管理那些金鑰的人確認。更改它們可能會使另一個作業系統無法開機。否則，使用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並按照下方適用於你韌體的步驟進入 Setup Mode。儲存你的最終更改並啟動 Omarchy。

3. 回到 Omarchy，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，使用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在啟動 Omarchy 前將 **Secure Boot** 設為 **Enabled**。在 **Clear All Secure Boot Keys** 之後的第一次開機時，HP 韌體可能會清除新註冊的金鑰一次（即使直接進入 UEFI）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不儲存退出，再註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他型號上，正常重新開機即可。

4. 大多數電腦在這之後會自動開啟 Secure Boot。如果你的沒有，請在你的 UEFI 設定中開啟它。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。

   在 MSI 主機板上，如果你的 UEFI 設定有 **Secure Boot Preset** 選項，請確保它設為 **Maximum Security**，即使 Secure Boot 已自動開啟。如果你暫停了 BitLocker，請在恢復 BitLocker 之前這樣做。**Hardware/OS Compatibility** 預設可能會允許未通過簽署檢查的開機元件。

5. 檢查它是否運作。每一行都應顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

使用適用於你韌體的步驟進入 Setup Mode。在其他品牌上，選擇清除 **all** Secure Boot 金鑰的選項。僅在那些步驟要求時才選擇 **Restore Factory Keys**。避免 **Reset All Keys** 和 **Reset BIOS Defaults**。選單名稱因型號而異，因此如果你找不到該選項，請查閱你電腦的手冊。

| 品牌 | 位置 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。保持 Custom Mode 開啟。在配備 InsydeH2O _Security_ 選單的型號上（例如 XPS 13 DX13260），將 **Secure Boot** 設為 **Enabled**，**Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下啟用 **Custom Mode** 並將 **Delete all Keys** 設為 **YES**；接受重新開機時顯示的任何確認碼。請參閱[疑難排解](#troubleshooting)。如果之後在配備顯示卡的桌上型電腦上啟動時畫面保持黑屏，請將螢幕插到主機板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型號上，**Reset to Setup Mode** 並不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > PK Options_：僅刪除 **Platform Key (PK)**。刪除 PK 時，保持 **Enforce Secure Boot** 原狀。避免 **Erase all Secure Boot Settings**，它在受影響的韌體上可能會向 Linux 隱藏 Secure Boot 狀態。如果你已經抹除金鑰，請關閉 **Enforce Secure Boot**，選擇 **Restore Secure Boot to Factory Settings**，然後儲存並啟動 Omarchy 一次。返回韌體刪除 PK，並保持 **Enforce Secure Boot** 關閉，直到 Omarchy 註冊其金鑰。註冊並重新開機後，如果 Secure Boot 保持關閉，請在 UEFI 中重新開啟 **Enforce Secure Boot**。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定更改時，它可能要求其復原金鑰。因此，如果你也將 Windows 與 BitLocker 一同使用，請在設定 Secure Boot 時暫停它。（在這裡暫停就足夠了。將 Omarchy 安裝在 Windows 旁邊則不同：為此，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，將你的 48 位數復原金鑰儲存在這台電腦以外的地方。然後，在更改任何 UEFI 設定之前，在 Windows 中以管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備重新開啟 BitLocker 時，從你電腦自己的開機選單啟動 Windows，並在管理員終端機中執行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你將 Windows 與 BitLocker 一同使用，請先[暫停它](#windows-and-bitlocker)。
2. 使用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並將 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修正 |
|---|---|
| 檢查提及 DKMS 模組 | DKMS 模組是你電腦自行建置的驅動程式，Secure Boot 無法載入它們。移除它所指名的 `-dkms` 套件及其在 `/var/lib/dkms` 中的殘留資料夾，或以 Omarchy 的已簽署版本取代它，例如以 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，執行 `omarchy install gaming xbox-controllers`。已簽署驅動程式需要 `linux-omarchy` 是你唯一的 kernel，且未被擋住更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0** (Intel PTT 或 AMD fTPM)。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 現有的韌體金鑰可能阻擋註冊。如果你以新金鑰設定，請按照[適用於你韌體的說明](#clearing-secure-boot-keys)進入 Setup Mode。 |
| 設定持續要求你清除金鑰，或 UEFI 僅提供 **Audit Mode** | 在受影響的 Dell 韌體上，清除所有 Secure Boot 金鑰並在 UEFI 中選擇 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 韌體 (_Security_ 標籤) 上，將 **Secure Boot** 設為 **Enabled**，**Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下將 **Custom Mode** 設為 **Enabled**，**Delete all Keys** 設為 **YES**，並接受重新開機時顯示的確認碼。當韌體處於 Audit Mode 時，Secure Boot 強制執行保持關閉。啟動 Omarchy 並開啟 _設定 > 安全性 > Secure Boot_。如果提供，請選擇 **Re-enroll Secure Boot keys**，然後確認 **Enable Secure Boot now?** 並按照精靈的重新開機說明操作。 |
| 重新開機後 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。 |
| `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 行列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤指名 kernel，請以 `sudo pacman -S linux-omarchy` 重新安裝它。如果它指名 loader，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 恢復原廠設定或快照還原拒絕執行 | 先[關閉 Secure Boot](#turn-off-secure-boot)。 |
