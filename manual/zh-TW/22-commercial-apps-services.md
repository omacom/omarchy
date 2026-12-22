# 商業應用程式與服務

Omarchy 主要專注於提供免費、開放原始碼軟體，但對此並不抱持教條。有時候最佳解決方案就是商業產品，這完全沒問題。以下列出 Omarchy 提供簡易安裝方式的部分選項。大多數都位於 Omarchy 選單 (`Super + Space`) 的 _Install > Service_ 下。

## 1Password

將密碼保存在密碼管理員中是最佳做法。如果是在團隊中工作，更是如此。而 [1Password](https://1password.com/) 是很棒的解決方案，還附帶命令列工具，可在指令碼中整合金鑰查詢。

你可以用 `Super + Shift + /` 啟動 1Password。如果尚未安裝，這個快捷鍵會先啟動安裝程序（你也可以從 Omarchy 選單使用 _Install > Service > 1Password_）。安裝程式也會一併安裝 1Password 命令列工具，並為 Chrome 與 Chromium 設定 1Password 擴充功能；重新啟動瀏覽器即可載入它。

## Bitwarden

[Bitwarden](https://bitwarden.com/) 是密碼管理員領域的開放原始碼替代方案，免費方案已能涵蓋大多數個人用途。從 Omarchy 選單使用 _Install > Service > Bitwarden_ 來安裝，它也會一併安裝 Bitwarden 命令列工具。

## Spotify

[Spotify](https://spotify.com/) 是全球最受歡迎的音樂串流服務。Omarchy 以 [網頁應用程式](19-web-apps.md) 的形式提供它，讓你能使用完整的播放器、媒體鍵和 Spotify Connect，但不支援離線下載。用 `Super + Shift + M` 啟動它。

## Slack

[Slack](https://slack.com/) 是許多團隊溝通的地方，無論是公司內部還是與外部合作者。從 Omarchy 選單使用 _Install > Service > Slack_ 來安裝，安裝完成後就會自動開啟。

## Notion

[Notion](https://www.notion.com/) 是用於筆記、文件和專案的工作空間。從 Omarchy 選單使用 _Install > Service > Notion_ 來安裝它的桌面應用程式。

## WeChat

[WeChat](https://www.wechat.com/) 是中國大多數人日常使用的通訊應用程式，用來聊天、通話，並與住在中國的任何人保持聯繫。從 Omarchy 選單使用 _Install > Service > WeChat_ 來安裝 Tencent 官方的 Linux 用戶端，安裝完成後就會自動開啟。它僅適用於 x86 電腦。

## Dropbox

[Dropbox](https://www.dropbox.com/) 是在不同機器之間同步檔案，同時在雲端保存備份的好方法。若要設定它，從 Omarchy 選單選擇 _Install > Service > Dropbox_。它會在頂部列新增一個 Dropbox 圖示：點選它來登入，然後使用同一個面板查看你的儲存空間，並開啟最近同步的檔案。

## Tailscale

[Tailscale](https://tailscale.com/) 是一種網狀 VPN：它會將你所有的電腦和伺服器加入同一個私人網路，也就是你的 tailnet，讓它們能透過網際網路安全地互相連線。若要設定它，從 Omarchy 選單選擇 _Install > Service > Tailscale_。

它會取得一個 [頂部列面板](09-the-top-bar.md#tailscale-and-dropbox)、一個用於管理主控台的網頁應用程式，以及用於在你的機器之間傳送檔案的 Taildrop。請參閱 [網路](36-networking.md)。

## ONCE

[ONCE](https://once.com/) 是 37signals 的軟體系列，購買一次即可在你自己的伺服器上執行，例如 Campfire 聊天系統。從 Omarchy 選單選擇 _Install > Service > ONCE_ 來安裝它，它會啟用其背景服務，並帶你進入 ONCE 終端介面，讓你從那裡繼續進行。

## NordVPN

[NordVPN](https://nordvpn.com/) 是一種標準 VPN 服務，讓你的網際網路流量可以從全球大多數地區流出。若要設定它，從 Omarchy 選單選擇 _Install > Service > NordVPN_。在它要求的重新開機後，執行 `nordvpn login` 來進行驗證。
