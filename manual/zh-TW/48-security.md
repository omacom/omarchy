# 安全性

Omarchy 對安全性極為重視。這是一個設計來讓你在_現實世界_裡做_真正的工作_的作業系統。弄丟一台筆電不應該演變成安全緊急事件。以下是我們的做法：

1. *全磁碟加密永遠開啟*：這是保護資料實體安全最重要的一步。如果你的電腦遺失或被偷，資料會使用標準的 LUKS (Linux Unified Key Setup) 完整加密。
2. *防火牆預設啟用*：預設阻擋所有連入流量，只有少數例外：供 [LocalSend](https://localsend.org/) 使用的連接埠 53317；傳送至電腦自身解析器的 DNS 查詢，位於 Docker bridge 位址 (172.17.0.1)，且接受來自 Docker 提供給其容器的私人位址範圍；以及多點傳送 DNS (連接埠 5353)，它讓你網路上的印表機與其他裝置能互相找到彼此，也會在此公布你電腦的名稱。在這些之外，防火牆保留 UFW 對於 ping、從你的路由器取得位址 (DHCP)，以及 UPnP 探索的標準允許規則。甚至連 ssh 也會保持關閉，直到你透過 _設定 > 安全性 > SSHD_ 開啟為止；它會授權你的 SSH 金鑰、關閉密碼登入，然後才開啟連接埠 22 (並針對暴力破解設定速率限制)。我們甚至使用 [ufw-docker](https://github.com/chaifeng/ufw-docker) 設定鎖定 Docker 存取，避免你的容器意外暴露在外。
3. *Arch 永遠擁有最新更新*：Arch 是 Omarchy 所基於的底層發行版，是一個滾動式發行版。這表示，在任何套件中發現並修補的任何安全性漏洞，都能很快透過 `omarchy-update` 安裝。你因此永遠都在執行一切的最新、最安全版本。
4. *Omarchy 維護自己的套件與鏡像站*：Omarchy 預設只依賴 Arch 自己的 core/extra/multilib 儲存庫 (在 ARM 機器上則是 Arch Linux ARM 的儲存庫) 以及它自己的 Omarchy Package Repository 的套件。你可以直接從 AUR 安裝軟體，但基礎安裝不會這麼做——只有少數選擇性安裝，例如第三方瀏覽器，才會從 AUR 拉取。
5. *Cloudflare 保護我們免受 DDoS 攻擊*：Omarchy 的散布基礎設施——ISO、Omarchy 套件、Arch 鏡像站——都受到 Cloudflare 強大的 DDoS 防護保護，並託管在他們的 CDN 上。這提供了卓越的可用性。

## 變更你的密碼

在加密安裝上你有兩個密碼：一個在開機時解鎖磁碟，另一個用來登入和執行 `sudo`。初始設定會將它們設為相同。Omarchy 選單中的 _更新 > 密碼_ 會同時變更兩者，讓它們保持相同：它會詢問目前的磁碟密碼，接著詢問新密碼，先變更磁碟的密碼，然後將你的登入密碼設為與之相符。沒有磁碟加密時，它只會變更你的登入密碼。如果變更中途被中斷，請再次執行 _更新 > 密碼_：它會詢問現在能解鎖磁碟的密碼，完成變更，並將你的登入密碼設為該密碼。若要變更另一個加密磁碟的密碼，請在終端機執行 `omarchy-drive-password`。

## 將你已使用過的機器轉交他人

如果你要將你的機器交給其他人，你不必重新安裝它。執行 Omarchy 選單中的 _移除 > 恢復原廠設定_，輸入 `reset` 以確認，若有要求就輸入你的磁碟加密密碼，然後重新開機。這會清除每一個使用者帳號以及 `/home` 中的所有內容，丟棄你自安裝以來所做的所有套件與系統變更，並清除機器的身分識別資訊——網路連線、host keys，全部清掉。重新啟動後出現的，是首次開機時的設定精靈，已準備好讓新擁有者輸入自己的名稱與密碼；若磁碟有加密，該密碼也會解鎖磁碟。

它透過還原安裝程式所建立的基準快照來運作，因此僅適用於自 Omarchy ISO 安裝的機器。而在未加密安裝的磁碟上，如舊版安裝程式所允許的，重置是刪除而非安全抹除，因此若資料曾具敏感性，請改為全新安裝。

## 免密碼 sudo

有時你會希望 `sudo` 不要再詢問密碼，最常見的情況是 AI agent 正在為你長時間進行系統工作時。_設定 > 安全性 > 免密碼 Sudo_ 會詢問要允許存取多久：**15 分鐘**、**1 小時**、**1 天**，或**永久**。存取啟用期間，選單列其他指標旁會出現一個紅色警告圖示。點擊它或再次執行該命令即可關閉存取。你也可以使用 `omarchy-sudo-passwordless 30` 傳入你自己的分鐘數 (從 1 到 1440)，或使用 `omarchy-sudo-passwordless permanent`。

定時存取會自動到期，包括在跨越截止時間的暫停後恢復時立即到期。重新啟動電腦會提早結束它。永久存取會在重新開機後保留，並持續啟用直到你將它停用為止。

更新或移除 Omarchy 的 settings 套件會在到期支援變更之前，結束任何暫時授權。若該命令回報授權或清理錯誤，請在嘗試啟用另一個授權之前先解決它；出現錯誤並不代表免密碼存取未啟用。

對這一點要看清楚：當它開啟時，任何以你的使用者身分執行的程式，都能在不被詢問的情況下以 root 身分做任何事。這正是它的用意所在，也正是它的全部風險所在。

## 免密碼登入

有些機器必須在沒有人在場輸入磁碟密碼的情況下啟動：遠端機器、家用伺服器，或你已交給 agent 使用的機器。_設定 > 安全性 > 免密碼登入_ 會將一把可解鎖磁碟的金鑰放入開機映像中，讓機器直接開機進入你的桌面，可選 **下一次開機**、**接下來 3 次開機**，或**永遠**。從睡眠醒來時也不再詢問你的密碼。再次執行它即可將其關閉，這會從磁碟中移除該金鑰。

當它開啟時，加密不再保護機器免受取得它的人侵害：金鑰會隨機器一起移動。只在你需要它的期間開啟它。

## Secure Boot

Omarchy 在 x86_64 上提供選擇性啟用的 UEFI Secure Boot，搭配由 Omarchy 簽署的開機載入程式與核心。你不需要在你的機器上產生、儲存或輪替核心簽署金鑰：Omarchy 會集中簽署開機載入程式與核心，而 `omarchy-boot-secure` 會將 Omarchy 的公開 Root CA 與 Microsoft 的金鑰一同註冊。

在啟用 Secure Boot 之前，請確認你的機器符合這些要求：

- **x86_64 UEFI 韌體**，並在 UEFI 設定中啟用 **TPM 2.0** 與**硬體 IOMMU** (Intel VT-d 或 AMD-Vi)。BIOS/傳統開機、Intel 與 T2 Mac、Steam Deck、HP ZBook Ultra G3a 16，以及 ARM (`aarch64`) 目前不受支援。
- **`systemd-boot` 已啟用：** 使用 `omarchy-boot-backend` 檢查。若你的機器使用 Limine，請先使用 _更新 > Secure Bootloader_ (`omarchy-update-secure-bootloader`) 切換，這需要兩次成功開機才能完成，並使用 `omarchy-boot-switch status` 確認 `Switch: active`。切換會移除 Limine 快照，並可能從開機選單中移除其他作業系統項目。
- **沒有啟用中的 DKMS 模組：** 在 kernel lockdown 下，本機建置的未簽署 DKMS 模組無法載入。請移除任何 `*-dkms` 套件以及 `/var/lib/dkms` 下的殘留目錄樹，或切換至預先建置的 Omarchy 驅動程式套件 (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`)。
- **UEFI Setup Mode (或現有的 `sbctl` 金鑰)：** 你的韌體必須允許你將 Secure Boot 金鑰清除至 Setup Mode，讓 `omarchy-boot-secure` 能註冊 Omarchy 的 Root CA。韌體隱藏 Secure Boot 金鑰管理的筆電 (例如許多 Razer Blade 型號) 在 Omarchy 推出由 Microsoft 簽署的 shim 之前，無法註冊自訂 CA。
- **休眠的取捨：** kernel lockdown 會阻擋未經驗證的休眠映像的恢復，因此在啟用 Secure Boot 時，休眠無法使用。

### 啟用 Secure Boot

1. 執行 `omarchy update`，若已安裝新核心則重新開機。

2. 安裝設定工具，並在觸碰 UEFI 設定之前先檢查你的機器：

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. 若你與 Windows 雙重開機並使用 **BitLocker**，請在變更任何 Secure Boot 金鑰或設定 (包括 User Mode 金鑰更新) **之前**，在以系統管理員身分執行的 Windows PowerShell 中暫停 BitLocker，並將你的 48 位數 BitLocker 修復金鑰準備好放在手邊：

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **進入 UEFI Setup Mode (一次性 BIOS 步驟)。** 若你已在 User Mode 中使用 `sbctl` 管理金鑰，或 Omarchy 的 Root CA 已註冊，請略過此步驟。備份任何你想保留的自訂金鑰，使用 `systemctl reboot --firmware-setup` 重新開機進入 UEFI 設定，並清除**所有** Secure Boot 金鑰 (不要選擇 _Restore Factory Keys_、Dell 的 _Reset All Keys_，或 _Reset BIOS Defaults_)：

   | 韌體 / 廠商 | 如何進入 Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (保持 _Enforce Secure Boot_ 啟用)。 |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_。保持 _Custom Mode_ 啟用，並避免 _Reset All Keys_。在配備獨立 GPU 的 Dell XPS 桌上型電腦 (例如 XPS 8950/8960) 上，若刪除金鑰後 POST 畫面空白，請將顯示器切換至整合顯示輸出。 |
   | **ThinkPad / Lenovo** | 使用 _Security > Secure Boot_ 下特定型號的選項，該選項會清除**所有** Secure Boot 金鑰。只清除 `PK` 可能會使 `KEK` 與 `db` 無法變更。 |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ 或 _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (或 _Delete all Secure Boot variables_)。 |

5. 重新開機回到 Omarchy 並啟用 Secure Boot：

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. 重新開機。許多主機板在註冊後會自動開啟 Secure Boot；若你的主機板仍將其關閉，請開啟 UEFI 設定，並將 **Secure Boot** 設為 **Enabled**。重新開機回到 Omarchy 後，請驗證全部 14 項檢查都通過：

   ```bash
   sudo omarchy-boot-secure status
   ```

7. 若你與 Windows 雙重開機，請透過韌體開機選單開機進入 Windows，以確認它能乾淨地啟動。若 BitLocker 已在步驟 3 暫停，請在以系統管理員身分執行的 PowerShell 中驗證 `Confirm-SecureBootUEFI` 傳回 `True`，並恢復 BitLocker，讓它針對已更新的 Secure Boot 資料庫重新密封：

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

絕對不要對 Omarchy 的核心或 `systemd-boot` 執行 `sbctl sign`——兩者都由 Omarchy 預先簽署送達，而且 `omarchy-boot-secure` 會拒絕本機重新簽署的副本。

### 停用 Secure Boot

1. 若你與 Windows 雙重開機並使用 BitLocker，請在變更 UEFI Secure Boot 設定或還原原廠金鑰之前，先暫停 BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`)。
2. 重新開機進入 UEFI 韌體設定，並將 **Secure Boot** 設為 **Disabled**。
3. 重新開機回到 Omarchy 並執行：

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` 會在韌體仍回報 Secure Boot 已啟用時拒絕執行，讓你無法意外使機器無法開機。停用後，你可以選擇性地在 BIOS 中還原原廠金鑰，然後開機進入 Windows 以恢復 BitLocker。

### 疑難排解

- **`Active DKMS modules (...) cannot load under lockdown=integrity`：** 移除列出的 `*-dkms` 套件以及 `/var/lib/dkms` 下的殘留目錄，或切換至預先建置的簽署套件，例如 `linux-omarchy-nvidia-open` 或 `linux-omarchy-nvidia-580xx`，然後重新執行 `sudo omarchy-boot-secure --check`。
- **`File is immutable: .../KEK-...` 或 `db-...`：** 只清除了 `PK`。請使用會清除**所有** Secure Boot 金鑰的韌體選項，重新開機，並重試 `sudo omarchy-boot-secure enable`。
- **`Stored kernel image has an extra signature` 或 `Signed systemd-boot loader has an extra signature`：** 使用 `sudo sbctl remove-file <path>` 取消追蹤回報的路徑，重新安裝 `linux-omarchy` 或 `systemd-boot-omarchy-signed`，執行 `sudo omarchy-boot-rebuild`，並重試。
- **`Omarchy Secure Boot is enabled` 在恢復原廠設定或還原舊快照期間：** 先在韌體中關閉 Secure Boot，並執行 `sudo omarchy-boot-secure disable`。

## 簽署金鑰

所有 ISO 簽章與 Omarchy 儲存庫套件的公開金鑰是 `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([在 openpgp.org 上驗證](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))。`omarchy/omarchy-keyring` 套件也包含此金鑰，並將用來無縫推出任何潛在更新。

你可以透過在任何 ISO 發行版的 URL 後面加上 `.sig` 來找到它的簽章，例如 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` 或 `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`。
