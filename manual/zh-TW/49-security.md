# 安全性

Omarchy 極度重視安全性。這套作業系統就是要讓你能在_真實世界_中做_真正的工作_，就算弄丟筆電，也不會演變成資安緊急事故。開箱即用，你什麼都不用設定：

- **目前的 Omarchy ISO 會加密你的系統與檔案。** 它使用 LUKS，也就是 Linux 的標準磁碟加密。你的磁碟密碼會在電腦遺失或遭竊時保護你的檔案。較舊的安裝可能當初並未設定加密。
- **防火牆已開啟。** 所有連入流量都會被封鎖，只保留家用網路需要的那一點點。請參閱[防火牆](#the-firewall)。
- **資安修復來得很快。** Omarchy 所基於的發行版 Arch 是滾動式發行版，所以任何漏洞只要一完成打包，修復就立刻可用。執行 `omarchy update`，你就有了。
- **你的軟體來自一份簡短的來源清單。** 請參閱[你的軟體從哪裡來](#where-your-software-comes-from)。

本章其餘內容是你可以變更的部分：你的密碼、機器何時向你要求密碼、如何把機器交給別人，以及 Secure Boot。指紋與 FIDO2 登入請參閱[硬體驗證](38-hardware-authentication.md)。

## 變更你的密碼

加密安裝有兩個密碼：一個在開機時解除磁碟鎖定，另一個用於登入和 `sudo`。設定程序會讓兩者相同，而 Omarchy 選單（`Super + Space`）中的_更新 > 密碼_會同時變更兩者，讓它們保持相同。它會先要求目前的磁碟密碼，再要求新密碼，先變更磁碟的密碼，然後把你的登入密碼設為相同。

- 在沒有磁碟加密的機器上，它只會變更你的登入密碼。
- 如果變更被中斷，請再次執行_更新 > 密碼_。它會要求目前能解除磁碟鎖定的密碼，完成變更，並把你的登入密碼設為它。
- 若要變更另一個加密磁碟的密碼，請在終端機中執行 `omarchy drive password`。

## 免密碼 sudo

有時你會想讓 `sudo` 不再詢問，最常見的情況是 AI agent 正在長時間為你做系統工作。_設定 > 安全性 > 免密碼 Sudo_ 會開啟這項功能，而且它會持續開啟，重新開機後也一樣，直到你把它關閉為止。整個期間，頂欄其他指示器旁邊都會有一個紅色警告圖示。點擊它，或再次執行該命令，就能關閉免密碼 sudo。從終端機執行則是 `omarchy security passwordless sudo`。

如果命令回報授權或清理錯誤，請先解決它再試一次：出現錯誤不代表免密碼 sudo 已關閉。

對這件事要看清楚：開啟期間，任何以你的使用者身分執行的程式，都能不經詢問就以 root 身分做任何事。這正是它的目的，也是它的全部風險。

## 磁碟鎖定

在有 TPM 2.0 安全晶片的電腦上，_設定 > 安全性 > 磁碟鎖定_會把你的加密磁碟綁定到這台電腦。你在啟動時仍輸入相同的磁碟密碼，但它只能與晶片搭配使用，所以有人把磁碟拆出來，或複製它，也無法只靠密碼開啟它。新安裝通常會在電腦支援時自行開啟這項功能，但你自己準備的加密磁碟則會保持關閉。

開啟時會給你一把復原金鑰，除非磁碟已經有一把。把它存進你的密碼管理器：如果晶片日後被重設或更換，它能開啟磁碟。再次選擇磁碟鎖定即可關閉它；在把磁碟移到另一台電腦或更換主機板之前，你應該這樣做。在終端機中，`omarchy security tpm` 做的是同一件事。

## 免密碼登入

有些機器啟動時不能有人在旁邊輸入磁碟密碼：遠端機器、家用伺服器，或你已交給 agent 的機器。_設定 > 安全性 > 免密碼登入_會把一把能解除磁碟鎖定的金鑰放進開機映像檔，所以機器會直接開機進入你的桌面。從睡眠喚醒時也不再向你要求密碼。它會持續開啟，頂欄會有紅色警告圖示，直到你點擊該圖示或再次執行它來關閉為止；關閉時會從磁碟移除該金鑰。

開啟期間，加密不再能保護機器抵擋拿到它的人：金鑰就跟著機器一起走。只在你需要的那段時間開啟它。（這類機器的無人值守安裝，請參閱[無人值守安裝](06-unattended-installs.md)。）

## SSH 金鑰

每台有 TPM 的電腦，也就是 2016 年以來大多數筆電內建的安全晶片，都能有一把屬於自己的 SSH 金鑰，並綁定到該晶片。任何祕密都不會在你的電腦之間複製，弄丟一台筆電就只需要移除一把金鑰。執行 `omarchy security ssh key` 來查看這台電腦的公開金鑰。第一次執行時，它會建立一把。

這把金鑰不需要密碼或提示就能運作，而且它的檔案在任何其他機器上都沒用，所以無法被複製出去在別處使用。在這台電腦上以你的身分執行的程式，在它執行期間仍能使用它。TPM 金鑰是 ECDSA，不是 Ed25519，GitHub 和 OpenSSH 都接受。

沒有 TPM 的電腦，例如 Apple Silicon Mac，不會從 Omarchy 取得金鑰。請自備一把，並加上密碼。

若要在你的電腦之間使用這把金鑰，請用 `gh auth login` 登入，讓 SSH 選單顯示 Publish 和 Revoke。

1. 在每台電腦上選擇_設定 > 安全性 > SSH > 將 SSH 金鑰發佈到 GitHub_，或執行 `omarchy security ssh publish`。如果還沒有金鑰，它會建立一把，複製它，並開啟 GitHub 新增金鑰的頁面。用電腦的名稱為它命名，這樣你才能分辨它們。這也是讓你能透過 SSH 執行 `git push` 的關鍵。
2. 在你想登入的電腦上，選擇_設定 > 安全性 > SSH > 允許 SSH 登入_，並選擇從 GitHub 抓取你的金鑰。
3. 當你新增或淘汰一台電腦時，在你登入的那些電腦上選擇_設定 > 安全性 > SSH > 從 GitHub 同步 SSH 金鑰_（或執行 `omarchy security ssh sync`）。它會加入自上次以來發佈的金鑰，並移除你已從 GitHub 刪除的金鑰。你手動加入的金鑰不會被動到。每個帳戶都釘選到它的 GitHub 帳戶 ID，所以如果日後有人接管了你的使用者名稱，同步會拒絕執行，而不是讓他們的金鑰進來。你更名自己的帳戶後，請用新名稱同步一次。

若要淘汰一台電腦，或切斷你弄丟的那一台，請選擇_設定 > 安全性 > SSH > 在 GitHub 上撤銷 SSH 金鑰_（或執行 `omarchy security ssh revoke`）。它會開啟 GitHub 上你的金鑰頁面，並顯示這台電腦的指紋，讓你能刪掉正確的那一把，然後依步驟 3 同步。如果你刪掉 GitHub 帳戶上的最後一把金鑰，同步會拒絕執行，而不是把你鎖在門外，所以請手動從 `~/.ssh/authorized_keys` 移除它的 `github:` 行。

如果已同步帳戶上的每把金鑰在本地都已有 SSH 限制，同步會把它的 GitHub 帳戶 ID 記錄在 `~/.ssh/authorized_keys` 的 `# omarchy-ssh-sync` 註解中。移除該註解即可停止同步，同時保留你受限制的金鑰。

GitHub 會移除一年未曾與它一起使用的金鑰。一台只用來登入你其他電腦的電腦會這樣掉出去，下一次同步就會移除它的存取權。

## SSH 代理程式

在有 TPM 的電腦上，Omarchy 開箱即會執行一個 SSH 代理程式：TPM 代理程式，它持有這台電腦的金鑰。你用 `ssh-add` 加入的其他金鑰會接著放到它後面的 OpenSSH 自有代理程式，所以一個代理程式就能同時服務兩者，而且你每次登入只需輸入一次金鑰的密碼。

如果你先前設定過較舊的 gcr 代理程式，Omarchy 沒有動它。選擇_設定 > 安全性 > SSH > 將 SSH 切換到 TPM_ 來遷移，然後登出再登入。它會建立這台電腦的金鑰，而且如果 `~/.ssh/config` 把 ssh 送往 gcr，它會把該行指向 TPM 代理程式，並把舊檔案保留為 `~/.ssh/config.bak`。每次登入後，請執行 `ssh-add path/to/private-key` 來解除一把 gcr 過去會從你的鑰匙圈解除鎖定的金鑰。

如果你用 1Password 處理 SSH，它的 `~/.ssh/config` 中的 `IdentityAgent` 行會把 ssh 送過這台電腦的金鑰，而 `omarchy security ssh key` 會告訴你這件事。移除該行即可使用 TPM 金鑰，或兩者都保留：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` 會示範如何讓 TPM 代理程式也能取用 1Password 的金鑰。

## 防火牆

防火牆預設開啟，並封鎖所有連入流量，只有少數例外：

| 允許連入 | 原因 |
| --- | --- |
| 連接埠 53317 | [LocalSend](https://localsend.org/) 檔案分享 |
| 群播 DNS（連接埠 5353） | 讓印表機與你網路上的其他裝置能互相找到彼此。它也會在那裡廣播你的電腦名稱。 |
| Ping、DHCP 與 UPnP 探索 | UFW 的標準允許項目，包括從你的路由器取得位址 |
| 來自 Docker 容器的 DNS 查詢 | 僅在 Docker 橋接位址 (172.17.0.1) 接受，那是電腦自己的解析器，來源為 Docker 給其容器的私人位址範圍 |

還有兩件你可能以為會開放的事被鎖住了：

- **SSH 已關閉**，直到你透過_設定 > 安全性 > SSH > 允許 SSH 登入_開啟它為止；它會授權你的 SSH 金鑰，關閉密碼登入，然後才開啟連接埠 22（且有速率限制以防暴力破解）。同一選單中的_停止 SSH 登入_會再次關閉它。
- **Docker 無法意外對全世界開啟連接埠。** Omarchy 使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定，讓你的容器不被暴露出去。

## 你的軟體從哪裡來

預設情況下，Omarchy 只依賴來自 Arch 自己的 core/extra/multilib 儲存庫（ARM 機器上是 Arch Linux ARM 的）以及它自己的 Omarchy Package Repository 的套件。你可以從 AUR 安裝軟體，但基本安裝不會。只有少數選擇性安裝，例如第三方瀏覽器，會從 AUR 拉取。

Omarchy 的發行基礎設施（ISO、Omarchy 套件、Arch 鏡像）託管在 Cloudflare 的 CDN 上，在其 DDoS 防護之後，讓它保持可用。所有東西都經過簽署，請參閱[簽署金鑰](#signing-keys)。

## 把你用過的機器交給別人

如果你要把機器交給別人，你不必重新安裝它。在 Omarchy 選單中執行_移除 > 恢復原廠設定_，輸入 `reset` 確認，如有要求就輸入你的磁碟加密密碼，然後重新開機。

這會抹除每個使用者帳戶以及 `/home` 中的一切，丟掉你自安裝以來所做的所有套件與系統變更，並清除機器的身分：網路連線、主機金鑰等等，全部清除。重新開起來的會是第一次開機時的設定精靈，準備讓新主人輸入他們自己的名稱和密碼；如果磁碟有加密，這也會解除它的鎖定。

先知道三件事：

- 它是透過還原安裝程式所拍的基準[快照](48-system-snapshots.md)來運作，所以只適用於從 Omarchy ISO 安裝的機器。
- 恢復原廠設定不是安全抹除。在未加密的磁碟上，它會刪除你的檔案；在加密的磁碟上，它會變更密碼，但不會重新加密曾經在那裡的內容。如果資料敏感，請在重新安裝並交出機器之前，使用磁碟製造商的安全抹除程序。
- 如果你開啟了 Secure Boot，請在重設前[將它關閉](#turn-off-secure-boot)。已為了 Secure Boot 移到 systemd-boot 的機器會回到它原本的開機載入程式，所以下一位主人會從頭設定 Secure Boot。

## 簽署金鑰

每個 Omarchy ISO 與套件都經過簽署，所以你可以檢查你下載的內容是否為 Omarchy 所發佈。所有 ISO 簽章與 Omarchy 儲存庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含它，而且未來任何金鑰變更都是透過它送達你的機器。

你可以為任何 ISO 發行版找到簽章，只要在它的 URL 後加上 `.sig`，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 則改以 `omarchy-cn` 開頭，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot 會讓你的電腦在啟動開機載入程式（啟動 Omarchy 的小程式）和核心之前，檢查它們是否經過簽署，所以任何被竄改的東西都無法在開機時載入。日常使用不需要它，但有些遊戲需要，例如 [Fortnite](23-gaming.md#fortnite)。

它可在大多數 Intel 和 AMD PC 上運作，也可在具備 TPM 2.0、ARM SMMU 和已簽署 ARM64 核心（`linux-omarchy-efi-signed`，例如受支援的 Snapdragon 筆電）的 UEFI ARM64 機器上運作。它不適用於 Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16，或沒有 TPM 2.0 或 UEFI Secure Boot 金鑰管理的 ARM 機器。ZBook 需要一個睡眠因應措施，而它與 Secure Boot 衝突。

最簡單的設定方式是 Omarchy 選單（`Super + Space`）中的_設定 > 安全性 > Secure Boot_，它會引導你完成設定，並在每次重新開機後重新開啟。如果該選單項目不在，代表這次安裝無法使用 Secure Boot。以下步驟是用手做的同一件事。在 MSI 主機板上，也請檢查[開啟 Secure Boot](#turn-on-secure-boot)步驟 4 中的韌體預設。

有幾個步驟會在你的 UEFI 設定中進行，那是過去稱為 BIOS 的韌體設定畫面。`systemctl reboot --firmware-setup` 會直接重新開機進入它。

### 開始之前

先知道你會放棄什麼：

- Secure Boot 開啟時，休眠無法運作。
- 有些較舊的快照無法還原。

然後逐一檢查這些：

- **Windows 有 BitLocker 嗎？** 在變更 UEFI 設定中的任何東西之前，先[暫停 BitLocker](#windows-and-bitlocker)。
- **已更新到最新嗎？** 執行 `omarchy update`，如果它要求你重新開機，就照做。
- **TPM 2.0 與 IOMMU 已開啟嗎？** 在你的 UEFI 設定中，開啟 **TPM 2.0**，也就是你電腦中的安全晶片（常稱為 Intel PTT 或 AMD fTPM），以及 **IOMMU**，它會圍住裝置在記憶體中能觸及的範圍（Intel VT-d 或 AMD-Vi）。
- **你能清除 Secure Boot 金鑰嗎？** 你的 UEFI 設定必須允許你這樣做。有些筆電，例如許多 Razer Blade，不允許，所以還不能使用 Secure Boot。
- **仍在使用 Limine 且磁碟是 MBR 嗎？** 在 Omarchy 能為 Secure Boot 切換到 systemd-boot 之前，存放你 EFI 系統分割區的磁碟必須使用 GPT。如果它發現 MBR（`dos`），切換會在做出任何變更之前停止。
- **用的是哪個開機載入程式？** 執行 `omarchy boot backend`。如果它顯示 `limine`，你必須使用選單而不是以下步驟，因為它會先把你的電腦移到 systemd-boot，也就是 Secure Boot 需要的開機載入程式。這需要重新開機兩次，而且無法復原。這個移動會刪除你較舊的快照，而且 Windows 可能會從開機選單掉出去，所以開始前請確認你的電腦自有開機選單能啟動 Windows。

### 開啟 Secure Boot

1. 檢查你的電腦是否已準備好。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什麼都不印，你就準備好了。如果它回報問題，請修復它（參閱[疑難排解](#troubleshooting)）並再次執行檢查。

2. 如果你已經設定過 Omarchy Secure Boot 並保留了它的金鑰，或你用 `sbctl` 管理你的金鑰，請跳到步驟 3。如果你依賴其他自訂 Secure Boot 金鑰，請停在這裡，並向管理那些金鑰的人確認。清除它們可能會讓另一個作業系統無法開機。否則，用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，如下表所示清除所有 Secure Boot 金鑰，然後儲存並離開。

3. 回到 Omarchy，註冊 Secure Boot 金鑰：

   ```bash
   sudo omarchy boot secure enable
   ```

   在 Snapdragon X2 HP OmniBook Ultra 14 上，用 `systemctl reboot --firmware-setup` 直接重新開機進入 UEFI 設定，並在開機進入 Omarchy 之前把 **Secure Boot** 設為 **Enabled**。在 **Clear All Secure Boot Keys** 之後的第一次開機，HP 韌體可能會抹除新註冊的金鑰一次（即使直接進入 UEFI 也一樣）；如果 UEFI 仍顯示 **Platform Key: Not Enrolled**，請不儲存地離開，再重新註冊一次，然後在 UEFI 中啟用 **Secure Boot**。在其他型號上，正常重新開機即可。

4. 大多數電腦在此之後會自行開啟 Secure Boot。如果你的沒有，請在你的 UEFI 設定中開啟它。在 ASUS 主機板上，也請把 **OS Type** 設為 **Windows UEFI Mode**。

   在 MSI 主機板上，如果你的 UEFI 設定有 **Secure Boot Preset** 選項，請確保它設為 **Maximum Security**，即使 Secure Boot 已自動開啟也一樣。如果你在暫停 BitLocker，請在恢復它之前做這件事。**Hardware/OS Compatibility** 預設可能會允許未通過簽章檢查的開機元件。

5. 檢查它是否運作。每一行都應該顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，請開機進入 Windows 並[把它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

選擇會清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys** 或 **Reset BIOS Defaults**。選單名稱因型號而異，所以如果你找不到，請查閱你的電腦手冊。

| 品牌 | 在哪裡找 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。保持 Custom Mode 開啟。在有 InsydeH2O _Security_ 選單的型號上（例如 XPS 13 DX13260），把 **Secure Boot** 設為 **Enabled**，**Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下啟用 **Custom Mode** 並把 **Delete all Keys** 設為 **YES**；接受重新開機時顯示的任何確認碼。請參閱[疑難排解](#troubleshooting)。如果之後在有顯示卡的桌機上啟動時畫面一直是黑的，請把螢幕接到主機板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在部分型號上，**Reset to Setup Mode** 不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：把 **Secure Boot Mode** 設為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：把 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，請回答否。 |
| **ASRock** | _Security > Secure Boot_：把 **Secure Boot Mode** 設為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（或 OmniBook 上的 _Boot Options_）：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 開啟。 |

### Windows 與 BitLocker

BitLocker 是 Windows 的磁碟加密，而且當開機設定變更時，它可能會要求它的復原金鑰。所以如果你也使用有 BitLocker 的 Windows，請在設定 Secure Boot 期間暫停它。（在這裡暫停就夠了。把 Omarchy 安裝在 Windows 旁邊不一樣：那種情況下，BitLocker 必須[完全關閉](04-dual-boot-install.md#bitlocker)。）

首先，把你的 48 位數復原金鑰存到這台電腦以外的地方。然後，在變更任何 UEFI 設定之前，在 Windows 中以管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備把 BitLocker 重新開啟時，從你電腦自有的開機選單啟動 Windows，並在管理員終端機中執行這個。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你使用有 BitLocker 的 Windows，請先[暫停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並把 **Secure Boot** 設為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，請開機進入 Windows 並[把它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 解決方法 |
|---|---|
| 檢查提到 DKMS 模組 | DKMS 模組是你的電腦自己編譯的驅動程式，而 Secure Boot 無法載入那些。移除它點名的 `-dkms` 套件以及它在 `/var/lib/dkms` 中留下的資料夾，或換成 Omarchy 的已簽署版本，例如用 `linux-omarchy-nvidia-open` 取代 `nvidia-open-dkms`。對於 Xbox 控制器，請執行 `omarchy install gaming xbox-controllers`。已簽署的驅動程式需要 `linux-omarchy` 是你唯一的核心，而且沒有被擋住不讓它更新。 |
| 缺少 TPM 2.0 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，請選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy boot rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了一把金鑰。如果你正在用新金鑰設定，請使用會清除**所有** Secure Boot 金鑰的選項。 |
| 設定一直要求你清除金鑰，或 UEFI 只提供 **Audit Mode** | 在受影響的 Dell 韌體上，清除所有 Secure Boot 金鑰並在 UEFI 中選擇 **Audit Mode**。在 XPS 13 DX13260 InsydeH2O 韌體（_Security_ 分頁）上，把 **Secure Boot** 設為 **Enabled**，**Select Secure Mode** 設為 **Audit Mode**，然後在 _Expert Key Management_ 下把 **Custom Mode** 設為 **Enabled** 並把 **Delete all Keys** 設為 **YES**，並接受重新開機時顯示的確認碼。韌體處於 Audit Mode 時，Secure Boot 強制執行會保持關閉。開機進入 Omarchy 並開啟_設定 > 安全性 > Secure Boot_。如果有提供，請選擇 **Re-enroll Secure Boot keys**，然後確認 **Enable Secure Boot now?** 並依照精靈的重新開機指示進行。 |
| 重新開機後 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也請把 **OS Type** 設為 **Windows UEFI Mode**。 |
| `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 行列出的每個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤點名核心，請用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它點名載入程式，請執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy boot rebuild`。不要對 Omarchy 的檔案使用 `sbctl sign`。 |
| 恢復原廠設定或快照還原拒絕執行 | 請先[關閉 Secure Boot](#turn-off-secure-boot)。 |
