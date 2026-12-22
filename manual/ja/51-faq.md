# FAQ

最初の数週間でよく聞かれる質問への短い回答と、詳しい内容が書かれた章へのリンク。分からないのではなく、壊れている場合は、[トラブルシューティング](50-troubleshooting.md)を見てください。

## 初日

### メニューを開く、またはアプリを起動するにはどうすればいいですか？

`Super + Space` を押します。これで Omarchy メニューが開きます。これはアプリランチャーでもあります。アプリの名前を入力し始めて、`Enter` を押してください。`Super + Alt + Space` を押すと、すべてのアプリがグリッド表示されます。[windows and workspaces](08-navigation.md) を見てください。

### ウィンドウを閉じるにはどうすればいいですか？

`Super + W` です。移動、リサイズ、その他については [windows and workspaces](08-navigation.md) を見てください。

### すべてのホットキーを見るにはどうすればいいですか？

`Super + K` を押すと、主なものがすべて画面に表示されます。完全なリファレンスは [hotkeys](10-hotkeys.md) を見てください。

### アプリをインストールするにはどうすればいいですか？

Omarchy メニューで _Install > Package_ を選んで、名前を入力します。そこになければ、_Install > AUR_ を試してください。[installing and removing software](17-other-packages.md) を見てください。

### 余分なソフトウェアを全部取り除くにはどうすればいいですか？

Obsidian や LibreOffice、その他のプリインストールされたものが不要なら、とても簡単に削除できます。

- **パッケージを1つずつ：** _Remove > Package_ を実行すると、インストールされているすべてのパッケージが表示されます。削除したいものを `Tab` で選択し、`Return` で選択したものをすべて削除します。
- **ウェブアプリ：** _Remove > Web App_ を使って、不要なプリインストール済みウェブアプリを削除します。
- **まとめて全部：** _Remove > Preinstalls_ を実行すると、プリインストールされた余分なもの（ウェブアプリ、TUI、オプションのアプリケーション）をすべて一度に一掃できます。それらを起動していたホットキーも一緒に消えるので、_Setup > Keyboard > Keybindings_ で自分のものを登録できる、きれいな状態のバインディングが残ります。

### うまくいかなかったアップデートを取り消すにはどうすればいいですか？

Omarchy がアップデートの前に取ったスナップショットから起動し直します。[system snapshots](48-system-snapshots.md) を見てください。

### パスワードを変更するにはどうすればいいですか？

Omarchy メニューの _Update > Password_ で、ログインパスワードとディスクパスワードを一緒に変更します。[security](49-security.md#changing-your-passwords) を見てください。

### Windows と並べて Omarchy を使うにはどうすればいいですか？

[dual boot with Windows](04-dual-boot-install.md) を見てください。代わりに Omarchy の中で Windows を動かす場合は、[Windows VM](24-windows-vm.md) を見てください。

## キーボード、時計、地域

### キーボードレイアウトを切り替えるにはどうすればいいですか？

Omarchy メニューで _Setup > Keyboard > Keyboard Inputs_ から使いたいレイアウトを選び、`Super + I` を押して順に切り替え、`Super + Shift + I` で戻ります。レイアウトが複数ある場合、トップバーに現在のレイアウトが表示され、クリックして切り替えることもできます。[Keyboard, Mouse, Trackpad](35-keyboard-mouse-trackpad.md) を見てください。

### 時計の形式を12時間制に変えるにはどうすればいいですか？

トップバーの時計を右クリックすると、12時間制を含む一般的な形式を順に切り替えられます。形式を直接設定することもできます。

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

これで日曜日 10:55 AM と表示されます。

### タイムゾーンを変更するにはどうすればいいですか？

Omarchy メニューで _Setup > Region > Timezone_ を実行し、リストから選びます。タイムゾーンは合っているのに時計自体がずれていたら、_Update > Time_ で時刻同期を再起動します。

## ネットワークとディスク

### DNS の変更、Wi-Fi の共有、接続速度の確認はどうすればいいですか？

DNS は _Setup > Network > DNS_ の下にあります。_Setup > Network > QR Code_ は、スマートフォンでスキャンして Wi-Fi に参加できるコードを表示し、_Trigger > Speed Test > Network Speed Test_ は接続速度を測定します。[networking](36-networking.md) を見てください。

### ディスクの速さを確認するにはどうすればいいですか？

_Trigger > Speed Test > Disk Speed Test_ でドライブの現在の読み取り速度と書き込み速度を測定できます。ターミナルからは `omarchy disk speedtest` でもできます。

## プリンターとディスプレイ

### プリンターを追加するにはどうすればいいですか？

印刷自体は最初から設定済みで動作しますが、ネットワーク上のプリンターは勝手に現れるわけではないので、自分で1台ずつ追加します。

1. アプリグリッド（`Super + Alt + Space`）から _Print Settings_ を開きます。
2. _Add_ を選んで、しばらく待ちます。USB でつないだプリンターと、ほとんどのネットワークプリンターは自動で見つかります。
3. 自分のプリンターがリストになければ、_Network Printer > Internet Printing Protocol (ipp)_ を選んでアドレスを入力します。プリンター本体のディスプレイやウェブページで確認できます。通常は `192.168.1.50` のようなもので、キューは `ipp/print` です。
4. _Forward_ を選んでドライバーを選択します。モダンなプリンターではドライバーレスの _IPP Everywhere_ プロファイルが最適で、古いものではモデル専用のドライバーが必要です。

プリンターを右クリックして _Set as Default_ を選ぶと、アプリが最初に使うプリンターを指定でき、_Properties_ では用紙サイズ、両面印刷、品質を設定できます。

PDF ファイルへの印刷は、プリンターが1台もなくても動作します。

### Apple Studio Display のスピーカーとウェブカメラを動作させるにはどうすればいいですか？

USB-C を挿すだけで全部動くと思いたいところですが、残念ながらそうはいきません。私が見つけた確実に動作する解決策は、[the WJESOG DisplayPort + USB-A => USB-C cable](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) を使うことです。そうすれば、スピーカーとウェブカメラが嘘みたいに動作します。

Apple のディスプレイ（Studio と XDR の両方）の明るさ調整は組み込み済みで、通常のキーボードの明るさキーで操作できます。[monitors](34-monitors.md#apple-displays) を見てください。

## ファイル

### スクリーンショットや画面録画の保存先を変更するにはどうすればいいですか？

保存したスクリーンショットは、デフォルトで `~/Pictures/Screenshots` に入ります。別のディレクトリを使うには、`~/.config/uwsm/env.d/` の下のファイル（`~/.config/uwsm/env.d/capture` など）に次を追加します。

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

画面録画についても、`OMARCHY_SCREENRECORD_DIR` を使って同じことができます。

スクリーンショットツールの Omasnap は、スクリーンショット用ディレクトリを自動で作成します。画面録画用ディレクトリは自分で作成してください。どちらの変更も、Omarchy を再起動すると有効になります。
