# 雙開機安裝

你可以將 Omarchy 安裝在單一分割區上，與 Windows 或其他已安裝系統並存。

這種安裝方式預設仍會為該分割區提供 LUKS 加密，因此實質上與全磁碟安裝並無不同，只是需要磁碟上有可用的可用空間。

## 在 Windows 上騰出空間

若要與 Windows 並存安裝，請在開始功能表中輸入 `disk management`，並選擇 **Create and format hard disk partitions** 選項。

 ![dual-boot-1](images/dual-boot-1.webp)

找到適當的分割區，按右鍵，然後選擇 **壓縮磁碟區**。

![dual-boot-2](images/dual-boot-2.webp)

 輸入你想要壓縮的量。請注意，這將會是你未來 Omarchy 安裝的大小，其中包含開機分割區。

 ![dual-boot-3](images/dual-boot-3.webp)

完成後，你應該會看到類似這樣的畫面，其中 50GB 的區段就是我們在這個範例中要安裝 Omarchy 的地方。

 ![dual-boot-4](images/dual-boot-4.webp)

## 安裝 Omarchy

Omarchy 的安裝流程實際上與一般安裝相同。選取磁碟後，你會看到 **可用空間安裝** 選項。選擇該選項，以避免清空整個磁碟。

 ![dual-boot-5](images/dual-boot-5.webp)

確認一切都沒問題，然後像平常一樣等待安裝完成。
 ![dual-boot-6](images/dual-boot-6.webp)

## 將其他已安裝系統加入開機載入器

完成 Omarchy 安裝後，你會發現 Limine 開機載入器現在已成為預設。透過它，你也可以將 Windows 等其他已安裝系統的選項加入 Limine。

若要加入其他作業系統，請執行 `limine-scan`，並依照提示將你想要的項目加入你的 Limine 設定中。開機選單預設為隱藏，並會在一秒後啟動 Omarchy。若要選擇 Windows 或其他項目，請在 Limine 啟動後立即按任意鍵；當選單出現時，使用方向鍵選擇項目，然後按 Enter。如果 Omarchy 在你按鍵之前就已啟動，請重新開機再試一次。

## Bitlocker

請務必注意，這種安裝方式與 Bitlocker 不相容，因為它加密的是整個磁碟，而不只是分割區。如果你遇到錯誤，提示 Bitlocker 已啟用，請開機進入 Windows，前往 **Settings -> Privacy & Security -> Device encryption**，並將 Bitlocker 關閉。解密磁碟可能需要一段時間。

 ![dual-boot-7](images/dual-boot-7.webp)

## 重新安裝 Windows

如果這台電腦出廠時就搭載 Windows，其產品金鑰會儲存在韌體中。執行 `omarchy windows key` 即可印出金鑰，這樣如果你日後在這台機器上重新安裝 Windows，就可以再次啟用 Windows。
