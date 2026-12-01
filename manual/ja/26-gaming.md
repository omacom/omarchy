# ゲーミング

Omarchyは単なる_pRoDUcTiVItY_のためのものじゃなく、楽しむためのものでもある。そしてゲームより楽しいものがあるだろうか？ Omarchyにはゲームのオプションが一式揃っている ― ネイティブプレイとレトロプレイのためのSteamとRetroArch、Epic Games Launcher、Battle.net、Steam以外のストア向けのLutrisとHeroic、PCストリーミング用のMoonlight、クラウド用のXbox Cloud Gaming + NVIDIA GeForce NOW、そして不朽のMinecraftだ。

Valveが[Proton互換レイヤー](https://en.wikipedia.org/wiki/Proton_(software))で成し遂げた素晴らしい仕事のおかげで、今やLinuxでプレイできる現代的なゲームは数万本にもなる。ああ、それと、[Steam Deck](https://store.steampowered.com/steamdeck/)が実はArchで動いているって知ってた？

すべてのゲーム用インストーラーは、Omarchyメニュー（`Super + Space`）の_Install > Gaming_にある。どれかを取り消したくなったら、_Remove > Gaming_を使おう。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris、Heroicはx86マシンでのみ提供される。

## Steam

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Steam_を選んで、[Steam](https://store.steampowered.com/)をインストールしよう。

インストールが終われば、`Super + Space`でSteamを起動できるようになる。

なお、Steamは起動に10〜20秒かかることがあり、読み込み中であることを示す視覚的なフィードバックは一切ない。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Epic Games_を選んで、[Epic Games Launcher](https://launcher.epicgames.com/)をインストールしよう。これはEpic自身によるネイティブのLinuxランチャーで、まだプレビュー段階だが、Windowsゲームで必要になったときに初めてProtonを自動でセットアップしてくれる。Fortniteのようなアンチチートに依存するゲームは、まだLinuxでは動かない。

## RetroArch

Omarchyメニュー（`Super + Space`）から_Install > Gaming > RetroArch_を選んで、[RetroArch](https://www.retroarch.com/)をインストールしよう。libretroコア一式が同梱されているので、古典的なシステムはすべてカバーされている。

RetroArchは、完璧なレトロな見た目を実現する美しいCRT Royaleシェーダーで完全に事前設定されている。

始めるには：

1. BIOSファイルを`~/Games/bios`に、ROMを`~/Games/roms`に入れる。
2. `Super + Space`でRetroArchを起動し、`retro`と入力する。
3. `~/Games/roms`ディレクトリをスキャンすれば、プレイする準備は完了だ。

お気に入りのゲームにアプリランチャー専用の項目を持たせることもできる。_Install > Gaming > RetroArch Game Launcher_を使えば、コアとROMを選んで、`Super + Space`からそのゲームへ直接飛べる。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Xbox Cloud Gaming_を選んで、Xbox Cloud GamingのWebアプリをインストールしよう。これはサービスの「単なる」Webアプリだが、起動は速く、1080pで快適に動く。

すでにXbox Game Passを持っているなら、これはFortniteや、Linuxでネイティブに実行できないその他のタイトルをプレイする確かな方法だ。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchyメニュー（`Super + Space`）から_Install > Gaming > NVIDIA GeForce NOW_を選んで、クラウドゲーミングサービスの[NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)をインストールしよう。Linuxでネイティブに利用できないタイトルをプレイする、もう一つの素晴らしい方法だ。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Minecraft_を選んで、Minecraftをインストールしよう。

Steamと同様、ログイン後や起動後に次の画面が表示されるまで時間がかかることがあり、待っている間は何のフィードバックも得られない点に注意しよう。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Xbox Controllers_を選んで、Bluetooth Xboxコントローラーへの対応をインストールしよう。Bluetooth（`Super + Ctrl + B`）経由でコントローラーをペアリングすれば、すべてのゲームで使えるようになる。USB-Cケーブルでコントローラーを有線接続するだけなら、これは不要だ。

## Moonlight (Game streaming from a PC)

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Moonlight_を選んで、[Moonlight client](https://github.com/moonlight-stream/moonlight-qt)をインストールすれば、[Sunshine](https://app.lizardbyte.dev/Sunshine/)を実行しているWindows PCからゲームをストリーミングできる。

OmarchyマシンとリモートのゲーミングPCの両方が有線接続されていれば、その体験はローカルでプレイしているのと区別がつかない。解像度をネイティブまで上げ、リフレッシュレートを120Hzに設定し、ビットレートを最大にしよう ― これがLinuxでFortniteのような競技性の高いシューターをプレイする最良の方法だ。

`omarchy install service sunshine`を実行して、Omarchyマシンをホストにすることもできる。これによりSunshineがインストールされ、LANとTailscale向けにMoonlightのストリーミングポートが開かれる。

## Battle.net

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Battle.net_を選んで、[Battle.net](https://eu.shop.battle.net/en-us)をインストールしよう。これにより、Diablo、Starcraft、World of Warcraftのようなタイトルを、GE-Protonで動作するスタンドアロンのインストールとして利用できる ― SteamもLutrisもHeroicも不要だ。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Lutris_を選んで、[Lutris](https://lutris.net/)をインストールしよう。Lutrisは、EAやUbisoft Connectのような、上に専用インストーラーがないストアのWindowsゲームをプレイする方法だ。

インストールは少し挙動が怪しく、ときどき何も起きていないように見える ― ただ我慢しよう。バックグラウンドで動作している。

## Heroic Launcher

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Heroic Launcher_を選んで、[Heroic Launcher](https://heroicgameslauncher.com/)をインストールしよう。HeroicはGOGとAmazon Prime Gamingのゲーム向けのオープンソースランチャーで、Epic Gamesのライブラリも実行できる。

Lutrisと同様、ゲームのインストール中は動作が遅く、怪しく感じられることがある。時間をかけよう。
