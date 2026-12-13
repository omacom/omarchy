# 網路

若要連上 Wi-Fi，請點選[頂部列](09-the-top-bar.md)中的網路圖示，或按下 `Super + Ctrl + N`。該面板會掃描 Wi-Fi 網路、顯示訊號強度，並進行連線。乙太網路則什麼都不用做：插上網路線就能用。

如果你比較想待在終端機裡，`nmtui` 提供相同的控制功能，另外也有一組 `omarchy network` 指令，詳見[下方](#networking-from-the-terminal)。這一切背後使用的是 NetworkManager，也就是 Linux 的標準網路服務。

## 登入飯店與機場 Wi-Fi

飯店、機場和咖啡店通常會讓你加入其 Wi-Fi，但在你登入或在網頁上接受其條款之前，會封鎖網際網路存取。Omarchy 會察覺網路有這種要求。

1. 照常從網路面板（`Super + Ctrl + N`）連線到該網路。
2. 該網路會標示為_需要登入_，面板會顯示_登入網路_按鈕。點選該按鈕。
3. 該網路的登入頁面會在一個小型浮動視窗中開啟。登入或接受條款。
4. 一旦上線，視窗便會自動關閉。

如果你使用 [Tailscale](#tailscale) 出口節點，Omarchy 會在你登入期間暫停它，因為透過隧道無法連線到登入頁面，並會在你上線後重新開啟同一個出口節點。它執行這兩個動作時，都會以通知告知你。

如果面板改為顯示_網際網路存取受限_，表示該網路沒有登入頁面可提供。它已連線，但其背後的網際網路沒有回應。

## 分享你的 Wi-Fi

與其大聲唸出一長串密碼，不如在連上 Wi-Fi 時，在 Omarchy 選單（`Super + Space`）中執行_設定 > 網路 > QR Code_。畫面上會出現 QR Code，任何手機相機掃描後都能加入。這功能一旦知道在哪裡，你會發現自己用到它的次數比預期還多。

如果你真的需要密碼本身，`omarchy network password <interface>` 會將其印出。

## 工作與大學 Wi-Fi

使用 eduroam 或工作場所的 Wi-Fi 時，請依照你的機構提供的 Linux 設定說明操作。使用它提供的連線設定檔，或在 NetworkManager 中設定它指定的認證方法、受信任的憑證和伺服器名稱。

Omarchy 網路面板及其 Wi-Fi 指令可以依據使用者名稱和密碼短語建立 PEAP/MSCHAPv2 設定檔。兩者都會將伺服器憑證設定留空，因此你的電腦無法驗證該網路確實屬於你的機構。

## 隱藏網路

不廣播名稱的網路不會出現在清單中，因此要從終端機依名稱加入：

```
nmcli --ask device wifi connect "Basement" hidden yes
```

如果系統提示，請輸入 Wi-Fi 密碼。NetworkManager 會儲存該連線，供下次使用。

## 乙太網路的靜態 IP

乙太網路會自動取得位址。如果你需要固定位址，例如用於伺服器，或用於沒有 DHCP 的網路，請從終端機設定：

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` 會還原為自動取得位址，`omarchy network ethernet status` 則會顯示連線速度和目前位址。如果你使用 `--dns` 設定 DNS，有線連線設定檔會保留該設定。若要還原全系統的自動 DNS，請選擇_設定 > 網路 > DNS > DHCP_。

## 從終端機操作網路

網路面板能做的每件事都有對應的指令，你的 agent 用的也是這些指令：

| 指令 | 功能 |
| --- | --- |
| `omarchy network wifi status` | 無線電、連線、訊號、頻段和 IP |
| `omarchy network wifi list --rescan` | 附近的網路（`--known` 表示已儲存的網路） |
| `omarchy network wifi connect <ssid>` | 加入網路 |
| `omarchy network wifi disconnect` | 離開目前的網路 |
| `omarchy network wifi forget <ssid>` | 刪除已儲存的網路 |
| `omarchy network wifi on`、`off`、`toggle` | Wi-Fi 無線電 |
| `omarchy network ethernet status` | 有線介面、連線速度和 IP |
| `omarchy network ethernet static`、`dhcp` | 固定或自動位址 |

為其中大多數指令加上 `--json`，即可取得可供腳本讀取的輸出。

## DNS

Omarchy 會使用你的網路透過 DHCP 提供的 DNS。你可以在_設定 > 網路 > DNS_中覆寫整台電腦的這項設定，在那裡只要點一下就能選用 Cloudflare 和 Google。選擇_自訂_即可輸入你自己的伺服器。

在終端機中，`omarchy dns` 會印出目前的供應商，`omarchy dns Cloudflare` 則會設定其中一個。

## 固定 Wi-Fi 頻段

如果你的路由器將 2.4GHz、5GHz 和 6GHz 放在同一個網路名稱下，你的筆電有時會緊抓著速度慢的那個不放。`omarchy network band` 會顯示你目前所在的頻段，`omarchy network band 5` 則會將其固定。使用 `auto` 可讓它再次自動選擇。

這會固定頻段，而不是特定的存取點，因此你仍可照常在 AP 之間漫遊。

## 速度有多快？

_觸發 > 速度測試 > 網路速度測試_會以一對儀表測量你的實際上傳和下載速度。在終端機中則是 `omarchy network speedtest down` 或 `up`。它會對 Omarchy 自己的服務進行測量，且只計算自己的測試傳輸，因此同時執行的其他下載可能會讓結果變慢，但不會加到結果中。（如果你要為另一個瓶頸進行效能測試，該選單中它旁邊還有一個磁碟速度測試。）

## 重新命名你的電腦

你的電腦名稱就是其他機器在網路上和 Tailscale 中看到的名稱。你在設定過程中選定了它，你可以在 Omarchy 選單中透過_設定 > 網路 > 主機名稱_更改它，或在終端機中執行 `omarchy setup hostname workshop`。

名稱可使用字母、數字和連字號，最多 63 個字元，且不能以連字號開頭或結尾。

## 防火牆

防火牆預設開啟，並封鎖所有傳入流量，只有一個例外：連接埠 53317，這樣 LocalSend 檔案分享（請參閱 [GUIs](20-guis.md)）才能開箱即用。

SSH 用於從遠端登入這台電腦，在你透過_設定 > 安全性 > SSH > 允許 SSH 登入_開啟它之前，它都是關閉的；開啟後會啟動服務、以速率限制開啟連接埠 22 以防範暴力破解，並授權一把金鑰。Docker 也受到嚴格限制，因此容器不會不小心將自己暴露給全世界。完整說明請參閱[安全性](49-security.md#the-firewall)。

## Tailscale

[Tailscale](https://tailscale.com/) 是一個網狀 VPN，讓你透過網際網路連線到你所有的電腦和伺服器變得簡單又安全。透過_安裝 > 服務 > Tailscale_安裝它。

如此一來，頂部列會多出一個 Tailscale 面板，可用來連線和中斷你的 tailnet（Tailscale 對你的私人機器網路的稱呼）、切換帳號，以及選擇出口節點。你自己的機器和 Mullvad 地區都會出現在該清單中。

該面板也可以瀏覽你的機器，而 Taildrop，也就是 Tailscale 的檔案傳送功能，也在那裡：

| 按鍵 | 對選取的機器執行 |
| --- | --- |
| `s` | 傳送檔案給它 |
| `c` | 複製它的 IP |
| `n` | 複製它的名稱 |
| `d` | 複製它的完整 DNS 名稱 |

終端機的對應指令是 `omarchy tailscale send <machine> [file...]`。傳送給你的檔案會自動落入 `~/Downloads`，而宣布檔案送達的通知會一直等到你點開或將其關閉，因此在你不在時送到的檔案，等你回來時仍然會在那裡。

安裝它還會新增一個用於 Tailscale 管理主控台的網頁應用程式。

## 其他 VPN

Tailscale 和 NordVPN 在_安裝 > 服務_下都有安裝程式（請參閱[商業應用程式與服務](22-commercial-apps-services.md)）。如果你的雇主或供應商將 VPN 以設定檔形式提供給你，你可以直接從終端機使用 NetworkManager。網路面板不會列出 VPN 連線，因此開啟和關閉它們也要在那裡進行。

**WireGuard** 不需要安裝任何東西。使用你拿到的 `.conf` 檔案：

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

連線會以該檔案命名。NetworkManager 會為匯入的隧道啟用自動連線。對於你想手動啟動的連線，請執行 `nmcli connection modify work connection.autoconnect no`。請將原始設定檔保密，因為它含有你的私鑰。

**OpenVPN** 首先需要 NetworkManager 的外掛程式，而它並未預先安裝：

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

如果 VPN 需要使用者名稱和密碼，`--ask` 會提示你輸入。`nmtui` 也可以開啟和關閉這兩種連線，位置在_啟用連線_下。

## 當它停止運作時

在重新開機之前，請先單獨重新啟動出問題的部分：在 Omarchy 選單中選擇_更新 > 硬體 > Wi-Fi_。請參閱[疑難排解](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working)。

若要檢查 Wi-Fi 和 Bluetooth 硬體到底是否運作，請執行 `omarchy rollcall`。請參閱[我的硬體全都正常運作嗎？](50-troubleshooting.md#is-all-my-hardware-working)。
