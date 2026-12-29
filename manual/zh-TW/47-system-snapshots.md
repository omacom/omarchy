# 系統快照

每次 Omarchy 更新時，我們都會自動建立快照，但如果你想自行建立快照，可以使用 `omarchy-snapshot create`。

如何開機進入並還原快照，取決於你的機器啟動時使用的開機載入程式。新的 UEFI 安裝使用 systemd-boot；較舊的安裝、BIOS 機器和 Intel Mac 則使用 Limine。`omarchy-boot-backend` 會告訴你你使用的是哪一種。較舊的安裝在你執行 _設定 > 安全性 > 安全啟動_（請參閱[安全啟動](48-security.md#secure-boot)）時，就會移轉到 systemd-boot。這個移轉無法復原，而且會刪除在它之前建立的快照，所以請先確認你不再需要其中的任何一個。

## 使用 systemd-boot 時

在 Omarchy 選單中選擇 _系統 > 快照_，然後選取你想要開機進入的快照。機器會重新啟動並進入該快照一次。你也可以在機器啟動時按住 Space，查看開機選單，其中會列出每個快照，最新排在最前面，並顯示其 Omarchy 版本和日期。

快照開機時，頂層會有一個暫時層，所以你可以像平常一樣使用它，但你做的任何變更都會在下次重新開機時消失。若要保留它，請把它設為你的系統：點選登入時出現的通知、選擇 _系統 > 快照 > 還原此快照_，或執行 `omarchy-snapshot restore`。還原會在機器重新啟動時進行。還原之前的系統會以 _還原前_ 的形式保留在開機選單中，而 `omarchy-snapshot restore backup` 會把它恢復回來。

從終端機執行：

- `omarchy-snapshot list` 列出你可以開機進入的快照；
- `omarchy-snapshot boot 12` 重新啟動並進入快照 12 一次；
- `omarchy-snapshot restore 12` 會在下次重新啟動時將快照 12 設為系統，而 `omarchy-snapshot restore --cancel` 則可在該次重新啟動前取消這個決定。

## 使用 Limine 時

若要開機進入並還原快照，你可以從 Limine 開機載入程式中選取它。開機選單預設為隱藏，所以只要 Limine 一啟動，就按任意鍵將它叫出來。

在該畫面中，根據日期和版本選擇你想要開機進入的快照。快照當時的 Omarchy 版本可以在左下角看到。

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

當你進入後，會跳出一個通知，告知你目前位於一個可開機的快照中，如果你點選它，就會開始還原程序。或者，你也可以使用 `omarchy-snapshot restore`。

 ![snapshots-restore](images/snapshots-restore.webp)

## 還原涵蓋的範圍

還原會恢復你的根檔案系統，但不會恢復你的 `/home`。所以它可以用來還原出問題的系統更新，但無法用來復原遺失的個人檔案。

這也表示你的 `~/.config` 目錄會保持原樣。所以如果你要回復到某個函式庫或應用程式的較早版本，而該版本以新格式儲存設定檔，你就得手動處理這個問題。

Omarchy 本身關於哪些遷移已經執行過的記錄也同樣如此：它位於你的家目錄中，所以還原後依然存在。在快照建立之後執行過的遷移仍會被標記為已完成，即使它們對根檔案系統所做的變更已被回復，而且下次 `omarchy update` 也不會再次執行它們。所以如果你在還原後再次更新，而先前更新已設定好的某些東西仍然不見了，那大概就是原因。
