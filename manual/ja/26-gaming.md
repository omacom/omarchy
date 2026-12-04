# ゲーミング

Omarchy は _pRoDUcTiVItY_ のためだけのものじゃありません。楽しむためのものでもあります。そして、ゲームほど楽しいものがあるでしょうか？ Omarchy にはゲーム向けのオプションが一式揃っています — ネイティブ版とレトロゲーム用の Steam と RetroArch、Epic Games Launcher、Battle.net、Lutris、Steam 以外のストア用の Heroic、PC ストリーミング用の Moonlight、クラウド用の Xbox Cloud Gaming + NVIDIA GeForce NOW、さらに定番の Minecraft まで。

Valve が [the proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) で成し遂げた素晴らしい仕事のおかげで、今では Linux でプレイできる現代的なゲームが何万本もあります。ああ、そういえば、[Steam Deck](https://store.steampowered.com/steamdeck/) は実際に Arch を実行しているって知っていましたか！

ゲーム用インストーラーはすべて、Omarchy メニュー（`Super + Space`）の _Install > Gaming_ にあります。取り消したくなったら、_Remove > Gaming_ を使ってください。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris、Heroic は x86 マシンでのみ提供されます。

ゲームにフォーカスがある間、マウスカーソルは邪魔にならないようになります。数秒間静止すると消え、マウスを動かすと戻ってきます。コントローラーでプレイするときに便利です。

## Steam

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Steam_ を選択して [Steam](https://store.steampowered.com/) をインストールします。

インストール後は、`Super + Space` で Steam を起動できます。

Steam は起動に 10〜20 秒かかることがあり、読み込み中であることを示す視覚的なフィードバックは何も表示されません。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Epic Games_ を選択して [Epic Games Launcher](https://launcher.epicgames.com/) をインストールします。

### Fortnite

Fortnite は、Secure Boot をセットアップした Intel および AMD PC 上で、Epic の Linux ベータ版として Omarchy で動作します。

1. [Secure Boot](48-security.md#secure-boot) をセットアップします。
2. Epic Games Launcher をインストールし、サインインして、Fortnite をインストールします。
3. Fortnite を起動し、Easy Anti-Cheat のプロンプトが表示されたら従います。

トーナメントは Linux ベータ版ではまだ利用できません。[Epic's Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) を参照してください。

## RetroArch

Omarchy メニュー（`Super + Space`）から _Install > Gaming > RetroArch_ を選択して [RetroArch](https://www.retroarch.com/) をインストールします。libretro コアのフルセットが付属しているので、古典的なシステムはすべてカバーされています。

RetroArch は、その完璧なレトロな見た目のために美しい CRT Royale シェーダーで完全に事前設定されています。そのメニューは、現在のテーマの色で描かれたネオングリッドの上に広がるピクセルアートの夕日で、ROM をスキャンすると各ゲームの横にボックスアートが表示されます。テーマを切り替えると、次に RetroArch を起動したときにメニューもそれに追従します。

始めるには：

1. BIOS ファイルを `~/Games/bios` に、ROM を `~/Games/roms` に入れます。
2. `Super + Space` で RetroArch を起動し、`retro` と入力します。
3. `~/Games/roms` ディレクトリをスキャンすれば、プレイする準備が整います。

_Install > Gaming > RetroArch Game Launcher_ を使えば、お気に入りのゲームにアプリランチャー内の独自のエントリを与えることもできます。これにより、コアと ROM を選んで、`Super + Space` から直接ゲームに飛び込むことができます。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Xbox Cloud Gaming_ を選択して Xbox Cloud Gaming ウェブアプリをインストールします。これはこのサービス用の「単なる」ウェブアプリですが、起動が速く、1080p で快適に動作します。

サービスが利用できる地域では、Microsoft アカウントがあれば Fortnite を無料でストリーミングでき、クラウドプレイ付きの Game Pass プランではカタログの残りが解放されます。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy メニュー（`Super + Space`）から _Install > Gaming > NVIDIA GeForce NOW_ を選択して、クラウドゲーミングサービス [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) をインストールします。Linux でネイティブに利用できないタイトルをプレイするもう一つの優れた方法です。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Minecraft_ を選択して Minecraft をインストールします。

Steam と同様に、ログイン後や起動後、次の画面が表示されるまでに時間がかかることがあり、待っている間は何のフィードバックも得られないことに注意してください。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox コントローラーはそのまま動作します。USB ケーブルで接続するか、Bluetooth（`Super + Ctrl + B`）でペアリングしてください。

ワイヤレスコントローラーがペアリング後も点滅し続ける場合は、Omarchy メニュー（`Super + Space`）から _Install > Gaming > Xbox Controllers_ があればそれを実行し、次にコントローラーを解除して再度ペアリングしてください。他の Bluetooth デバイスも再度ペアリングが必要になる場合があります。

別のカーネルをインストールしている場合や、Omarchy のカーネルの更新を保留している場合、_Install > Gaming > Xbox Controllers_ は Secure Boot がオフの状態で使うための Bluetooth サポートを追加します。署名済みドライバーに切り替えるには、Omarchy のカーネルだけに戻し、更新させてから、`omarchy install gaming xbox-controllers` を実行してください。

## Moonlight (Game streaming from a PC)

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Moonlight_ を選択して [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) をインストールすれば、[Sunshine](https://app.lizardbyte.dev/Sunshine/) を実行している Windows PC からゲームをストリーミングできます。

両方のマシンが有線接続されていれば、ストリームはローカルのように感じられます。ネイティブ解像度、120Hz、最大ビットレートに設定すれば、Valorant や Call of Duty のような Windows 専用ゲームを Omarchy デスクトップからプレイできます。

`omarchy install service sunshine` を実行して Omarchy マシンをホストにすることもできます。これにより Sunshine がインストールされ、LAN と Tailscale 向けに Moonlight ストリーミングポートが開かれます。

## Battle.net

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Battle.net_ を選択して [Battle.net](https://eu.shop.battle.net/en-us) をインストールします。これにより、Diablo、Starcraft、World of Warcraft のようなタイトルを、GE-Proton 上で動作するスタンドアロンインストールとして利用できます — Steam、Lutris、Heroic は不要です。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Lutris_ を選択して [Lutris](https://lutris.net/) をインストールします。Lutris は、上記の独自インストーラーがない EA や Ubisoft Connect のようなストアの Windows ゲームをプレイする方法です。

インストールは少し不安定で、何も起きていないように見えることがあります — ただ辛抱してください。バックグラウンドで動作しています。

## Heroic Launcher

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Heroic Launcher_ を選択して [Heroic Launcher](https://heroicgameslauncher.com/) をインストールします。Heroic は GOG と Amazon Prime Gaming のゲーム用のオープンソースランチャーで、Epic Games ライブラリも実行できます。

Lutris と同様に、ゲームのインストール中は動作が遅く、不安定に感じられることがあります。時間をかけてください。
