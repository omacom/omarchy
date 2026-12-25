# ゲーミング

Omarchy は _pRoDUcTiVItY_ のためだけのものじゃなく、楽しむためのものでもある。そしてゲームより楽しいものがあるだろうか？ Windows ゲームを Linux で動かせるようにした [Proton 互換レイヤー](https://en.wikipedia.org/wiki/Proton_(software)) に対する Valve の素晴らしい仕事のおかげで、今では何万本もの現代のゲームがここでプレイできる。ああ、それと、[Steam Deck](https://store.steampowered.com/steamdeck/) が実は Arch で動いているって知ってた？

すべてのゲーミングインストーラーは、Omarchy メニュー（`Super + Space`）の _Install > Gaming_ にあり、_Remove > Gaming_ でどれも取り消せる。インストールしたら、他のアプリと同じように、そこで名前を入力してそれぞれを起動する。

| インストーラー | 用途 | 対応マシン |
| --- | --- | --- |
| [Steam](#steam) | Proton 経由で Windows ゲームを動かす、あなたの Steam ライブラリ | すべて |
| [Epic Games](#epic-games) | Fortnite を含む Epic Games Launcher | x86 のみ |
| [Battle.net](#battlenet) | Diablo、Starcraft、World of Warcraft | x86 のみ |
| [Lutris](#lutris-windows-games) | EA や Ubisoft Connect などのストアの Windows ゲーム | x86 のみ |
| [Heroic Launcher](#heroic-launcher) | GOG、Amazon Prime Gaming、そしてあなたの Epic ライブラリ | x86 のみ |
| [RetroArch](#retroarch) | クラシックなシステムのエミュレーション | すべて |
| [Minecraft](#minecraft) | Minecraft | x86 のみ |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft からのクラウドストリーミング | すべて |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA からのクラウドストリーミング | x86 のみ |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | 自分のゲーミング PC からのストリーミング | すべて |
| [Xbox Controllers](#xbox-controllers) | ペアリングできないワイヤレスコントローラー向けの修正 | すべて |

ゲームがフォーカスされている間、マウスカーソルは邪魔にならない。数秒間静止していると消え、マウスを動かすと戻ってくる。コントローラーでプレイするときに便利だ。

## Steam

_Install > Gaming > Steam_ で [Steam](https://store.steampowered.com/) をインストールする。

Steam の起動には 10-20 秒かかることがあり、読み込み中であることを示す視覚的なフィードバックは一切ないので注意すること。

![Omarchy で動く Steam ストア](images/gaming-steam.webp)

## Epic Games

_Install > Gaming > Epic Games_ で [Epic Games Launcher](https://launcher.epicgames.com/) をインストールする。

### Fortnite

Fortnite は、Secure Boot をセットアップした Intel および AMD PC 上で、Epic の Linux ベータ版として Omarchy で動く。

1. [Secure Boot](49-security.md#secure-boot) をセットアップする。
2. Epic Games Launcher をインストールし、サインインして、Fortnite をインストールする。
3. Fortnite を起動し、Easy Anti-Cheat のプロンプトがあればそれに従う。

トーナメントは Linux ベータ版ではまだ利用できない。[Epic の Linux ベータ FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) を参照すること。

## Battle.net

_Install > Gaming > Battle.net_ で [Battle.net](https://eu.shop.battle.net/en-us) をインストールする。これにより、Diablo、Starcraft、World of Warcraft のようなタイトルを、GE-Proton（Proton のコミュニティビルド）の下で動くスタンドアロンインストールとして手に入れられるので、Steam、Lutris、Heroic は必要ない。

![Battle.net 経由で動く StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

_Install > Gaming > Lutris_ で [Lutris](https://lutris.net/) をインストールする。Lutris は、ここに専用インストーラーがない EA や Ubisoft Connect のようなストアの Windows ゲームをプレイする方法だ。

インストールは少しぎくしゃくしていて、時々何も起きていないように見える。ただ我慢すること。バックグラウンドで動いている。

## Heroic Launcher

_Install > Gaming > Heroic Launcher_ で [Heroic Launcher](https://heroicgameslauncher.com/) をインストールする。Heroic は GOG と Amazon Prime Gaming のゲーム向けのオープンソースランチャーで、あなたの Epic Games ライブラリも動かせる。

Lutris と同様に、ゲームのインストール中は動作が遅くぎくしゃくした感じがすることがある。時間を与えること。

## RetroArch

_Install > Gaming > RetroArch_ で [RetroArch](https://www.retroarch.com/) をインストールする。libretro コア（エミュレータそのもの）のフルセットが付属しているので、クラシックなシステムはすべてカバーされている。

RetroArch は、完璧なレトロな見た目のための美しい CRT Royale シェーダーで完全に事前設定されている。そのメニューは、ネオングリッドの上に描かれたピクセルアートの夕日で、現在のテーマの色で描かれ、ROM をスキャンすると各ゲームの横にボックスアートが表示される。テーマを切り替えると、次に RetroArch を起動したときにメニューもそれに追従する。

始めるには：

1. BIOS ファイルを `~/Games/bios` に、ROM を `~/Games/roms` に入れる。
2. `Super + Space` を押して `retro` と入力し、RetroArch を起動する。
3. `~/Games/roms` ディレクトリをスキャンすれば、プレイする準備は完了だ。

_Install > Gaming > RetroArch Game Launcher_ を使えば、お気に入りのゲームに Omarchy メニュー独自のエントリーを与えることもできる。これによりコアと ROM を選んで、`Super + Space` から直接ゲームに飛び込める。

![CRT フィルター付きで RetroArch で動くアーケードゲーム](images/gaming-retroarch.webp)

## Minecraft

_Install > Gaming > Minecraft_ で Minecraft をインストールする。

Steam と同様に、ログイン後や起動後、次の画面が表示されるまでに時間がかかることがあり、待っている間フィードバックは一切得られない。

![Minecraft ランチャー](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

_Install > Gaming > Xbox Cloud Gaming_ で Xbox Cloud Gaming ウェブアプリをインストールする。これはそのサービスの「ただの」ウェブアプリだが、起動は速く、1080p で素晴らしく動く。

サービスが利用できる地域では、Fortnite は Microsoft アカウントで無料でストリーミングでき、クラウドプレイ付きの Game Pass プランでカタログの残りが解放される。

![Xbox Cloud Gaming ライブラリ](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

_Install > Gaming > NVIDIA GeForce NOW_ でクラウドゲーミングサービス [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) をインストールする。Linux でネイティブに利用できないタイトルをプレイするもう一つの素晴らしい方法だ。

![NVIDIA GeForce NOW ゲームライブラリ](images/gaming-geforce-now.webp)

## Moonlight (Game streaming from a PC)

_Install > Gaming > Moonlight_ で [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) をインストールすれば、[Sunshine](https://app.lizardbyte.dev/Sunshine/) を動かしている Windows PC からゲームをストリーミングできる。

両方のマシンが有線接続なら、ストリームはローカルに感じる。ネイティブ解像度、120Hz、最大ビットレートを設定すれば、Valorant や Call of Duty のような Windows 専用ゲームを Omarchy デスクトップからプレイできる。

`omarchy install service sunshine` を実行すれば、Omarchy マシンをホストに変えることもできる。これにより Sunshine がインストールされ、あなたの LAN と Tailscale 向けに Moonlight ストリーミングポートが開かれる。

## Laptops with two GPUs

ASUS ROG Zephyrus G14 のような一部のゲーミングノート PC は、電力消費の少ない統合 GPU とゲーム用の専用 GPU の両方を搭載している。そうしたマシンでは、Omarchy メニューの _Trigger > Hardware_（`Super + Ctrl + H`）の下にスイッチがある。

- _Switch to iGPU_ は統合 GPU のみを使い、専用 GPU をオフに保つ。バッテリー持ちのための選択肢だ。
- _Switch to dGPU_ は、専用 GPU をゲームに利用できるハイブリッドモードに戻る。

現在ではない方のみが表示される。それを選ぶと確認を求められ、その後再起動する。変更は新規起動時にのみ有効になるからだ。初めてのときは、切り替えを行う `supergfxctl` ツールもインストールされる。

ターミナルからは、`omarchy device gpu hybrid` で同じことができる。GPU が1つしかないマシンでは、そのエントリーはメニューに一切表示されない。

## Xbox Controllers

Xbox コントローラーはそのまま動く。USB ケーブルで接続するか、Bluetooth（`Super + Ctrl + B`）経由でペアリングすること。

ワイヤレスコントローラーがペアリング後に点滅し続ける場合は、あれば _Install > Gaming > Xbox Controllers_ を実行し、それからコントローラーを忘れて再度ペアリングする。他の Bluetooth デバイスも再度ペアリングが必要になる場合がある。

別のカーネルをインストールした場合や、Omarchy のカーネルのアップデートを保留した場合、_Install > Gaming > Xbox Controllers_ は [Secure Boot](49-security.md#secure-boot) がオフのときにのみ動作する Bluetooth サポートを追加する。署名済みドライバーに切り替えるには、Omarchy のカーネルのみに戻し、アップデートさせてから、`omarchy install gaming xbox-controllers` を実行する。
