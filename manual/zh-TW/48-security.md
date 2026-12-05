# 安全性

Omarchy 對安全性極為重視。這是一套讓你能在 _現實世界_ 中做 _真正的工作_ 的作業系統。就算遺失筆記型電腦，也不能演變成安全緊急事件。以下是我們的做法：

1. *磁碟全加密始終開啟*：這是保護你資料實體安全最重要的一步。如果你的電腦遺失或被竊，資料會使用標準 LUKS（Linux Unified Key Setup）完整加密。
2. *防火牆預設啟用*：所有連入流量預設都會被阻擋，只有少數例外：供 [LocalSend](https://localsend.org/) 使用的連接埠 53317；傳送到電腦自身解析器在 Docker bridge 位址（172.17.0.1）的 DNS 查詢，且接受自 Docker 分配給其容器的私人位址範圍；以及多點傳送 DNS（連接埠 5353），它能讓你網路上的印表機和其他裝置互相找到彼此，也會在那裡公告你的電腦名稱。在這些之外，防火牆還保留了 UFW 標準允許的 ping、從你的路由器取得位址（DHCP），以及 UPnP 探索。連 ssh 也會保持關閉，直到你透過 _設定 > 安全性 > SSHD_ 將它開啟為止；那會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟連接埠 22（並針對暴力破解做速率限制）。我們甚至使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定來鎖定 Docker 存取，防止你的容器不小心暴露到全世界。
3. *Arch 始終擁有最新更新*：Arch 是 Omarchy 所基於的底層發行版，是滾動式發行版。這表示任何套件中被發現並修補的安全漏洞，都能很快透過 `omarchy-update` 取得安裝。這樣你就始終在執行一切的最新、最安全版本。
4. *Omarchy 維護自己的套件和鏡像站*：Omarchy 預設只依賴 Arch 自己的 core/extra/multilib 套件庫（ARM 機器上是 Arch Linux ARM 的）以及它自己的 Omarchy Package Repository 來源的套件。你可以直接從 AUR 安裝軟體，但基礎安裝不會這麼做——只有少數選擇性安裝，例如第三方瀏覽器，才會從 AUR 拉取。
5. *Cloudflare 保護我們免受 DDoS*：Omarchy 的發行基礎設施——ISO、Omarchy 套件、Arch 鏡像站——都受到 Cloudflare 強大的 DDoS 盾保護，並託管在他們的 CDN 上。這提供了卓越的可用性。

## 變更你的密碼

在有加密的安裝上，你有兩個密碼：一個是在開機時解鎖磁碟機的，另一個是你登入和用 `sudo` 時用的。設定程序會讓它們相同。Omarchy 選單中的 _更新 > 密碼_ 會同時變更兩者，讓它們保持相同：它會要求目前的磁碟機密碼，接著是新的密碼，先變更磁碟機的，再將你的登入密碼設定為相符的。沒有磁碟機加密時，它只會變更你的登入密碼。如果變更中途被中斷，再次執行 _更新 > 密碼_：它會要求現在能解鎖磁碟機的密碼，完成變更，並將你的登入密碼設定為那個密碼。若要變更另一個加密磁碟機的密碼，在終端機中執行 `omarchy-drive-password`。

## 將你用過的機器交給他人

如果你要把機器交給別人，不需要重新安裝。執行 Omarchy 選單中的 _移除 > 恢復原廠設定_，輸入 `reset` 確認，如果有要求就輸入你的磁碟機加密密碼，然後重新開機。那會清除每一個使用者帳號和 `/home` 中的一切，丟棄你自安裝以來所做的所有套件和系統變更，並清除機器的身分——網路連線、主機金鑰，全部清除。重新啟動後會出現的是第一次開機時的設定精靈，準備好讓新擁有者輸入他們自己的名稱和密碼，那也會在磁碟機有加密時解鎖它。

它的運作方式是還原安裝程式所拍下的基線快照，所以只適用於從 Omarchy ISO 安裝的機器。而在沒有加密安裝的磁碟機上，如舊版安裝程式所允許的，重設是刪除而不是安全抹除，所以如果資料很敏感，改做全新安裝。如果你已開啟 Secure Boot，在重設之前，[先將它關閉](#turn-off-secure-boot)。已為了 Secure Boot 移到 systemd-boot 的機器，會回到它原本的開機載入器，所以它的下一位擁有者會從頭開始設定 Secure Boot。

## 免密碼 sudo

有時候你希望 `sudo` 不要再詢問，最常見的是當 AI agent 正在為你做一長段系統工作時。_設定 > 安全性 > 免密碼 Sudo_ 會詢問允許存取多久：**15 分鐘**、**1 小時**、**1 天**，或**永久**。存取啟用期間，選單列其他指標旁邊會出現一個紅色警告圖示。按一下它，或再次執行該指令，就能關閉存取。你也可以用 `omarchy-sudo-passwordless 30` 傳入你自己的分鐘數（從 1 到 1440），或使用 `omarchy-sudo-passwordless permanent`。

定時存取會自動到期，包括在暫停跨越期限後恢復時立即到期。重新啟動電腦會提早結束它。永久存取在重新開機後依然有效，並保持啟用，直到你將它停用為止。

更新或移除 Omarchy 的 settings 套件，會在任何暫時授權的到期支援變更之前結束它。如果該指令報告授權或清理錯誤，先解決它再嘗試啟用另一項授權；錯誤並不表示免密碼存取未啟用。

對這一點要看清楚：它開啟時，任何以你的使用者身分執行的東西，都可以在不被詢問的情況下以 root 身分做任何事。這正是它的全部目的，也是它的全部風險。

## 免密碼登入

有些機器必須在沒有人在場輸入磁碟密碼的情況下啟動：遠端機器、家用伺服器，或你已交給一個 agent 的機器。_設定 > 安全性 > 免密碼登入_ 會把一把能解鎖磁碟的金鑰放進開機映像中，讓機器直接開機進入你的桌面，適用於**下一次開機**、**接下來 3 次開機**，或**永遠**。從睡眠中喚醒時也不會再要求你的密碼。再次執行它就能關閉，那會從磁碟中移除金鑰。

它開啟時，加密不再保護機器免受取得它的人的侵害：金鑰跟著它走。只在你需要的那段時間內開啟它。

## Secure Boot

Secure Boot 讓你的電腦在啟動開機載入器和核心之前，檢查它們是否已簽署。有些遊戲需要它，例如 [Fortnite](26-gaming.md#fortnite)。它在大多數 Intel 和 AMD PC 上都能運作。它不適用於 ARM 機器（RTX Spark 筆記型電腦、DGX Spark、Snapdragon 筆記型電腦、Raspberry Pi）、Mac、Steam Deck，或 HP ZBook Ultra G3a 16。ZBook 需要一個與 Secure Boot 衝突的睡眠因應措施。

### 開始之前

- 如果你也將 Windows 與 BitLocker 一起使用，在變更 UEFI 設定中的任何東西之前，[先暫停 BitLocker](#windows-and-bitlocker)。
- 執行 `omarchy update`，如果它要求你重新開機，就照做。
- 在你的 UEFI 設定中，開啟 **TPM 2.0**（常稱為 Intel PTT 或 AMD fTPM）和 **IOMMU**（Intel VT-d 或 AMD-Vi）。
- 你的 UEFI 設定必須讓你能清除 Secure Boot 金鑰。有些筆記型電腦，例如許多 Razer Blade，不行，也就還不能使用 Secure Boot。
- 最簡單的方法是 Omarchy 選單中的 _設定 > 安全性 > Secure Boot_（`Super + Space`），它會引導你完成下面的一切，並在每次重新開機後重新開啟。如果那個選單項目不在那裡，表示 Secure Boot 在這次安裝上不適用。
- 先執行 `omarchy-boot-backend`。如果它顯示 `limine`，你必須使用選單，因為它會先把你的電腦移到 systemd-boot，也就是 Secure Boot 需要的開機載入器。那需要重新開機兩次，而且無法復原。這個移動會刪除你較舊的快照，而且 Windows 可能會從開機選單中消失，所以在你開始之前，確保你電腦自己的開機選單能啟動 Windows。
- Secure Boot 開啟時，休眠無法運作，而且有些較舊的快照無法還原。

### 開啟 Secure Boot

1. 檢查你的電腦是否準備好了。

   ```bash
   sudo omarchy boot secure --check
   ```

   如果它什麼都不印，表示你準備好了。如果它報告問題，修復它（見[疑難排解](#troubleshooting)），然後再次執行檢查。

2. 如果你已經設定過 Omarchy Secure Boot 並保留了它的金鑰，或你用 `sbctl` 管理你的金鑰，跳到步驟 3。如果你依賴其他自訂 Secure Boot 金鑰，停在這裡，並與管理那些金鑰的人確認。清除它們可能會讓另一個作業系統無法開機。否則，用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，如下表所示清除所有 Secure Boot 金鑰，然後儲存並離開。

3. 回到 Omarchy，開啟 Secure Boot 並重新開機：

   ```bash
   sudo omarchy boot secure enable
   ```

4. 大多數電腦在這之後會自行開啟 Secure Boot。如果你的沒有，在你的 UEFI 設定中開啟它。在 ASUS 主機板上，也將 **OS Type** 設定為 **Windows UEFI Mode**。

5. 檢查它是否運作。每一行都應顯示 `PASS`：

   ```bash
   sudo omarchy boot secure status
   ```

6. 如果你暫停了 BitLocker，開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 清除 Secure Boot 金鑰

選擇能清除**所有**金鑰的選項。不要選擇 **Restore Factory Keys**、**Reset All Keys**，或 **Reset BIOS Defaults**。選單名稱因型號而異，所以如果你找不到，查一下你電腦的手冊。

| 品牌 | 在哪裡找到 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：啟用 **Custom Mode**，然後 **Delete All Keys**。保持 Custom Mode 開啟。如果之後桌機在啟動時畫面保持黑屏且有顯示卡，將螢幕接到主機板上。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。在有些型號上，**Reset to Setup Mode** 不會清除全部。 |
| **ASUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，關閉 **Provision Factory Default Keys**，然後 _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，然後 _Key Management > Reset to Setup Mode_。如果它提供 **Reset without saving**，回答否。 |
| **ASRock** | _Security > Secure Boot_：將 **Secure Boot Mode** 設定為 **Custom**，然後 _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_：**Clear All Secure Boot Keys**，然後在重新開機時確認。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。保持 **Enforce Secure Boot** 開啟。 |

### Windows and BitLocker

如果你也將 Windows 與 BitLocker 一起使用，將你的 48 位數復原金鑰儲存在這台電腦以外的地方。在變更任何 UEFI 設定之前，在 Windows 中以管理員身分開啟終端機並執行：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

當你準備好重新開啟 BitLocker 時，從你電腦自己的開機選單啟動 Windows，並在管理員終端機中執行這個。

```powershell
manage-bde -protectors -enable C:
```

### 關閉 Secure Boot

1. 如果你將 Windows 與 BitLocker 一起使用，[先暫停它](#windows-and-bitlocker)。
2. 用 `systemctl reboot --firmware-setup` 重新開機進入你的 UEFI 設定，並將 **Secure Boot** 設定為 **Disabled**。
3. 回到 Omarchy，執行：

   ```bash
   sudo omarchy boot secure disable
   ```

4. 如果你暫停了 BitLocker，開機進入 Windows 並[將它重新開啟](#windows-and-bitlocker)。

### 疑難排解

| 問題 | 修復 |
|---|---|
| 檢查提到 DKMS 模組 | Secure Boot 無法載入你的電腦自己建置的驅動程式。移除它命名的 `-dkms` 套件及其在 `/var/lib/dkms` 中遺留的資料夾，或用 Omarchy 的已簽署版本取代它，例如將 `nvidia-open-dkms` 換成 `linux-omarchy-nvidia-open`。對於 Xbox 控制器，執行 `omarchy install gaming xbox-controllers`。已簽署驅動程式需要 `linux-omarchy` 是你唯一的核心，而且不要被擋住更新。 |
| TPM 2.0 不見了 | 在你的 UEFI 設定中開啟 **TPM 2.0**（Intel PTT 或 AMD fTPM）。如果有 PCR bank 設定，選擇 **SHA-256**。 |
| IOMMU 無法使用 | 在你的 UEFI 設定中開啟 **Intel VT-d** 或 **AMD-Vi**。 |
| `iommu.passthrough=0 missing or overridden` | 執行 `sudo omarchy-boot-rebuild` 並重新開機。 |
| 註冊期間出現 `immutable` 金鑰錯誤 | 你的韌體可能只清除了一把金鑰。如果你要用新金鑰設定，使用能清除**所有** Secure Boot 金鑰的選項。 |
| 重新開機後 `SecureBoot=0` | 在你的 UEFI 設定中開啟 **Secure Boot**。在 ASUS 主機板上，也將 **OS Type** 設定為 **Windows UEFI Mode**。 |
| 出現 `extra signature` 錯誤 | 另一個工具，例如 `sbctl sign`，重新簽署了 Omarchy 的開機檔案。執行 `sudo omarchy boot secure status`，並對 `sbctl tracking` 行上列出的每一個路徑使用 `sudo sbctl remove-file <path>`。如果錯誤命名的是核心，用 `sudo pacman -S linux-omarchy` 重新安裝它。如果它命名的是載入器，執行 `sudo pacman -S systemd-boot-omarchy-signed`。然後執行 `sudo omarchy-boot-rebuild`。不要在 Omarchy 的檔案上使用 `sbctl sign`。 |
| 恢復原廠設定或快照還原拒絕執行 | 先[關閉 Secure Boot](#turn-off-secure-boot)。 |

## 簽署金鑰

所有 ISO 簽署和 Omarchy 套件庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571`（[在 openpgp.org 驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` 套件也包含這個，並將用於無縫地推出任何可能的更新。

你可以為任何 ISO 發行版找到簽署，方法是在其 URL 後加上 `.sig`，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`，或 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中國版的 ISO 以 `omarchy-cn` 開頭，而不是這樣，例如 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。
