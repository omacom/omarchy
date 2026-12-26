# よくあるカスタマイズ

Omarchy の見た目について、みんなが最もよく行う小さな変更を紹介します。設定ファイルがどこにあり、どう機能するかについては、[設定ファイル](44-dotfiles.md) を参照してください。

システムアップデートの都合で、設定を元の状態に戻さなければならないことが時々あります。その場合でも変更が失われるわけではなく、元のファイルの隣に `.bak.<timestamp>` ファイルとして退避されます。

何かを台無しにしてしまったら、Omarchy メニュー (`Super + Space`) の _Update > Config_ から個別の設定を復元できます。_本当に_ すべてを台無しにしてしまった場合は、[デフォルトに戻す](44-dotfiles.md#resetting-to-the-defaults) を参照してください。

### トレイアイコンを常にすべて表示する

デフォルトでは、Dropbox、1Password、Steam などのトレイアイコンはトップバーのトレイ展開矢印の後ろに隠れており、ホバーすると表示されます。常に表示しておきたい場合は、展開矢印を右クリックしてトレイアイコンマネージャーを開き、表示し続けたいアイコンをピン留めしてください。絶対に見たくないアイコンを隠すこともできます。

### ウィンドウの角を丸くする

Omarchy のデフォルトデザインは角が四角いものですが、少し柔らかくしたい場合は、Omarchy メニューで _Appearance > Windows > Corners > Rounded_ を選ぶか、`omarchy hyprland corners rounded` を実行してください。_Theme_ にすると、テーマが使う設定に戻ります。

独自の半径を指定するには、_Theme_ (`omarchy hyprland corners theme`) のままにしてください。Rounded と Sharp はあなたの設定の後に読み込まれ、上書きしてしまうためです。そのうえで、`~/.config/hypr/looknfeel.lua` の rounding のコメントアウトを外してください:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### ウィンドウの隙間をなくす

ノートパソコンのディスプレイでは、ウィンドウの隙間にピクセルを無駄にしたくない人もいます (トップバーさえも `Super + Shift + Space` でオフにできます)。すべての隙間と境界線をオフにするには、Omarchy メニューで _Appearance > Windows > Gaps Off_ を選ぶか、`Super + Shift + Backspace` を押してください。再びオンにするまでオフのままになります。

### 見やすくする

画面が読みにくい場合や、情報が多すぎる場合に使える設定が Omarchy にはいくつかあります:

- **画面全体をズームする。** `Super + Ctrl + Z` を押すとポインターのある場所が拡大され、ポインターを動かすと表示も追従します。もう一度押すとさらに拡大し、`Super + Ctrl + Alt + Z` で完全に戻ります。
- **すべてのテキストを大きくする。** トップバーのディスプレイパネルにはテキストサイズ設定があり、ほかの要素を大きくせずに、Omarchy 独自のメニューやパネル、アプリ、ターミナルのテキストを拡大します。ターミナルからは `omarchy display text size 16` で設定でき、`omarchy display text size reset` で元に戻ります。
- **すべてを大きくする。** `Super + /` でディスプレイのスケーリングを段階的に上げ、`Super + Alt + /` で下げます。[モニター](34-monitors.md) を参照してください。
- **モーションなし。** Omarchy メニューの _Appearance > Animations Off_ で、アニメーション、ぼかし、影をオフにします。
- **不透明なウィンドウ。** _Appearance > Windows > Opacity > Opaque_ にすると、読んでいるものの後ろに何も透けて見えなくなります。
- **タイピングの代わりに音声入力。** `Right Alt` を押し続けて話してください。[音声入力](15-text-extraction-dictation.md) を参照してください。

Omarchy にはスクリーンリーダー、オンスクリーンキーボード、スティッキーキーは付属していません。
