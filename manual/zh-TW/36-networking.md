# 網路

要連上 Wi-Fi，點一下[頂部列](09-the-top-bar.md)裡的網路圖示，或按下 `Super + Ctrl + N`。該面板會掃描 Wi-Fi 網路、顯示訊號強度並進行連線。Ethernet 則完全不需要任何設定：插上線就能用。

如果你比較想留在終端機裡，`nmtui` 提供相同的控制功能，而且也有一個 `omarchy network` 指令群組，[下方](#networking-from-the-terminal)會說明。這一切背後用的是 NetworkManager，也就是 Linux 標準的網路服務。

## 登入飯店與機場的 Wi-Fi

飯店、機場與咖啡店通常讓你加入它們的 Wi-Fi，但會擋住網際網路，直到你在網頁上登入或接受它們的條款為止。Omarchy 會注意到網路有這種情況。

1. 照常從網路面板（`Super + Ctrl + N`）連線到該網路。
2. 該網路會標示為 _需要登入_，面板會顯示 _登入網路_ 按鈕。點下去。
3. 該網路的登入頁面會在一個小浮動視窗中開啟。登入或接受條款。
4. 一旦你上線，視窗會自行關閉。

如果你使用 [Tailscale](#tailscale) 出口節點，Omarchy 會在你登入期間暫停它，因為透過隧道連不到登入頁面，並在你上線後把同一個出口節點重新開啟。它兩次動作時都會用通知告訴你。

如果面板改為顯示 _網際網路存取受限_，表示該網路沒有登入頁面可提供。它已經連線，但它後面的網際網路沒有回應。

## 分享你的 Wi-Fi

不必把一長串密碼唸出來，只要你在 Wi-Fi 上，於 Omarchy 選單（`Super + Space`）執行 _設定 > 網路 > QR Code_。畫面上就會出現一個 QR code，任何手機相機掃一下就能加入。這種東西一旦知道有，你會發現自己用得比預期還多。

如果你真的需要密碼本身，`omarchy network password <interface>` 會把它印出來。

## 公司與大學的 Wi-Fi

對於 eduroam 或公司 Wi-Fi，請依照你所屬機構的 Linux 設定說明操作。使用它提供的連線設定檔，或在 NetworkManager 中設定它指定的驗證方式、信任憑證與伺服器名稱。

Omarchy 網路面版與其 Wi-Fi 指令可以從使用者名稱與密碼建立 PEAP/MSCHAPv2 設定檔。兩者都會把伺服器憑證設定留空，所以你的電腦無法驗證這個網路確實屬於你的機構。

## 隱藏網路

不廣播名稱的網路不會出現在清單裡，所以你要從終端機以名稱加入它：

```
nmcli --ask device wifi connect "Basement" hidden yes
```

如果出現提示，輸入 Wi-Fi 密碼。NetworkManager 會保存這次連線，供下次使用。

## Ethernet 的靜態 IP

Ethernet 會自動取得它的位址。如果你需要固定位址，例如給伺服器用，或用在沒有 DHCP 的網路上，請從終端機設定：

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` 會恢復自動取得位址，`omarchy network ethernet status` 會顯示連結速度與目前的位址。如果你用 `--dns` 設定 DNS，有線設定檔會保留該設定。要在全系統恢復自動 DNS，請選擇 _設定 > 網路 > DNS > DHCP_。

## 從終端機操作網路

網路面板做的每件事都有對應的指令，這也是你的 agent 所用的方式：

| 指令 | 功能說明 |
| --- | --- |
| `omarchy network wifi status` | 無線電、連線、訊號、頻段與 IP |
| `omarchy network wifi list --rescan` | 附近的網路（`--known` 顯示已保存的網路） |
| `omarchy network wifi connect <ssid>` | 加入一個網路 |
| `omarchy network wifi disconnect` | 離開目前的網路 |
| `omarchy network wifi forget <ssid>` | 刪除一個已保存的網路 |
| `omarchy network wifi on`、`off`、`toggle` | Wi-Fi 無線電 |
| `omarchy network ethernet status` | 有線介面、連結速度與 IP |
| `omarchy network ethernet static`、`dhcp` | 固定或自動位址 |

給它們大多數加上 `--json`，就能得到指令碼可以讀取的輸出。

## DNS

Omarchy 使用你的網路透過 DHCP 發放的 DNS。你可以在 _設定 > 網路 > DNS_ 覆寫整台機器的設定，Cloudflare 與 Google 都只要點一下就能選。若要輸入你自己的伺服器，請選 _自訂_。

在終端機中，`omarchy dns` 會印出目前的提供者，`omarchy dns Cloudflare` 會設定一個。

## 鎖定 Wi-Fi 頻段

如果你的路由器把 2.4GHz、5GHz 與 6GHz 放在同一個網路名稱上，你的筆電有時會黏著慢的那個。`omarchy network band` 會顯示你目前在哪個頻段，`omarchy network band 5` 會把它鎖定。使用 `auto` 讓它再次自行選擇。

這鎖定的是頻段，而不是特定的存取點，所以你仍然可以正常地在 AP 之間漫遊。

## 速度有多快？

_觸發 > 速度測試 > 網路速度測試_ 會用一對儀表測量你實際的上傳與下載速度。在終端機中則是 `omarchy network speedtest down` 或 `up`。它測量的是 Omarchy 自家服務，只計算它自己的測試傳輸，所以同時進行的其他下載可以拖慢結果，但不會被加進結果裡。（該選單裡它的旁邊還有一個磁碟速度測試，如果你正在對另一個瓶頸做效能測試的話。）

## 重新命名你的電腦

你的電腦名稱是其他機器在網路上與 Tailscale 中看到的名稱。你在設定時選了它，你可以用 Omarchy 選單中的 _設定 > 網路 > Hostname_ 更改它，或在終端機中用 `omarchy setup hostname workshop`。

名稱可以使用字母、數字與連字號，最多 63 個字元，且不能以連字號開頭或結尾。

## 防火牆

防火牆預設開啟，並封鎖所有傳入流量，只有一個例外：53317 連接埠，讓 LocalSend 檔案分享（參見[圖形介面](20-guis.md)）開箱即用。

SSH 用於從遠端登入這台機器，在你用 _設定 > 安全性 > SSH > 允許 SSH 登入_ 開啟它之前，它是關閉的；開啟後會啟動服務、開啟 22 連接埠並對暴力破解做速率限制，還會授權一把金鑰。Docker 也受到嚴格管制，所以容器不會不小心把自己暴露給全世界。完整說明請見[安全性](49-security.md#the-firewall)。

## Tailscale

[Tailscale](https://tailscale.com/) 是一種 mesh VPN，讓你透過網際網路簡單又安全地連到你所有的電腦與伺服器。用 _安裝 > 服務 > Tailscale_ 來安裝它。

這樣會在頂部列給你一個 Tailscale 面板，它能連線與中斷你的 tailnet（Tailscale 對你的私人機器網路的稱呼）、切換帳號，並挑選出口節點。你自己的機器與 Mullvad 地區都會出現在該清單中。

該面板也能瀏覽你的機器，而 Taildrop，也就是 Tailscale 的檔案傳送功能，就在那裡：

| 按鍵 | 對所選機器的操作 |
| --- | --- |
| `s` | 傳送檔案給它 |
| `c` | 複製它的 IP |
| `n` | 複製它的名稱 |
| `d` | 複製它的完整 DNS 名稱 |

終端機的對等指令是 `omarchy tailscale send <machine> [file...]`。傳給你的檔案會自動落在 `~/Downloads`，宣佈檔案到達的通知會一直等到你點開它或把它關掉為止，所以當你不在時出現的檔案，在你回來時仍然會在那裡。

安裝它還會加入一個給 Tailscale 管理主控台用的 web app。

### 連到另一個 tailnet

Tailscale 一次只能在一個 tailnet 上，所以從你的家用 tailnet 連到工作機器，意味著要來回切換。橋接可以省掉這件事。在 Tailscale 面板挑選另一個連線並按下 `b`（或它的橋接按鈕），在瀏覽器中登入它，它的機器就會透過 ssh 在 `<machine>.<tailnet>.local` 回應，而 Tailscale 保持在原處：

```
ssh server.example.com.local
```

這涵蓋一切透過 ssh 的東西，像是 git、rsync、scp 與遠端終端機。它的網站會在 Chromium、Chrome 與 Brave 中以它們自己的名稱開啟，像是 `https://server.example.com` 或機器的 `ts.net` 名稱，一旦瀏覽器在橋接後重新啟動就會如此，而 Omarchy 會主動提出幫你做這件事。當橋接不在時，這些網站會直接連線，所以當 Tailscale 本身就在那個 tailnet 上時，它們仍然能開啟。橋接會在另一個 tailnet 中以它自己的機器身分顯示，命名方式是在這台機器的名稱後面加上 `-bridge`，它會在每次登入時再次啟動，直到你再按一次 `b` 為止。那會把它登出，讓它留在另一個 tailnet 的機器清單中並顯示為離線，直到有人在管理主控台把它移除。它的機器也會出現在面板的 Machines 底下，用 ssh 連到它們時所用的名稱，而且 Taildrop 與你在那裡的自有裝置可以雙向運作：從面板傳送檔案給它們，它們傳給橋接的東西也會像其他檔案一樣落在 `~/Downloads`。終端機的對等指令是 `omarchy tailscale bridge add|remove|list`。

## 其他 VPN

Tailscale 與 NordVPN 在 _安裝 > 服務_ 底下有安裝程式（參見[商業應用程式與服務](22-commercial-apps-services.md)）。對於你的雇主或提供者以設定檔形式給你的 VPN，你要直接在終端機中使用 NetworkManager。網路面板不會列出 VPN 連線，所以開啟與關閉它們也在那裡進行。

**WireGuard** 不需要安裝任何東西。使用你拿到的 `.conf` 檔案：

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

連線會以該檔案來命名。NetworkManager 會為匯入的隧道啟用自動連線。對於你想要手動啟動的連線，執行 `nmcli connection modify work connection.autoconnect no`。請將原始設定檔保持私密，因為它包含你的私鑰。

**OpenVPN** 需要先有 NetworkManager 的外掛程式，而它並未預先安裝：

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

如果 VPN 需要，`--ask` 會提示輸入使用者名稱與密碼。`nmtui` 也可以在 _Activate a connection_ 底下開啟與關閉這兩種連線。

## 當它停止運作時

在重新開機之前，先試著單獨重新啟動出問題的那個部分：Omarchy 選單中的 _更新 > 硬體 > Wi-Fi_。請見[疑難排解](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working)。

要檢查 Wi-Fi 與 Bluetooth 硬體本身是否根本有在運作，執行 `omarchy rollcall`。請見[我的硬體全都正常運作嗎？](50-troubleshooting.md#is-all-my-hardware-working)。
