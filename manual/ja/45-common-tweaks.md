# よくあるカスタマイズ

Omarchyの見た目について、最もよく行われる小さな変更を紹介します。設定ファイルがどこにあり、どのように機能するかについては、[設定ファイル](44-dotfiles.md)を参照してください。

システムアップデートで設定を元の状態に戻さなければならない場合があります。その場合でも、変更が失われることはなく、元のファイルの隣に `.bak.<timestamp>` ファイルとして保存されます。

何か壊してしまった場合は、Omarchyメニュー（`Super + Space`）の _Update > Config_ から個別の設定を復元できます。本当にすべてを壊してしまった場合は、[デフォルトへのリセット](44-dotfiles.md#resetting-to-the-defaults)を参照してください。

### トレイアイコンを常時すべて表示する

デフォルトでは、Dropbox、1Password、Steamなどのトレイアイコンは、トップバーのトレイ展開矢印の後ろに隠れており、ホバーすると表示されます。常に表示しておきたい場合は、展開矢印を右クリックしてトレイアイコンマネージャーを開き、表示し続けたいアイコンをピン留めしてください。見たくないアイコンを非表示にすることもできます。

### ウィンドウの角を丸くする

Omarchyのデフォルトデザインは角ばった角ですが、少し柔らかくしたい場合は、Omarchyメニューで _Appearance > Windows > Window Corners > Rounded Corners_ を選択するか、`omarchy hyprland corners rounded` を実行してください。_Theme Corners_ にすると、テーマが使用する設定に戻ります。

自分で半径を指定するには、_Theme Corners_（`omarchy hyprland corners theme`）のままにしてください。RoundedやSharpは設定の後に読み込まれ、上書きしてしまうためです。そのうえで、`~/.config/hypr/looknfeel.lua` のroundingのコメントアウトを外してください：

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### ウィンドウの隙間をなくす

ノートパソコンのディスプレイでは、ウィンドウの隙間にピクセルを無駄にしたくない人もいます（トップバーさえ不要な場合は、`Super + Shift + Space` でオフにできます）。すべての隙間とボーダーは、Omarchyメニューで _Appearance > Windows > Window Gaps Off_ を選択するか、`Super + Shift + Backspace` でオフにできます。再びオンにするまで、オフのままになります。

### 見やすくする

画面が読みにくい場合や、情報が多すぎる場合のために、Omarchyにはいくつかの設定があります：

- **画面全体をズームする。** `Super + Ctrl + Z` でポインターのある場所を拡大し、ポインターを動かすと表示も追従します。もう一度押すとさらに拡大し、`Super + Ctrl + Alt + Z` で完全に戻ります。
- **すべてのテキストを大きくする。** トップバーのディスプレイパネルにあるテキストサイズ設定を使うと、他の要素を大きくすることなく、Omarchy自体のメニューやパネル、アプリ、ターミナルのテキストを拡大できます。ターミナルから行う場合は `omarchy display text size 16`、戻す場合は `omarchy display text size reset` です。
- **すべてを大きくする。** `Super + /` でディスプレイのスケーリングを上げ、`Super + Alt + /` で下げます。[モニター](34-monitors.md)を参照してください。
- **動きをなくす。** Omarchyメニューの _Appearance > Animations Off_ で、アニメーション、ぼかし、影をオフにできます。
- **ウィンドウを不透明にする。** _Appearance > Windows > Window Opacity > Opaque Windows_ を選択すると、読んでいるものの背後に何も透けて見えなくなります。
- **タイピングの代わりにディクテーションを使う。** `Right Alt` を押しながら話してください。[ディクテーション](15-text-extraction-dictation.md)を参照してください。

Omarchyには、スクリーンリーダー、オンスクリーンキーボード、スティッキーキーは付属していません。
