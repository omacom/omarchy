# ゲーミング

Omarchy は _pRoDUcTiVItY_ のためだけのものではありません。楽しむためのものでもあり、ゲームほど楽しいものはありません。Omarchy にはゲーム向けのオプション一式が最初から揃っています。ネイティブプレイとレトロプレイ向けの Steam と RetroArch、Epic Games Launcher、Battle.net、Lutris、非 Steam ストア向けの Heroic、PC ストリーミング向けの Moonlight、クラウド向けの Xbox Cloud Gaming + NVIDIA GeForce NOW、そして定番の Minecraft です。

Valve が [proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) で成し遂げた素晴らしい仕事のおかげで、今では Linux でプレイできる現代のゲームが何万本もあります。ああ、それから、[Steam Deck](https://store.steampowered.com/steamdeck/) が実際に Arch を実行していることはご存知でしたか！

ゲーム用インストーラーはすべて、Omarchy メニュー（`Super + Space`）の _Install > Gaming_ の下にあります。取り消したくなったら、_Remove > Gaming_ を使ってください。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris、Heroic は x86 マシンでのみ提供されています。

ゲームにフォーカスがある間、マウスカーソルは邪魔にならないようになります。数秒間静止していると非表示になり、マウスを動かすと戻ってきます。コントローラーでプレイするときに便利です。

## Steam

Omarchy メニュー（`Super + Space`）で _Install > Gaming > Steam_ を選択して [Steam](https://store.steampowered.com/) をインストールします。

インストール後は、`Super + Space` で Steam を起動できるようになります。

なお、Steam の起動には 10-20 秒かかることがあり、読み込み中であることを示す視覚的なフィードバックはありません。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy メニュー（`Super + Space`）で _Install > Gaming > Epic Games_ を選択して [Epic Games Launcher](https://launcher.epicgames.com/) をインストールします。これは Epic 独自のネイティブ Linux ランチャーで、まだプレビュー段階であり、Windows ゲームに必要なときに初めて自動で Proton をセットアップします。Fortnite のようなアンチチートに依存するゲームは、まだ Linux では動作しません。

## RetroArch

Omarchy メニュー（`Super + Space`）で _Install > Gaming > RetroArch_ を選択して [RetroArch](https://www.retroarch.com/) をインストールします。libretro コア一式が付属しているので、古典的なシステムはすべてカバーされています。

RetroArch は、その完璧なレトロな見た目のために美しい CRT Royale シェーダーで完全に事前設定されています。そのメニューは、現在のテーマの色で描かれた、ネオングリッドの上に広がるピクセルアートの夕日で、ROM をスキャンすれば各ゲームの横にボックスアートが表示されます。テーマを切り替えると、次に RetroArch を起動したときにメニューもそれに追従します。

始めるには：

1. BIOS ファイルを `~/Games/bios` に、ROM を `~/Games/roms` に置きます。
2. `Super + Space` で RetroArch を起動し、`retro` と入力します。
3. `~/Games/roms` ディレクトリをスキャンすれば、プレイする準備は完了です。

お気に入りのゲームにアプリランチャー内の専用エントリを与えることもできます。_Install > Gaming > RetroArch Game Launcher_ を使えば、コアと ROM を選んで、`Super + Space` からそのままゲームに飛び込めます。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy メニュー（`Super + Space`）で _Install > Gaming > Xbox Cloud Gaming_ を選択して Xbox Cloud Gaming Web アプリをインストールします。これはサービスの「単なる」Web アプリですが、起動が速く、1080p で快適に動作します。

すでに Xbox Game Pass を持っているなら、これは Fortnite や、Linux でネイティブに実行できないその他のタイトルをプレイする確かな方法です。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy メニュー（`Super + Space`）で _Install > Gaming > NVIDIA GeForce NOW_ を選択して、クラウドゲーミングサービス [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) をインストールします。Linux でネイティブに利用できないタイトルをプレイする、これも素晴らしい方法です。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy メニュー（`Super + Space`）で _Install > Gaming > Minecraft_ を選択して Minecraft をインストールします。

Steam と同様に、ログイン後や起動後に次の画面が表示されるまで時間がかかることがあり、待っている間は何のフィードバックも得られないことに注意してください。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchy メニュー（`Super + Space`）で _Install > Gaming > Xbox Controllers_ を選択して Bluetooth Xbox コントローラーのサポートをインストールします。Bluetooth（`Super + Ctrl + B`）経由でコントローラーをペアリングすれば、すべてのゲームで使えるようになります。USB-C ケーブルでコントローラーを有線接続するだけなら、これは必要ありません。

## Moonlight (Game streaming from a PC)

Omarchy メニュー（`Super + Space`）で _Install > Gaming > Moonlight_ を選択して [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) をインストールすれば、[Sunshine](https://app.lizardbyte.dev/Sunshine/) を実行している Windows PC からゲームをストリーミングできます。

Omarchy マシンとリモートのゲーミング PC の両方が有線接続されていれば、その体験はローカルでプレイしているのと区別がつきません。解像度をネイティブまで上げ、リフレッシュレートを 120Hz に設定し、ビットレートを最大にしてください。これが Linux で Fortnite のような競技シューターをプレイする最良の方法です。

`omarchy install service sunshine` を実行して Omarchy マシンをホストにすることもできます。これにより Sunshine がインストールされ、LAN と Tailscale 向けに Moonlight ストリーミングポートが開かれます。

## Battle.net

Omarchy メニュー（`Super + Space`）で _Install > Gaming > Battle.net_ を選択して [Battle.net](https://eu.shop.battle.net/en-us) をインストールします。これにより、Diablo、Starcraft、World of Warcraft のようなタイトルを、GE-Proton の下で動作するスタンドアロンインストールとして入手できます。Steam、Lutris、Heroic は必要ありません。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Omarchy メニュー（`Super + Space`）で _Install > Gaming > Lutris_ を選択して [Lutris](https://lutris.net/) をインストールします。Lutris は、上記の独自インストーラーを持たない EA や Ubisoft Connect のようなストアの Windows ゲームをプレイする方法です。

インストールは少し不安定で、ときどき何も起きていないように見えます。ただ我慢してください。バックグラウンドで動いています。

## Heroic Launcher

Omarchy メニュー（`Super + Space`）で _Install > Gaming > Heroic Launcher_ を選択して [Heroic Launcher](https://heroicgameslauncher.com/) をインストールします。Heroic は GOG と Amazon Prime Gaming のゲーム向けのオープンソースランチャーで、Epic Games ライブラリも実行できます。

Lutris と同様に、ゲームのインストール中は動作が遅く不安定に感じることがあります。時間をかけてください。
