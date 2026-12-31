# 安全性

Omarchy 非常重視安全性。這是一套能讓你在 _真實世界_ 中做 _真正的工作_ 的作業系統，在這裡，遺失一台筆電不能演變成安全性緊急事件。開箱即用，你不需設定任何東西：

- **目前的 Omarchy ISO 會加密你的系統與檔案。** 它使用 LUKS，也就是標準的 Linux 磁碟加密。你的磁碟密碼會在電腦遺失或遭竊時保護你的檔案。較舊的安裝可能是在沒有加密的情況下設定的。
- **防火牆已開啟。** 所有連入流量都會被封鎖，只保留家用網路需要的一小部分。請參閱[防火牆](#the-firewall)。
- **安全性修正會迅速送達。** Arch，也就是 Omarchy 所基於的發行版，是一個滾動式發行版，因此任何漏洞的修正只要封裝完成就能取得。執行 `omarchy update` 就能擁有它。
- **你的軟體來自一份簡短的來源清單。** 請參閱[你的軟體從何而來](#where-your-software-comes-from)。

本章其餘部分說明你可以變更的內容：你的密碼、機器何時要求輸入密碼、如何把機器交給他人，以及 Secure Boot。有關指紋與 FIDO2 登入，請參閱[硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

已加密的安裝有兩組密碼：一組在開機時解鎖磁碟，另一組用於登入與 `sudo`。初始設定會讓兩者相同，而 Omarchy 選單（`Super + Space`）中的 _更新 > 密碼_ 會一起變更兩者，讓它們保持一致。它會要求目前的磁碟密碼，接著要求新密碼，先變更磁碟的密碼，然後把你的登入密碼設為與之相同。

- 在沒有磁碟加密的機器上，它只會變更你的登入密碼。
- 如果變更被中斷，請再次執行 _更新 > 密碼_。它會要求目前能解鎖磁碟的密碼，完成變更，並把你的登入密碼設為該密碼。
- 若要變更另一個加密磁碟的密碼，請在終端機執行 `omarchy drive password`。

## 免密碼 sudo

有時候你希望 `sudo` 不再詢問密碼，最常見的情況是 AI agent 正在為你長時間進行系統工作。_設定 > 安全性 > 免密碼 Sudo_ 會開啟這項功能，而且它會持續開啟，重新開機後也一樣，直到你將它關閉。頂部欄的其他指示圖示旁會一直有一個警告圖示，在大多數主題中是紅色的。點擊它，或再次執行該命令，就能關閉免密碼 sudo。在終端機中，命令是 `omarchy security passwordless sudo`。

如果該命令回報授權或清理錯誤，請在再次嘗試前先解決它：出現錯誤並不表示免密碼 sudo 已關閉。

對這一點要有清醒的認識：當它開啟時，任何以你的使用者身分執行的程式都能在不被詢問的情況下以 root 身分做任何事。這正是它的用意，也正是它的風險所在。

## 磁碟鎖定

在具有 TPM 2.0 安全晶片的電腦上，_設定 > 安全性 > 磁碟鎖定_ 會把你的加密磁碟綁定到這台電腦。你在啟動時仍輸入相同的磁碟密碼，但它只能與晶片一起運作，因此把磁碟取出或複製它的人，無法只憑密碼就開啟它。新的安裝通常會在電腦支援時自動開啟這項功能，但對於你自己準備的加密磁碟，則會保持關閉。

開啟它會給你一把復原金鑰，除非該磁碟已經有一把。把它存放在你的密碼管理器中：當晶片被重設或更換時，它能開啟磁碟。再次選擇 Disk Lock 就能將它關閉，在把磁碟移到另一台電腦或更換主機板前，你應該這麼做。在終端機中，`omarchy security tpm` 的作用相同。

## 免密碼登入

有些機器必須在沒有人在場輸入磁碟密碼的情況下啟動：遠端機器、家用伺服器，或你已交給 agent 的機器。_設定 > 安全性 > 免密碼登入_ 會把一把能解鎖磁碟的金鑰放入開機映像中，因此機器會直接開機進入你的桌面。從睡眠喚醒時也不再要求你的密碼。它會保持開啟，頂部欄會有警告圖示，直到你點擊該圖示或再次執行它將其關閉，關閉時會從磁碟移除該金鑰。

當它開啟時，加密不再能保護機器免於被拿走它的人存取：金鑰會隨機器一起移動。只在你需要時開啟它，而且需要多久就開多久。（有關這類機器的免接觸安裝，請參閱[無人值守安裝](06-unattended-installs.md)。）

## SSH 金鑰

每台具有 TPM 的電腦，也就是自 2016 年以來大多數筆電內建的安全晶片，都能擁有一把專屬的 SSH 金鑰，並綁定到該晶片。你的電腦之間永遠不會複製任何秘密，而遺失一台筆電就意味著移除一把金鑰。執行 `omarchy security ssh key` 以查看這台電腦的公開金鑰。第一次執行時，它會建立一把。

該金鑰無需密碼短語或提示即可運作，而且它的檔案在任何其他機器上都無用，因此無法被複製出去並在別處使用。以你的身分在這台電腦上執行的程式，仍能在執行期間使用它。TPM 金鑰是 ECDSA，而非 Ed25519，GitHub 與 OpenSSH 都接受它。

沒有 TPM 的電腦，例如 Apple Silicon Mac，不會從 Omarchy 取得金鑰。請自備一把，並加上密碼短語。

若要在你的電腦之間使用該金鑰，請以 `gh auth login` 登入，以在 SSH 選單中顯示 Publish 與 Revoke。

1. 在每台電腦上選擇 _設定 > 安全性 > SSH > Publish Key to GitHub_，或執行 `omarchy security ssh publish`。如果還沒有金鑰，它會建立一把，複製它，並開啟 GitHub 新增金鑰的頁面。以電腦的名稱為它命名，這樣你就能分辨它們。這也能讓你透過 SSH 執行 `git push`。
2. 在你想要登入的電腦上，選擇 _設定 > 安全性 > SSH > Allow Logins_，並選擇從 GitHub 取得你的金鑰。
3. 當你新增或淘汰一台電腦時，在你會登入的那些電腦上選擇 _設定 > 安全性 > SSH > Sync Keys from GitHub_（或執行 `omarchy security ssh sync`）。它會加入自上次以來發布的金鑰，並移除你已從 GitHub 刪除的金鑰。你手動加入的金鑰不會被動到。每個帳號都會固定綁定到它的 GitHub 帳號 ID，因此如果其他人接管了你的使用者名稱，同步會拒絕執行，而不是讓他們的金鑰進入。在重新命名你自己的帳號後，請同步新名稱。

若要淘汰一台電腦，或切斷你已遺失的一台，請選擇 _設定 > 安全性 > SSH > Revoke Key on GitHub_（或執行 `omarchy security ssh revoke`）。它會開啟 GitHub 上你的金鑰頁面，並顯示這台電腦的指紋，讓你能刪除正確的那一把，然後按照步驟 3 進行同步。如果你刪除了 GitHub 帳號上的最後一把金鑰，同步會拒絕執行，而不是把你鎖在外面，因此請手動從 `~/.ssh/authorized_keys` 中移除它的 `github:` 那一行。

如果已同步帳號上的每一把金鑰在本地都已經有 SSH 限制，同步會把它的 GitHub 帳號 ID 記錄在 `~/.ssh/authorized_keys` 的 `# omarchy-ssh-sync` 註解中。移除該註解即可停止同步，同時保留你受限制的金鑰。

GitHub 會移除一年未曾與它一起使用的金鑰。一台只登入你其他電腦的電腦會以這種方式掉出清單，而下一次同步會移除它的存取權。

## SSH agent

在具有 TPM 的電腦上，Omarchy 開箱即會執行一個 SSH agent：TPM agent，它持有這台電腦的金鑰。你用 `ssh-add` 加入的其他金鑰會接著进入 OpenSSH 自己的 agent，因此一個 agent 就能同時服務兩者，而且你每次登入只需為一把金鑰輸入一次密碼短語。

如果你以前設定過較舊的 gcr agent，Omarchy 不會動它。選擇 _設定 > 安全性 > SSH > Switch to TPM_ 以切換過去，然後登出再重新登入。它會建立這台電腦的金鑰，而如果 `~/.ssh/config` 把 ssh 送往 gcr，它會把那一行指向 TPM agent，並把舊檔案保留為 `~/.ssh/config.bak`。在每次登入後執行 `ssh-add path/to/private-key`，以解鎖 gcr 過去會從你的鑰匙圈解鎖的金鑰。

如果你使用 1Password 進行 SSH，它在 `~/.ssh/config` 中的 `IdentityAgent` 行會讓 ssh 繞過這台電腦的金鑰，而 `omarchy security ssh key` 會告訴你這一點。移除該行以使用 TPM 金鑰，或兩者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 展示了如何也讓 TPM agent 存取 1Password 的金鑰。

## 防火牆

防火牆預設開啟，並封鎖所有連入流量，只有少數例外：

| 允許連入 | 原因 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| Multicast DNS (port 5353) | 讓你網路上的印表機和其他裝置能找到彼此。它也會在那裡公布你電腦的名稱。 |
| Ping, DHCP, and UPnP discovery | UFW 的標準允許項目，包括從你的路由器取得一個位址 |
| DNS queries from Docker containers | 僅在 Docker 橋接位址 (172.17.0.1)，即電腦自己的解析器處接受，且來自 Docker 提供給其容器的私人位址範圍 |

還有兩件你可能預期是開放的事物被鎖定了：

- **SSH 預設關閉**，直到你透過 _設定 > 安全性 > SSH > Allow Logins_ 開啟它為止；該操作會授權你的 SSH 金鑰，關閉密碼登入，然後才開啟連接埠 22（並針對暴力破解進行速率限制）。同一選單中的 _Stop Logins_ 會再次將它關閉。
- **Docker 無法意外對全世界開放連接埠。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，防止你的容器暴露出去。

## 你的軟體從何而來

預設情況下，Omarchy 只依賴來自 Arch 自己的 core/extra/multilib 儲存庫（在 ARM 機器上是 Arch Linux ARM 的儲存庫）以及它自己的 Omarchy Package Repository 的套件。內建的瀏覽器與編輯器安裝程式也使用這些儲存庫。你仍可使用 _安裝 > AUR_ 從 AUR 安裝軟體。

Omarchy 的發佈基礎設施（ISO、Omarchy 套件、Arch 鏡像站）託管在 Cloudflare 的 CDN 上，位於其 DDoS 防護之後，這讓它保持可用。所有東西都經過簽署，請參閱[簽署金鑰](#signing-keys)。

## 將你用過的機器交給他人

如果你要把機器交給別人，你不必重新安裝它。在 Omarchy 選單中執行 _移除 > 原廠重置_，輸入 `reset` 確認，如果被要求，輸入你的磁碟加密密碼，然後重新開機。

這會抹除每一個使用者帳號以及 `/home` 中的一切，丟棄你自安裝以來所做的所有套件與系統變更，並清除機器的身分：網路連線、主機金鑰等等。重新出現的是第一次開機時的設定精靈，準備讓新擁有者輸入他們自己的名稱與密碼，這也會在磁碟已加密時解鎖它。

先知道三件事：

- 它是透過還原安裝程式所拍攝的基準[快照](48-system-snapshots.md)來運作的，因此只有從 Omarchy ISO 安裝的機器才能使用。
- 原廠重置不是安全抹除。在未加密的磁碟上，它會刪除你的檔案，而在已加密的磁碟上，它會變更密碼，但不會重新加密曾經存在的內容。如果資料敏感，請在重新安裝並交出機器前，使用磁碟製造商的安全抹除程序。
- 如果你開啟了 Secure Boot，請在重置前[將它關閉](#turn-off-secure-boot)。已為 Secure Boot 移至 systemd-boot 的機器會回到它原本的開機載入程式，因此它的下一位擁有者能從一開始就設定 Secure Boot。

## 簽署金鑰

每個 Omarchy ISO 與套件都經過簽署，因此你能檢查你下載到的是否就是 Omarchy 所發布的。用於所有 ISO 簽章與 Omarchy 儲存庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，並且也是任何未來的金鑰變更送達你機器的方式。

你可以透過在任何 ISO 發行版的 URL 後加上 `.sig` 來找到它的簽章，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 則以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 會讓你的電腦在啟動開機載入程式（啟動 Omarchy 的小型程式）與核心前，檢查它們是否經過簽署，因此任何被竄改的東西都無法在開機時載入。你在日常使用中不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它能在大多數 Intel 與 AMD PC 上運作，也能在具有 TPM 2.0、ARM SMMU，以及簽署過的 ARM64 核心（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆電）的 UEFI ARM64 機器上運作。它在 Mac、Raspberry Pi、Steam Deck，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理的 ARM 機器上無法使用。

最簡單的設定方式是 Omarchy 選單（`Super + Space`）中的 _設定 > 安全性 > Secure Boot_，它會引導你完成設定，並在每次重新開機後重新開啟。如果該選單項目不存在，代表這個安裝無法使用 Secure Boot。以下步驟是手動完成相同事情的方法。在 MSI 主機板上，也請檢查[開啟 Secure Boot](#turn-on-secure-boot) 步驟 4 中的韌體預設值。

有幾個步驟會在你的 UEFI 設定中進行，也就是過去稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新開機進入它。

### 開始之前

知道你會放棄什麼：

- Secure Boot 開啟時，休眠無法運作。
- 一些較舊的快照無法還原。

然後逐一檢查以下每一項：

- **使用 Windows 並啟用了 BitLocker 嗎？** 在變更 UEFI 設定中的任何東西前，請先[暫停 BitLocker](#windows-and-bitlocker)。
- **已更新到最新版嗎？** 執行 `omarchy update`，如果它要求你重新開機，就照做。
- **TPM 2.0 與 IOMMU 已開啟嗎？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，即你電腦中的安全晶片（通常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會限制裝置在記憶體中能存取的範圍（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須允許你這麼做。有些筆電，例如許多 Razer Blades，並不允許，因此還無法使用 Secure Boot。
- **仍在使用 Limine 並搭配 MBR 磁碟嗎？** 在 Omarchy 能為 Secure Boot 切換到 systemd-boot 之前，持有你 EFI 系統分割區的磁碟必須使用 GPT。如果該切換發現 MBR（`dos`），它會在做出變更前停止。
- **哪個開機載入程式？** 執行 `omarchy boot backend`。如果它說的是 `limine`，你必須使用選單，而不是以下步驟，因為它會先把你的電腦移到 systemd-boot，也就是 Secure Boot 需要的開機載入程式。這需要重新開機兩次，而且無法復原。這個移動會刪除你較舊的快照，而且 Windows 可能會從開機選單中消失，因此在開始前，請確保你電腦自己的開機選單能啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否已準備就緒。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒有印出任何東西，你就準備好了。如果它回報問題，請修復它（參閱[疑難排解](#troubleshooting)），然後再次執行檢查。

2. 如果你已經設定了 Omarchy Secure Boot 並保留了它的金鑰，或你用 `sbctl` 管理你的金鑰，請跳到步驟 3。如果你依賴其他自訂的 Secure Boot 金鑰，請在此停下，並與管理那些金鑰的人確認。變更它們可能導致另一個作業系統無法開機。否則，請用 `systemctl reboot --firmware-setup` 重新開機進入 UEFI 設定，並按照下方適用於你韌體的步驟進入 Setup Mode。儲存你的最終變更並啟動 Omarchy。

3. 回到 Omarchy，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，請用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在啟動 Omarchy 前把 **Secure Boot** 設為 **Enabled**。在緊接著 **Clear All Secure Boot Keys** 之後的第一次開機時，HP 韌體可能會抹除一次新註冊的金鑰（即使直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不儲存地退出，再註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他型號上，請正常重新開機。

4. 大多數電腦在這之後會自行開啟 Secure Boot。如果你的沒有，請在你的 UEFI 設定中開啟它。在 ASUS 主機板上，也請把 **OS Type** 設為 **Windows UEFI Mode**。

   在 MSI 主機板上，如果你的 UEFI 設定中有 **Secure Boot Preset** 選項，請確保它設為 **Maximum Security**，即使 Secure Boot 已自動開啟也一樣。在你暫停 BitLocker 的情況下，請在恢復 BitLocker 前完成這一步。**Hardware/OS Compatibility** 預設值可能允許未通過簽章檢查的開機元件。

5. 檢查它是否運作。每一行都應顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows 並[把它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

使用適用於你韌體的步驟進入 Setup Mode。在其他品牌上，請選擇清除**所有** Secure Boot 金鑰的選項。只有在那些步驟要求時，才選擇 **Restore Factory Keys**。避免使用 **Reset All Keys** 與 **Reset BIOS Defaults**。選單名稱因型號而異，因此如果找不到該選項，請查閱你電腦的手冊。

| 品牌 | 位置 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。保持 Custom Mode 開啟。在具有 InsydeH2O _Security_ 選單的型號上（例如 XPS 13 DX13260），把 **Secure Boot** 設為 **Enabled**，**Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下啟用 **Custom Mode** 並把 **Delete all Keys** 設為 **YES**；接受重新開機時顯示的任何確認碼。請參閱[疑難排解](#troubleshooting)。如果之後在配有顯示卡的桌機上啟動時螢幕保持黑畫面，請把螢幕接到主機板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型號上，**Reset to Setup Mode** 不會清除全部金鑰。 |
| **ASUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：把 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：把 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > PK Options_：只刪除 **Platform Key (PK)**。在刪除 PK 時，保持 **Enforce Secure Boot** 不變。避免使用 **Erase all Secure Boot Settings**，它可能會在受影響的韌體上把 Secure Boot 狀態從 Linux 隱藏起來。如果你已經抹除了金鑰，請關閉 **Enforce Secure Boot**，選擇 **Restore Secure Boot to Factory Settings**，然後儲存並啟動 Omarchy 一次。回到韌體刪除 PK，並保持 **Enforce Secure Boot** 關閉，直到 Omarchy 註冊它的金鑰。在註冊並重新開機後，如果 Secure Boot 仍保持關閉，請在 UEFI 中把 **Enforce Secure Boot** 重新開啟。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定變更時，它可能要求它的復原金鑰。因此，如果你也使用 Windows 並啟用了 BitLocker，請在設定 Secure Boot 時暫停它。（在這裡暫停就足夠了。將 Omarchy 安裝在 Windows 旁邊是另一回事：為此，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，把你的 48 位數復原金鑰存放在這台電腦以外的地方。然後，在變更任何 UEFI 設定前，在 Windows 中以系統管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備重新開啟 BitLocker 時，請從你電腦自己的開機選單啟動 Windows，並在系統管理員終端機中執行這個：

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你使用 Windows 並啟用了 BitLocker，請先[暫停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並把 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows 並[把它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修正方式 |
|---|---|
| 檢查提到 DKMS modules | DKMS modules 是你的電腦自己建置的驅動程式，而 Secure Boot 無法載入那些驅動程式。移除它所指名的 `-dkms` 套件及其在 `/var/lib/dkms` 中的殘留資料夾，或用 Omarchy 簽署過的版本取代它，例如用 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。簽署過的驅動程式需要 `linux-omarchy` 成為你唯一的核心，而且不被擋下、無法更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊時出現 `immutable` 金鑰錯誤 | 現有的韌體金鑰可能在阻擋註冊。如果你要用新金鑰進行設定，請按照[適用於你韌體的說明](#clearing-secure-boot-keys)進入 Setup Mode。 |
| Setup 一直要求你清除金鑰，或 UEFI 只提供 **Audit Mode** | 在受影響的 Dell 韌體上，請清除所有 Secure Boot 金鑰並在 UEFI 中選擇 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 韌體上（_Security_ 分頁），把 **Secure Boot** 設為 **Enabled**，**Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下把 **Custom Mode** 設為 **Enabled**，並把 **Delete all Keys** 設為 **YES**，並接受重新開機時顯示的確認碼。韌體處於 Audit Mode 時，Secure Boot 強制執行會保持關閉。啟動 Omarchy 並開啟 _設定 > 安全性 > Secure Boot_。如果有提供，請選擇 **Re-enroll Secure Boot keys**，然後確認 **Enable Secure Boot now?** 並遵循精靈的重新開機指示。 |
| 重新開機後 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請把 **OS Type** 設為 **Windows UEFI Mode**。 |
| `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 行列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤點名的是核心，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它點名的是載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 原廠重置或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |
