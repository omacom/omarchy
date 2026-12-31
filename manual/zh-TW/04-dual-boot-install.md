# 與 Windows 雙重開機

您可以將 Omarchy 與 Windows（或其他作業系統）安裝在同一顆硬碟上，並在電腦開機時選擇要使用哪一個。Omarchy 只需要未配置的空間，而這可以透過縮小 Windows 磁碟分割來取得。Omarchy 這一側的加密方式與整顆硬碟安裝完全相同，採用 LUKS，也就是標準的 Linux 磁碟加密。

整個過程分為四個步驟：

1. 如果 [BitLocker](#bitlocker) 已開啟，請在 Windows 中將它關閉。
2. 透過縮小 Windows 磁碟分割來[騰出空間](#making-space-on-windows)。
3. 將 [Omarchy 安裝](#installing-omarchy)到可用空間中。
4. 在開機時[選擇您的作業系統](#choosing-your-os-at-boot)。

在開始之前，請備份所有您承擔不起遺失風險的資料。調整磁碟分割大小雖然是例行操作，但終究還是在您的硬碟上動手術。

## BitLocker

BitLocker 是 Windows 的磁碟加密功能，如果硬碟仍在使用它，Omarchy 安裝程式就會停止。因此請先將它關閉：

1. 在 Windows 中，於 **控制台 > BitLocker 磁碟機加密** 關閉該硬碟上每個磁碟機的 BitLocker，或關閉 **設定 > 隱私權與安全性 > 裝置加密**。
2. 等待解密完全完成後，再壓縮磁碟區。

僅僅暫停 BitLocker 在這裡是不夠的。（暫停是在[設定 Secure Boot](49-security.md#windows-and-bitlocker) 之前要做的事，那是另一項工作。）

![Windows 設定中已關閉裝置加密](images/dual-boot-7.webp)

## 在 Windows 上騰出空間

1. 在「開始」功能表中輸入 `disk management`，然後選取 **建立並格式化硬碟磁碟分割** 選項。

![在 Windows「開始」功能表中搜尋「disk management」](images/dual-boot-1.webp)

2. 在 Windows 磁碟分割上按右鍵，然後選擇 **壓縮磁碟區**。

![在「磁碟管理」中於 C: 磁碟分割上按右鍵並選擇「壓縮磁碟區」](images/dual-boot-2.webp)

3. 輸入您想要壓縮的磁碟區大小。這將會是您未來 Omarchy 安裝的大小，其中包含其開機磁碟分割。

![「壓縮」對話方塊中輸入了 51200 MB 作為要壓縮的大小](images/dual-boot-3.webp)

完成後，您應該會看到類似這樣的畫面，其中在此範例中，50GB 的區段就是 Omarchy 將要安裝的位置。

![「磁碟管理」顯示 C: 磁碟分割後方有 50 GB 的未配置空間](images/dual-boot-4.webp)

## 安裝 Omarchy

使用 Omarchy USB 隨身碟開機，並依照[安裝 Omarchy](02-getting-started.md) 中的說明執行安裝程式。唯一的差別出現在您選取硬碟之後：您會看到 **使用可用空間安裝** 選項。選取它，以免安裝程式清除整顆硬碟。

![安裝程式中已選取「使用可用空間安裝（與現有資料並存）」](images/dual-boot-5.webp)

確認一切看起來都正確，然後像平常一樣等待安裝完成。

![安裝程式要求確認將 Omarchy 安裝到 50 GB 的可用空間中](images/dual-boot-6.webp)

## 在開機時選擇您的作業系統

您如何在 Omarchy 與 Windows 之間選擇，取決於您的開機載入程式，也就是啟動作業系統的那個小程式。執行 `omarchy boot backend` 來查看您使用的是哪一個：

| 執行結果顯示 | 如何進入 Windows |
| --- | --- |
| `systemd-boot` | Windows 會自行出現在開機功能表中。如果功能表沒有出現，請在電腦啟動時按住 `Space`。如果 Windows 未列出，請改從您電腦本身的開機功能表中選取 Windows Boot Manager。 |
| `limine` | 執行 `limine-scan` 將 Windows 加入功能表。Limine 一啟動就按下任意鍵，即可開啟功能表。 |

## 重新開啟 BitLocker

如果您之後重新開啟 BitLocker，請從您電腦本身的開機功能表啟動 Windows，而不是從 Omarchy 的功能表啟動。若從 Omarchy 的功能表啟動，Windows 會要求您輸入 BitLocker 修復金鑰。

如果您之後要設定 Secure Boot，請在進行之前[暫停 BitLocker](49-security.md#windows-and-bitlocker)。

## 重新安裝 Windows

如果這台電腦出廠時就附帶 Windows，其產品金鑰會儲存在韌體中。執行 `omarchy windows key` 即可將它印出，這樣您日後若在這台機器上重新安裝 Windows，就能再次啟用 Windows。
