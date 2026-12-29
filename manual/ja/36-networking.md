# ネットワーク

Wi-Fi に接続するには、[トップバー](09-the-top-bar.md) のネットワークアイコンをクリックするか、`Super + Ctrl + N` を押します。そのパネルは Wi-Fi ネットワークをスキャンし、信号強度を表示して、接続します。Ethernet はまったく何も要りません。ケーブルを差し込めば動きます。

ターミナルで済ませたいなら、`nmtui` で同じ操作ができます。`omarchy network` コマンドグループもあり、[下](#networking-from-the-terminal) で説明しています。その裏側にあるのは NetworkManager、標準的な Linux ネットワークサービスです。

## ホテルや空港の Wi-Fi へのサインイン

ホテル、空港、カフェでは、Wi-Fi には接続できても、Web ページでサインインするか利用規約に同意するまでインターネットがブロックされることがよくあります。Omarchy は、ネットワークがそうなっているときに気づきます。

1. ネットワークパネル（`Super + Ctrl + N`）から、いつもどおりネットワークに接続します。
2. ネットワークには _サインインが必要です_ と表示され、パネルに _ネットワークにサインイン_ ボタンが出ます。それをクリックします。
3. ネットワークのサインインページが小さなフローティングウィンドウで開きます。サインインするか、利用規約に同意します。
4. オンラインになると、ウィンドウは自動的に閉じます。

[Tailscale](#tailscale) の exit node を使っている場合、Omarchy はサインイン中はそれを一時停止します。サインインページにはトンネル経由では届かないからです。そしてオンラインになると、同じ exit node を再び有効にします。どちらのときも通知で知らせます。

パネルに代わりに _インターネットアクセスが制限されています_ と表示される場合は、そのネットワークには表示すべきサインインページがありません。接続はしていますが、その先のインターネットが応答していないのです。

## Wi-Fi を共有する

長いパスワードを声に出して読み上げるよりも、Wi-Fi に接続中に Omarchy メニュー（`Super + Space`）で _Setup > Network > QR Code_ を実行してください。画面に QR コードが表示され、どの電話のカメラでもスキャンして接続できます。知っておくと、思った以上によく使う機能のひとつです。

パスワード自体が本当に必要な場合は、`omarchy network password <interface>` で表示できます。

## 勤務先や大学の Wi-Fi

eduroam や勤務先の Wi-Fi については、所属機関の Linux 向けセットアップ手順に従ってください。提供される接続プロファイルを使うか、NetworkManager で、指定された認証方式、信頼する証明書、サーバー名を設定してください。

Omarchy のネットワークパネルとその Wi-Fi コマンドでは、ユーザー名とパスフレーズから PEAP/MSCHAPv2 プロファイルを作成できます。どちらもサーバー証明書の設定は空白のままなので、コンピューターはそのネットワークが本当に所属機関のものかどうかを確認できません。

## 非表示のネットワーク

名前をブロードキャストしないネットワークは一覧に表示されないので、ターミナルから名前で接続します：

```
nmcli --ask device wifi connect "Basement" hidden yes
```

求められたら、Wi-Fi パスワードを入力します。NetworkManager は次回のために接続を保存します。

## Ethernet で静的 IP を使う

Ethernet はアドレスを自動的に取得します。サーバー用や、DHCP がないネットワークなど、固定アドレスが必要な場合は、ターミナルから設定します：

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` で自動アドレス取得に戻り、`omarchy network ethernet status` でリンク速度と現在のアドレスが表示されます。`--dns` で DNS を設定すると、有線プロファイルはその設定を保持します。システム全体で自動 DNS に戻すには、_Setup > Network > DNS > DHCP_ を選びます。

## ターミナルからのネットワーキング

ネットワークパネルでできることにはすべてコマンドがあり、それはあなたの agent も使うものです：

| コマンド | 動作 |
| --- | --- |
| `omarchy network wifi status` | 無線、接続、信号、帯域、IP |
| `omarchy network wifi list --rescan` | 近くのネットワーク（保存済みのものは `--known`） |
| `omarchy network wifi connect <ssid>` | ネットワークに接続する |
| `omarchy network wifi disconnect` | 現在のネットワークから切断する |
| `omarchy network wifi forget <ssid>` | 保存済みのネットワークを削除する |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi の無線 |
| `omarchy network ethernet status` | 有線インターフェース、リンク速度、IP |
| `omarchy network ethernet static`, `dhcp` | 固定アドレスまたは自動アドレス |

ほとんどのコマンドには `--json` を付けると、スクリプトで読み取れる出力が得られます。

## DNS

Omarchy は、ネットワークが DHCP 経由で配布する DNS を使います。マシン全体について _Setup > Network > DNS_ でそれを上書きでき、Cloudflare と Google はワンクリックで選べます。自分でサーバーを入力するには _Custom_ を選びます。

ターミナルからは、`omarchy dns` で現在のプロバイダーが表示され、`omarchy dns Cloudflare` で設定できます。

## Wi-Fi の周波数帯を固定する

ルーターが 2.4GHz、5GHz、6GHz を同じネットワーク名にまとめていると、ノートパソコンが遅い方にしがみつくことがあります。`omarchy network band` で今どの帯域にいるかを表示し、`omarchy network band 5` で固定します。再び自動で選ばせるには `auto` を使います。

これは特定のアクセスポイントではなく帯域を固定するものなので、AP 間のローミングは通常どおり行われます。

## 速度はどれくらい？

_Trigger > Speed Test > Network_ は、一対のダイヤルで実際のアップロードとダウンロードの速度を測定します。ターミナルからは `omarchy network speedtest down` または `up` です。測定は Omarchy 独自のサービスに対して行われ、自身のテスト転送だけを数えるので、同時に走っている他のダウンロードは結果を遅くすることはあっても、結果に加算されることはありません。（そのメニューの隣にはディスク速度テストもあります。もう一方のボトルネックをベンチマークしたいならどうぞ。）

## コンピューターの名前を変更する

コンピューターの名前は、他のマシンがネットワーク上や Tailscale で目にするものです。セットアップ時に決めたもので、Omarchy メニューの _Setup > Network > Hostname_ か、ターミナルで `omarchy setup hostname workshop` を使って変更します。

名前には文字、数字、ハイフンが使え、最大 63 文字までで、ハイフンで始まったり終わったりすることはできません。

## ファイアウォール

ファイアウォールはデフォルトで有効で、受信トラフィックをすべてブロックしますが、ひとつだけ例外があります。ポート 53317 で、LocalSend のファイル共有（[GUI](20-guis.md) を参照）がそのまま使えるようにするためです。

このマシンにリモートでログインするための SSH は、_Setup > Security > SSH > Allow Logins_ で有効にするまでオフです。有効にするとサービスが起動し、ブルートフォース対策のレート制限付きでポート 22 が開き、鍵が認可されます。Docker も制限されているので、コンテナがうっかり世界に自分を公開してしまうことはありません。詳細は [セキュリティ](49-security.md#the-firewall) を参照してください。

## Tailscale

[Tailscale](https://tailscale.com/) はメッシュ VPN で、インターネット経由で自分のすべてのコンピューターやサーバーに届くことをシンプルかつ安全にします。_Install > Service > Tailscale_ でインストールします。

トップバーに Tailscale パネルが追加され、tailnet（あなたのマシンのプライベートネットワークに対する Tailscale の呼び名）への接続と切断、アカウントの切り替え、exit node の選択ができます。自分のマシンと Mullvad の地域の両方がその一覧に表示されます。

パネルではマシンを閲覧もでき、Tailscale のファイル送信機能である Taildrop もそこにあります：

| キー | 選択したマシンに対して |
| --- | --- |
| `s` | ファイルを送信する |
| `c` | IP をコピーする |
| `n` | 名前をコピーする |
| `d` | 完全な DNS 名をコピーする |

ターミナルでの同等操作は `omarchy tailscale send <machine> [file...]` です。あなたに送られたファイルは自動で `~/Downloads` に届き、到着を知らせる通知は、あなたがクリックして開くか閉じるまで待つので、離席中に届いたファイルも戻ってきたときにまだそこにあります。

インストールすると、Tailscale の管理コンソール用の Web アプリも追加されます。

### 別の tailnet に届く

Tailscale は一度にひとつの tailnet にしかいられないので、自宅の tailnet から職場のマシンに届くには切り替えを繰り返すことになります。ブリッジがその手間を省きます。Tailscale パネルで別の接続を選び、`b` を押す（またはそのブリッジボタンを押す）かして、ブラウザでそれにサインインすると、Tailscale は今の場所に留まったまま、そのマシンが ssh で `<machine>.<tailnet>.local` に応答します：

```
ssh server.example.com.local
```

これは ssh を通るものすべて、たとえば git、rsync、scp、リモートターミナルをカバーします。`https://server.example.com/app.git` のような Git リモートも、標準ポートで動きます。その Web サイトは、ブリッジ後にブラウザが再起動すれば、`https://server.example.com` やマシンの `ts.net` 名といった自前の名前で Chromium、Chrome、Brave で開きます。再起動は Omarchy が代わりにやるか申し出ます。ブリッジが落ちている間、それらのサイトは直接接続するので、Tailscale 自体がその tailnet にいるときでも開きます。ブリッジは別の tailnet に独自のマシンとして表示され、このマシンの名前に `-bridge` を付けた名前になり、`b` をもう一度押すまでログインのたびに再起動します。もう一度押すとサインアウトし、誰かが管理コンソールで削除するまで、別の tailnet のマシン一覧にオフラインとして残ります。そのマシンもパネルの Machines の下に、ssh で届く名前で表示され、Taildrop はそこの自分のデバイスと双方向に動きます。パネルからファイルを送れますし、向こうがブリッジに送ったものは他のものと同様に `~/Downloads` に届きます。ターミナルでの同等操作は `omarchy tailscale bridge add|remove|list` です。

## その他の VPN

Tailscale と NordVPN には _Install > Service_ の下にインストーラーがあります（[商用アプリとサービス](22-commercial-apps-services.md) を参照）。雇用主やプロバイダーから設定ファイルとして渡される VPN については、ターミナルから NetworkManager を直接使います。ネットワークパネルには VPN 接続は一覧表示されないので、オン・オフもそこで行います。

**WireGuard** は何もインストールする必要がありません。渡された `.conf` ファイルで：

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

接続名はファイルにちなんだものになります。NetworkManager はインポートしたトンネルについて自動接続を有効にします。手動で開始したい接続については、`nmcli connection modify work connection.autoconnect no` を実行します。元の設定ファイルには秘密鍵が含まれているので、非公開に保ってください。

**OpenVPN** にはまず NetworkManager のプラグインが必要ですが、プリインストールはされていません：

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` は、VPN が要求する場合にユーザー名とパスワードの入力を求めます。`nmtui` でも _Activate a connection_ の下でどちらの種類もオン・オフできます。

## 動かなくなったとき

再起動する前に、問題のある部分だけを再起動してみてください。Omarchy メニューの _Update > Hardware > Wi-Fi_ です。[トラブルシューティング](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working) を参照してください。

Wi-Fi と Bluetooth のハードウェアがそもそも動いているか確認するには、`omarchy rollcall` を実行します。[すべてのハードウェアは動いているか？](50-troubleshooting.md#is-all-my-hardware-working) を参照してください。
