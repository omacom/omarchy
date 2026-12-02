# ゲーミング

Omarchyは_pRoDUcTiVItY_のためだけにあるんじゃない。楽しむためのものでもある。そして、ゲームほど楽しいものがあるだろうか？ Omarchyにはゲームに関するオプションが一式そろっている。ネイティブプレイとレトロプレイ向けのSteamとRetroArch、Epic Games Launcher、Battle.net、Lutris、そしてSteam以外のストア向けのHeroic、PCストリーミング向けのMoonlight、クラウド向けのXbox Cloud Gaming + NVIDIA GeForce NOW、さらに定番のMinecraftだ。

Valveが[the proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software))で成し遂げた信じられない仕事のおかげで、今ではLinuxでプレイできる現代のゲームが何万本もある。ああ、それと、[Steam Deck](https://store.steampowered.com/steamdeck/)が実際にArchで動いているって知ってた？

ゲーム用インストーラーはすべて、Omarchyメニュー（`Super + Space`）の_Install > Gaming_にある。どれかを取り消したくなったら、_Remove > Gaming_を使おう。Epic Games Launcher、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris、Heroicはx86マシンでのみ提供される。

## Steam

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Steam_を選んで、[Steam](https://store.steampowered.com/)をインストールしよう。

インストールしたら、`Super + Space`でSteamを起動できるようになる。

Steamは起動に10〜20秒かかることがあり、読み込み中であることを示す視覚的なフィードバックは何も出ないので注意しよう。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Epic Games Launcher_を選んで、[Epic Games Launcher](https://launcher.epicgames.com/)をインストールしよう。これはEpic自身のネイティブLinuxランチャーで、まだプレビュー版であり、Windowsゲームが初めて必要になったときにProtonを自動でセットアップする。Fortniteのようなアンチチートに依存するゲームは、まだLinuxでは動かない。

## RetroArch

Omarchyメニュー（`Super + Space`）から_Install > Gaming > RetroArch_を選んで、[RetroArch](https://www.retroarch.com/)をインストールしよう。libretroコア一式が入っているので、定番のシステムはすべてカバーされている。

RetroArchには美しいCRT Royaleシェーダーが完全プリセットされており、完璧なレトロな見た目が楽しめる。

始めるには：

1. BIOSファイルを`~/Games/bios`に、ROMを`~/Games/roms`に入れる。
2. `Super + Space`でRetroArchを起動し、`retro`と入力する。
3. `~/Games/roms`ディレクトリをスキャンすれば、プレイ準備完了だ。

お気に入りのゲームにアプリランチャー専用の項目を作ることもできる。_Install > Gaming > RetroArch Game Launcher_を使えば、コアとROMを選んで、`Super + Space`から直接ゲームに飛び込める。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Xbox Cloud Gaming_を選んで、Xbox Cloud Gamingのウェブアプリをインストールしよう。これはそのサービス向けの「ただの」ウェブアプリだが、起動が速く、1080pで快適に動く。

すでにXbox Game Passを持っているなら、Fortniteや、Linuxではネイティブに動かせないその他のタイトルをプレイする堅実な方法だ。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchyメニュー（`Super + Space`）から_Install > Gaming > NVIDIA GeForce NOW_を選んで、クラウドゲーミングサービス[NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)をインストールしよう。Linuxでネイティブに利用できないタイトルをプレイするもうひとつの素晴らしい方法だ。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Minecraft_を選んで、Minecraftをインストールしよう。

Steamと同じく、ログイン後や起動後、次の画面が表示されるまで時間がかかることがあり、待っている間は何のフィードバックも得られないので注意しよう。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Xbox Controllers_を選んで、Bluetooth Xboxコントローラーのサポートをインストールしよう。Bluetooth（`Super + Ctrl + B`）でコントローラーをペアリングすれば、すべてのゲームで使えるようになる。USB-Cケーブルでコントローラーを有線接続するだけなら、これは不要だ。

## Moonlight (Game streaming from a PC)

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Moonlight_を選んで、[Moonlight client](https://github.com/moonlight-stream/moonlight-qt)をインストールすれば、[Sunshine](https://app.lizardbyte.dev/Sunshine/)を実行しているWindows PCからゲームをストリーミングできる。

OmarchyマシンとリモートのゲーミングPCの両方が有線接続されていれば、その体験はローカルでプレイしているのと区別がつかない。解像度をネイティブまで上げ、リフレッシュレートを120Hzに設定し、ビットレートを最大にしよう。これがLinuxでFortniteのような対戦型シューターをプレイする最良の方法だ。

`omarchy install service sunshine`を実行して、Omarchyマシンをホストにすることもできる。これでSunshineがインストールされ、LANとTailscale向けにMoonlightのストリーミング用ポートが開かれる。

## Battle.net

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Battle.net_を選んで、[Battle.net](https://eu.shop.battle.net/en-us)をインストールしよう。これでDiablo、Starcraft、World of Warcraftといったタイトルを、GE-Protonで動くスタンドアロンインストールとして手に入れられる。SteamもLutrisもHeroicも要らない。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Lutris_を選んで、[Lutris](https://lutris.net/)をインストールしよう。Lutrisは、上記に専用インストーラーがないEAやUbisoft ConnectといったストアのWindowsゲームをプレイする方法だ。

インストールは少し不安定で、ときどき何も起きていないように見える。ただ我慢しよう。裏ではちゃんと動いている。

## Heroic Launcher

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Heroic Launcher_を選んで、[Heroic Launcher](https://heroicgameslauncher.com/)をインストールしよう。HeroicはGOGとAmazon Prime Gamingのゲーム向けのオープンソースランチャーで、Epic Gamesライブラリも実行できる。

Lutrisと同じく、ゲームのインストール中は動作が遅く、不安定に感じることがある。時間をかけよう。
