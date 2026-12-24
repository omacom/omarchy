# ネットワーキング

Wi-Fi に接続するには、[トップバー](09-the-top-bar.md) のネットワークアイコンをクリックするか、`Super + Ctrl + N` を押してください。そのパネルが Wi-Fi ネットワークをスキャンし、信号強度を表示して接続します。Ethernet は何もいりません。ケーブルを差し込むだけで動きます。

ターミナルで済ませたいなら、`nmtui` でも同じ操作ができますし、`omarchy network` コマンドグループもあります。[以下](#networking-from-the-terminal) で説明します。裏で動いているのは NetworkManager で、これは Linux の標準的なネットワーキングサービスです。

## ホテルや空港の Wi-Fi へのサインイン

ホテル、空港、コーヒーショップでは、Wi-Fi には接続できても、ウェブページでサインインするか利用規約に同意するまでインターネットがブロックされることがよくあります。Omarchy は、ネットワークがそうなっていることに気づきます。

1. いつもどおりネットワークパネル（`Super + Ctrl + N`）からネットワークに接続します。
2. ネットワークに _サインインが必要です_ と表示され、パネルに _ネットワークにサインイン_ ボタンが表示されます。それをクリックします。
3. ネットワークのサインインページが小さなフローティングウィンドウで開きます。サインインするか、利用規約に同意します。
4. オンラインになると、ウィンドウは自動的に閉じます。

[Tailscale](#tailscale) の exit node を使っている場合、サインインページにはトンネル経由では到達できないため、Omarchy はサインイン中はそれを一時停止し、オンラインになると同じ exit node を再び有効にします。どちらの操作も通知で知らせます。

パネルに代わりに _インターネットへのアクセスが制限されています_ と表示される場合、そのネットワークには提示できるサインインページがありません。接続はしていますが、その先のインターネットが応答していないのです。

## Wi-Fi を共有する

長いパスワードを声に出して読み上げるよりも、Wi-Fi に接続している間に Omarchy メニュー（`Super + Space`）で _セットアップ > ネットワーク > QR コード_ を実行してください。画面に QR コードが表示され、どの電話のカメラでもスキャンして接続できます。一度知ってしまうと、思った以上によく使う機能のひとつです。

パスワード自体が実際に必要な場合は、`omarchy network password <interface>` で表示できます。

## 勤務先や大学の Wi-Fi

eduroam や勤務先の Wi-Fi については、所属機関の Linux 向けセットアップ手順に従ってください。その機関が提供する接続プロファイルを使うか、その機関が指定する認証方式、信頼する証明書、サーバー名を NetworkManager で設定します。

Omarchy のネットワークパネルとその Wi-Fi コマンドは、ユーザー名とパスフレーズから PEAP/MSCHAPv2 プロファイルを作成できます。どちらもサーバー証明書の設定を空白のままにするため、コンピューターはそのネットワークが本当に所属機関のものかどうか検証できません。

## 非公開ネットワーク

名前をブロードキャストしないネットワークは一覧に表示されないため、ターミナルから名前を指定して接続します。

```
nmcli --ask device wifi connect "Basement" hidden yes
```

求められたら、Wi-Fi のパスワードを入力してください。NetworkManager が次回のために接続を保存します。

## Ethernet で静的 IP を使う

Ethernet はアドレスを自動的に取得します。サーバー用や DHCP のないネットワーク用など、固定アドレスが必要な場合は、ターミナルから設定します。

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` で自動アドレス取得に戻り、`omarchy network ethernet status` でリンク速度と現在のアドレスが表示されます。`--dns` で DNS を設定すると、有線プロファイルにその設定が保持されます。システム全体で自動 DNS に戻すには、_セットアップ > ネットワーク > DNS > DHCP_ を選んでください。

## ターミナルからのネットワーキング

ネットワークパネルでできることにはすべてコマンドがあり、それはあなたの agent が使うものでもあります。

| コマンド | 動作 |
| --- | --- |
| `omarchy network wifi status` | 無線、接続、信号、帯域、IP |
| `omarchy network wifi list --rescan` | 近くのネットワーク（保存済みのものは `--known`） |
| `omarchy network wifi connect <ssid>` | ネットワークに接続する |
| `omarchy network wifi disconnect` | 現在のネットワークから切断する |
| `omarchy network wifi forget <ssid>` | 保存したネットワークを削除する |
| `omarchy network wifi on`、`off`、`toggle` | Wi-Fi の無線機能 |
| `omarchy network ethernet status` | 有線インターフェース、リンク速度、IP |
| `omarchy network ethernet static`、`dhcp` | 固定アドレスまたは自動アドレス |

ほとんどのコマンドに `--json` を追加すると、スクリプトで読み取れる出力が得られます。

## DNS

Omarchy は、ネットワークが DHCP 経由で渡してくる DNS をそのまま使います。マシン全体でそれを上書きするには _セットアップ > ネットワーク > DNS_ を開きます。ここでは Cloudflare と Google がワンクリックで選べます。自分のサーバーを入力するには _カスタム_ を選んでください。

ターミナルからは、`omarchy dns` で現在のプロバイダーが表示され、`omarchy dns Cloudflare` で設定できます。

## Wi-Fi の帯域を固定する

ルーターが 2.4GHz、5GHz、6GHz を同じネットワーク名で提供している場合、ノートパソコンが遅い方にしがみついてしまうことがあります。`omarchy network band` で現在どの帯域にいるかを表示し、`omarchy network band 5` で固定します。再び自動で選ばせるには `auto` を使います。

これは特定のアクセスポイントではなく帯域を固定するものなので、AP 間のローミングは通常どおり行われます。

## 速度はどれくらいか？

_トリガー > 速度テスト > ネットワーク速度テスト_ では、2つのダイヤルで実際の上りと下りの速度を測定します。ターミナルからは `omarchy network speedtest down` または `up` です。Omarchy 独自のサービスに対して測定し、自らのテスト転送だけを数えるため、同時に実行中の他のダウンロードが結果を遅くすることはあっても、それが結果に加算されることはありません。（そのメニューの隣にはディスク速度テストもあります。もう一方のボトルネックをベンチマークしたい場合にどうぞ。）

## コンピューターの名前を変更する

コンピューターの名前は、ネットワーク上や Tailscale で他のマシンから見える名前です。セットアップ時に選びましたが、Omarchy メニューの _セットアップ > ネットワーク > ホスト名_、またはターミナルで `omarchy setup hostname workshop` と実行して変更できます。

名前には文字、数字、ハイフンが使え、最大63文字までで、先頭や末尾にハイフンは使えません。

## ファイアウォール

ファイアウォールはデフォルトで有効で、受信トラフィックをすべてブロックしますが、例外が1つあります。ポート 53317 です。これにより LocalSend のファイル共有（[GUI](20-guis.md) を参照）がそのまま使えます。

このマシンにリモートでログインするための SSH は、_セットアップ > セキュリティ > SSH > SSH ログインを許可_ で有効にするまでオフです。これによりサービスが開始し、ブルートフォースに対してレート制限付きでポート 22 が開かれ、鍵が承認されます。Docker もロックダウンされているため、コンテナがうっかり世界に公開されることはありません。全体像は [セキュリティ](49-security.md#the-firewall) を参照してください。

## Tailscale

[Tailscale](https://tailscale.com/) はメッシュ VPN で、インターネット経由で自分のすべてのコンピューターやサーバーにシンプルかつ安全に到達できるようにします。_インストール > サービス > Tailscale_ からインストールしてください。

これによりトップバーに Tailscale パネルが追加され、tailnet（あなたのマシンのプライベートネットワークに対する Tailscale の呼称）への接続と切断、アカウントの切り替え、exit node の選択ができます。自分のマシンも Mullvad の地域も、その一覧に表示されます。

パネルではマシンの閲覧もでき、そこに Tailscale のファイル送信機能である Taildrop があります。

| キー | 選択したマシンに対して |
| --- | --- |
| `s` | ファイルを送信する |
| `c` | IP をコピーする |
| `n` | 名前をコピーする |
| `d` | 完全な DNS 名をコピーする |

ターミナルでの同等操作は `omarchy tailscale send <machine> [file...]` です。送られてきたファイルは自動的に `~/Downloads` に届き、到着を知らせる通知は、クリックして開くか消すまで残ります。そのため、不在中に届いたファイルも戻ってきたときにまだそこにあります。

インストールすると、Tailscale 管理コンソール用のウェブアプリも追加されます。

### 別の tailnet に到達する

Tailscale は一度に1つの tailnet 上にしかいられないため、自宅の tailnet から勤務先のマシンに到達するには切り替えを繰り返す必要があります。ブリッジを使えばその手間が省けます。Tailscale パネルで別の接続を選び、`b` を押す（またはそのブリッジボタンを押す）かしてブラウザでサインインすると、Tailscale はそのままの状態で、そのマシンが `<machine>.<tailnet>.local` で ssh に応答します。

```
ssh server.example.com.local
```

これで、git、rsync、scp、リモートターミナルなど、ssh を経由するものすべてがカバーされます。`https://server.example.com/app.git` のような Git リモートも、標準ポートで動作します。そのウェブサイトは、ブリッジ後にブラウザが再起動すれば、`https://server.example.com` やマシンの `ts.net` 名といった独自の名前で Chromium、Chrome、Brave で開きます。再起動は Omarchy が代わりに行うか提案します。ブリッジがダウンしている間、それらのサイトは直接接続されるため、Tailscale 自体がその tailnet 上にあるときでも開きます。ブリッジは別の tailnet に独自のマシンとして表示され、このマシンの名前に `-bridge` を付けた名前になり、`b` をもう一度押すまでログインのたびに再び開始します。それを押すとサインアウトし、誰かが管理コンソールで削除するまで、そのマシンは別の tailnet のマシン一覧にオフラインとして残ります。そのマシン群はパネルのマシンの下にも、ssh で到達できる名前で表示され、Taildrop はそこの自分のデバイスと双方向に動作します。パネルからファイルを送信でき、相手がブリッジに送信したものは他のものと同様に `~/Downloads` に届きます。ターミナルでの同等操作は `omarchy tailscale bridge add|remove|list` です。

## その他の VPN

Tailscale と NordVPN には _インストール > サービス_ の下にインストーラーがあります（[商用アプリとサービス](22-commercial-apps-services.md) を参照）。雇用主やプロバイダーから設定ファイルとして渡される VPN については、ターミナルから NetworkManager を直接使います。ネットワークパネルには VPN 接続は一覧表示されないため、オンとオフの切り替えもそこで行います。

**WireGuard** は何もインストールする必要がありません。渡された `.conf` ファイルを使って次のようにします。

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

接続名はファイル名に由来します。NetworkManager はインポートしたトンネルの自動接続を有効にします。手動で開始したい接続については、`nmcli connection modify work connection.autoconnect no` を実行してください。元の設定ファイルには秘密鍵が含まれているため、非公開にしておいてください。

**OpenVPN** には NetworkManager のプラグインが先に必要ですが、これはプリインストールされていません。

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` は、VPN がユーザー名とパスワードを必要とする場合にそれらを求めます。`nmtui` でも _接続を有効化_ の下でどちらの種類もオンとオフを切り替えられます。

## 動作しなくなったとき

再起動する前に、問題のある部分だけを単独で再起動してみてください。Omarchy メニューの _アップデート > ハードウェア > Wi-Fi_ です。[トラブルシューティング](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working) を参照してください。

Wi-Fi と Bluetooth のハードウェア自体が動作しているかどうかを確認するには、`omarchy rollcall` を実行してください。[すべてのハードウェアは動作しているか？](50-troubleshooting.md#is-all-my-hardware-working) を参照してください。
