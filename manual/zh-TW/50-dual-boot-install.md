# 雙重開機安裝

您可以將 Omarchy 安裝到單一磁碟分割，與 Windows 或其他安裝並存。

此安裝方式預設仍會為該磁碟分割提供 LUKS 加密，因此實際上與全磁碟安裝並無不同，只需磁碟上有可用的可用空間即可。

## 在 Windows 上騰出空間

若要與 Windows 並存安裝，請在開始功能表中輸入 `disk management`，並選取 **建立並格式化硬碟磁碟分割** 選項。

 ![dual-boot-1](images/dual-boot-1.webp)

如果 Windows 使用 BitLocker，請先[將其關閉](#bitlocker)。然後在磁碟分割上按右鍵，並選擇 **壓縮磁碟區**。

![dual-boot-2](images/dual-boot-2.webp)

 輸入您想要壓縮的磁碟區大小。請注意，這將是您未來 Omarchy 安裝的大小，其中包含開機磁碟分割。

 ![dual-boot-3](images/dual-boot-3.webp)

完成後，您應該會看到類似這樣的畫面，其中 50GB 的區段就是我們在此範例中要安裝 Omarchy 的位置。

 ![dual-boot-4](images/dual-boot-4.webp)

## 安裝 Omarchy

Omarchy 的安裝流程實際上與一般安裝相同。選取磁碟後，您會看到 **可用空間安裝** 選項。請選取該選項，以避免清空整個磁碟。

 ![dual-boot-5](images/dual-boot-5.webp)

確認一切無誤後，像平常一樣等待安裝完成即可。
 ![dual-boot-6](images/dual-boot-6.webp)

## 在開機時選擇您的作業系統

執行 `omarchy-boot-backend` 來查看您使用的是哪一種開機選單：

- **`systemd-boot`：** Windows 會自行出現在選單中。如果選單沒有出現，請在電腦啟動時按住 `Space`。如果清單中沒有 Windows，請改從電腦本身的開機選單中選取 Windows Boot Manager。
- **`limine`：** 執行 `limine-scan` 將 Windows 新增至選單。Limine 一啟動就按下任意鍵，即可開啟選單。

## BitLocker

如果磁碟仍在使用 BitLocker，安裝程式會停止。在 Windows 中，請在 **控制台 > BitLocker 磁碟機加密** 中關閉該磁碟上每個磁碟機的 BitLocker，或關閉 **設定 > 隱私權與安全性 > 裝置加密**。請等到解密完成後再壓縮磁碟區。僅暫停 BitLocker 是不夠的。

 ![dual-boot-7](images/dual-boot-7.webp)

如果您之後重新開啟 BitLocker，請在設定 Secure Boot 之前[先將其暫停](48-security.md#windows-and-bitlocker)。

## 重新安裝 Windows

如果這台電腦出廠時預裝 Windows，其產品金鑰會儲存在韌體中。執行 `omarchy windows key` 將其印出，這樣您日後若在這台機器上重新安裝 Windows，就能再次啟用 Windows。
