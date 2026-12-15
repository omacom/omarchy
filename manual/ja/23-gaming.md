# ゲーミング

Omarchy は _pRoDUcTiVItY_ のためだけのものじゃない。楽しむためのものでもある。そしてゲームほど楽しいものがあるだろうか？Windows ゲームを Linux で動かせるようにする Valve の [Proton 互換レイヤー](https://en.wikipedia.org/wiki/Proton_(software)) に関する素晴らしい仕事のおかげで、今では何万本ものモダンなゲームがここで遊べる。しかも、[Steam Deck](https://store.steampowered.com/steamdeck/) が実は Arch で動いているって知ってた？

ゲーミング向けインストーラーはすべて Omarchy メニュー（`Super + Space`）の _Install > Gaming_ にあり、_Remove > Gaming_ でどれも取り消せる。インストール後は、他のアプリと同じように、そこで名前を入力してそれぞれを起動する。

| インストーラー | 用途 | 対応マシン |
| --- | --- | --- |
| [Steam](#steam) | Steam ライブラリ。Windows ゲームが Proton 経由で動く | すべて |
| [Epic Games](#epic-games) | Epic Games Launcher。Fortnite を含む | x86 のみ |
| [Battle.net](#battlenet) | Diablo、Starcraft、World of Warcraft | x86 のみ |
| [Lutris](#lutris-windows-games) | EA や Ubisoft Connect のようなストアの Windows ゲーム | x86 のみ |
| [Heroic Launcher](#heroic-launcher) | GOG、Amazon Prime Gaming、そして Epic ライブラリ | x86 のみ |
| [RetroArch](#retroarch) | 往年のシステムのエミュレーション | すべて |
| [Minecraft](#minecraft) | Minecraft | x86 のみ |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft からのクラウドストリーミング | すべて |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA からのクラウドストリーミング | x86 のみ |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | 自分のゲーミング PC からのストリーミング | すべて |
| [Gaming Tools](#gaming-tools) | MangoHud、Gamescope、GameMode | すべて |
| [Xbox Controllers](#xbox-controllers) | ペアリングできないワイヤレスコントローラー向けの修正 | すべて |

ゲームにフォーカスがある間、マウスカーソルは邪魔にならない。数秒間静止すると消え、マウスを動かすと戻ってくる。コントローラーで遊ぶときに便利だ。

## Steam

_Install > Gaming > Steam_ で [Steam](https://store.steampowered.com/) をインストールする。

Steam の起動には 10～20 秒かかることがあり、読み込み中であることを示す視覚的なフィードバックは一切ないので注意。

![Omarchy で動く Steam ストア](images/gaming-steam.webp)

## Epic Games

_Install > Gaming > Epic Games_ で [Epic Games Launcher](https://launcher.epicgames.com/) をインストールする。

### Fortnite

Fortnite は、Secure Boot を設定した Intel および AMD PC 上で、Epic の Linux ベータ版として Omarchy で動く。

1. [Secure Boot](49-security.md#secure-boot) を設定する。
2. Epic Games Launcher をインストールし、サインインして、Fortnite をインストールする。
3. Fortnite を起動し、Easy Anti-Cheat のプロンプトがあればそれに従う。

トーナメントは Linux ベータ版ではまだ利用できない。詳しくは [Epic の Linux ベータ FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) を参照。

## Battle.net

_Install > Gaming > Battle.net_ で [Battle.net](https://eu.shop.battle.net/en-us) をインストールする。これで Diablo、Starcraft、World of Warcraft といったタイトルを、GE-Proton（Proton のコミュニティビルド）の下で動く単体インストールとして利用できる。Steam も Lutris も Heroic もいらない。

![Battle.net 経由で動く StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

_Install > Gaming > Lutris_ で [Lutris](https://lutris.net/) をインストールする。Lutris は、ここに専用インストーラーがない EA や Ubisoft Connect のようなストアの Windows ゲームを遊ぶための手段だ。

インストールは少々ぎこちなく、ときどき何も起きていないように見える。でも慌てないで。裏側ではちゃんと動いている。

## Heroic Launcher

_Install > Gaming > Heroic Launcher_ で [Heroic Launcher](https://heroicgameslauncher.com/) をインストールする。Heroic は GOG や Amazon Prime Gaming のゲーム向けのオープンソースランチャーで、Epic Games ライブラリも動かせる。

Lutris と同じく、ゲームのインストール中は動作が遅くぎこちなく感じることがある。時間をかけて待とう。

## RetroArch

_Install > Gaming > RetroArch_ で [RetroArch](https://www.retroarch.com/) をインストールする。libretro コア（エミュレーターそのもの）のフルセットが付属するので、往年のシステムはすべてカバーしている。

RetroArch は美しい CRT Royale シェーダーで完全に事前設定されており、あの完璧なレトロな見た目が得られる。そのメニューはネオングリッドの上に描かれたピクセルアートの夕日で、現在のテーマの色で描かれ、ROM をスキャンすれば各ゲームの隣にボックスアートが並ぶ。テーマを切り替えると、次に RetroArch を起動したときにメニューもそれに追随する。

始めるには：

1. BIOS ファイルを `~/Games/bios` に、ROM を `~/Games/roms` に入れる。
2. `Super + Space` を押して `retro` と入力し、RetroArch を起動する。
3. `~/Games/roms` ディレクトリをスキャンすれば、遊ぶ準備は完了だ。

_Install > Gaming > RetroArch Game Launcher_ を使えば、お気に入りのゲームに Omarchy メニューで独自の項目を持たせることもできる。コアと ROM を選び、`Super + Space` からゲームへ直行できる。

![CRT フィルター付きで RetroArch で動くアーケードゲーム](images/gaming-retroarch.webp)

## Minecraft

_Install > Gaming > Minecraft_ で Minecraft をインストールする。

Steam と同じく、ログイン後や起動後に次の画面が表示されるまで時間がかかることがあり、待っている間は何のフィードバックも得られない。

![Minecraft ランチャー](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

_Install > Gaming > Xbox Cloud Gaming_ で Xbox Cloud Gaming の Web アプリをインストールする。「ただの」Web アプリだが、起動は速く、1080p で快適に動く。

サービスが利用できる地域では、Fortnite は Microsoft アカウントで無料でストリーミングでき、クラウドプレイ付きの Game Pass プランで残りのカタログが開放される。

![Xbox Cloud Gaming ライブラリ](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

_Install > Gaming > NVIDIA GeForce NOW_ でクラウドゲーミングサービス [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) をインストールする。Linux でネイティブに利用できないタイトルを遊ぶための、これまた素晴らしい方法だ。

![NVIDIA GeForce NOW のゲームライブラリ](images/gaming-geforce-now.webp)

## Moonlight (Game streaming from a PC)

_Install > Gaming > Moonlight_ で [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) をインストールすれば、[Sunshine](https://app.lizardbyte.dev/Sunshine/) を動かしている Windows PC からゲームをストリーミングできる。

両方のマシンが有線接続なら、ストリームはローカルのように感じる。ネイティブ解像度、120Hz、最大ビットレートに設定すれば、Valorant や Call of Duty のような Windows 専用ゲームを Omarchy デスクトップから遊べる。

`omarchy install service sunshine` を実行すれば、Omarchy マシンをホストにすることもできる。これにより Sunshine がインストールされ、LAN と Tailscale 向けに Moonlight ストリーミングポートが開かれる。

## Gaming Tools

_Install > Gaming > Gaming Tools_ で MangoHud、Gamescope、GameMode をまとめてインストールする。これらは Steam や他のランチャーでゲームの起動オプションから使う。

| 起動オプション | 動作 |
| --- | --- |
| `MANGOHUD=1 %command%` | FPS とフレーム時間を表示するオーバーレイを表示する |
| `gamemoderun %command%` | ゲームに CPU の優先度を与える |
| `gamescope -f -- %command%` | ゲームを独自の小さなコンポジターの中でフルスクリーンで実行し、デスクトップから分離する |

インストール後は一度ログアウトしてログインし直し、GameMode が優先度ブーストを適用できるようにする。

## GPU を 2 つ搭載したノート PC

ASUS ROG Zephyrus G14 のような一部のゲーミングノート PC は、電力消費の少ない統合 GPU と、ゲーム用の専用 GPU の両方を搭載している。そうしたマシンでは、Omarchy メニューの _Trigger > Hardware_（`Super + Ctrl + H`）の下にスイッチがある。

- _Switch to iGPU_ は統合 GPU のみを使い、専用 GPU はオフのままにする。バッテリー持ちを重視するならこれだ。
- _Switch to dGPU_ はハイブリッドモードに戻り、専用 GPU がゲームで利用可能になる。

表示されるのは、現在自分が入っていない方だけだ。それを選ぶと確認を求められ、その後再起動する。変更はフレッシュな起動時にしか有効にならないためだ。初回は、切り替えを行う `supergfxctl` ツールもインストールされる。

ターミナルからなら、`omarchy device gpu hybrid` でも同じことができる。GPU が 1 つしかないマシンでは、その項目はメニューにまったく表示されない。

## Xbox Controllers

Xbox コントローラーはそのまま使える。USB ケーブルで接続するか、Bluetooth（`Super + Ctrl + B`）でペアリングする。

ワイヤレスコントローラーがペアリング後も点滅し続ける場合は、_Install > Gaming > Xbox Controllers_ があればそれを実行し、次にコントローラーを登録解除して再びペアリングする。他の Bluetooth デバイスも再ペアリングが必要になることがある。

別のカーネルをインストールしている場合や、Omarchy のカーネルのアップデートを保留している場合、_Install > Gaming > Xbox Controllers_ が追加する Bluetooth サポートは [Secure Boot](49-security.md#secure-boot) がオフのときだけ動作する。署名済みドライバーに切り替えるには、Omarchy のカーネルだけに戻し、アップデートさせてから、`omarchy install gaming xbox-controllers` を実行する。
