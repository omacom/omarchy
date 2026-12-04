# 雙重開機安裝

你可以將 Omarchy 安裝到單一分割區，與 Windows 或其他安裝並存。

這種安裝方式仍會以 LUKS 加密該分割區，因此實際上與整顆磁碟安裝並無不同，只需要磁碟上有可用的可用空間即可。

## 在 Windows 上騰出空間

若要與 Windows 並存安裝，請在開始功能表中輸入 `disk management`，並選取 **建立並格式化硬碟分割區** 選項。

 ![dual-boot-1](images/dual-boot-1.webp)

如果 Windows 使用 BitLocker，請先[將它關閉](#bitlocker)。接著在分割區上按右鍵，選擇 **壓縮磁碟區**。

![dual-boot-2](images/dual-boot-2.webp)

 輸入你想要壓縮的容量。請注意，這將是你未來 Omarchy 安裝的大小，包含開機分割區。

 ![dual-boot-3](images/dual-boot-3.webp)

完成後，你應該會看到類似這樣的畫面，其中 50GB 的區段就是我們在本範例中要安裝 Omarchy 的位置。

 ![dual-boot-4](images/dual-boot-4.webp)

## 安裝 Omarchy

Omarchy 的安裝流程基本上與一般安裝相同。選取磁碟後，你會看到 **使用可用空間安裝** 選項。選取該選項以避免清除整顆磁碟。

 ![dual-boot-5](images/dual-boot-5.webp)

確認一切看起來都正確，然後像平常一樣等待安裝完成。
 ![dual-boot-6](images/dual-boot-6.webp)

## 在開機時選擇你的作業系統

執行 `omarchy-boot-backend` 來查看你使用的是哪種開機選單：

- **`systemd-boot`：** Windows 會自行出現在選單中。如果選單沒有出現，請在電腦啟動時按住 `Space`。如果 Windows 未列出，請改從電腦本身的開機選單中選取 Windows Boot Manager。
- **`limine`：** 執行 `limine-scan` 將 Windows 新增至選單。Limine 一啟動就按下任意鍵以開啟選單。

## BitLocker

如果磁碟仍使用 BitLocker，安裝程式就會停止。在 Windows 中，請在 **控制台 > BitLocker 磁碟機加密** 中關閉該磁碟上每個磁碟機的 BitLocker，或關閉 **設定 > 隱私權與安全性 > 裝置加密**。等到解密完成後再壓縮磁碟區。暫停 BitLocker 並不夠。

 ![dual-boot-7](images/dual-boot-7.webp)

如果你之後重新開啟 BitLocker，請從電腦本身的開機選單啟動 Windows，而不是從 Omarchy 的選單啟動。從 Omarchy 的選單啟動時，Windows 會要求輸入其 BitLocker 修復金鑰。此外，在設定 Secure Boot 之前，請先[暫停 BitLocker](48-security.md#windows-and-bitlocker)。

## 重新安裝 Windows

如果這台電腦出廠時隨附 Windows，其產品金鑰會儲存在韌體中。執行 `omarchy windows key` 將它印出，這樣你日後若在這台機器上重新安裝 Windows，就能再次啟用 Windows。
