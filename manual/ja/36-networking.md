# ネットワーキング

Wi-Fi に接続するには、[トップバー](09-the-top-bar.md) のネットワークアイコンをクリックするか、`Super + Ctrl + N` を押します。そのパネルは Wi-Fi ネットワークをスキャンし、信号強度を表示して、接続します。Ethernet は何も必要ありません。差し込むだけで動作します。

ターミナルで済ませたい場合は、`nmtui` で同じ操作ができますし、`omarchy network` コマンドグループもあり、[以下](#networking-from-the-terminal) で説明しています。その裏側はすべて、Linux の標準的なネットワーキングサービスである NetworkManager です。

## ホテルや空港の Wi-Fi へのサインイン

ホテル、空港、コーヒーショップでは、Wi-Fi には参加できても、Web ページでサインインするか利用規約に同意するまでインターネットがブロックされることがよくあります。Omarchy はネットワークがこうなっているときに気づきます。

1. いつもどおりネットワークパネル（`Super + Ctrl + N`）からネットワークに接続します。
2. ネットワークには _Sign-in required_ と表示され、パネルには _Sign into network_ ボタンが表示されます。これをクリックします。
3. ネットワークのサインインページが小さなフローティングウィンドウで開きます。サインインするか、利用規約に同意します。
4. オンラインになると、ウィンドウは自動的に閉じます。

[Tailscale](#tailscale) の exit node を使っている場合、Omarchy はサインイン中はそれを一時停止します。サインインページにはトンネル経由では到達できないからです。そしてオンラインになると、同じ exit node を再びオンにします。どちらの操作も、通知で知らせます。

代わりにパネルに _Limited internet access_ と表示される場合、そのネットワークには提示できるサインインページがありません。接続はしていますが、その向こうのインターネットが応答していないのです。

## Wi-Fi を共有する

長いパスワードを声に出して読むのではなく、Wi-Fi に接続中に Omarchy メニュー（`Super + Space`）で _Setup > Network > QR Code_ を実行してください。画面に QR コードが表示され、どの電話のカメラでもスキャンして参加できます。存在を知ると、思ったよりよく使うものの一つです。

パスワード自体が実際に必要な場合は、`omarchy network password <interface>` で表示できます。

## 仕事用と大学の Wi-Fi

eduroam や仕事用 Wi-Fi については、所属機関の Linux 向けセットアップ手順に従ってください。提供される接続プロファイルを使うか、指定された認証方式、信頼する証明書、サーバー名を NetworkManager で設定します。

Omarchy のネットワークパネルとその Wi-Fi コマンドは、ユーザー名とパスフレーズから PEAP/MSCHAPv2 プロファイルを作成できます。どちらもサーバー証明書の設定を空白のままにするため、コンピューターはそのネットワークが所属機関のものかどうかを検証できません。

## 非表示のネットワーク

名前をブロードキャストしないネットワークはリストに表示されないので、ターミナルから名前で参加します：

```
nmcli --ask device wifi connect "Basement" hidden yes
```

求められたら、Wi-Fi パスワードを入力してください。NetworkManager は次回のために接続を保存します。

## Ethernet での静的 IP

Ethernet はアドレスを自動的に取得します。サーバー用や、DHCP のないネットワーク用などで固定アドレスが必要な場合は、ターミナルから設定します：

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` で自動アドレス取得に戻り、`omarchy network ethernet status` でリンク速度と現在のアドレスを確認できます。`--dns` で DNS を設定すると、有線プロファイルはその設定を保持します。システム全体で自動 DNS に戻すには、_Setup > Network > DNS > DHCP_ を選択してください。

## ターミナルからのネットワーキング

ネットワークパネルでできることにはすべてコマンドがあり、それはあなたの agent が使うものでもあります：

| コマンド | 動作 |
| --- | --- |
| `omarchy network wifi status` | 無線、接続、信号、帯域、IP |
| `omarchy network wifi list --rescan` | 近くのネットワーク（保存済みのものは `--known`） |
| `omarchy network wifi connect <ssid>` | ネットワークに参加する |
| `omarchy network wifi disconnect` | 現在のネットワークから離れる |
| `omarchy network wifi forget <ssid>` | 保存済みのネットワークを削除する |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi の無線機能 |
| `omarchy network ethernet status` | 有線インターフェース、リンク速度、IP |
| `omarchy network ethernet static`, `dhcp` | 固定アドレスまたは自動アドレス |

ほとんどのコマンドに `--json` を追加すると、スクリプトが読み取れる形式で出力されます。

## DNS

Omarchy は、ネットワークが DHCP 経由で配布する DNS をそのまま使います。マシン全体についてそれを上書きするには _Setup > Network > DNS_ を使います。そこでは Cloudflare と Google がワンクリックで選べます。自分のサーバーを入力するには _Custom_ を選んでください。

ターミナルからは、`omarchy dns` で現在のプロバイダーを表示でき、`omarchy dns Cloudflare` で設定できます。

## Wi-Fi の帯域を固定する

ルーターが 2.4GHz、5GHz、6GHz を同じネットワーク名で提供している場合、ラップトップが遅い方にしがみつくことがあります。`omarchy network band` で現在どの帯域にいるかを確認でき、`omarchy network band 5` で固定できます。再び自動で選ばせるには `auto` を使ってください。

これは特定のアクセスポイントではなく帯域を固定するものなので、AP 間のローミングは通常どおり行えます。

## 速度はどれくらい？

_Trigger > Speed Test > Network Speed Test_ は、2つのダイヤルで実際のアップロードとダウンロードの速度を測定します。ターミナルからは `omarchy network speedtest down` または `up` です。これは Omarchy 独自のサービスに対して測定し、自身のテスト転送だけを数えるため、同時に実行中の他のダウンロードは結果を遅くすることはあっても、結果に加算されることはありません。（そのメニューには、その隣にディスク速度テストもあります。もう一方のボトルネックをベンチマークしたい場合にどうぞ。）

## コンピューターの名前を変更する

コンピューターの名前は、他のマシンがネットワーク上や Tailscale で目にするものです。これはセットアップ時に選びました。変更するには、Omarchy メニューの _Setup > Network > Hostname_ を使うか、ターミナルで `omarchy setup hostname workshop` を実行します。

名前には文字、数字、ハイフンを使うことができ、最大63文字で、ハイフンで始まったり終わったりすることはできません。

## ファイアウォール

ファイアウォールはデフォルトでオンになっており、すべての受信トラフィックをブロックしますが、例外が1つあります。ポート53317で、LocalSend のファイル共有（[GUIs](20-guis.md) を参照）がそのまま動作するようにするためです。

このマシンへリモートでログインするための SSH は、_Setup > Security > SSH > Allow SSH Logins_ でオンにするまでオフです。これによりサービスが開始し、ブルートフォースに対してレート制限された状態でポート22が開き、鍵が認可されます。Docker もロックダウンされているため、コンテナがうっかり世界に自身を公開することもありません。全容については[セキュリティ](49-security.md#the-firewall) を参照してください。

## Tailscale

[Tailscale](https://tailscale.com/) はメッシュ VPN で、インターネット経由ですべてのコンピューターやサーバーにシンプルかつ安全に到達できるようにします。_Install > Service > Tailscale_ でインストールしてください。

これによりトップバーに Tailscale パネルが追加されます。ここから tailnet（あなたのマシンのプライベートネットワークに対する Tailscale の呼び名）への接続と切断、アカウントの切り替え、exit node の選択ができます。自分のマシンと Mullvad のリージョンの両方がそのリストに表示されます。

パネルではマシンの閲覧もでき、そこに Taildrop、つまり Tailscale のファイル送信機能があります：

| キー | 選択したマシンに対して |
| --- | --- |
| `s` | ファイルを送信する |
| `c` | IP をコピーする |
| `n` | 名前をコピーする |
| `d` | 完全な DNS 名をコピーする |

ターミナルでの同等操作は `omarchy tailscale send <machine> [file...]` です。あなたに送られたファイルは自動的に `~/Downloads` に届き、到着を知らせる通知は、あなたがクリックして開くか閉じるまで残るため、離席中に届いたファイルも戻ったときにまだそこにあります。

インストールすると、Tailscale 管理コンソール用の Web アプリも追加されます。

### 別の tailnet に到達する

Tailscale は一度に1つの tailnet にしか接続できません。そのため、自宅の tailnet から仕事用マシンに到達するには、行き来して切り替える必要があります。ブリッジを使えばその手間が省けます。Tailscale パネルで別の接続を選び、`b` を押す（またはそのブリッジボタンを押す）かして、ブラウザでそれにサインインすると、Tailscale はそのままの状態で、そのマシンが `<machine>.<tailnet>.local` で ssh 経由で応答します：

```
ssh server.example.com.local
```

これで、git、rsync、scp、リモートターミナルなど、ssh を経由するものすべてに対応します。そのウェブサイトは、ブリッジ後にブラウザが再起動すれば、Chromium、Chrome、Brave で `https://server.example.com` のような自身の名前や、マシンの `ts.net` 名で開きます。再起動は Omarchy が代わりにやると申し出ます。ブリッジがダウンしている間、それらのサイトは直接接続するため、Tailscale 自体がその tailnet にいるときでも開きます。ブリッジは別の tailnet に独自のマシンとして表示され、このマシンの名前に `-bridge` を付けた名前になり、`b` をもう一度押すまでログインのたびに再び起動します。それを押すとサインアウトし、誰かが管理コンソールで削除するまで、別の tailnet のマシンリストにオフラインとして残ります。そのマシンもパネルの Machines の下に、ssh で到達できる名前で表示され、Taildrop はそこにあるあなたのデバイスと双方向に動作します。パネルからファイルを送信でき、それらがブリッジに送ったものは他のものと同様に `~/Downloads` に届きます。ターミナルでの同等操作は `omarchy tailscale bridge add|remove|list` です。

## その他の VPN

Tailscale と NordVPN には _Install > Service_ にインストーラーがあります（[商用アプリとサービス](22-commercial-apps-services.md) を参照）。雇用主やプロバイダーから設定ファイルとして渡された VPN については、ターミナルから NetworkManager を直接使います。ネットワークパネルには VPN 接続は表示されないため、オンとオフの切り替えもそこで行います。

**WireGuard** は何もインストールする必要がありません。渡された `.conf` ファイルを使って：

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

接続名はファイル名から付けられます。NetworkManager はインポートしたトンネルについて自動接続を有効にします。手動で開始したい接続については、`nmcli connection modify work connection.autoconnect no` を実行してください。元の設定ファイルには秘密鍵が含まれているため、非公開にしておいてください。

**OpenVPN** にはまず NetworkManager のプラグインが必要で、これはプリインストールされていません：

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` は、VPN がユーザー名とパスワードを求める場合にそれらを尋ねます。`nmtui` でも _Activate a connection_ の下でどちらの種類もオンとオフを切り替えられます。

## 動作しなくなったとき

再起動する前に、問題の部分だけを単独で再起動してみてください。Omarchy メニューの _Update > Hardware > Wi-Fi_ です。[トラブルシューティング](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working) を参照してください。

Wi-Fi と Bluetooth のハードウェアがそもそも動作しているかどうかを確認するには、`omarchy rollcall` を実行してください。[すべてのハードウェアは動作していますか？](50-troubleshooting.md#is-all-my-hardware-working) を参照してください。
