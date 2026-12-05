# ゲーミング

Omarchy は _pRoDUcTiVItY_ のためだけのものじゃなく、楽しむためのものでもある。そして、ゲームほど楽しいものがあるだろうか？ Omarchy にはゲーミングオプションが一式同梱されている — ネイティブとレトロのプレイ用の Steam と RetroArch、Steam 以外のストア用の Epic Games Launcher、Battle.net、Lutris、Heroic、PC ストリーミング用の Moonlight、クラウド用の Xbox Cloud Gaming + NVIDIA GeForce NOW、そして不朽の Minecraft だ。

Valve が [Proton 互換レイヤー](https://en.wikipedia.org/wiki/Proton_(software)) に注いだ素晴らしい取り組みのおかげで、今では Linux でプレイできるモダンなゲームが何万本もある。あと、[Steam Deck](https://store.steampowered.com/steamdeck/) が実は Arch で動いているって知ってた？

ゲーム用インストーラーはすべて Omarchy メニュー（`Super + Space`）の _Install > Gaming_ の下にある。元に戻したくなったら _Remove > Gaming_ を使えばいい。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris、Heroic が提供されるのは x86 マシンだけだ。

ゲームにフォーカスがある間は、マウスカーソルが邪魔にならないようになる：数秒止まっていると消え、マウスを動かすと戻ってくる。コントローラーでプレイするときに便利だ。

## Steam

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Steam_ を選択して [Steam](https://store.steampowered.com/) をインストールする。

インストールしたら、`Super + Space` で Steam を起動できるようになる。

Steam の起動には 10～20 秒かかることがあり、読み込み中であることを示す視覚的なフィードバックは一切ない点に注意すること。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Epic Games_ を選択して [Epic Games Launcher](https://launcher.epicgames.com/) をインストールする。

### Fortnite

Fortnite は、Secure Boot を設定済みの Intel および AMD PC 上では、Epic の Linux ベータ版として Omarchy で動作する：

1. [Secure Boot](48-security.md#secure-boot) を設定する。
2. Epic Games Launcher をインストールし、サインインして、Fortnite をインストールする。
3. Fortnite を起動し、Easy Anti-Cheat のプロンプトが表示されたら従う。

トーナメントは Linux ベータ版ではまだ利用できない。詳しくは [Epic の Linux ベータ版 FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) を参照すること。

## RetroArch

Omarchy メニュー（`Super + Space`）から _Install > Gaming > RetroArch_ を選択して [RetroArch](https://www.retroarch.com/) をインストールする。libretro コアが一式付属するので、往年のシステムはすべてカバーされている。

RetroArch は、その完璧なレトロな見た目を実現するために美しい CRT Royale シェーダーで完全に事前設定されている。そのメニューは、現在のテーマの色で描かれたネオングリッドの上に広がるピクセルアートの夕日で、ROM をスキャンすると各ゲームの隣にボックスアートが表示される。テーマを切り替えれば、次に RetroArch を起動したときにメニューが追随する。

始めるには：

1. BIOS ファイルを `~/Games/bios` に、ROM を `~/Games/roms` に入れる。
2. `Super + Space` で RetroArch を起動し、`retro` と入力する。
3. `~/Games/roms` ディレクトリをスキャンすれば、プレイの準備完了だ。

お気に入りのゲームにアプリランチャーへの独自のエントリを与えることもできる。_Install > Gaming > RetroArch Game Launcher_ を使えば、コアと ROM を選んで、`Super + Space` から直接そのゲームに飛ぶことができる。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Xbox Cloud Gaming_ を選択して Xbox Cloud Gaming web アプリをインストールする。これはそのサービス用の「単なる」web アプリだが、起動が速く、1080p で快適に動作する。

サービスが利用できる地域では、Microsoft アカウントで Fortnite を無料でストリーミングでき、クラウドプレイ付きの Game Pass プランで残りのカタログ全体が解放される。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy メニュー（`Super + Space`）から _Install > Gaming > NVIDIA GeForce NOW_ を選択してクラウドゲーミングサービス [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) をインストールする。Linux でネイティブに利用できないタイトルをプレイするもう一つの優れた方法だ。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Minecraft_ を選択して Minecraft をインストールする。

Steam と同様に、ログインや起動の後に次の画面が表示されるまで時間がかかることがあり、待っている間は何のフィードバックも得られない点に注意すること。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox コントローラーはそのまま使える。USB ケーブルでつなぐか、Bluetooth でペアリングすればいい（`Super + Ctrl + B`）。

ワイヤレスコントローラーがペアリング後も点滅し続ける場合は、Omarchy メニュー（`Super + Space`）に _Install > Gaming > Xbox Controllers_ があればそれを実行し、次にコントローラーを解除して再度ペアリングする。他の Bluetooth デバイスも再度ペアリングが必要になる場合がある。

別のカーネルをインストールした場合や、Omarchy のカーネルの更新を保留している場合、_Install > Gaming > Xbox Controllers_ は Secure Boot がオフの状態で使うための Bluetooth サポートを追加する。署名済みドライバーに切り替えるには、Omarchy のカーネルだけに戻し、更新させてから、`omarchy install gaming xbox-controllers` を実行する。

## Gaming Tools

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Gaming Tools_ を選択して、MangoHud、Gamescope、GameMode をまとめてインストールする。Steam や他のランチャーでゲームの起動オプションから使うこと：`MANGOHUD=1 %command%` は FPS とフレームタイムを表示するオーバーレイを表示し、`gamemoderun %command%` はゲームに CPU 優先度を与え、`gamescope -f -- %command%` はゲームを独自のマイクロコンポジターで実行する。GameMode が優先度ブーストを適用できるよう、インストール後はログアウトして再度ログインすること。

## Moonlight (Game streaming from a PC)

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Moonlight_ を選択して [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) をインストールすれば、[Sunshine](https://app.lizardbyte.dev/Sunshine/) を実行している Windows PC からゲームをストリーミングできる。

両方のマシンが有線接続なら、ストリームはローカルに感じる。ネイティブ解像度、120Hz、最大ビットレートを設定すれば、Valorant や Call of Duty のような Windows 専用ゲームを Omarchy デスクトップからプレイできる。

`omarchy install service sunshine` を実行して Omarchy マシンをホストにすることもできる。これにより Sunshine がインストールされ、LAN と Tailscale 用に Moonlight ストリーミングポートが開かれる。

## Battle.net

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Battle.net_ を選択して [Battle.net](https://eu.shop.battle.net/en-us) をインストールする。これにより、Diablo、Starcraft、World of Warcraft のようなタイトルを、GE-Proton で動作するスタンドアロンインストールとして入手できる — Steam、Lutris、Heroic は不要だ。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Lutris_ を選択して [Lutris](https://lutris.net/) をインストールする。Lutris は、上記のような独自のインストーラーがない EA や Ubisoft Connect といったストアの Windows ゲームをプレイする方法だ。

インストールは少々不安定で、時々何も起きていないように見える — 我慢すること。バックグラウンドで動作している。

## Heroic Launcher

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Heroic Launcher_ を選択して [Heroic Launcher](https://heroicgameslauncher.com/) をインストールする。Heroic は GOG と Amazon Prime Gaming のゲーム用オープンソースランチャーで、Epic Games ライブラリも実行できる。

Lutris と同様に、ゲームのインストール中は動作が遅く不安定に感じる場合がある。時間をかけること。
