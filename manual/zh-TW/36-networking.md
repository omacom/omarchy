# 網路

要連上 Wi-Fi，請點擊[頂部列](09-the-top-bar.md)中的網路圖示，或按下 `Super + Ctrl + N`。該面板會掃描 Wi-Fi 網路、顯示訊號強度，並進行連線。乙太網路完全不用做任何事：插上網路線就能用。

如果你比較喜歡待在終端機，`nmtui` 提供相同的控制功能，而且還有 `omarchy network` 指令群組，詳見[下文](#networking-from-the-terminal)。這一切背後用的是 NetworkManager，也就是 Linux 的標準網路服務。

## 登入飯店與機場 Wi-Fi

飯店、機場和咖啡店通常會讓你加入他們的 Wi-Fi，但會擋住網際網路，直到你登入或在網頁上接受他們的條款為止。Omarchy 會注意到網路有這種情況。

1. 照常從網路面板（`Super + Ctrl + N`）連線到該網路。
2. 該網路會被標記為 _需要登入_，面板上會顯示 _登入網路_ 按鈕。點擊該按鈕。
3. 該網路的登入頁面會在一個小型的浮動視窗中開啟。登入或接受條款即可。
4. 一旦上線，視窗會自行關閉。

如果你使用 [Tailscale](#tailscale) 出口節點，Omarchy 會在你登入期間暫停它，因為透過隧道無法連到登入頁面；等你上線後，它會重新開啟同一個出口節點。它執行這兩個動作時都會通知你。

如果面板顯示的是 _網際網路存取受限_，則代表該網路沒有可提供的登入頁面。它已經連線，但背後的網際網路沒有回應。

## 分享你的 Wi-Fi

你不用把一長串密碼唸出來，只要在連著 Wi-Fi 時，於 Omarchy 選單（`Super + Space`）中執行 _設定 > 網路 > QR Code_ 即可。畫面上會出現一個 QR code，任何手機相機掃描後都能加入。這是那種一旦知道有這功能，你就會比想像中更常使用的東西。

如果你真的需要密碼本身，`omarchy network password <interface>` 會把它印出來。

## 公司與大學 Wi-Fi

若是 eduroam 或公司 Wi-Fi，請按照你所屬機構的 Linux 設定說明操作。使用它提供的連線設定檔，或在 NetworkManager 中設定它指定的驗證方法、受信任憑證和伺服器名稱。

Omarchy 網路面板及其 Wi-Fi 指令都能用使用者名稱和密碼短語建立 PEAP/MSCHAPv2 設定檔。兩者都會把伺服器憑證設定留空，所以你的電腦無法驗證該網路是否屬於你的機構。

## 隱藏網路

不會廣播名稱的網路不會出現在清單中，所以你要從終端機依名稱加入：

```
nmcli --ask device wifi connect "Basement" hidden yes
```

如果出現提示，請輸入 Wi-Fi 密碼。NetworkManager 會儲存這次連線，供下次使用。

## 在乙太網路上使用靜態 IP

乙太網路會自動取得位址。如果你需要固定位址，例如用在伺服器上，或是用在沒有 DHCP 的網路上，請從終端機設定：

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` 會恢復自動取得位址，而 `omarchy network ethernet status` 會顯示連線速度和目前位址。如果你用 `--dns` 設定了 DNS，有線連線設定檔會保留該設定。若要為整個系統恢復自動 DNS，請選擇 _設定 > 網路 > DNS > DHCP_。

## 從終端機操作網路

網路面板能做的每件事都有對應的指令，這也是你的 agent 會使用的指令：

| 指令 | 用途 |
| --- | --- |
| `omarchy network wifi status` | 無線功能、連線、訊號、頻段和 IP |
| `omarchy network wifi list --rescan` | 附近的網路（`--known` 可查看已儲存的網路） |
| `omarchy network wifi connect <ssid>` | 加入網路 |
| `omarchy network wifi disconnect` | 離開目前的網路 |
| `omarchy network wifi forget <ssid>` | 刪除已儲存的網路 |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi 無線功能 |
| `omarchy network ethernet status` | 有線介面、連線速度和 IP |
| `omarchy network ethernet static`, `dhcp` | 固定或自動位址 |

為大多數指令加上 `--json`，就能得到可供腳本讀取的輸出。

## DNS

Omarchy 會使用你的網路透過 DHCP 提供的任何 DNS。你可以在 _設定 > 網路 > DNS_ 下為整台機器覆寫這項設定，在那裡只要點一下就能選用 Cloudflare 和 Google。選擇 _自訂_ 就能輸入你自己的伺服器。

從終端機執行 `omarchy dns` 會印出目前的提供者，而 `omarchy dns Cloudflare` 會設定其中一個。

## 鎖定 Wi-Fi 頻段

如果你的路由器把 2.4GHz、5GHz 和 6GHz 放在同一個網路名稱下，你的筆電有時會死守著慢的那個頻段。`omarchy network band` 會顯示你目前在哪個頻段，而 `omarchy network band 5` 會把它鎖定。請用 `auto` 讓它再次自動選擇。

這會鎖定頻段，而不是特定的存取點，所以你還是能像平常一樣在 AP 之間漫遊。

## 速度有多快？

_觸發 > 速度測試 > 網路_ 會用一對儀表測量你的實際上傳與下載速度。從終端機執行則是 `omarchy network speedtest down` 或 `up`。它會對 Omarchy 自己的服務進行測量，而且只計算自己的測試傳輸；所以同時進行的其他下載會拖慢結果，但不會被加進結果裡。（如果你在測試另一個瓶頸，該選單中它旁邊還有一個磁碟速度測試。）

## 重新命名你的電腦

你的電腦名稱就是其他機器在網路上和 Tailscale 中看到的名稱。你是在設定時選定的，而你可以在 Omarchy 選單中用 _設定 > 網路 > Hostname_ 更改它，或在終端機中執行 `omarchy setup hostname workshop`。

名稱可以使用字母、數字和連字號，最多 63 個字元，且開頭和結尾不能是連字號。

## 防火牆

防火牆預設開啟，並會阻擋所有傳入流量，只有一個例外：53317 連接埠，這樣 LocalSend 檔案分享（請參閱 [GUI](20-guis.md)）才能開箱即用。

SSH 是用來從遠端登入這台機器的，它預設關閉，直到你用 _設定 > 安全性 > SSH > 允許登入_ 開啟它為止；這個操作會啟動服務、開啟受到速率限制以抵禦暴力破解的 22 連接埠，並授權一把金鑰。Docker 也同樣受到嚴格管制，所以容器不會意外把自己暴露給全世界。完整說明請參閱[安全性](49-security.md#the-firewall)。

## Tailscale

[Tailscale](https://tailscale.com/) 是一種網狀 VPN，能讓你透過網際網路連到你所有的電腦和伺服器，過程既簡單又安全。請用 _安裝 > 服務 > Tailscale_ 安裝它。

這樣頂部列中就會出現一個 Tailscale 面板，它可以連線和中斷你的 tailnet（這是 Tailscale 對你的私有機器網路的稱呼）、切換帳號，以及選取出口節點。你自己的機器和 Mullvad 地區都會出現在該清單中。

該面板也能瀏覽你的機器，而且 Taildrop（Tailscale 的檔案傳送功能）就在那裡：

| 按鍵 | 對選定的機器 |
| --- | --- |
| `s` | 傳送檔案給它 |
| `c` | 複製它的 IP |
| `n` | 複製它的名稱 |
| `d` | 複製它的完整 DNS 名稱 |

終端機中的等效指令是 `omarchy tailscale send <machine> [file...]`。傳送給你的檔案會自動落入 `~/Downloads`，而宣布檔案送達的通知會一直等到你點開它或將它關閉為止，所以即使檔案在你不在時送達，你回來時它還會在那裡。

安裝它還會多出一個用於 Tailscale 管理主控台的網頁應用程式。

### 連到另一個 tailnet

Tailscale 同一時間只能待在一個 tailnet 上，所以要從你家裡的 tailnet 連到工作用的機器，就代表你得來回切換。橋接功能可以省去這個麻煩。在 Tailscale 面板中挑選另一個連線並按下 `b`（或其橋接按鈕），在瀏覽器中登入它；接著，即使 Tailscale 保持在原處，它的機器也會透過 ssh 以 `<machine>.<tailnet>.local` 回應：

```
ssh server.example.com.local
```

這涵蓋了所有透過 ssh 進行的操作，例如 git、rsync、scp 和遠端終端機。像 `https://server.example.com/app.git` 這樣的 Git 遠端也能運作，而且用的是標準連接埠。它的網站能在 Chromium、Chrome 和 Brave 中以它們自己的名稱開啟，例如 `https://server.example.com` 或機器的 `ts.net` 名稱，但前提是橋接後瀏覽器已重新啟動，而 Omarchy 會主動幫你做這件事。當橋接中斷時，這些網站會直接連線，所以當 Tailscale 本身就在該 tailnet 上時，它們還是能開啟。橋接會在另一個 tailnet 中以一台獨立機器的形式出現，它的名稱是在這台機器的名稱後面加上 `-bridge`，而且每次登入時都會再次啟動，直到你再按一次 `b` 為止。那會將它登出，讓它以離線狀態留在另一個 tailnet 的機器清單中，直到有人在管理主控台中將它移除。它的機器也會出現在面板的 Machines 底下，所用的名稱就是 ssh 連到它們時用的名稱，而且 Taildrop 能與你在那裡的自有裝置雙向運作：從面板傳送檔案給它們，而它們傳給橋接的東西會像其他檔案一樣落入 `~/Downloads`。終端機中的等效指令是 `omarchy tailscale bridge add|remove|list`。

## 其他 VPN

Tailscale 和 NordVPN 在 _安裝 > 服務_ 底下都有安裝程式（請參閱[商業應用程式與服務](22-commercial-apps-services.md)）。至於你的雇主或提供者以設定檔形式給你的 VPN，你要直接從終端機使用 NetworkManager。網路面板不會列出 VPN 連線，所以開啟和關閉它們也要在那裡進行。

**WireGuard** 不需要安裝任何東西。使用你拿到的 `.conf` 檔案：

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

該連線會以檔案來命名。NetworkManager 會為匯入的隧道啟用自動連線。對於想手動啟動的連線，請執行 `nmcli connection modify work connection.autoconnect no`。請將原始設定檔妥善保密，因為它含有你的私鑰。

**OpenVPN** 需要先安裝 NetworkManager 的外掛程式，而它並未預先安裝：

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

如果 VPN 需要使用者名稱和密碼，`--ask` 會提示你輸入。`nmtui` 也能開啟和關閉這兩種連線，位置在 _啟用一個連線_ 底下。

## 當它停止運作時

重新開機之前，請先試著單獨重新啟動出問題的那個部分：Omarchy 選單中的 _更新 > 硬體 > Wi-Fi_。請參閱[疑難排解](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working)。

若要檢查 Wi-Fi 和 Bluetooth 硬體到底有沒有在運作，請執行 `omarchy rollcall`。請參閱[我的硬體全都正常運作嗎？](50-troubleshooting.md#is-all-my-hardware-working)。
