# 與 Windows 雙重開機

你可以把 Omarchy 安裝在與 Windows（或其他作業系統）同一顆硬碟上，並在電腦開機時選擇要用哪一個作業系統。Omarchy 只需要未配置的空間，而這個空間可以透過縮小 Windows 磁碟分割來取得。Omarchy 這一側的加密方式與整顆硬碟安裝時完全相同，使用的是標準的 Linux 磁碟加密技術 LUKS。

整個過程分為四個步驟：

1. 如果 [BitLocker](#bitlocker) 已開啟，先在 Windows 中將它關閉。
2. 透過縮小 Windows 磁碟分割來[騰出空間](#making-space-on-windows)。
3. 把 [Omarchy 安裝](#installing-omarchy)到釋出的空間中。
4. 開機時[選擇你的作業系統](#choosing-your-os-at-boot)。

開始之前，請先備份所有你無法承受遺失的資料。調整磁碟分割大小是例行作業，但這畢竟還是在你的硬碟上動手術。

## BitLocker

BitLocker 是 Windows 的磁碟加密功能，如果硬碟仍在使用 BitLocker，Omarchy 安裝程式就會停止。所以請先將它關閉：

1. 在 Windows 中，透過 **控制台 > BitLocker 磁碟機加密** 關閉該硬碟上每個磁碟機的 BitLocker，或是關閉 **設定 > 隱私權與安全性 > 裝置加密**。
2. 等到解密完全結束後，再縮小磁碟區。

在這裡，暫停 BitLocker 還不夠。（暫停是在[設定 Secure Boot](49-security.md#windows-and-bitlocker) 之前要做的事，那是另一回事。）

![Windows 設定中已關閉裝置加密](images/dual-boot-7.webp)

## 在 Windows 上騰出空間

1. 在開始功能表中輸入 `disk management`，然後選取 **建立並格式化硬碟磁碟分割** 這個選項。

   ![在 Windows 開始功能表中搜尋「disk management」](images/dual-boot-1.webp)

2. 在 Windows 磁碟分割上按右鍵，然後選擇 **壓縮磁碟區**。

   ![在磁碟管理中於 C: 磁碟分割上按右鍵並選擇壓縮磁碟區](images/dual-boot-2.webp)

3. 輸入你想縮小的容量。這個容量將會是你未來 Omarchy 安裝的大小，其中包含它的開機磁碟分割。

   ![在壓縮對話方塊中輸入 51200 MB 作為要縮小的容量](images/dual-boot-3.webp)

完成後，你應該會看到類似這樣的畫面；在這個範例中，那個 50GB 的區塊就是 Omarchy 將要安裝的位置。

![磁碟管理顯示 C: 磁碟分割後方有 50 GB 的未配置空間](images/dual-boot-4.webp)

## 安裝 Omarchy

使用 Omarchy USB 開機隨身碟開機，並依照[安裝 Omarchy](02-getting-started.md) 的說明進行安裝。唯一的差別出現在你選取硬碟之後：你會看到 **Free space install** 這個選項。選取它，安裝程式就不會清空整顆硬碟。

![安裝程式已選取「Free space install (alongside existing data)」](images/dual-boot-5.webp)

確認一切都正確無誤，然後像平常一樣等待安裝完成。

![安裝程式要求確認將 Omarchy 安裝到 50 GB 的可用空間中](images/dual-boot-6.webp)

## 開機時選擇你的作業系統

你要如何選擇 Omarchy 或 Windows，取決於你的開機載入程式，也就是負責啟動作業系統的那個小程式。執行 `omarchy boot backend` 就能看到你使用的是哪一個：

| 它會顯示 | 如何進入 Windows |
| --- | --- |
| `systemd-boot` | Windows 會自行出現在開機功能表中。如果功能表沒有出現，請在電腦開機時按住 `Space`。如果清單中沒有 Windows，就改從電腦本身的開機功能表中選取 Windows Boot Manager。 |
| `limine` | 執行 `limine-scan`，將 Windows 加入功能表。Limine 一啟動就按任意鍵，即可開啟功能表。 |

## 重新開啟 BitLocker

如果你之後重新開啟 BitLocker，請從電腦本身的開機功能表啟動 Windows，而不是從 Omarchy 的功能表啟動。從 Omarchy 的功能表啟動時，Windows 會要求輸入它的 BitLocker 修復金鑰。

而如果你之後要設定 Secure Boot，在做之前請先[暫停 BitLocker](49-security.md#windows-and-bitlocker)。

## 重新安裝 Windows

如果這台電腦出廠時就隨附 Windows，它的產品金鑰會儲存在韌體中。執行 `omarchy windows key` 就能將它印出來，這樣你日後如果要在這台機器上重新安裝 Windows，就能再次啟用 Windows。
