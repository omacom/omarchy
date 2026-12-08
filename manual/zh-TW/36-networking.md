# 網路

要連上 Wi-Fi，按一下[頂部列](09-the-top-bar.md)中的網路圖示，或按下 `Super + Ctrl + N`。該面板會掃描 Wi-Fi 網路、顯示訊號強度並進行連線。Ethernet 則什麼都不用做：插上就能用。

如果你比較想留在終端機，`nmtui` 提供相同的控制功能，另外還有 `omarchy network` 指令群組，詳見[下方](#networking-from-the-terminal)。這一切背後運作的都是 NetworkManager，也就是 Linux 的標準網路服務。

## 登入飯店與機場的 Wi-Fi

飯店、機場和咖啡廳通常讓你連上它們的 Wi-Fi，但會封鎖網際網路，直到你在網頁上登入或接受其條款。Omarchy 會察覺網路有這種要求。

1. 照常從網路面板（`Super + Ctrl + N`）連線到該網路。
2. 該網路會標示為 _需要登入_，面板上會顯示 _登入網路_ 按鈕。按一下它。
3. 該網路的登入頁面會在一個小浮動視窗中開啟。登入或接受條款。
4. 一旦上線，視窗就會自動關閉。

如果你使用 [Tailscale](#tailscale) 出口節點，Omarchy 會在你登入期間暫停它，因為透過隧道無法連到登入頁面，等你上線後再重新開啟同一個出口節點。這兩個動作發生時都會有通知告訴你。

如果面板改為顯示 _網際網路存取受限_，表示該網路沒有登入頁面可提供。它已經連線，但背後的網際網路沒有回應。

## 分享你的 Wi-Fi

不必把一長串密碼唸出來，在你連上 Wi-Fi 時，於 Omarchy 選單（`Super + Space`）中執行 _設定 > 網路 > QR Code_。這樣就會在畫面上顯示一個 QR 碼，任何手機相機掃描後都能加入。這是那種一旦知道有這個功能，你就會比預期更常用到的東西。

如果你真的需要密碼本身，`omarchy network password <interface>` 會印出它。

## 公司與大學的 Wi-Fi

如果是 eduroam 或公司 Wi-Fi，請依照你所屬機構的 Linux 設定說明操作。使用它提供的連線設定檔，或在 NetworkManager 中設定它指定的驗證方式、受信任憑證與伺服器名稱。

Omarchy 網路面板與其 Wi-Fi 指令都能以使用者名稱與通行碼建立 PEAP/MSCHAPv2 設定檔。兩者都會將伺服器憑證設定留空，因此你的電腦無法驗證該網路確實屬於你的機構。

## 隱藏網路

不廣播名稱的網路不會出現在清單中，因此要從終端機以名稱加入：

```
nmcli --ask device wifi connect "Basement" hidden yes
```

如果出現提示，請輸入 Wi-Fi 密碼。NetworkManager 會儲存這條連線，供下次使用。

## Ethernet 上的靜態 IP

Ethernet 會自動取得地址。如果你需要固定地址，例如給伺服器使用，或所在的網路沒有 DHCP，請從終端機設定：

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` 會恢復自動取得地址，`omarchy network ethernet status` 則顯示連線速度與目前地址。如果你用 `--dns` 設定了 DNS，有線設定檔會保留該設定。若要讓整個系統恢復自動 DNS，請選擇 _設定 > 網路 > DNS > DHCP_。

## 從終端機操作網路

網路面板能做的每件事都有對應指令，你的 agent 用的也是這些指令：

| 指令 | 作用 |
| --- | --- |
| `omarchy network wifi status` | 無線電、連線、訊號、頻段與 IP |
| `omarchy network wifi list --rescan` | 附近的網路（`--known` 則為已儲存的網路） |
| `omarchy network wifi connect <ssid>` | 加入一個網路 |
| `omarchy network wifi disconnect` | 離開目前的網路 |
| `omarchy network wifi forget <ssid>` | 刪除已儲存的網路 |
| `omarchy network wifi on`、`off`、`toggle` | Wi-Fi 無線電 |
| `omarchy network ethernet status` | 有線介面、連線速度與 IP |
| `omarchy network ethernet static`、`dhcp` | 固定或自動地址 |

為大多數指令加上 `--json`，就能得到指令碼可讀取的輸出。

## DNS

Omarchy 會使用你的網路透過 DHCP 發放的任何 DNS。你可以在 _設定 > 網路 > DNS_ 底下為整台機器覆寫這一項，在那裡 Cloudflare 與 Google 只要按一下就能選用。選 _自訂_ 可以輸入你自己的伺服器。

從終端機來看，`omarchy dns` 會印出目前的供應商，`omarchy dns Cloudflare` 則可設定一個。

## 鎖定 Wi-Fi 頻段

如果你的路由器把 2.4GHz、5GHz 與 6GHz 放在同一個網路名稱下，你的筆電有時會死守著慢的那個。`omarchy network band` 會顯示你目前在哪個頻段，`omarchy network band 5` 則把它鎖定下來。用 `auto` 可以讓它再次自行選擇。

這是鎖定頻段，而不是特定的存取點，因此你仍可在各個 AP 之間正常漫遊。

## 速度有多快？

_觸發 > 測速 > 網路測速_ 會用一對儀表測量你實際的上行與下行速度。從終端機則是 `omarchy network speedtest down` 或 `up`。它會對 Omarchy 自己的服務進行測量，而且只計算它自己的測試傳輸量，因此同時進行的其他下載可能會讓結果變慢，但不會計入其中。（如果你要測的是另一個瓶頸，該選單裡它的旁邊還放了一個磁碟測速。）

## 重新命名你的電腦

你電腦的名稱，就是其他機器在網路上與 Tailscale 中看到的名稱。你在安裝設定時選定了它，你可用 Omarchy 選單中的 _設定 > 網路 > 主機名稱_ 修改它，或在終端機中執行 `omarchy setup hostname workshop`。

名稱可使用英文字母、數字與連字號，最多 63 個字元，且不能以連字號開頭或結尾。

## 防火牆

防火牆預設開啟，並封鎖所有傳入流量，只有一個例外：53317 連接埠，好讓 LocalSend 檔案分享（參見[圖形介面](20-guis.md)）開箱即可使用。

SSH 是用來從遠端登入這台機器的，預設是關閉的，直到你用 _設定 > 安全性 > SSHD_ 開啟它為止；這會啟動該服務、開啟 22 連接埠並針對暴力破解進行速率限制，還會授權一把金鑰。Docker 也受到嚴格限制，因此容器不會意外向全世界暴露自己。完整說明請參見[安全性](49-security.md#the-firewall)。

## Tailscale

[Tailscale](https://tailscale.com/) 是一個 mesh VPN，讓你透過網際網路連到你所有的電腦與伺服器變得既簡單又安全。用 _安裝 > 服務 > Tailscale_ 安裝它。

這樣你在頂部列就會有一個 Tailscale 面板，可連線與中斷你的 tailnet（這是 Tailscale 對你的私人機器網路的稱呼）、切換帳號，以及挑選出口節點。你自己的機器與 Mullvad 地區都會出現在該清單中。

該面板也能瀏覽你的機器，而 Taildrop，也就是 Tailscale 的檔案傳送功能，就在那裡：

| 按鍵 | 對所選機器的操作 |
| --- | --- |
| `s` | 傳送檔案給它 |
| `c` | 複製它的 IP |
| `n` | 複製它的名稱 |
| `d` | 複製它的完整 DNS 名稱 |

終端機的對應指令是 `omarchy tailscale send <machine> [file...]`。傳給你的檔案會自動落入 `~/Downloads`，宣布檔案到達的通知會一直等到你點開它或將它關閉為止，因此在你不在時送達的檔案，等你回來時還會在那裡。

安裝它還會新增一個用於 Tailscale 管理主控台的網頁應用程式。

## 其他 VPN

Tailscale 與 NordVPN 在 _安裝 > 服務_ 底下都有安裝程式（參見[商業應用程式與服務](22-commercial-apps-services.md)）。如果是雇主或供應商以設定檔形式給你的 VPN，你要從終端機直接使用 NetworkManager。網路面板不會列出 VPN 連線，因此開啟與關閉 VPN 也要在那裡進行。

**WireGuard** 不需要安裝任何東西。拿你收到的 `.conf` 檔案：

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

這條連線會以該檔案命名。NetworkManager 會為匯入的隧道啟用自動連線。對於你想手動啟動的連線，請執行 `nmcli connection modify work connection.autoconnect no`。請將原始設定檔妥善保密，因為它含有你的私鑰。

**OpenVPN** 必須先取得 NetworkManager 的外掛程式，該程式並未預先安裝：

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

如果 VPN 需要使用者名稱與密碼，`--ask` 會提示你輸入。`nmtui` 也能在 _啟用連線_ 底下開啟或關閉這兩種連線。

## 當它停止運作時

在重新開機之前，請先試著單獨重新啟動出問題的那個部分：Omarchy 選單中的 _更新 > 硬體 > Wi-Fi_。參見[疑難排解](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working)。

若要檢查 Wi-Fi 與 Bluetooth 硬體究竟是否還在運作，請執行 `omarchy rollcall`。參見[我的硬體全都正常運作嗎？](50-troubleshooting.md#is-all-my-hardware-working)。
