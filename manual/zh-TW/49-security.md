# 安全性

Omarchy 對安全性極為認真。這是一個設計來讓你在_現實世界_中做_真正的工作_的作業系統，在這種環境裡，弄丟一台筆電不能演變成安全緊急事件。開箱即用，你什麼都不用設定：

- **目前的 Omarchy ISO 會加密你的系統與檔案。** 它使用 LUKS，也就是標準的 Linux 磁碟加密。如果你的電腦遺失或被偷，你的磁碟密碼會保護你的檔案。較舊的安裝可能是在沒有加密的情況下設定的。
- **防火牆已開啟。** 所有連入流量都會被阻擋，只有家庭網路需要的一小部分例外。請參閱[防火牆](#the-firewall)。
- **安全性修正來得很快。** Arch 是 Omarchy 所基於的發行版，它是滾動式發行版，所以任何漏洞的修正只要一打包好就能取得。執行 `omarchy update` 你就能拿到。
- **你的軟體來自一份簡短的來源清單。** 請參閱[你的軟體來自哪裡](#where-your-software-comes-from)。

這章其餘部分是你能變更的內容：你的密碼、機器何時會要求輸入密碼、如何將機器交給別人，以及 Secure Boot。關於指紋與 FIDO2 登入，請參閱[硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

加密安裝有兩個密碼：一個在開機時解鎖磁碟機，另一個用於登入與 `sudo`。設定時會讓兩者相同，而 Omarchy 選單（`Super + Space`）中的_更新 > 密碼_會同時變更兩者，讓它們保持相同。它會要求目前的磁碟機密碼，然後要求新密碼，先變更磁碟機的密碼，接著將你的登入密碼設為相同。

- 在沒有磁碟機加密的機器上，它只會變更你的登入密碼。
- 如果變更中途被打斷，請再次執行_更新 > 密碼_。它會要求目前能解鎖磁碟機的密碼，完成變更，並將你的登入密碼設為該密碼。
- 若要變更另一個加密磁碟機的密碼，請在終端機執行 `omarchy drive password`。

## 免密碼 sudo

有時候你會希望 `sudo` 不要再一直詢問，最常見的情況是 AI agent 正在為你長時間處理系統工作。_設定 > 安全性 > 免密碼 Sudo_ 會開啟這項功能，而且會持續開啟，重新開機後也一樣，直到你將它關閉為止。警告圖示在大多數主題中是紅色的，在開啟期間會一直顯示在頂部列的其他指示器旁邊。點按它，或再次執行該命令，就能關閉免密碼 sudo。在終端機中，命令是 `omarchy security passwordless sudo`。

如果命令回報授權或清理錯誤，請先解決它再重試：出現錯誤並不代表免密碼 sudo 已關閉。

對這一點要有清醒的認識：開啟期間，任何以你的使用者身分執行的程式，都能在不被詢問的情況下以 root 身分做任何事。這正是它的用意所在，也正是它的全部風險所在。

## 磁碟鎖定

在配備 TPM 2.0 安全晶片的電腦上，_設定 > 安全性 > 磁碟鎖定_ 會將你的加密磁碟綁定到這台電腦。你在啟動時仍然輸入相同的磁碟密碼，但它只能與晶片搭配使用，所以有人把磁碟拆出來，或複製磁碟，單憑密碼也無法開啟它。新安裝在電腦支援時通常會自行開啟這項功能，但對於你自己準備的加密磁碟，它會保持關閉。

開啟它會給你一把復原金鑰，除非磁碟已經有一把。請將它存放在你的密碼管理器中：如果晶片日後被重設或更換，它可以開啟磁碟。再次選擇磁碟鎖定即可將它關閉，在將磁碟移至另一台電腦或更換主機板之前，你應該這樣做。在終端機中，`omarchy security tpm` 做的是同一件事。

## 免密碼登入

有些機器啟動時必須在無人輸入磁碟密碼的情況下運作：遠端機器、家用伺服器，或你已交給 agent 的機器。_設定 > 安全性 > 免密碼登入_ 會將一把能解鎖磁碟的金鑰放入開機映像中，讓機器直接開機進入你的桌面。從睡眠喚醒或從閒置畫面恢復時，也不再要求你的密碼，所以只有在你自己鎖定畫面時才會被詢問。它會持續開啟，並在頂部列顯示警告圖示，直到你點按該圖示或再次執行它將其關閉，關閉時會從磁碟中移除該金鑰。

開啟期間，加密不再保護機器免受取得它的人侵害：金鑰會跟著機器一起移動。只在你需要的那段時間開啟它。（關於這類機器的無人值守安裝，請參閱[無人值守安裝](06-unattended-installs.md)。）

## SSH 金鑰

每台配備 TPM 的電腦，都能擁有一把屬於自己的 SSH 金鑰，並綁定到該晶片；TPM 是自 2016 年以來大多數筆電內建的安全晶片。任何秘密資訊都不會在你的電腦之間複製，弄丟一台筆電也只需要移除一把金鑰。執行 `omarchy security ssh key` 可查看這台電腦的公開金鑰。第一次執行時，它會建立一把。

金鑰運作時不需要密碼詞組或提示，而且它的檔案在任何其他機器上都毫無用處，所以無法被複製出去在別處使用。在這台電腦上以你的身分執行的程式，在執行期間仍能使用它。TPM 金鑰是 ECDSA，不是 Ed25519，GitHub 與 OpenSSH 都接受這一點。

沒有 TPM 的電腦，例如 Apple Silicon Mac，不會從 Omarchy 得到金鑰。請自備一把，並加上密碼詞組。

若要在你的電腦之間使用這把金鑰，請用 `gh auth login` 登入，讓 SSH 選單中顯示 Publish 與 Revoke。

1. 在每台電腦上選擇_設定 > 安全性 > SSH > 將金鑰發佈到 GitHub_，或執行 `omarchy security ssh publish`。如果還沒有金鑰，它會建立一把，複製它，並開啟 GitHub 新增金鑰的頁面。用電腦名稱為它命名，這樣你就能區分它們。這也是讓你能透過 SSH 執行 `git push` 的方式。
2. 在你想要登入的電腦上，選擇_設定 > 安全性 > SSH > 允許登入_，並選擇從 GitHub 取得你的金鑰。
3. 當你新增或淘汰一台電腦時，在你要登入的那些電腦上選擇_設定 > 安全性 > SSH > 從 GitHub 同步金鑰_（或執行 `omarchy security ssh sync`）。它會加入此後發佈的金鑰，並移除你已從 GitHub 刪除的金鑰。你手動加入的金鑰不會受到影響。每個帳戶都綁定到其 GitHub 帳戶 ID，所以如果日後有人接管了你的使用者名稱，同步會拒絕執行，而不是讓他們的金鑰進來。在你重新命名自己的帳戶後，請同步新名稱。

若要淘汰一台電腦，或切斷一台你遺失的電腦，請選擇_設定 > 安全性 > SSH > 在 GitHub 上撤銷金鑰_（或執行 `omarchy security ssh revoke`）。它會開啟 GitHub 上你的金鑰頁面，並顯示這台電腦的指紋，讓你能刪除正確的那一把，然後按步驟 3 同步。如果你刪除了 GitHub 帳戶上的最後一把金鑰，同步會拒絕執行，以免將你鎖在外面，所以請手動從 `~/.ssh/authorized_keys` 中移除它的 `github:` 那一行。

如果同步帳戶上的每把金鑰都已經有本機 SSH 限制，同步會將其 GitHub 帳戶 ID 記錄在 `~/.ssh/authorized_keys` 中的 `# omarchy-ssh-sync` 註解裡。移除該註解即可在保留受限制金鑰的同時停止同步。

GitHub 會移除一年未曾用來與它連線的金鑰。一台只用來登入你其他電腦的電腦會以這種方式掉出清單，而下一次同步會移除它的存取權。

## SSH 代理程式

在配備 TPM 的電腦上，Omarchy 開箱即用就會執行一個 SSH 代理程式：TPM 代理程式，它持有這台電腦的金鑰。你用 `ssh-add` 新增的其他金鑰會轉到它後面的 OpenSSH 自有代理程式，所以一個代理程式就能同時服務兩者，而且每個登入你只需輸入一次金鑰的密碼詞組。

如果你先前設定了舊版 gcr 代理程式，Omarchy 沒有動它。選擇_設定 > 安全性 > SSH > 切換到 TPM_ 來遷移，然後登出再重新登入。它會建立這台電腦的金鑰，如果 `~/.ssh/config` 將 ssh 指向 gcr，它會將該行指向 TPM 代理程式，並將舊檔案保留為 `~/.ssh/config.bak`。每次登入後執行 `ssh-add path/to/private-key`，來解鎖一把以前由 gcr 從你的金鑰圈解鎖的金鑰。

如果你使用 1Password 處理 SSH，它的 `~/.ssh/config` 中的 `IdentityAgent` 行會讓 ssh 繞過這台電腦的金鑰，而 `omarchy security ssh key` 會如此告知。移除該行即可使用 TPM 金鑰，或兩者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 顯示了如何讓 TPM 代理程式也能存取 1Password 的金鑰。

## 防火牆

防火牆預設開啟，並阻擋所有連入流量，只有少數例外：

| 允許進入 | 原因 |
| --- | --- |
| 連接埠 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| 多播 DNS（連接埠 5353） | 讓印表機與你網路上的其他裝置能彼此找到對方。它也會在那裡公布你的電腦名稱。 |
| Ping、DHCP 與 UPnP 探索 | UFW 的標準允許項目，包括從你的路由器取得位址 |
| 來自 Docker 容器的 DNS 查詢 | 僅在 Docker 橋接位址（172.17.0.1），即電腦自身的解析器，接受來自 Docker 給其容器的私人位址範圍的查詢 |

還有兩件你可能預期會開放的事物被鎖定了：

- **SSH 已關閉**，直到你透過_設定 > 安全性 > SSH > 允許登入_開啟它；該操作會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟連接埠 22（並以速率限制防範暴力破解）。同一選單中的_停止登入_會再次將它關閉。
- **Docker 無法意外將連接埠開放給全世界。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，讓你的容器不會對外暴露。

## 你的軟體來自哪裡

預設情況下，Omarchy 僅依賴來自 Arch 自有 core/extra/multilib 儲存庫（ARM 機器上是 Arch Linux ARM 的儲存庫）以及它自己的 Omarchy Package Repository 的套件。內建的瀏覽器與編輯器安裝程式也使用這些儲存庫。你仍然可以使用_安裝 > AUR_ 從 AUR 安裝軟體。

Omarchy 的發行基礎設施（ISO、Omarchy 套件、Arch 鏡像）託管在 Cloudflare 的 CDN 上，受到其 DDoS 防護，藉此保持可用。所有內容都經過簽署，請參閱[簽署金鑰](#signing-keys)。

## 將你用過的機器交給別人

如果你要將機器交給別人，你不必重新安裝。執行 Omarchy 選單中的_移除 > 原廠重設_，輸入 `reset` 確認，如果被要求，輸入你的磁碟機加密密碼，然後重新開機。

這會清除每個使用者帳戶與 `/home` 中的一切，丟棄你自安裝以來所做的所有套件與系統變更，並清除機器的身分：網路連線、主機金鑰，全部清除。重新啟動後出現的是第一次開機時的設定精靈，準備讓新擁有者輸入他們自己的名稱與密碼，該密碼如果磁碟已加密，也能解鎖磁碟。

先知道三件事：

- 它透過還原安裝程式所拍攝的基準[快照](48-system-snapshots.md)來運作，所以僅適用於從 Omarchy ISO 安裝的機器。
- 原廠重設不是安全抹除。在未加密的磁碟機上，它會刪除你的檔案；在加密的磁碟機上，它會變更密碼，但不會重新加密曾在那裡的資料。如果資料敏感，請在重新安裝並將機器交給別人之前，使用磁碟機製造商的安全抹除程序。
- 如果你開啟了 Secure Boot，請在重設前[將它關閉](#turn-off-secure-boot)。已為了 Secure Boot 而移至 systemd-boot 的機器會回到其原始開機載入程式，所以它的下一位擁有者會從頭設定 Secure Boot。

## 簽署金鑰

每個 Omarchy ISO 與套件都經過簽署，所以你可以檢查你下載的內容是否就是 Omarchy 發佈的內容。所有 ISO 簽章與 Omarchy 儲存庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，而且未來任何金鑰變更都會透過它送到你的機器。

你可以透過在任何 ISO 發行版的 URL 後加上 `.sig` 來找到它的簽章，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 會讓你的電腦在啟動開機載入程式（啟動 Omarchy 的小型程式）與核心之前，檢查它們是否經過簽署，所以任何被竄改的東西都無法在開機時載入。你日常使用不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它可在大多數 Intel 與 AMD PC 上運作，也可在配備 TPM 2.0、ARM SMMU 且使用已簽署 ARM64 核心（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆電）的 UEFI ARM64 機器上運作。它不適用於 Mac、Raspberry Pi、Steam Deck，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理功能的 ARM 機器。

設定它最簡單的方法是使用 Omarchy 選單（`Super + Space`）中的_設定 > 安全性 > Secure Boot_，它會引導你完成設定，並在每次重新開機後重新開啟。如果該選單項目不在，代表 Secure Boot 不適用於這次安裝。下面的步驟是用手動方式做同一件事。在 MSI 主機板上，也請檢查[開啟 Secure Boot](#turn-on-secure-boot) 步驟 4 中的韌體預設值。

有幾個步驟會在你的 UEFI 設定中進行，那就是以前稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新開機進入該畫面。

### 開始之前

先了解你會放棄什麼：

- Secure Boot 開啟時，休眠無法運作。
- 某些較舊的快照無法還原。

然後檢查以下每一項：

- **Windows 有 BitLocker 嗎？** 在變更 UEFI 設定中的任何內容之前，請先[暫停 BitLocker](#windows-and-bitlocker)。
- **已更新到最新版嗎？** 執行 `omarchy update`，如果它要求你重新開機，就重新開機。
- **TPM 2.0 與 IOMMU 已開啟嗎？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，即你電腦中的安全晶片（通常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會限制裝置在記憶體中能存取的範圍（Intel VT-d 或 AMD-Vi）。
- **你可以清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須允許你這樣做。有些筆電，例如許多 Razer Blade，不允許，所以目前還無法使用 Secure Boot。
- **仍在使用 Limine 且磁碟是 MBR 嗎？** 在 Omarchy 能切換到 systemd-boot 以使用 Secure Boot 之前，存放你 EFI 系統分割區的磁碟必須使用 GPT。如果切換發現 MBR（`dos`），它會在進行任何變更之前停止。
- **使用哪個開機載入程式？** 執行 `omarchy boot backend`。如果它顯示 `limine`，你必須使用選單而不是下面的步驟，因為它會先將你的電腦移至 systemd-boot，也就是 Secure Boot 需要的開機載入程式。這需要重新開機兩次，而且無法復原。該移轉會刪除你的較舊快照，而且 Windows 可能會從開機選單中消失，所以在開始之前，請確保你電腦自身的開機選單能啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否已準備就緒。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它沒有輸出任何內容，你就準備好了。如果它回報問題，請修正它（請參閱[疑難排解](#troubleshooting)）並再次執行檢查。

2. 如果你已經設定了 Omarchy Secure Boot 並保留了其金鑰，或你用 `sbctl` 管理你的金鑰，請跳到步驟 3。如果你依賴其他自訂 Secure Boot 金鑰，請在此停下，並向管理那些金鑰的人確認。變更它們可能會讓另一個作業系統無法開機。否則，請用 `systemctl reboot --firmware-setup` 重新開機進入 UEFI 設定，並按照下方適用於你韌體的步驟進入 Setup Mode。儲存你的最終變更並啟動 Omarchy。

3. 回到 Omarchy 後，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，請用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在啟動 Omarchy 之前將 **Secure Boot** 設為 **Enabled**。在 **Clear All Secure Boot Keys** 之後第一次開機時，HP 韌體可能會清除一次新註冊的金鑰（即使直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不儲存變更直接離開，再重新註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他型號上，請正常重新開機。

4. 大多數電腦在這之後會自行開啟 Secure Boot。如果你的電腦沒有，請在 UEFI 設定中開啟它。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。

   在 MSI 主機板上，如果你的 UEFI 設定有 **Secure Boot Preset** 選項，請確保它設為 **Maximum Security**，即使 Secure Boot 已自動開啟也一樣。如果你在之前暫停了 BitLocker，請在恢復 BitLocker 之前做這件事。**Hardware/OS Compatibility** 預設值可能會允許未通過簽章檢查的開機元件。

5. 檢查它是否運作。每行都應該顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請啟動進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

使用適用於你韌體的步驟進入 Setup Mode。在其他品牌上，請選擇清除**所有** Secure Boot 金鑰的選項。僅在那些步驟要求時才選擇 **Restore Factory Keys**。請避免 **Reset All Keys** 與 **Reset BIOS Defaults**。選單名稱因型號而異，所以如果你找不到該選項，請查看你電腦的手冊。

| 品牌 | 在哪裡找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。讓 Custom Mode 保持開啟。在有 InsydeH2O _Security_ 選單的型號上（例如 XPS 13 DX13260），將 **Secure Boot** 設為 **Enabled**，**Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下啟用 **Custom Mode** 並將 **Delete all Keys** 設為 **YES**；接受重新開機時顯示的任何確認碼。請參閱[疑難排解](#troubleshooting)。如果之後在配備顯示卡的桌上型電腦上啟動畫面保持黑畫面，請將螢幕接到主機板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在某些型號上，**Reset to Setup Mode** 並不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > PK Options_：僅刪除 **Platform Key (PK)**。刪除 PK 時，讓 **Enforce Secure Boot** 保持原樣。避免 **Erase all Secure Boot Settings**，它可能會在受影響的韌體上讓 Linux 看不到 Secure Boot 狀態。如果你已經清除了金鑰，請關閉 **Enforce Secure Boot**，選擇 **Restore Secure Boot to Factory Settings**，然後儲存並啟動 Omarchy 一次。返回韌體刪除 PK，並讓 **Enforce Secure Boot** 保持關閉，直到 Omarchy 註冊其金鑰。註冊並重新開機後，如果 Secure Boot 仍保持關閉，請在 UEFI 中將 **Enforce Secure Boot** 重新開啟。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，當開機設定變更時，它可能會要求其復原金鑰。所以如果你也使用帶有 BitLocker 的 Windows，請在設定 Secure Boot 期間暫停它。（在此暫停就足夠了。將 Omarchy 安裝在 Windows 旁邊則不同：那種情況下，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，將你的 48 位數復原金鑰存放在這台電腦以外的地方。然後，在變更任何 UEFI 設定之前，在 Windows 中以系統管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備重新開啟 BitLocker 時，請從你電腦自身的開機選單啟動 Windows，並在系統管理員終端機中執行此命令。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你使用帶有 BitLocker 的 Windows，請先[暫停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入 UEFI 設定，並將 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy 後，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請啟動進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修正方式 |
|---|---|
| 檢查提到 DKMS 模組 | DKMS 模組是你電腦自行建置的驅動程式，而 Secure Boot 無法載入它們。移除它所指名的 `-dkms` 套件及其在 `/var/lib/dkms` 中的殘留資料夾，或將它換成 Omarchy 已簽署的版本，例如用 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽署的驅動程式要求 `linux-omarchy` 是你唯一的核心，而且不能被阻止更新。 |
| 找不到 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 現有的韌體金鑰可能正在阻擋註冊。如果你要用新金鑰設定，請按照[適用於你韌體的說明](#clearing-secure-boot-keys)進入 Setup Mode。 |
| 設定一直要求你清除金鑰，或 UEFI 僅提供 **Audit Mode** | 在受影響的 Dell 韌體上，請清除所有 Secure Boot 金鑰並在 UEFI 中選擇 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 韌體（_Security_ 分頁）上，將 **Secure Boot** 設為 **Enabled**，**Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下將 **Custom Mode** 設為 **Enabled** 並將 **Delete all Keys** 設為 **YES**，並接受重新開機時顯示的確認碼。韌體處於 Audit Mode 時，Secure Boot 強制執行會保持關閉。啟動 Omarchy 並開啟_設定 > 安全性 > Secure Boot_。如果有提供，請選擇 **Re-enroll Secure Boot keys**，然後確認 **Enable Secure Boot now?** 並按照精靈的重新開機指示操作。 |
| 重新開機後 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請將 **OS Type** 設為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status` 並對 `sbctl tracking` 行列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤點名核心，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它點名載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 原廠重設或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |
