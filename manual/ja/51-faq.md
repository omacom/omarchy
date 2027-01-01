# よくある質問

最初の数週間によく聞かれる質問への短い回答と、詳しい内容が書かれた章へのリンクです。分からないのではなく壊れている場合は、[トラブルシューティング](50-troubleshooting.md)を見てください。

## 初日

### メニューを開く、またはアプリを起動するには？

`Super + Space` を押します。Omarchy メニューが開きます。これはアプリランチャーでもあるので、アプリ名を入力し始めて `Enter` を押してください。`Super + Alt + Space` では、すべてのアプリがグリッド表示されます。[ウィンドウとワークスペース](08-navigation.md)を見てください。

### ウィンドウを閉じるには？

`Super + W` です。移動、リサイズ、その他については[ウィンドウとワークスペース](08-navigation.md)を見てください。

### すべてのホットキーを確認するには？

`Super + K` で、主なものがすべて画面に表示されます。全リファレンスは[ホットキー](10-hotkeys.md)を見てください。

### アプリをインストールするには？

Omarchy メニューで _Install > Package_ を選び、名前を入力します。そこにない場合は、_Install > AUR_ を試してください。[ソフトウェアのインストールと削除](17-other-packages.md)を見てください。

### 余分なソフトウェアをすべて取り除くには？

Obsidian や LibreOffice、その他のプリインストール済みソフトが不要なら、とても簡単に削除できます。

- **1つずつ：** _Remove > Package_ を実行すると、インストール済みのすべてのパッケージが表示されます。削除したいものを `Tab` で選び、選んだものをすべて `Return` で削除します。
- **Web アプリ：** _Remove > Web App_ を使って、不要なプリインストール済み Web アプリを削除します。
- **一度にすべて：** _Remove > Preinstalls_ を実行すると、プリインストール済みの追加ソフト（Web アプリ、TUI、オプションのアプリケーション）を一度に一掃できます。それらを起動していたホットキーも一緒に消えるので、_Setup > Keyboard > Keybindings_ で自分用に埋めていける、きれいな状態のバインディングが残ります。

### 失敗したアップデートを元に戻すには？

アップデート前に Omarchy が取ったスナップショットに戻って起動します。[システムスナップショット](48-system-snapshots.md)を見てください。

### パスワードを変更するには？

Omarchy メニューの _Update > Password_ で、ログインパスワードとディスクパスワードを一緒に変更します。[セキュリティ](49-security.md#changing-your-passwords)を見てください。

### Omarchy を Windows と並べて使うには？

[Windows とのデュアルブート](04-dual-boot-install.md)を見てください。代わりに Omarchy の中で Windows を動かす場合は、[Windows VM](24-windows-vm.md)を見てください。

## キーボード、時計、地域

### キーボードレイアウトを切り替えるには？

Omarchy メニューの _Setup > Keyboard > Layouts_ で使いたいレイアウトを選び、`Super + I` で順に切り替え、`Super + Shift + I` で戻ります。レイアウトが複数あるとトップバーに現在のレイアウトが表示され、クリックして切り替えることもできます。[キーボード、マウス、トラックパッド](35-keyboard-mouse-trackpad.md)を見てください。

### 時計の形式を12時間制に変更するには？

トップバーの時計を右クリックすると、12時間制を含む一般的な形式を順に切り替えられます。形式を直接設定することもできます。

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

これで 日曜日 10:55 AM と表示されます。

### タイムゾーンを変更するには？

Omarchy メニューの _Setup > Region > Timezone_ を実行し、一覧から選びます。旅行中は、Omarchy が現地時刻の違いに気づき、切り替えを提案します。タイムゾーンは合っているのに時計自体がずれている場合は、_Update > Time_ で時刻同期を再起動します。

## ネットワークとディスク

### DNS の変更、Wi-Fi の共有、接続速度の確認をするには？

DNS は _Setup > Network > DNS_ にあり、_Setup > Network > QR Code_ ではスマートフォンでスキャンして Wi-Fi に参加できるコードが表示され、_Trigger > Speed Test > Network_ では接続速度を測定します。[ネットワーク](36-networking.md)を見てください。

### ディスクの速度を確認するには？

_Trigger > Speed Test > Disk_ でドライブの現在の読み取り速度と書き込み速度を測定します。ターミナルから `omarchy disk speedtest` を実行しても構いません。

## プリンターとディスプレイ

### プリンターを追加するには？

印刷は最初から設定済みで動作しますが、ネットワーク上のプリンターは自動では表示されないので、各プリンターを自分で追加します。

1. アプリグリッド（`Super + Alt + Space`）から _Print Settings_ を開きます。
2. _Add_ を選び、しばらく検索を待ちます。USB で接続したプリンターと、ほとんどのネットワークプリンターは自動で見つかります。
3. 一覧にない場合は、_Network Printer > Internet Printing Protocol (ipp)_ を選び、そのアドレスを入力します。プリンター本体のディスプレイか、その Web ページで確認できます。通常は `192.168.1.50` のようなアドレスで、キューは `ipp/print` です。
4. _Forward_ を選び、ドライバーを選択します。最近のプリンターはドライバーレスの _IPP Everywhere_ プロファイルが最適で、古いプリンターはそのモデル専用ドライバーが必要です。

プリンターを右クリックして _Set as Default_ を選ぶと、アプリが最初に使うプリンターを指定でき、_Properties_ で用紙サイズ、両面印刷、品質を設定できます。

PDF ファイルへの印刷は、プリンターがまったくなくても動作します。

### Apple Studio Display のスピーカーと Web カメラを動作させるには？

USB-C を差すだけで全部動くと思うでしょうが、残念ながらそうはいきません。私が見つけた確実に動作する解決策は、[WJESOG DisplayPort + USB-A => USB-C ケーブル](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) を使うことです。そうすればスピーカーも Web カメラも見事に動作します。

Apple ディスプレイ（Studio と XDR の両方）の明るさ調整は組み込まれていて、通常のキーボードの明るさキーで操作できます。[モニター](34-monitors.md#apple-displays)を見てください。

## ファイル

### スクリーンショットや画面録画の保存先を変更するには？

スクリーンショットはデフォルトで `~/Pictures/Screenshots` に保存されます。別のディレクトリを使うには、`~/.config/uwsm/env.d/` 配下のファイル（例：`~/.config/uwsm/env.d/capture`）に次を追加します。

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

画面録画についても、`OMARCHY_SCREENRECORD_DIR` を使って同じことができます。

スクリーンショットツールの Omasnap はスクリーンショット用ディレクトリを自動で作成します。画面録画用ディレクトリは自分で作成し、どちらの変更も Omarchy を再起動してから有効になります。
