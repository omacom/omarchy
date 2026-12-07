# ネットワーク

Wi-Fi に接続するには、[トップバー](09-the-top-bar.md) のネットワークアイコンをクリックするか、`Super + Ctrl + N` を押します。そのパネルが Wi-Fi ネットワークをスキャンし、信号強度を表示して、接続します。Ethernet は何も必要ありません。ケーブルを差し込めば、そのまま使えます。

ターミナルで済ませたいなら、`nmtui` で同じ操作ができますし、`omarchy network` コマンドグループもあり、[以下](#networking-from-the-terminal)で説明しています。その裏側にあるのは、Linux の標準的なネットワーキングサービスである NetworkManager です。

## ホテルや空港の Wi-Fi へのサインイン

ホテル、空港、コーヒーショップでは、Wi-Fi には参加できても、Web ページでサインインするか利用条件に同意するまでインターネットがブロックされることがよくあります。Omarchy は、ネットワークがそうなっているときにそれを検知します。

1. 通常どおりネットワークパネル（`Super + Ctrl + N`）からネットワークに接続します。
2. ネットワークに _サインインが必要です_ と表示され、パネルに _ネットワークにサインイン_ ボタンが表示されます。それをクリックします。
3. そのネットワークのサインインページが小さなフローティングウィンドウで開きます。サインインするか、利用条件に同意します。
4. オンラインになると、ウィンドウは自動的に閉じます。

[Tailscale](#tailscale) の exit node を使っている場合、Omarchy はサインインの間それを一時停止します。サインインページにはトンネル経由では到達できないためです。そして、オンラインになったら、同じ exit node を再びオンにします。どちらのときも通知で知らせます。

代わりにパネルに _インターネットアクセスが制限されています_ と表示される場合、そのネットワークには提示できるサインインページがありません。接続はしていますが、その向こう側のインターネットが応答していません。

## Wi-Fi の共有

長いパスワードを声に出して読み上げるのではなく、Wi-Fi に接続しているときに Omarchy メニュー（`Super + Space`）で _セットアップ > ネットワーク > QR Code_ を実行してください。画面に QR コードが表示され、どのスマートフォンのカメラでもそれをスキャンして参加できます。存在を知ると、思っていたよりも頻繁に使うものの一つです。

パスワード自体が実際に必要な場合は、`omarchy network password <interface>` で表示できます。

## 職場と大学の Wi-Fi

eduroam や職場の Wi-Fi については、所属機関の Linux 向けセットアップ手順に従ってください。機関が提供する接続プロファイルを使うか、機関が指定する認証方式、信頼する証明書、サーバー名を NetworkManager で設定してください。

Omarchy のネットワークパネルとその Wi-Fi コマンドは、ユーザー名とパスフレーズから PEAP/MSCHAPv2 プロファイルを作成できます。どちらもサーバー証明書の設定を空白のままにするため、コンピューターはそのネットワークが所属機関のものであることを検証できません。

## 非表示のネットワーク

名前をブロードキャストしないネットワークはリストには表示されないため、ターミナルから名前を指定して参加します。

```
nmcli --ask device wifi connect "Basement" hidden yes
```

求められたら、Wi-Fi パスワードを入力してください。NetworkManager が次回のためにその接続を保存します。

## Ethernet の静的 IP

Ethernet はアドレスを自動的に取得します。サーバー用や、DHCP のないネットワーク用など、固定アドレスが必要な場合は、ターミナルから設定します。

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` は自動アドレス指定に戻し、`omarchy network ethernet status` はリンク速度と現在のアドレスを表示します。`--dns` で DNS を設定した場合、有線プロファイルはその設定を保持します。システム全体で自動 DNS に戻すには、_セットアップ > ネットワーク > DNS > DHCP_ を選択してください。

## ターミナルからのネットワーク操作

ネットワークパネルが行うすべてのことにはコマンドがあり、それはあなたのエージェントも使うものです。

| コマンド | 動作 |
| --- | --- |
| `omarchy network wifi status` | 無線、接続、信号、バンド、IP |
| `omarchy network wifi list --rescan` | 近くのネットワーク（保存済みのものは `--known`） |
| `omarchy network wifi connect <ssid>` | ネットワークに参加する |
| `omarchy network wifi disconnect` | 現在のネットワークから切断する |
| `omarchy network wifi forget <ssid>` | 保存済みのネットワークを削除する |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi の無線機能 |
| `omarchy network ethernet status` | 有線インターフェース、リンク速度、IP |
| `omarchy network ethernet static`, `dhcp` | 固定または自動アドレス |

そのほとんどに `--json` を追加すると、スクリプトが読み取れる出力が得られます。

## DNS

Omarchy は、ネットワークが DHCP 経由で配布する DNS を使います。_セットアップ > ネットワーク > DNS_ でマシン全体についてそれを上書きでき、そこでは Cloudflare と Google がワンクリックで選べます。自分でサーバーを入力するには _カスタム_ を選んでください。

ターミナルからは、`omarchy dns` で現在のプロバイダーが表示され、`omarchy dns Cloudflare` で設定できます。

## Wi-Fi バンドの固定

ルーターが 2.4GHz、5GHz、6GHz を同じネットワーク名で提供している場合、ラップトップが遅いバンドにしがみつくことがあります。`omarchy network band` で現在どのバンドにいるかが表示され、`omarchy network band 5` で固定できます。再び自動で選ばせるには `auto` を使います。

これは特定のアクセスポイントではなくバンドを固定するので、AP 間のローミングは通常どおり続けられます。

## 速度はどれくらいか？

_トリガー > 速度テスト > ネットワーク速度テスト_ は、一対のダイヤルで実際の上りと下りの速度を測定します。ターミナルからは `omarchy network speedtest down` または `up` です。これは Omarchy 独自のサービスに対して測定し、自身のテスト転送だけを数えるため、同時に行われているほかのダウンロードが結果を遅くすることはあっても、その分が結果に加算されることはありません。（そのメニューの隣にはディスク速度テストもあるので、もう一方のボトルネックをベンチマークしたい場合に使えます。）

## コンピューターの名前変更

コンピューターの名前は、ほかのマシンがネットワーク上や Tailscale で目にする名前です。セットアップ時に選びましたが、Omarchy メニューの _セットアップ > ネットワーク > Hostname_、またはターミナルで `omarchy setup hostname workshop` を実行して変更できます。

名前には文字、数字、ハイフンを使うことができ、最大で 63 文字までで、ハイフンで始まったり終わったりすることはできません。

## ファイアウォール

ファイアウォールはデフォルトでオンで、すべての着信トラフィックをブロックしますが、一つだけ例外があります。ポート 53317 で、LocalSend のファイル共有（[GUIs](20-guis.md) を参照）がそのまますぐに使えるようにするためです。

このマシンへリモートでログインするための SSH は、_セットアップ > セキュリティ > SSHD_ でオンにするまでオフです。それによりサービスが起動し、ブルートフォースに対してレート制限付きでポート 22 が開かれ、鍵が承認されます。Docker も制限されているため、コンテナがうっかり自身を世界にさらしてしまうこともありません。全体像は [セキュリティ](49-security.md#the-firewall) を参照してください。

## Tailscale

[Tailscale](https://tailscale.com/) はメッシュ VPN で、インターネット経由ですべてのコンピューターやサーバーに到達することをシンプルかつ安全にします。_インストール > サービス > Tailscale_ でインストールしてください。

インストールするとトップバーに Tailscale パネルが表示され、tailnet（あなたのプライベートなマシンのネットワークを指す Tailscale の呼び方）への接続と切断、アカウントの切り替え、exit node の選択ができます。自分のマシンと Mullvad の地域の両方がそのリストに表示されます。

パネルでは自分のマシンを閲覧することもでき、そこに Tailscale のファイル送信機能である Taildrop があります。

| キー | 選択中のマシンに対する動作 |
| --- | --- |
| `s` | ファイルを送信する |
| `c` | その IP をコピーする |
| `n` | その名前をコピーする |
| `d` | その完全な DNS 名をコピーする |

ターミナルでの同等の操作は `omarchy tailscale send <machine> [file...]` です。あなたに送信されたファイルは自動的に `~/Downloads` に届き、到着を知らせる通知はクリックして開くか閉じるまで残るため、離席中に届いたファイルが戻ってきたときにもそこにあります。

インストールすると、Tailscale 管理コンソール用の Web アプリも追加されます。

## その他の VPN

Tailscale と NordVPN には _インストール > サービス_ の下にインストーラーがあります（[商用アプリとサービス](22-commercial-apps-services.md) を参照）。雇用主やプロバイダーから設定ファイルとして渡される VPN については、ターミナルから NetworkManager を直接使います。ネットワークパネルには VPN 接続が表示されないため、それらをオンやオフにする操作もそこで行います。

**WireGuard** は何もインストールする必要がありません。渡された `.conf` ファイルを使って次のようにします。

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

接続名はファイル名に基づきます。NetworkManager はインポートしたトンネルについて自動接続を有効にします。手動で開始したい接続については、`nmcli connection modify work connection.autoconnect no` を実行してください。元の設定ファイルには秘密鍵が含まれているため、非公開にしておいてください。

**OpenVPN** には、まず NetworkManager のプラグインが必要で、これはプリインストールされていません。

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` を付けると、VPN がユーザー名とパスワードを求める場合にプロンプトが表示されます。`nmtui` でも、_接続を有効化する_ の下でどちらの種類の VPN もオンやオフにできます。

## 動作しなくなったら

再起動する前に、問題のある部分だけを再起動してみてください。Omarchy メニューの _アップデート > ハードウェア > Wi-Fi_ です。[トラブルシューティング](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working) を参照してください。

Wi-Fi と Bluetooth のハードウェアがそもそも動作しているかどうかを確認するには、`omarchy rollcall` を実行します。[ハードウェアはすべて動作しているか？](50-troubleshooting.md#is-all-my-hardware-working) を参照してください。
