# ゲーミング

Omarchy は _pRoDUcTiVItY_ のためだけのものじゃない。楽しむためのものでもあるし、ゲームより楽しいものなんてあるだろうか？ Omarchy にはゲーム向けの選択肢が一式そろっている ― ネイティブやレトロなプレイには Steam と RetroArch、Steam 以外のストアには Epic Games Launcher、Battle.net、Lutris、Heroic、PC ストリーミングには Moonlight、クラウドには Xbox Cloud Gaming + NVIDIA GeForce NOW、そして定番の Minecraft だ。

Valve による [Proton 互換レイヤー](https://en.wikipedia.org/wiki/Proton_(software)) への素晴らしい取り組みのおかげで、今では Linux でプレイできる現代のゲームが何万本もある。あと、[Steam Deck](https://store.steampowered.com/steamdeck/) は実は Arch で動いているって知ってた？

ゲーム用インストーラーはすべて Omarchy メニュー（`Super + Space`）の _Install > Gaming_ にある。取り消したくなったら _Remove > Gaming_ を使えばいい。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris、Heroic は x86 マシンでのみ提供される。

ゲームにフォーカスがある間、マウスカーソルが邪魔にならないようになる：数秒静止すると消え、マウスを動かすと戻ってくる。コントローラーで遊ぶときに便利だ。

## Steam

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Steam_ を選んで [Steam](https://store.steampowered.com/) をインストールする。

インストールしたら、`Super + Space` で Steam を起動できるようになる。

Steam は起動に 10-20 秒かかることがあり、読み込み中であることを示す視覚的なフィードバックは一切ない点に注意。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Epic Games_ を選んで [Epic Games Launcher](https://launcher.epicgames.com/) をインストールする。これは Epic 独自のネイティブ Linux ランチャーで、まだプレビュー段階であり、Windows ゲームで必要なときに初めて Proton を自動でセットアップする。Fortnite のようなアンチチートに依存するゲームは、まだ Linux では動作しない。

## RetroArch

Omarchy メニュー（`Super + Space`）から _Install > Gaming > RetroArch_ を選んで [RetroArch](https://www.retroarch.com/) をインストールする。libretro コアが一式付属しているので、古典的なシステムはすべてカバーされている。

RetroArch には美しい CRT Royale シェーダーが完全に事前設定されており、完璧なレトロな見た目を実現している。

始めるには：

1. BIOS ファイルを `~/Games/bios` に、ROM を `~/Games/roms` に置く。
2. `Super + Space` で RetroArch を起動し、`retro` と入力する。
3. `~/Games/roms` ディレクトリをスキャンすれば、プレイ準備完了だ。

_Install > Gaming > RetroArch Game Launcher_ を使えば、お気に入りのゲームをアプリランチャーに独自のエントリとして追加することもできる。これによりコアと ROM を選んで、`Super + Space` から直接ゲームに飛び込める。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Xbox Cloud Gaming_ を選んで Xbox Cloud Gaming の Web アプリをインストールする。これはサービスの「単なる」Web アプリだが、起動が速く、1080p で快適に動作する。

すでに Xbox Game Pass を持っているなら、これは Fortnite や Linux でネイティブに実行できないその他のタイトルをプレイする確かな方法だ。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy メニュー（`Super + Space`）から _Install > Gaming > NVIDIA GeForce NOW_ を選んでクラウドゲーミングサービス [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) をインストールする。Linux でネイティブに利用できないタイトルをプレイするもう一つの優れた方法だ。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Minecraft_ を選んで Minecraft をインストールする。

Steam と同様、ログイン後や起動後に次の画面が表示されるまで時間がかかることがあり、待っている間は何のフィードバックも得られない点に注意。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox コントローラー

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Xbox Controllers_ を選んで Bluetooth Xbox コントローラーへの対応をインストールする。Bluetooth（`Super + Ctrl + B`）経由でコントローラーをペアリングすれば、すべてのゲームで使えるようになる。USB-C ケーブルでコントローラーを有線接続するだけなら、これは不要だ。

## Moonlight（PC からのゲームストリーミング）

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Moonlight_ を選んで [Moonlight クライアント](https://github.com/moonlight-stream/moonlight-qt) をインストールすれば、[Sunshine](https://app.lizardbyte.dev/Sunshine/) を実行している Windows PC からゲームをストリーミングできる。

Omarchy マシンとリモートのゲーミング PC の両方が有線接続されていれば、その体験はローカルでプレイしているのと区別がつかない。解像度をネイティブまで上げ、リフレッシュレートを 120Hz に設定し、ビットレートを最大にしよう ― これが Linux で Fortnite のような競技シューターをプレイする最良の方法だ。

`omarchy install service sunshine` を実行すれば、Omarchy マシンをホストにすることもできる。これにより Sunshine がインストールされ、LAN と Tailscale 用に Moonlight ストリーミングポートが開かれる。

## Battle.net

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Battle.net_ を選んで [Battle.net](https://eu.shop.battle.net/en-us) をインストールする。これにより、GE-Proton の下で動作するスタンドアロンインストールとして Diablo、Starcraft、World of Warcraft のようなタイトルが手に入る ― Steam、Lutris、Heroic は不要だ。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris（Windows ゲーム）

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Lutris_ を選んで [Lutris](https://lutris.net/) をインストールする。Lutris は、上記に独自のインストーラーがない EA や Ubisoft Connect のようなストアの Windows ゲームをプレイする方法だ。

インストールは少し不安定で、時々何も起きていないように見える ― ただ我慢して待とう。バックグラウンドで動作している。

## Heroic Launcher

Omarchy メニュー（`Super + Space`）から _Install > Gaming > Heroic Launcher_ を選んで [Heroic Launcher](https://heroicgameslauncher.com/) をインストールする。Heroic は GOG と Amazon Prime Gaming のゲーム向けのオープンソースランチャーで、Epic Games ライブラリも実行できる。

Lutris と同様、ゲームのインストール中は動作が遅く不安定に感じることがある。時間をかけて待とう。
