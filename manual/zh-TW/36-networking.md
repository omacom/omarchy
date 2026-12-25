# 網路

若要連上 Wi-Fi，請點選 [頂部列](09-the-top-bar.md) 中的網路圖示，或按下 `Super + Ctrl + N`。該面板會掃描 Wi-Fi 網路、顯示訊號強度並進行連線。Ethernet 完全不需任何設定：插上即可使用。

如果你偏好留在終端機裡，`nmtui` 提供相同的控制功能，另外還有 `omarchy network` 指令群組，詳見[下方](#networking-from-the-terminal)。這一切背後都是 NetworkManager，也就是 Linux 標準的網路服務。

## 登入飯店與機場 Wi-Fi

飯店、機場和咖啡廳通常允許你加入其 Wi-Fi，但在你於網頁上登入或接受其條款之前，會封鎖網際網路連線。Omarchy 會注意到網路有這種情況。

1. 照常從網路面板（`Super + Ctrl + N`）連線到該網路。
2. 該網路會標示為 _需要登入_，面板會顯示 _登入網路_ 按鈕。點選它。
3. 該網路的登入頁面會在一個小型浮動視窗中開啟。登入或接受條款。
4. 一旦你連上網路，視窗就會自行關閉。

如果你使用 [Tailscale](#tailscale) 出口節點，Omarchy 會在你登入期間暫停它，因為透過隧道無法連線到登入頁面，並在你上線後重新開啟同一個出口節點。通知會告訴你這兩個動作何時發生。

如果面板改為顯示 _網際網路存取受限_，代表該網路沒有可提供的登入頁面。它已連線，但其背後的網際網路沒有回應。

## 分享你的 Wi-Fi

与其大聲唸出冗長的密碼，不如在你連著 Wi-Fi 時，於 Omarchy 選單（`Super + Space`）中執行 _設定 > 網路 > QR Code_。這樣畫面上就會出現一個 QR code，任何手機相機都能掃描並加入。這是那種一旦知道就存在，就會比預期更常用到的功能。

如果你真的需要密碼本身，`omarchy network password <interface>` 就會印出它。

## 工作與大學 Wi-Fi

對於 eduroam 或工作 Wi-Fi，請依照你的機構提供的 Linux 設定說明操作。使用它提供的連線設定檔，或在 NetworkManager 中設定它指定的驗證方法、受信任的憑證和伺服器名稱。

Omarchy 網路面板及其 Wi-Fi 指令可以從使用者名稱和密碼建立 PEAP/MSCHAPv2 設定檔。兩者都會將伺服器憑證設定留空，因此你的電腦無法驗證該網路是否屬於你的機構。

## 隱藏網路

不廣播名稱的網路不會出現在清單中，因此你要從終端機以名稱加入：

```
nmcli --ask device wifi connect "Basement" hidden yes
```

如果系統提示，請輸入 Wi-Fi 密碼。NetworkManager 會儲存該連線以供下次使用。

## 在 Ethernet 上使用靜態 IP

Ethernet 會自動取得其位址。如果你需要固定位址，例如用於伺服器或沒有 DHCP 的網路，請從終端機設定：

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` 會還原為自動取得位址，`omarchy network ethernet status` 則會顯示連線速度和目前位址。如果你使用 `--dns` 設定 DNS，有線設定檔就會保留該設定。若要在整個系統還原為自動 DNS，請選擇 _設定 > 網路 > DNS > DHCP_。

## 從終端機操作網路

網路面板所做的每件事都有對應的指令，這也是你的 agent 所使用的指令：

| 指令 | 用途 |
| --- | --- |
| `omarchy network wifi status` | 無線電、連線、訊號、頻段與 IP |
| `omarchy network wifi list --rescan` | 附近的網路（使用 `--known` 查看已儲存的網路） |
| `omarchy network wifi connect <ssid>` | 加入網路 |
| `omarchy network wifi disconnect` | 離開目前的網路 |
| `omarchy network wifi forget <ssid>` | 刪除已儲存的網路 |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi 無線電 |
| `omarchy network ethernet status` | 有線介面、連線速度與 IP |
| `omarchy network ethernet static`, `dhcp` | 固定或自動位址 |

在其中大多數指令後面加上 `--json`，即可取得可供 script 讀取的輸出。

## DNS

Omarchy 會使用你的網路透過 DHCP 提供的 DNS。你可以在 _設定 > 網路 > DNS_ 下為整台機器覆寫該設定，在那裡 Cloudflare 和 Google 都能一鍵選用。選擇 _自訂_ 即可輸入你自己的伺服器。

在終端機中，`omarchy dns` 會印出目前的提供者，`omarchy dns Cloudflare` 則會設定其中一個。

## 固定 Wi-Fi 頻段

如果你的路由器將 2.4GHz、5GHz 和 6GHz 放在同一個網路名稱下，你的筆記型電腦有時會緊抓著速度慢的那個不放。`omarchy network band` 會顯示你目前所在的頻段，`omarchy network band 5` 則會將它固定。請使用 `auto` 讓它再次自行選擇。

這會固定頻段，而非特定的存取點，因此你仍能正常地在 AP 之間漫遊。

## 速度有多快？

_觸發 > 速度測試 > 網路速度測試_ 會用一對錶盤測量你實際的上傳與下載速度。在終端機中則是 `omarchy network speedtest down` 或 `up`。它會對 Omarchy 自己的服務進行測量，且僅計算自己的測試傳輸，因此同時進行的其他下載可能會降低測量結果，但不會被計入其中。（如果你正在對另一個瓶頸進行效能測試，該選單中它旁邊還有一個磁碟速度測試。）

## 重新命名你的電腦

你的電腦名稱是其他機器在網路上和 Tailscale 中看到的名稱。你在設定時已選定它，你可以透過 Omarchy 選單中的 _設定 > 網路 > Hostname_，或在終端機中執行 `omarchy setup hostname workshop` 來變更它。

名稱可使用字母、數字和連字號，最多 63 個字元，且開頭或結尾不能是連字號。

## 防火牆

防火牆預設為開啟，並封鎖所有傳入流量，只有一個例外：port 53317，因此 LocalSend 檔案分享（請參閱 [GUIs](20-guis.md)）開箱即可使用。

SSH，也就是從遠端登入這台機器，在你使用 _設定 > 安全性 > SSH > Allow SSH Logins_ 開啟它之前都是關閉的；該選項會啟動服務，開啟 port 22 並對暴力破解嘗試進行速率限制，同時授權一把金鑰。Docker 也受到嚴格管制，因此容器無法意外地將自己暴露給全世界。完整說明請參閱[安全性](49-security.md#the-firewall)。

## Tailscale

[Tailscale](https://tailscale.com/) 是一個 mesh VPN，讓你透過網際網路連線到你所有的電腦和伺服器變得簡單又安全。使用 _安裝 > 服務 > Tailscale_ 來安裝它。

這樣頂部列就會多出一個 Tailscale 面板，它可以連線和中斷你的 tailnet（這是 Tailscale 對你的私有機器網路的稱呼）、切換帳戶，並選擇出口節點。你自己的機器和 Mullvad 地區都會出現在那份清單中。

該面板還能瀏覽你的機器，而 Taildrop，也就是 Tailscale 的檔案傳送功能，也在那裡：

| 按鍵 | 對所選機器的操作 |
| --- | --- |
| `s` | 傳送檔案給它 |
| `c` | 複製其 IP |
| `n` | 複製其名稱 |
| `d` | 複製其完整的 DNS 名稱 |

終端機的對應指令是 `omarchy tailscale send <machine> [file...]`。傳送給你的檔案會自動落在 `~/Downloads`，而宣布檔案送達的通知會一直等到你點選開啟或將其關閉為止，因此在你不在時送達的檔案，在你回來後仍會在那裡。

安裝它還會新增一個用於 Tailscale 管理主控台的 web app。

### 連線到另一個 tailnet

Tailscale 一次只能在一個 tailnet 上，因此從你家中的 tailnet 連線到工作機器，意味著必須來回切換。橋接功能可以讓你省去這番折騰。在 Tailscale 面板中選擇另一個連線並按下 `b`（或其橋接按鈕），在瀏覽器中登入它，它的機器就會透過 ssh 在 `<machine>.<tailnet>.local` 回應，而 Tailscale 則維持原狀：

```
ssh server.example.com.local
```

這涵蓋了所有透過 ssh 進行的操作，例如 git、rsync、scp 和遠端終端機。像 `https://server.example.com/app.git` 這樣的 Git 遠端也可以運作，且使用標準 port。它的網站可以在 Chromium、Chrome 和 Brave 中以它們自己的名稱開啟，例如 `https://server.example.com` 或機器的 `ts.net` 名稱，不過要在橋接後瀏覽器重新啟動後才行，Omarchy 會主動提出幫你重新啟動。當橋接中斷時，這些網站會直接連線，因此當 Tailscale 本身就在那個 tailnet 上時，它們仍能開啟。橋接會在另一個 tailnet 中以一台獨立機器的身分出現，名稱以這台機器的名稱為基礎，並在結尾加上 `-bridge`，且每次登入時都會再次啟動，直到你再次按下 `b` 為止。那會將它登出，使它在另一個 tailnet 的機器清單中以離線狀態留存，直到有人在管理主控台中將它移除。它的機器也會以 ssh 連線到它們時使用的名稱，顯示在面板的 Machines 底下，而 Taildrop 與你在那裡的自有裝置可以雙向運作：從面板傳送檔案給它們，它們傳送給橋接的內容也會像其他檔案一樣落在 `~/Downloads`。終端機的對應指令是 `omarchy tailscale bridge add|remove|list`。

## 其他 VPN

Tailscale 和 NordVPN 在 _安裝 > 服務_ 下都有安裝程式（請參閱[商業應用程式與服務](22-commercial-apps-services.md)）。對於你的雇主或提供者以設定檔形式給你的 VPN，你可以直接從終端機使用 NetworkManager。網路面板不會列出 VPN 連線，因此開啟和關閉它們也要在那裡進行。

**WireGuard** 不需要安裝任何東西。使用你拿到的 `.conf` 檔案：

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

該連線會以檔案名稱命名。NetworkManager 會為匯入的隧道啟用自動連線。對於你想手動啟動的連線，請執行 `nmcli connection modify work connection.autoconnect no`。請將原始設定檔妥善保密，因為它包含你的私鑰。

**OpenVPN** 需要先安裝 NetworkManager 的外掛程式，它並未預先安裝：

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

如果 VPN 需要，`--ask` 會提示你輸入使用者名稱和密碼。`nmtui` 也可以在 _啟用連線_ 下開啟或關閉這兩種類型的連線。

## 當它停止運作時

在重新開機之前，請先嘗試單獨重新啟動出問題的部分：Omarchy 選單中的 _更新 > 硬體 > Wi-Fi_。請參閱[疑難排解](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working)。

若要檢查 Wi-Fi 和 Bluetooth 硬體本身是否正常運作，請執行 `omarchy rollcall`。請參閱[我的硬體是否全都正常運作？](50-troubleshooting.md#is-all-my-hardware-working)。
