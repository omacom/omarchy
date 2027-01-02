# よくある調整

Omarchy でみんなが最もよく行う小さな変更がこれだ。設定ファイルがどこにあり、どう機能するかについては、[設定ファイル](44-dotfiles.md)を見てほしい。

ときどき、システムアップデートで設定を元の状態に戻さなければならないことがある。そうなっても、変更が失われるわけではない。元のファイルの隣に `.bak.<timestamp>` ファイルとして置かれる。

何かやらかしてしまったら、Omarchy メニュー（`Super + Space`）の _Update > Config_ から個別の設定を復元できる。本当に全部やらかしてしまったら、[デフォルトに戻す](44-dotfiles.md#resetting-to-the-defaults)を見てほしい。

### トレイアイコンを常にすべて表示する

デフォルトでは、Dropbox、1Password、Steam のようなトレイアイコンはトップバーのトレイ展開矢印の後ろに隠れていて、ホバーすると表示される。常に表に出しておきたいなら、展開矢印を右クリックしてトレイアイコンマネージャーを開き、表示し続けたいアイコンをピン留めする。絶対に見たくないものを隠すこともできる。

### ウィンドウの角を丸くする

Omarchy のデフォルトデザインは四角い角だが、少し柔らかくしたいなら、Omarchy メニューで _Appearance > Windows > Corners > Rounded_ を選ぶか、`omarchy hyprland corners rounded` を実行する。_Theme_ はテーマが使っているものに戻す。

自分の半径を選びたいなら、_Theme_（`omarchy hyprland corners theme`）のままにしておくこと。Rounded と Sharp は自分の設定の後に読み込まれて、それを上書きするからだ。そのうえで、`~/.config/hypr/looknfeel.lua` の rounding のコメントアウトを外す：

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### ウィンドウの隙間をなくす

ラップトップのディスプレイでは、ウィンドウの隙間にピクセルを無駄にしたくない人もいる（`Super + Shift + Space` で切り替えられるトップバーでさえも）。Omarchy メニューの _Appearance > Windows > Gaps Off_、または `Super + Shift + Backspace` で、隙間と枠線をすべてオフにする。オンに戻すまで、オフのままになる。

### ものを見やすくする

画面が読みにくいときや、ごちゃごちゃしすぎているときのための設定が Omarchy にはいくつかある：

- **画面全体をズームする。** `Super + Ctrl + Z` でポインターがある場所を拡大し、ポインターを動かすと表示もそれに追従する。もう一度押すとさらに拡大し、`Super + Ctrl + Alt + Z` で完全に元に戻る。
- **あらゆる場所の文字を大きくする。** トップバーのディスプレイパネルには文字サイズ設定があり、Omarchy 独自のメニューとパネル、アプリ、ターミナルの文字を拡大するが、それ以外のものは大きくしない。ターミナルからは `omarchy display text size 16` で実行でき、`omarchy display text size reset` で元に戻る。
- **すべてを大きくする。** `Super + /` でディスプレイのスケーリングが上がり、`Super + Alt + /` で下がる。[モニター](34-monitors.md)を見てほしい。
- **動きをなくす。** Omarchy メニューの _Appearance > Animations Off_ でアニメーション、ぼかし、影をオフにする。
- **不透明なウィンドウ。** _Appearance > Windows > Opacity > Opaque_ で、読んでいるものの後ろに何も透けて見えなくなる。
- **タイピングの代わりに音声入力。** `Right Alt` を押し続けて話す。[音声入力](15-text-extraction-dictation.md)を見てほしい。

Omarchy にはスクリーンリーダー、オンスクリーンキーボード、スティッキーキーは付属していない。

### 言語と地域

Omarchy は 50 言語に対応している。omarchy.org と同じセットで、デフォルトは英語だ。切り替えるには、Omarchy メニューを開いて _Setup > Region > Language_ に進むか、ターミナルで `omarchy language <code>` を実行する（`omarchy language list` でコードが表示される）。メニュー、デスクトップ、Omarchy 独自の通知はすぐに言語が変わり、その後に開くすべてのアプリもそれに従う。すでに開いているアプリは、再起動すると切り替わる。

![英語、カタルーニャ語、ギリシャ語、ポーランド語、シンハラ語の間で切り替わる Omarchy メニュー](images/language-menu.webp)

言語はそのままで、日付、時刻、数値、お金、単位、紙のサイズを別の地域の形式で書きたい場合（英語でヨーロッパ式の日付と 24 時間時計、といった具合）は、_Setup > Region > Formats_ で地域を選ぶ。各選択肢にはサンプルが表示される。または `omarchy region formats <code>` を実行する（`omarchy region formats list` でコードが表示される）。_Same as language_ で言語自体の形式に戻る。言語の切り替えと同様、その後に開くアプリに適用される。

Omarchy には 2 つのエディションがある。China エディションには Omarchy の China ミラー（アップデートをダウンロードするサーバー）があり、ブロックされたアプリの代わりに中国本土で使えるアプリが、そのホットキーとともに入っている。global エディションはそれ以外すべてだ。インストーラーは中国本土のタイムゾーンから China エディションを選ぶ。

切り替えるには、_Setup > Region > Edition_ で _China_ か _Global_ を選ぶか、`omarchy region set cn` または `omarchy region set global` を実行する。エディションのアプリとホットキーが追加され、そのミラーからすぐにシステムがアップデートされる。npm、pip、Go のような開発者ツールは、次回の再起動後にそれに従う。
